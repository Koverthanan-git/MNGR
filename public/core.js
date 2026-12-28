const load = () => JSON.parse(localStorage.getItem('homebook') || '{"records":{},"dirty":{}}');
let state = load(), busy = false, listener = () => {};
const persist = () => localStorage.setItem('homebook', JSON.stringify(state));
addEventListener('storage', () => { state = load(); listener(); });
export const onChange = f => listener = f;

export function setup(force) {
  for (const [k, q] of [['name', 'Your name'], ['key', 'Family passcode']])
    if (force || !localStorage.getItem(k)) localStorage.setItem(k, prompt(q, localStorage.getItem(k) || '') || localStorage.getItem(k) || '');
}
// crypto.randomUUID is unavailable over plain http, so build ids this way.
const newId = () => [...crypto.getRandomValues(new Uint8Array(12))].map(b => b.toString(16).padStart(2, '0')).join('');

export const list = kind => Object.values(state.records).filter(r => r.kind === kind && !r.deleted);
export const get = id => state.records[id];
export function put(data) {
  const id = data.id || newId();
  state.records[id] = { by: localStorage.getItem('name'), ...data, id, updatedAt: Date.now() };
  state.dirty[id] = true;
  persist(); listener(); sync();
}
export const remove = id => confirm('Delete this entry?') && put({ ...get(id), deleted: true });

export async function sync() {
  if (busy) return;
  busy = true;
  const status = document.getElementById('status');
  const sent = Object.keys(state.dirty).map(id => state.records[id]);
  try {
    const res = await fetch('/api/sync', { method: 'POST',
      headers: { 'x-family-key': encodeURIComponent(localStorage.getItem('key')) },
      body: JSON.stringify({ changes: sent }) });
    if (!res.ok) throw new Error(res.status === 401 ? 'Wrong passcode' : 'Server error');
    const { records } = await res.json();
    for (const r of sent) if (state.records[r.id].updatedAt === r.updatedAt) delete state.dirty[r.id];
    for (const r of records) if (!state.dirty[r.id]) state.records[r.id] = r;
    persist(); listener();
    status.textContent = 'Synced';
  } catch (e) {
    status.textContent = `${e.message === 'Wrong passcode' ? e.message : 'Not connected'} · ${Object.keys(state.dirty).length} waiting to sync`;
  } finally { busy = false; }
}

// Money is stored as whole paise to avoid rounding errors.
export const paise = v => Math.round(Number(v) * 100);
export const rupees = p => '₹' + (p / 100).toLocaleString('en-IN');
export const today = () => new Date().toLocaleDateString('en-CA');
export const esc = s => String(s ?? '').replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
export function options(select, pairs) {
  const old = select.value;
  select.innerHTML = pairs.map(([v, t]) => `<option value="${esc(v)}">${esc(t)}</option>`).join('');
  if (pairs.some(p => p[0] === old)) select.value = old;
}
