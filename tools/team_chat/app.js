"use strict";

(() => {
  const API_BASE = window.location.origin;
  const POLL_INTERVAL = 5000;
  const STORAGE_KEY = "coddy.team-chat.draft.v1";
  const COORDINATOR = "__coordinator__";
  const BOTTOM_THRESHOLD = 90;
  const byId = (id) => document.getElementById(id);
  const ui = {
    connection: byId("connection-status"),
    connectionLabel: byId("connection-label"),
    connectionNotice: byId("connection-notice"),
    connectionTitle: byId("connection-notice-title"),
    connectionText: byId("connection-notice-text"),
    retryConnection: byId("retry-connection"),
    projectName: byId("project-name"),
    projectPath: byId("project-path"),
    generalRoom: byId("general-room"),
    generalUnread: byId("general-unread"),
    teamDetails: byId("team-details"),
    teamCount: byId("team-count"),
    agentsCount: byId("agents-count"),
    teamEmpty: byId("team-empty"),
    sessionList: byId("session-list"),
    continuity: byId("continuity-note"),
    roomEyebrow: byId("room-eyebrow"),
    roomTitle: byId("room-title"),
    roomDescription: byId("room-description"),
    roomSelect: byId("room-select"),
    search: byId("message-search"),
    clearSearch: byId("clear-search"),
    context: byId("session-context"),
    selectedStatus: byId("selected-status"),
    selectedDetail: byId("selected-detail"),
    selectedError: byId("selected-error"),
    relayFeedback: byId("relay-feedback"),
    resume: byId("resume-session"),
    relayNotice: byId("relay-notice"),
    relayNoticeText: byId("relay-notice-text"),
    viewRelay: byId("view-relay"),
    count: byId("message-count"),
    updated: byId("last-updated"),
    viewport: byId("messages-viewport"),
    empty: byId("messages-empty"),
    emptyTitle: byId("empty-title"),
    emptyDescription: byId("empty-description"),
    messages: byId("message-list"),
    newMessages: byId("new-messages"),
    newMessagesLabel: byId("new-messages-label"),
    form: byId("message-form"),
    recipient: byId("recipient-select"),
    recipientNote: byId("recipient-note"),
    input: byId("message-input"),
    draftNote: byId("draft-note"),
    characterCount: byId("character-count"),
    send: byId("send-message"),
    sendLabel: byId("send-label"),
    feedback: byId("send-feedback"),
    feedbackText: byId("send-feedback-text"),
    retryMessage: byId("retry-message"),
    editMessage: byId("edit-message"),
    announcements: byId("message-announcements"),
  };
  const state = {
    loaded: false,
    connected: false,
    sessions: [],
    sessionsById: new Map(),
    messages: [],
    coordinatorID: "",
    relays: [],
    viewID: "",
    recipientValue: COORDINATOR,
    search: "",
    seenIDs: new Set(),
    unreadIDs: new Set(),
    visibleMessages: [],
    posting: false,
    pending: null,
    storageAvailable: true,
    feedbackKind: "",
    relayBusy: "",
    relayFeedback: new Map(),
    latestRelay: null,
    lastFetchAt: 0,
  };
  const sessionNodes = new Map();
  const messageNodes = new Map();
  const numberFormat = new Intl.NumberFormat("fr-FR");
  const timeFormat = new Intl.DateTimeFormat("fr-FR", { hour: "2-digit", minute: "2-digit" });
  const dateFormat = new Intl.DateTimeFormat("fr-FR", { day: "numeric", month: "short" });
  const fullDateFormat = new Intl.DateTimeFormat("fr-FR", { dateStyle: "long", timeStyle: "medium" });
  let requestQueue = Promise.resolve();
  let pollPromise = null;
  let pollTimer = null;
  let searchTimer = null;

  function text(element, value) {
    const next = String(value ?? "");
    if (element.textContent !== next) element.textContent = next;
  }

  function attribute(element, name, value) {
    const next = String(value);
    if (element.getAttribute(name) !== next) element.setAttribute(name, next);
  }

  function make(tag, className, value) {
    const element = document.createElement(tag);
    if (className) element.className = className;
    if (value !== undefined) element.textContent = value;
    return element;
  }

  function string(value) {
    return typeof value === "string" ? value : "";
  }

  function record(value) {
    return value !== null && typeof value === "object" && !Array.isArray(value);
  }

  function errorText(value) {
    if (typeof value === "string") return value;
    if (!record(value)) return "";
    return string(value.message) || string(value.error) || string(value.detail);
  }

  function plural(count, singular, multiple = `${singular}s`) {
    return `${numberFormat.format(count)} ${count === 1 ? singular : multiple}`;
  }

  function shortID(id) {
    const value = string(id);
    return value.length > 15 ? `${value.slice(0, 10)}…${value.slice(-4)}` : value;
  }

  function sessionName(id) {
    const session = state.sessionsById.get(id);
    return session?.title || (id ? `Session ${shortID(id)}` : "Coordination");
  }

  function initials(value) {
    const parts = string(value).trim().split(/\s+/u).filter(Boolean);
    if (!parts.length) return "IA";
    return parts.slice(0, 2).map((part) => Array.from(part)[0]).join("").toLocaleUpperCase("fr-FR");
  }

  function timestamp(value) {
    if (value === null || value === undefined || value === "") return null;
    let source = value;
    if (typeof source === "number") source = source < 1e12 ? source * 1000 : source;
    if (typeof source !== "number" && typeof source !== "string") return null;
    const date = new Date(source);
    return Number.isNaN(date.getTime()) ? null : date;
  }

  function normalizedStatus(session) {
    const raw = typeof session?.status === "string" ? session.status : string(session?.status?.type);
    const value = raw.toLowerCase().replace(/[\s-]+/gu, "_");
    if (["error", "failed", "failure", "errored", "erreur", "en_echec"].includes(value)) {
      return { kind: "error", label: "Erreur" };
    }
    if (["saturated", "exhausted", "limit", "limited", "turn_limit", "turn_limit_reached", "limit_reached", "max_turns", "max_turns_reached"].includes(value)) {
      return { kind: "limited", label: "Limite atteinte" };
    }
    if (["busy", "running", "working", "in_progress", "en_cours"].includes(value)) {
      return { kind: "active", label: "En cours" };
    }
    if (["active", "retry", "retrying"].includes(value)) {
      return { kind: "active", label: value === "active" ? "Active" : "Nouvelle tentative" };
    }
    if (["completed", "complete", "done", "finished", "succeeded", "success"].includes(value)) {
      return { kind: "waiting", label: "Disponible" };
    }
    if (["ended", "terminated", "terminee"].includes(value)) {
      return { kind: "done", label: "Session terminée" };
    }
    if (value === "relayed") return { kind: "done", label: "Relais" };
    if (value === "archived") return { kind: "done", label: "Archivée" };
    if (["cancelled", "canceled", "aborted", "stopped"].includes(value)) {
      return { kind: "done", label: "Arrêtée" };
    }
    if (["paused", "blocked", "waiting_for_input"].includes(value)) {
      return { kind: "waiting", label: value === "paused" ? "En pause" : "En attente" };
    }
    if (["idle", "ready", "waiting", "pending", "queued"].includes(value)) {
      return { kind: "waiting", label: value === "queued" ? "En file d’attente" : "En attente" };
    }
    if (errorText(session?.error)) return { kind: "error", label: "Erreur" };
    return { kind: "unknown", label: "État inconnu" };
  }

  function roleLabel(session) {
    if (session.id === state.coordinatorID) return "Agent IA · Coordination";
    return session.agent ? `Agent IA · ${session.agent}` : "Agent IA · Équipe projet";
  }

  function canRelay(session) {
    if (!session || session.successorID || session.status === "archived") return false;
    // Le backend décide de l’éligibilité : un nombre de tours seul ne suffit pas.
    const eligible = session.canRelay === true || session.relayEligible === true
      || session.relayable === true || session.canResume === true;
    const status = normalizedStatus(session);
    const stopped = status.kind === "error" || status.kind === "limited"
      || Boolean(errorText(session.error)) || (Number.isFinite(session.turns) && session.turns >= 100);
    return eligible && stopped;
  }

  function relaySource(relay) {
    return string(relay.sourceID) || string(relay.sessionID)
      || string(relay.fromSessionID) || string(relay.previousSessionID);
  }

  function relayTarget(relay) {
    return string(relay.successorID) || string(relay.toSessionID);
  }

  function relayFor(id) {
    return state.relays.find((relay) => relaySource(relay) === id);
  }

  function resolveRecipient(value = state.recipientValue) {
    let id = value === COORDINATOR ? state.coordinatorID : value;
    const visited = new Set();
    while (id && !visited.has(id)) {
      visited.add(id);
      const session = state.sessionsById.get(id);
      if (!session) return null;
      if (!session.successorID) return session.status === "archived" ? null : session;
      const relay = relayFor(id);
      if (relay?.status && relay.status !== "queued") return null;
      id = session.successorID;
    }
    return null;
  }

  class ApiError extends Error {
    constructor(message, status = 0) {
      super(message);
      this.name = "ApiError";
      this.status = status;
    }
  }

  function requestAPI(path, options = {}) {
    // Une file commune empêche aussi le chevauchement d’un poll et d’un envoi.
    const operation = requestQueue.then(async () => {
      const controller = new AbortController();
      const timeout = window.setTimeout(() => controller.abort(), options.method === "POST" ? 25000 : 12000);
      try {
        const response = await fetch(`${API_BASE}${path}`, {
          ...options,
          cache: "no-store",
          credentials: "omit",
          redirect: "error",
          signal: controller.signal,
          headers: { Accept: "application/json", ...options.headers },
        });
        let payload;
        try {
          payload = await response.json();
        } catch {
          throw new ApiError("Le service local a renvoyé une réponse illisible.", response.status);
        }
        if (!response.ok || payload?.ok === false) {
          const detail = errorText(payload?.error) || string(payload?.message) || errorText(payload?.detail);
          throw new ApiError(detail || `Le service a refusé la demande (code ${response.status}).`, response.status);
        }
        return payload;
      } catch (error) {
        if (error instanceof ApiError) throw error;
        if (controller.signal.aborted) {
          throw new ApiError("Le service local met trop de temps à répondre. La réception n’a pas pu être vérifiée.");
        }
        throw new ApiError("Le service local est injoignable. Vérifiez qu’il est démarré, puis réessayez.");
      } finally {
        window.clearTimeout(timeout);
      }
    });
    requestQueue = operation.then(() => undefined, () => undefined);
    return operation;
  }

  function loadDraft() {
    try {
      const stored = JSON.parse(window.localStorage.getItem(STORAGE_KEY) || "null");
      if (!record(stored)) return;
      ui.input.value = string(stored.text);
      state.recipientValue = string(stored.recipientValue) || COORDINATOR;
      const pending = stored.pending;
      if (record(pending) && typeof pending.requestID === "string"
        && /^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/iu.test(pending.requestID)
        && string(pending.sessionID) && string(pending.text).trim()) {
        state.pending = {
          requestID: pending.requestID,
          sessionID: pending.sessionID,
          text: pending.text,
          draftText: string(pending.draftText) || pending.text,
          recipientValue: string(pending.recipientValue) || state.recipientValue,
          status: "failed",
          definitelyRejected: pending.definitelyRejected === true,
        };
        showSendFeedback("Un envoi précédent reste à confirmer. Réessayez le même envoi pour vérifier sa réception sans le dupliquer.", "error");
      }
    } catch {
      state.storageAvailable = false;
    }
  }

  function saveDraft() {
    try {
      window.localStorage.setItem(STORAGE_KEY, JSON.stringify({
        text: ui.input.value,
        recipientValue: state.recipientValue,
        pending: state.pending,
      }));
      state.storageAvailable = true;
    } catch {
      state.storageAvailable = false;
    }
    renderDraftNote();
  }

  function renderDraftNote() {
    if (!state.storageAvailable) {
      text(ui.draftNote, "Sauvegarde locale indisponible ; le brouillon reste dans cet onglet.");
    } else if (state.pending) {
      text(ui.draftNote, "Envoi à confirmer · Votre brouillon est sauvegardé sur cet appareil.");
    } else if (ui.input.value) {
      text(ui.draftNote, "Brouillon sauvegardé sur cet appareil.");
    } else {
      text(ui.draftNote, "Votre brouillon reste sur cet appareil.");
    }
  }

  function syncOptions(select, entries, selectedValue) {
    const choices = entries.slice();
    if (!choices.some((entry) => entry.value === selectedValue)) {
      choices.push({ value: selectedValue, label: `Session indisponible · ${shortID(selectedValue)}` });
    }
    const existing = new Map(Array.from(select.options, (option) => [option.value, option]));
    const wanted = new Set(choices.map((entry) => entry.value));
    for (const [value, option] of existing) {
      if (!wanted.has(value)) option.remove();
    }
    choices.forEach((entry, index) => {
      let option = existing.get(entry.value);
      if (!option) {
        option = document.createElement("option");
        option.value = entry.value;
      }
      text(option, entry.label);
      if (select.options[index] !== option) select.insertBefore(option, select.options[index] || null);
    });
    if (select.value !== selectedValue) select.value = selectedValue;
  }

  function renderSelectors() {
    const sessions = state.sessions.map((session) => ({
      value: session.id,
      label: `${session.title}${session.id === state.coordinatorID ? " · Coordination" : ""}`,
    }));
    syncOptions(ui.roomSelect, [{ value: "", label: "Salon général" }, ...sessions], state.viewID);
    const coordinator = resolveRecipient(COORDINATOR);
    const defaultLabel = coordinator
      ? `Coordination · ${coordinator.title} (par défaut)`
      : "Coordination · par défaut";
    syncOptions(ui.recipient, [{ value: COORDINATOR, label: defaultLabel }, ...sessions], state.recipientValue);
  }

  function createSessionNode(id) {
    const item = make("li");
    const button = make("button", "session-button");
    button.type = "button";
    const avatar = make("span", "avatar");
    avatar.setAttribute("aria-hidden", "true");
    const copy = make("span", "session-copy");
    const title = make("span", "session-title");
    const role = make("span", "agent-role");
    const statusRow = make("span", "session-status-row");
    const status = make("span", "session-status");
    const unread = make("span", "unread-badge");
    unread.hidden = true;
    const relay = make("span", "session-relay-label");
    relay.hidden = true;
    statusRow.append(status, unread);
    copy.append(title, role, statusRow, relay);
    button.append(avatar, copy);
    button.addEventListener("click", () => selectView(id));
    item.append(button);
    return { item, button, avatar, title, role, status, unread, relay };
  }

  function renderSessions() {
    text(ui.teamCount, numberFormat.format(state.sessions.length + 1));
    const active = state.sessions.filter((session) => session.status === "running").length;
    text(ui.agentsCount, `· ${active} en cours sur ${state.sessions.length}`);
    ui.teamEmpty.hidden = state.sessions.length > 0;
    text(ui.teamEmpty, state.loaded
      ? "Aucune session d’agent IA n’est disponible pour ce projet."
      : "Les sessions apparaîtront à la connexion.");
    const present = new Set(state.sessions.map((session) => session.id));
    for (const [id, node] of sessionNodes) {
      if (!present.has(id)) {
        node.item.remove();
        sessionNodes.delete(id);
      }
    }
    state.sessions.forEach((session, index) => {
      let node = sessionNodes.get(session.id);
      if (!node) {
        node = createSessionNode(session.id);
        sessionNodes.set(session.id, node);
      }
      text(node.title, session.title);
      text(node.role, roleLabel(session));
      text(node.avatar, initials(session.title));
      attribute(node.button, "title", `${session.title} · ${roleLabel(session)}`);
      const status = normalizedStatus(session);
      text(node.status, status.label);
      attribute(node.status, "data-state", status.kind);
      const selected = state.viewID === session.id;
      node.button.classList.toggle("is-selected", selected);
      attribute(node.button, "aria-pressed", selected);
      let relayLabel = "";
      if (session.successorID) {
        const relay = relayFor(session.id);
        const prefix = relay?.status && relay.status !== "queued" ? "Relais en préparation" : "Relais";
        relayLabel = `${prefix} → ${sessionName(session.successorID)}`;
      }
      else if (canRelay(session)) relayLabel = "Reprise disponible";
      text(node.relay, relayLabel);
      node.relay.hidden = !relayLabel;
      if (ui.sessionList.children[index] !== node.item) {
        ui.sessionList.insertBefore(node.item, ui.sessionList.children[index] || null);
      }
    });
    ui.generalRoom.classList.toggle("is-selected", !state.viewID);
    attribute(ui.generalRoom, "aria-pressed", !state.viewID);
    renderUnread();
  }

  function renderRoom() {
    const selected = state.sessionsById.get(state.viewID);
    if (!state.viewID) {
      text(ui.roomEyebrow, "L’ÉQUIPE EN DIRECT");
      text(ui.roomTitle, "# Salon général");
      text(ui.roomDescription, "Les messages publics des agents IA et vos consignes, réunis ici.");
    } else {
      text(ui.roomEyebrow, "HISTORIQUE D’UNE SESSION");
      text(ui.roomTitle, sessionName(state.viewID));
      text(ui.roomDescription, selected ? roleLabel(selected) : "Historique d’une session du projet.");
    }
    ui.context.hidden = !state.viewID;
    if (!state.viewID) return;
    const status = selected ? normalizedStatus(selected) : { kind: "unknown", label: "Session indisponible" };
    text(ui.selectedStatus, status.label);
    attribute(ui.selectedStatus, "data-state", status.kind);
    const details = [];
    if (selected) {
      if (Number.isFinite(selected.turns)) {
        details.push(`${plural(selected.turns, "tour")} ${selected.turns === 1 ? "effectué" : "effectués"}`);
      }
      if (selected.parentID && state.sessionsById.has(selected.parentID)) {
        details.push(`Rattachée à ${sessionName(selected.parentID)}`);
      }
      if (selected.successorID) {
        const relay = relayFor(selected.id);
        const prefix = relay?.status && relay.status !== "queued" ? "Relais en préparation vers" : "Relais confirmé vers";
        details.push(`${prefix} ${sessionName(selected.successorID)}`);
      }
      if (!details.length) details.push("Vous pouvez adresser une consigne à cet agent IA depuis le formulaire.");
    } else {
      details.push("Cette session n’est plus disponible. Ses messages restent consultables dans l’historique chargé.");
    }
    text(ui.selectedDetail, details.join(" · "));
    const errors = [errorText(selected?.error), errorText(relayFor(state.viewID)?.error)].filter(Boolean);
    const error = Array.from(new Set(errors)).join(" · ");
    text(ui.selectedError, error ? `Erreur signalée : ${error}` : "");
    ui.selectedError.hidden = !error;
    const feedback = state.relayFeedback.get(state.viewID);
    ui.relayFeedback.hidden = !feedback;
    if (feedback) {
      text(ui.relayFeedback, feedback.text);
      attribute(ui.relayFeedback, "data-state", feedback.kind);
    }
    ui.resume.hidden = !canRelay(selected);
    ui.resume.disabled = Boolean(state.relayBusy) || !state.connected;
    text(ui.resume, state.relayBusy === state.viewID
      ? "Reprise en cours…"
      : "Reprendre dans une nouvelle session");
  }

  function relayPairs() {
    const pairs = new Map();
    for (const session of state.sessions) {
      if (session.successorID) {
        pairs.set(`${session.id}:${session.successorID}`, { from: session.id, to: session.successorID, status: "queued" });
      }
    }
    for (const relay of state.relays) {
      const from = relaySource(relay);
      const to = relayTarget(relay);
      if (from && to) {
        const key = `${from}:${to}`;
        pairs.delete(key);
        pairs.set(key, { from, to, status: string(relay.status) || "queued", error: errorText(relay.error) });
      }
    }
    return Array.from(pairs.values());
  }

  function renderRelays() {
    const pairs = relayPairs();
    state.latestRelay = pairs[pairs.length - 1] || null;
    const relayCount = Math.max(pairs.length, state.relays.length);
    const recorded = relayCount === 1 ? "enregistré" : "enregistrés";
    ui.continuity.hidden = relayCount === 0;
    text(ui.continuity, `${plural(relayCount, "relais", "relais")} de session ${recorded}.`);
    ui.relayNotice.hidden = relayCount === 0;
    if (state.latestRelay) {
      const relay = state.latestRelay;
      const failed = relay.status === "error" || relay.status === "failed";
      const prefix = failed ? "Relais en échec" : relay.status === "queued" ? "Relais confirmé" : "Relais en préparation";
      text(ui.relayNoticeText, `${prefix} : ${sessionName(relay.from)} → ${sessionName(relay.to)}.${failed && relay.error ? ` ${relay.error}` : ""}`);
      attribute(ui.relayNotice, "data-state", failed ? "error" : "info");
    } else {
      text(ui.relayNoticeText, `${plural(relayCount, "relais", "relais")} de session ${recorded} dans le projet.`);
      attribute(ui.relayNotice, "data-state", "info");
    }
    ui.viewRelay.hidden = !state.latestRelay || !state.sessionsById.has(state.latestRelay.to);
  }

  function nearBottom() {
    return ui.viewport.scrollHeight - ui.viewport.scrollTop - ui.viewport.clientHeight <= BOTTOM_THRESHOLD;
  }

  function captureAnchor() {
    const top = ui.viewport.getBoundingClientRect().top;
    for (const item of ui.messages.children) {
      const bounds = item.getBoundingClientRect();
      if (bounds.bottom >= top) return { element: item, offset: bounds.top - top };
    }
    return null;
  }

  function searchText(value) {
    return string(value).normalize("NFD").replace(/\p{Diacritic}/gu, "").toLocaleLowerCase("fr-FR");
  }

  function matchesSearch(message, query) {
    if (!query) return true;
    return searchText(`${message.text}\n${message.author}\n${sessionName(message.sessionID)}`).includes(query);
  }

  function authorFor(message) {
    if (message.role === "user") return message.author || "Vous";
    if (message.role === "system") return message.author || "Coordination du projet";
    return message.author || sessionName(message.sessionID);
  }

  function createMessageNode(message) {
    const item = make("li", "message-item");
    const card = make("article", "message-card");
    const avatar = make("span", "avatar");
    avatar.setAttribute("aria-hidden", "true");
    const main = make("div", "message-main");
    const header = make("header", "message-header");
    const author = make("h3", "message-author");
    const role = make("span", "message-role");
    const time = make("time", "message-time");
    const source = make("button", "message-source");
    source.type = "button";
    source.addEventListener("click", () => selectView(message.sessionID));
    const body = make("div", "message-body");
    header.append(author, role, time);
    main.append(header, source, body);
    card.append(avatar, main);
    item.append(card);
    return { item, avatar, author, role, time, source, body, signature: "" };
  }

  function updateMessageNode(node, message) {
    const sourceName = sessionName(message.sessionID);
    const author = authorFor(message);
    const signature = JSON.stringify([message.role, author, message.text, message.createdAt, message.channel, sourceName, state.coordinatorID]);
    if (node.signature === signature) return;
    node.signature = signature;
    attribute(node.item, "data-role", message.role);
    text(node.author, author);
    text(node.avatar, message.role === "user" ? "VO" : message.role === "system" ? "↗" : initials(author));
    node.avatar.classList.toggle("avatar-owner", message.role === "user");
    const role = message.forwarded ? "Échange d’équipe" : message.role === "user" ? "Responsable du projet"
      : message.role === "system" ? "Coordination IA" : "Agent IA";
    text(node.role, role);
    let source = sourceName;
    if (message.channel === "final") source += " · Bilan";
    else if (message.channel === "commentary") source += " · Avancement";
    text(node.source, source);
    attribute(node.source, "aria-label", `Voir l’historique de ${sourceName}`);
    node.source.hidden = !message.sessionID;
    const date = timestamp(message.createdAt);
    if (date) {
      text(node.time, `${dateFormat.format(date)} · ${timeFormat.format(date)}`);
      node.time.dateTime = date.toISOString();
      attribute(node.time, "title", fullDateFormat.format(date));
    } else {
      text(node.time, "Heure indisponible");
      node.time.removeAttribute("datetime");
      node.time.removeAttribute("title");
    }
    // Le contenu reçu reste du texte, y compris lorsqu’il ressemble à du HTML.
    text(node.body, message.text);
  }

  function renderEmpty() {
    if (state.search.trim()) {
      text(ui.emptyTitle, "Aucun message ne correspond.");
      text(ui.emptyDescription, "Essayez un autre mot ou effacez la recherche pour retrouver tous les échanges du salon.");
    } else if (!state.loaded) {
      text(ui.emptyTitle, "Le point de rencontre de votre équipe.");
      text(ui.emptyDescription, state.connected
        ? "Les échanges publics apparaîtront ici."
        : "En attente du service local. Votre brouillon peut déjà être préparé ci-dessous.");
    } else if (state.viewID) {
      text(ui.emptyTitle, "Pas encore de message dans cette session.");
      text(ui.emptyDescription, "Les prochains messages publics de cet agent IA et les consignes qui lui sont adressées apparaîtront ici.");
    } else {
      text(ui.emptyTitle, "Le salon est prêt à accueillir les échanges.");
      text(ui.emptyDescription, "Choisissez un destinataire et donnez votre première consigne. Les messages publics de l’équipe seront réunis ici.");
    }
  }

  function renderMessages(position = "preserve") {
    const following = nearBottom();
    const previousTop = ui.viewport.scrollTop;
    const anchor = following ? null : captureAnchor();
    const query = searchText(state.search.trim());
    const scoped = state.messages.filter((message) => !state.viewID || message.sessionID === state.viewID);
    const visible = scoped.filter((message) => matchesSearch(message, query));
    state.visibleMessages = visible;
    const wanted = new Set(visible.map((message) => message.id));
    for (const item of Array.from(ui.messages.children)) {
      if (!wanted.has(item.dataset.messageId)) item.remove();
    }
    visible.forEach((message, index) => {
      let node = messageNodes.get(message.id);
      if (!node) {
        node = createMessageNode(message);
        node.item.dataset.messageId = message.id;
        messageNodes.set(message.id, node);
      }
      updateMessageNode(node, message);
      if (ui.messages.children[index] !== node.item) {
        ui.messages.insertBefore(node.item, ui.messages.children[index] || null);
      }
    });
    ui.empty.hidden = visible.length > 0;
    if (!visible.length) renderEmpty();
    if (!state.loaded) text(ui.count, "Historique en attente de connexion");
    else if (query) text(ui.count, `${plural(visible.length, "résultat")} · ${plural(scoped.length, "message")} dans ce salon`);
    else text(ui.count, `${plural(visible.length, "message public", "messages publics")}`);
    if (position === "top") {
      ui.viewport.scrollTop = 0;
    } else if (position === "bottom" || following) {
      ui.viewport.scrollTop = ui.viewport.scrollHeight;
    } else if (anchor?.element.isConnected) {
      const nextOffset = anchor.element.getBoundingClientRect().top - ui.viewport.getBoundingClientRect().top;
      ui.viewport.scrollTop += nextOffset - anchor.offset;
    } else {
      ui.viewport.scrollTop = previousTop;
    }
    markVisibleRead();
    renderUnread();
  }

  function markVisibleRead() {
    if (document.hidden || !nearBottom()) return;
    for (const message of state.visibleMessages) state.unreadIDs.delete(message.id);
  }

  function renderUnread() {
    const counts = new Map();
    let total = 0;
    let visible = 0;
    const visibleIDs = new Set(state.visibleMessages.map((message) => message.id));
    for (const message of state.messages) {
      if (!state.unreadIDs.has(message.id)) continue;
      total += 1;
      counts.set(message.sessionID, (counts.get(message.sessionID) || 0) + 1);
      if (visibleIDs.has(message.id)) visible += 1;
    }
    text(ui.generalUnread, numberFormat.format(total));
    ui.generalUnread.hidden = total === 0;
    attribute(ui.generalUnread, "aria-label", plural(total, "message non lu", "messages non lus"));
    for (const [id, node] of sessionNodes) {
      const count = counts.get(id) || 0;
      text(node.unread, numberFormat.format(count));
      node.unread.hidden = count === 0;
      attribute(node.unread, "aria-label", plural(count, "message non lu", "messages non lus"));
    }
    text(ui.newMessagesLabel, plural(visible, "nouveau message", "nouveaux messages"));
    ui.newMessages.hidden = visible === 0 || nearBottom();
  }

  function selectView(id) {
    state.viewID = id;
    renderSelectors();
    renderSessions();
    renderRoom();
    renderMessages("bottom");
    if (id) {
      void requestAPI(`/api/session/${encodeURIComponent(id)}/messages?limit=40`)
        .then(() => refreshState())
        .catch((error) => {
          state.relayFeedback.set(id, { text: `Historique indisponible : ${error.message}`, kind: "error" });
          if (state.viewID === id) renderRoom();
        });
    }
  }

  function showSendFeedback(message, kind) {
    state.feedbackKind = kind;
    text(ui.feedbackText, message);
    attribute(ui.feedback, "data-state", kind);
    ui.feedback.hidden = false;
  }

  function renderComposer() {
    const recipient = resolveRecipient();
    const count = Array.from(ui.input.value).length;
    text(ui.characterCount, plural(count, "caractère"));
    let note;
    if (recipient) {
      const originalID = state.recipientValue === COORDINATOR ? state.coordinatorID : state.recipientValue;
      note = originalID !== recipient.id
        ? `Destinataire effectif : ${recipient.title} · relais de ${sessionName(originalID)}.`
        : `Destinataire : ${recipient.title} · ${roleLabel(recipient)}.`;
    } else {
      note = state.recipientValue === COORDINATOR
        ? "La coordination n’est pas encore disponible. Vous pouvez préparer votre consigne."
        : "Ce destinataire est indisponible. Choisissez une autre session ou attendez son relais.";
    }
    if (state.loaded && !state.connected) note += " L’envoi reprendra avec la connexion aux agents.";
    text(ui.recipientNote, note);
    ui.send.disabled = state.posting || Boolean(state.pending) || !state.connected || !recipient || !ui.input.value.trim();
    text(ui.sendLabel, state.posting ? "Envoi…" : "Envoyer");
    attribute(ui.form, "aria-busy", state.posting);
    ui.retryMessage.hidden = !state.pending || state.pending.status !== "failed";
    ui.retryMessage.disabled = state.posting || !state.connected;
    ui.editMessage.hidden = !state.pending?.definitelyRejected || state.posting;
    renderDraftNote();
  }

  function renderConnection(connected, detail = "") {
    state.connected = connected;
    attribute(ui.connection, "data-state", connected ? "connected" : "error");
    text(ui.connectionLabel, connected ? "Connecté aux agents" : "Connexion interrompue");
    ui.connectionNotice.hidden = connected;
    if (!connected) {
      text(ui.connectionTitle, state.loaded ? "La connexion aux agents est interrompue." : "Le service local ne répond pas.");
      text(ui.connectionText, `${detail || "La liaison avec les agents est indisponible."} Votre brouillon et l’historique chargé sont conservés.`);
    }
    renderComposer();
    renderRoom();
    if (!state.loaded) renderEmpty();
  }

  function applyProject(project) {
    const path = typeof project === "string" ? project
      : record(project) ? string(project.directory) || string(project.path) || string(project.worktree) : "";
    const name = record(project) ? string(project.name) || string(project.title) : "";
    const basename = path.split(/[\\/]/u).filter(Boolean).pop();
    if (name || basename) text(ui.projectName, name || basename);
    if (path) {
      text(ui.projectPath, path);
      attribute(ui.projectPath, "title", path);
    }
  }

  function normalizeSnapshot(payload) {
    if (!record(payload) || !Array.isArray(payload.sessions) || !Array.isArray(payload.messages)
      || typeof payload.connected !== "boolean") {
      throw new ApiError("Le service local a renvoyé un état incomplet. Réessayez dans un instant.");
    }
    const sessionsById = new Map();
    for (const session of payload.sessions) {
      if (!record(session) || !string(session.id)) continue;
      sessionsById.set(session.id, {
        ...session,
        title: string(session.title) || `Session ${shortID(session.id)}`,
        agent: string(session.agent),
        parentID: string(session.parentID),
        successorID: string(session.successorID),
      });
    }
    const messagesById = new Map();
    for (const message of payload.messages) {
      if (!record(message) || !string(message.id) || !["user", "assistant", "system"].includes(message.role)
        || typeof message.text !== "string" || !message.text.trim()) continue;
      const channel = string(message.channel).toLowerCase();
      const type = string(message.type).toLowerCase();
      if (["analysis", "reasoning", "tool", "tool_call", "tool_result"].includes(channel)
        || ["reasoning", "tool", "tool_call", "tool_result"].includes(type)) continue;
      // Some teams used the browser's public form as a relay. A signature in
      // the text alone proves neither the sender's identity nor their role.
      const forwarded = message.role === "user" && /^\[(?:Équipe|Intégration|Coordination|Contre-revue|Contrôle indépendant)\b[^\]\n]*\]/iu.test(message.text);
      messagesById.set(message.id, {
        id: message.id,
        sessionID: string(message.sessionID),
        author: forwarded ? "Message transmis" : string(message.author),
        role: forwarded ? "system" : message.role,
        forwarded,
        text: message.text,
        createdAt: message.createdAt,
        channel,
      });
    }
    const messages = Array.from(messagesById.values()).map((message, index) => ({ message, index }));
    messages.sort((a, b) => {
      const first = timestamp(a.message.createdAt)?.getTime();
      const second = timestamp(b.message.createdAt)?.getTime();
      if (first !== undefined && second !== undefined && first !== second) return first - second;
      return a.index - b.index;
    });
    return { sessionsById, messages: messages.map((entry) => entry.message) };
  }

  function applySnapshot(payload) {
    const normalized = normalizeSnapshot(payload);
    const firstLoad = !state.loaded;
    const added = [];
    for (const message of normalized.messages) {
      if (!firstLoad && !state.seenIDs.has(message.id)) {
        added.push(message);
        state.unreadIDs.add(message.id);
      }
      state.seenIDs.add(message.id);
    }
    state.sessionsById = normalized.sessionsById;
    state.coordinatorID = string(payload.coordinatorSessionID);
    state.sessions = Array.from(state.sessionsById.values()).sort((a, b) => {
      if (a.id === state.coordinatorID) return -1;
      if (b.id === state.coordinatorID) return 1;
      if (a.status === "running" && b.status !== "running") return -1;
      if (b.status === "running" && a.status !== "running") return 1;
      return a.id.localeCompare(b.id);
    });
    state.messages = normalized.messages;
    state.relays = Array.isArray(payload.relays) ? payload.relays.filter(record) : [];
    state.loaded = true;
    state.lastFetchAt = Date.now();
    const currentIDs = new Set(state.messages.map((message) => message.id));
    for (const [id, node] of messageNodes) {
      if (!currentIDs.has(id)) {
        messageNodes.delete(id);
      }
    }
    for (const id of state.unreadIDs) {
      if (!currentIDs.has(id)) state.unreadIDs.delete(id);
    }
    applyProject(payload.project);
    renderSelectors();
    renderSessions();
    renderRelays();
    renderConnection(payload.connected, errorText(payload.error) || "La liaison avec les agents n’est pas disponible pour le moment.");
    renderMessages(firstLoad ? "bottom" : "preserve");
    const updated = timestamp(payload.updatedAt) || new Date(state.lastFetchAt);
    text(ui.updated, `Mis à jour à ${timeFormat.format(updated)}`);
    attribute(ui.updated, "title", `${fullDateFormat.format(updated)} · Actualisation toutes les 5 secondes`);
    if (added.length) {
      // Seule cette notification est une région live, jamais l’historique entier.
      text(ui.announcements, "");
      window.requestAnimationFrame(() => {
        text(ui.announcements, `${plural(added.length, "nouveau message public", "nouveaux messages publics")} dans le projet.`);
      });
    }
  }

  function refreshState() {
    if (pollPromise) return pollPromise;
    window.clearTimeout(pollTimer);
    ui.retryConnection.disabled = true;
    text(ui.retryConnection, "Vérification…");
    pollPromise = (async () => {
      try {
        applySnapshot(await requestAPI("/api/state"));
      } catch (error) {
        renderConnection(false, error.message);
      } finally {
        pollPromise = null;
        ui.retryConnection.disabled = false;
        text(ui.retryConnection, "Réessayer");
        pollTimer = window.setTimeout(refreshState, POLL_INTERVAL);
      }
    })();
    return pollPromise;
  }

  async function sendPending() {
    if (state.posting || !state.pending) return;
    state.posting = true;
    const pending = state.pending;
    pending.status = "sending";
    showSendFeedback(`Envoi de votre consigne à ${sessionName(pending.sessionID)}. En attente de la confirmation du service…`, "info");
    saveDraft();
    renderComposer();
    try {
      const result = await requestAPI("/api/messages", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ sessionID: pending.sessionID, text: pending.text, requestID: pending.requestID }),
      });
      if (!record(result) || result.ok !== true || !string(result.sessionID)
        || (typeof result.messageID !== "string" && typeof result.messageID !== "number")
        || String(result.messageID).length === 0) {
        throw new ApiError("Le service a répondu sans accusé de réception valide. Réessayez le même envoi pour vérifier sa réception.");
      }
      const clearOriginal = ui.input.value === pending.draftText && state.recipientValue === pending.recipientValue;
      state.pending = null;
      if (clearOriginal) ui.input.value = "";
      showSendFeedback(`Réception confirmée : votre consigne a été reçue par ${sessionName(result.sessionID)}.`, "success");
      saveDraft();
      if (document.activeElement === ui.send || document.activeElement === ui.retryMessage) {
        ui.input.focus({ preventScroll: true });
      }
      // Les messages affichés viennent exclusivement du prochain état public.
      await refreshState();
    } catch (error) {
      pending.status = "failed";
      pending.definitelyRejected = error instanceof ApiError && error.status >= 400 && error.status < 500
        && ![408, 409, 425, 429].includes(error.status);
      state.pending = pending;
      const instruction = pending.definitelyRejected
        ? "Vous pouvez modifier la consigne ou réessayer le même envoi."
        : "Réessayez le même envoi : son identifiant est conservé pour éviter un doublon.";
      showSendFeedback(`${error.message} Consigne à ${sessionName(pending.sessionID)} non confirmée. ${instruction}`, "error");
      saveDraft();
      if (document.activeElement === ui.send || document.activeElement === ui.retryMessage) {
        ui.feedback.focus({ preventScroll: true });
      }
    } finally {
      state.posting = false;
      renderComposer();
    }
  }

  function submitMessage(event) {
    event.preventDefault();
    if (state.posting || state.pending) return;
    const recipient = resolveRecipient();
    const message = ui.input.value.trim();
    if (!recipient || !message || !state.connected) {
      renderComposer();
      return;
    }
    let requestID;
    try {
      requestID = globalThis.crypto.randomUUID();
    } catch {
      showSendFeedback("Impossible de préparer un identifiant d’envoi sécurisé. Ouvrez ce salon depuis son adresse locale dans un navigateur récent.", "error");
      ui.feedback.focus({ preventScroll: true });
      return;
    }
    state.pending = {
      requestID,
      sessionID: recipient.id,
      text: message,
      draftText: ui.input.value,
      recipientValue: state.recipientValue,
      status: "sending",
      definitelyRejected: false,
    };
    void sendPending();
  }

  async function resumeSession() {
    const id = state.viewID;
    if (state.relayBusy || !state.connected || !canRelay(state.sessionsById.get(id))) return;
    state.relayBusy = id;
    state.relayFeedback.set(id, { text: "Reprise demandée. En attente de la confirmation du service…", kind: "info" });
    renderRoom();
    try {
      const result = await requestAPI("/api/relay", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ sessionID: id }),
      });
      if (!record(result) || result.ok !== true || !string(result.sessionID) || !string(result.successorID)) {
        throw new ApiError("Le service n’a pas confirmé le relais de cette session. Actualisez son état avant de réessayer.");
      }
      state.relayFeedback.set(result.successorID, {
        text: "Relais confirmé par le service. L’historique de la session précédente reste consultable.",
        kind: "success",
      });
      if (state.viewID === id) selectView(result.successorID);
      await refreshState();
    } catch (error) {
      state.relayFeedback.set(id, { text: error.message, kind: "error" });
      if (state.viewID === id) {
        renderRoom();
        ui.relayFeedback.focus({ preventScroll: true });
      }
    } finally {
      state.relayBusy = "";
      renderRoom();
    }
  }

  ui.generalRoom.addEventListener("click", () => selectView(""));
  ui.roomSelect.addEventListener("change", () => selectView(ui.roomSelect.value));
  ui.recipient.addEventListener("change", () => {
    state.recipientValue = ui.recipient.value;
    saveDraft();
    renderComposer();
  });
  ui.input.addEventListener("input", () => {
    if (!state.pending && state.feedbackKind === "success") ui.feedback.hidden = true;
    saveDraft();
    renderComposer();
  });
  ui.input.addEventListener("keydown", (event) => {
    if (event.isComposing || event.keyCode === 229) return;
    if (event.key === "Enter" && (event.ctrlKey || event.metaKey)) {
      event.preventDefault();
      if (!ui.send.disabled) ui.form.requestSubmit();
    }
  });
  ui.form.addEventListener("submit", submitMessage);
  ui.retryMessage.addEventListener("click", () => { void sendPending(); });
  ui.editMessage.addEventListener("click", () => {
    if (!state.pending?.definitelyRejected || state.posting) return;
    state.pending = null;
    ui.feedback.hidden = true;
    saveDraft();
    renderComposer();
    ui.input.focus({ preventScroll: true });
  });
  ui.retryConnection.addEventListener("click", () => { void refreshState(); });
  ui.resume.addEventListener("click", () => { void resumeSession(); });
  ui.viewRelay.addEventListener("click", () => {
    if (state.latestRelay) selectView(state.latestRelay.to);
  });
  ui.search.addEventListener("input", () => {
    state.search = ui.search.value;
    ui.clearSearch.hidden = !state.search;
    window.clearTimeout(searchTimer);
    searchTimer = window.setTimeout(() => renderMessages("top"), 120);
  });
  ui.clearSearch.addEventListener("click", () => {
    window.clearTimeout(searchTimer);
    ui.search.value = "";
    state.search = "";
    ui.clearSearch.hidden = true;
    renderMessages("bottom");
    ui.search.focus({ preventScroll: true });
  });
  ui.viewport.addEventListener("scroll", () => {
    markVisibleRead();
    renderUnread();
  }, { passive: true });
  ui.newMessages.addEventListener("click", () => {
    ui.viewport.scrollTop = ui.viewport.scrollHeight;
    markVisibleRead();
    renderUnread();
    ui.viewport.focus({ preventScroll: true });
  });
  document.addEventListener("visibilitychange", () => {
    if (document.hidden) return;
    markVisibleRead();
    renderUnread();
    if (Date.now() - state.lastFetchAt >= POLL_INTERVAL) void refreshState();
  });
  window.addEventListener("online", () => { void refreshState(); });
  window.addEventListener("pagehide", saveDraft);

  if (window.matchMedia("(max-width: 800px)").matches) ui.teamDetails.open = false;
  loadDraft();
  renderSelectors();
  renderComposer();
  void refreshState();
})();
