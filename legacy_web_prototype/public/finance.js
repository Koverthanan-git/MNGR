import { list, get, put, remove, paise, rupees, today, esc, options } from './core.js';
const CATS = ['Grocery', 'Food', 'Tea/Coffee', 'Snacks', 'Travel', 'Fuel', 'Bills', 'Medical', 'School', 'Shopping', 'Salary', 'Other'];
const QUICK = [['Tea', 15], ['Coffee', 20], ['Snack', 20], ['Tea + Snack', 35]];   // edit your prices
let el;
const $ = s => el.querySelector(s);

export default {
  mount(root) {
    el = root;
    el.innerHTML = `<h3>Accounts</h3><ul id="accounts"></ul>
      <form id="acc"><input name="name" placeholder="Bank / Cash / UPI name" required>
      <input name="opening" type="number" step="0.01" placeholder="Opening balance" required><button>Add account</button></form>
      <h3>Entry</h3><select id="from"></select><div id="quick"></div>
      <form id="txn"><select name="type"><option value="debit">Debit (spent)</option><option value="credit">Credit (received)</option><option value="transfer">Transfer to own account</option></select>
      <input name="amount" type="number" step="0.01" min="0.01" placeholder="Amount" required>
      <select name="category">${CATS.map(c => `<option>${c}</option>`).join('')}</select>
      <label>To account (transfer only)<select name="to"></select></label>
      <input name="date" type="date" required><input name="note" placeholder="Note"><button>Save</button></form>
      <h3>This month</h3><div id="month"></div><ul id="txns"></ul>`;
    $('#txn').date.value = today();
    const add = data => {
      if (!$('#from').value) return alert('Add an account first.'), false;
      put({ kind: 'txn', account: $('#from').value, ...data });
      return true;
    };
    for (const [name, price] of QUICK) {
      const b = document.createElement('button');
      b.textContent = `${name} ₹${price}`;
      b.onclick = () => add({ type: 'debit', amount: paise(price), category: name === 'Snack' ? 'Snacks' : 'Tea/Coffee', note: name, date: today() });
      $('#quick').append(b, ' ');
    }
    $('#acc').onsubmit = e => {
      e.preventDefault();
      const f = e.target;
      put({ kind: 'account', name: f.elements.name.value, opening: paise(f.opening.value) });
      f.reset();
    };
    $('#txn').onsubmit = e => {
      e.preventDefault();
      const f = e.target.elements, type = f.type.value;
      if (type === 'transfer' && (!f.to.value || f.to.value === $('#from').value)) return alert('Choose a different destination account.');
      if (add({ type, amount: paise(f.amount.value), category: type === 'transfer' ? 'Transfer' : f.category.value,
        to: type === 'transfer' ? f.to.value : '', date: f.date.value, note: f.note.value })) { f.amount.value = ''; f.note.value = ''; }
    };
    el.addEventListener('click', e => e.target.dataset.del && remove(e.target.dataset.del));
  },
  update() {
    const accounts = list('account'), txns = list('txn'), rents = list('rent');
    const pairs = accounts.map(a => [a.id, a.name]);
    options($('#from'), pairs); options($('#txn').elements.to, pairs);
    $('#accounts').innerHTML = accounts.map(a => {
      let bal = a.opening;
      for (const t of txns) {
        if (t.account === a.id) bal += t.type === 'credit' ? t.amount : -t.amount;
        if (t.type === 'transfer' && t.to === a.id) bal += t.amount;
      }
      for (const r of rents) if (r.account === a.id) bal += r.amount;
      return `<li>${esc(a.name)}: <b>${rupees(bal)}</b></li>`;
    }).join('');
    const month = txns.filter(t => t.date.startsWith(today().slice(0, 7)));
    const totals = {};
    for (const t of month) if (t.type === 'debit') totals[t.category] = (totals[t.category] || 0) + t.amount;
    $('#month').textContent = Object.entries(totals).map(([c, v]) => `${c} ${rupees(v)}`).join(' · ') || 'No spending yet';
    $('#txns').innerHTML = month.sort((a, b) => b.date.localeCompare(a.date) || b.updatedAt - a.updatedAt).map(t =>
      `<li>${t.date} ${esc(t.category)} <b>${t.type === 'credit' ? '+' : t.type === 'debit' ? '−' : '⇄'}${rupees(t.amount)}</b>
      <small>${esc(get(t.account)?.name)} ${esc(t.note)} (${esc(t.by)})</small> <button data-del="${t.id}">✕</button></li>`).join('');
  }
};
