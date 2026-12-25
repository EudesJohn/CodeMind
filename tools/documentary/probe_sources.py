"""Bounded metadata consultation of explicitly listed public HTTPS sources.

This is an audit probe, NOT a production crawler, search engine or publication
validator. No credentials, no automatic links traversal, no article-body export.
HTTP success never assigns a source a reliable/verified status.
"""
from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
import hashlib
from html.parser import HTMLParser
import ipaddress
import json
from pathlib import Path
import socket
import urllib.error
import urllib.parse
import urllib.request
from network import configured_proxies, proxy_route

USER_AGENT = 'CodeLibreDocumentaryAudit/0.1 (bounded metadata research; no automatic publication)'
MAX_BYTES = 1024 * 1024


def public_https(url: str, allowed_hosts: set[str]) -> None:
    parsed = urllib.parse.urlsplit(url)
    if parsed.scheme != 'https' or parsed.hostname not in allowed_hosts or parsed.username or parsed.password or parsed.port not in {None,443}:
        raise ValueError('URL outside the explicitly permitted HTTPS hosts.')
    addresses = socket.getaddrinfo(parsed.hostname,443,type=socket.SOCK_STREAM)
    if not addresses or any(not ipaddress.ip_address(item[4][0]).is_global
                            or ipaddress.ip_address(item[4][0]).is_multicast
                            for item in addresses):
        raise ValueError('Non-public DNS address rejected.')


class CheckedRedirect(urllib.request.HTTPRedirectHandler):
    def __init__(self, allowed_hosts: set[str]):
        self.allowed_hosts=allowed_hosts
        self.history=[]

    def redirect_request(self,req,fp,code,msg,headers,newurl):
        public_https(newurl,self.allowed_hosts)
        self.history.append({'from':req.full_url,'to':newurl,'status':code})
        return super().redirect_request(req,fp,code,msg,headers,newurl)


class Metadata(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.title=[]
        self.in_title=False
        self.heading=None
        self.headings=[]
        self.metadata=[]
        self.links=[]

    def handle_starttag(self,tag,attrs):
        attr=dict(attrs)
        if tag=='title': self.in_title=True
        if tag in {'h1','h2','h3'}: self.heading=[]
        if tag=='meta' and attr.get('content'):
            name=attr.get('name') or attr.get('property') or attr.get('itemprop')
            if name and any(token in name.lower() for token in ['author','date','published','modified','licen','copyright','version']):
                self.metadata.append({'name':name,'content':attr['content'][:500]})
        if tag in {'a','link'} and attr.get('href'):
            href=attr['href']
            if any(token in href.lower() for token in ['licen','copyright','terms','syllabus','assignment','problem','/psets','/notes','curricul','legal','program','cours','learn','education']):
                self.links.append(href)

    def handle_endtag(self,tag):
        if tag=='title': self.in_title=False
        if tag in {'h1','h2','h3'} and self.heading is not None:
            value=' '.join(''.join(self.heading).split())
            if value and len(self.headings)<25:self.headings.append(value[:250])
            self.heading=None

    def handle_data(self,data):
        if self.in_title:self.title.append(data)
        if self.heading is not None:self.heading.append(data)


def probe(entry: dict) -> dict:
    started=datetime.now(timezone.utc).isoformat()
    url=entry['url']
    allowed={urllib.parse.urlsplit(url).hostname,*entry.get('redirect_hosts',[])}
    result={'id':entry['id'],'url_requested':url,'kind':entry['kind'],
            'consulted_at':started,'source_status':'a_confirmer', 'editorial_state':'brouillon',
            'publication_allowed':False,'rights_assessment':'pending', 'evidence_scope':'Access, response metadata and document headings only; content correctness not assessed.'}
    try:
        public_https(url,allowed)
        redirect=CheckedRedirect(allowed)
        # Honor the operator's proxy; never record its address or credentials.
        opener=urllib.request.build_opener(urllib.request.ProxyHandler(configured_proxies()),redirect)
        result['network_route']='configured_proxy' if proxy_route(url) else 'direct'
        request=urllib.request.Request(url,headers={'User-Agent':USER_AGENT,'Accept':'application/json,text/html,text/plain;q=0.8','Accept-Encoding':'identity'})
        with opener.open(request,timeout=20) as response:
            content=response.read(MAX_BYTES+1)
            result.update({'http_status':response.status,'url_final':response.geturl(),
                           'redirects':redirect.history,'content_type':response.headers.get_content_type(),
                           'headers':{key:response.headers.get(key) for key in ['ETag','Last-Modified','Content-Length']},
                           'bytes_read':len(content),'response_complete':len(content)<=MAX_BYTES})
            if len(content)>MAX_BYTES:
                raise ValueError('Response exceeds 1 MiB consultation limit; no content imported.')
            result['response_sha256']=hashlib.sha256(content).hexdigest()
            if response.headers.get_content_type()=='application/json':
                payload=json.loads(content)
                if entry['kind']=='github_discovery':
                    result['github_metadata']={key:payload.get(key) for key in ['full_name','html_url','description','created_at','updated_at','pushed_at','archived','default_branch','license']}
                    result['github_metadata']['owner_login']=(payload.get('owner') or {}).get('login')
                    result['github_metadata']['note']='Owner account and repository licence are API declarations; linked resources and educational content are not verified.'
            elif response.headers.get_content_type() in {'text/html','application/xhtml+xml'}:
                parsed=Metadata()
                parsed.feed(content.decode(response.headers.get_content_charset() or 'utf-8',errors='replace'))
                result.update({'title':' '.join(''.join(parsed.title).split())[:500],
                               'declared_metadata':parsed.metadata,'headings_observed':parsed.headings,
                               'links_to_examine':sorted({urllib.parse.urljoin(response.geturl(),link) for link in parsed.links})[:100]})
            else:
                result['extraction_note']='This probe does not parse this media type.'
            result['access_result']='consulted'
    except urllib.error.HTTPError as error:
        result.update({'access_result':'http_error','http_status':error.code,'error':str(error)})
    except Exception as error:
        result.update({'access_result':'not_consulted','error':f'{type(error).__name__}: {error}'})
    return result


def main() -> int:
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest',required=True,type=Path)
    parser.add_argument('--output',required=True,type=Path)
    args=parser.parse_args()
    entries=json.loads(args.manifest.read_text(encoding='utf-8'))['sources']
    ids=[entry['id'] for entry in entries]
    if len(ids)!=len(set(ids)):parser.error('Duplicate source identifiers.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    with ThreadPoolExecutor(max_workers=4) as pool:
        results=list(pool.map(probe,entries))
    args.output.write_text(json.dumps({'generated_at':datetime.now(timezone.utc).isoformat(),
                                     'probe_version':2,'results':results},ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    counts={status:sum(item['access_result']==status for item in results) for status in ['consulted','http_error','not_consulted']}
    print(json.dumps({'output':str(args.output),'total':len(results),**counts},ensure_ascii=False))
    return 0


if __name__=='__main__':
    raise SystemExit(main())
