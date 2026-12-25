"""Acquire additional manuals whose documentation licences were consulted."""
from concurrent.futures import ThreadPoolExecutor
from build_manuals import crawl_manual

DEFINITIONS = [
    dict(source_id='matplotlib', title='15 · Matplotlib : visualisation',
         starts=['https://matplotlib.org/stable/tutorials/index.html', 'https://matplotlib.org/stable/users/index.html'],
         scopes=['https://matplotlib.org/stable/tutorials/', 'https://matplotlib.org/stable/users/explain/'],
         license_url='https://matplotlib.org/stable/project/license.html', marker='associated documentation',
         license_name='Matplotlib License (basée sur PSF)'),
    dict(source_id='scipy', title='16 · SciPy : calcul scientifique',
         starts=['https://docs.scipy.org/doc/scipy/tutorial/index.html'],
         scopes=['https://docs.scipy.org/doc/scipy/tutorial/'],
         license_url='https://raw.githubusercontent.com/scipy/scipy/main/LICENSE.txt', marker='Redistribution and use'),
    dict(source_id='rust-book', title='Rust : du premier programme aux projets',
         starts=['https://doc.rust-lang.org/book/print.html'],
         scopes=['https://doc.rust-lang.org/book/print.html'],
         license_url='https://raw.githubusercontent.com/rust-lang/book/main/LICENSE-MIT', marker='associated', license_name='MIT'),
    dict(source_id='lua-manual', title='Lua 5.4 : manuel de référence',
         starts=['https://www.lua.org/manual/5.4/manual.html'],
         scopes=['https://www.lua.org/manual/5.4/manual.html'],
         license_url='https://www.lua.org/license.html', marker='associated documentation', license_name='MIT'),
]


if __name__ == '__main__':
    with ThreadPoolExecutor(max_workers=3) as pool:
        results = list(pool.map(lambda definition: crawl_manual(**definition), DEFINITIONS))
    if not all(results):
        raise SystemExit('Une licence reste à vérifier ; voir les copies effectivement produites.')
