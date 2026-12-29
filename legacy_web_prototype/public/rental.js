import { list, get, put, remove, paise, rupees, today, esc, options } from './core.js';
let el;
const $ = s => el.querySelector(s);

export default {
  mount(root) {
    el = root;
    el.innerHTML = `<h3>Tenants</h3><form id="ten"><input name="tenant" placeholder="Tenant name" required>
      <input name="unit" placeholder="House / shop"><input name="rent" type="number" min="1" placeholder="Monthly rent" required><button>Add tenant</button></form>
      <h3>Collection</h3><input id="month" type="month"><ul id="status-list"></ul>
      <form id="pay"><select name="tenantId" required></select><input name="amount" type="number" step="0.01" min="0.01" placeholder="Amount received" required>
      <label>Received into<select name="account"></select></label><input name="date" type="date" required><button>Record rent for month above</button></form>
      <ul id="pays"></ul>`;
    $('#month').value = today().slice(0, 7);
    $('#month').onchange = () => this.update();
    $('#pay').elements.date.value = today();
    $('#ten').onsubmit = e => {
      e.preventDefault();
      const f = e.target.elements;
      put({ kind: 'tenant', name: f.tenant.value, unit: f.unit.value, rent: paise(f.rent.value) });
      e.target.reset();
    };
    $('#pay').onsubmit = e => {
      e.preventDefault();
      const f = e.target.elements;
      if (!$('#month').value) return alert('Choose a month.');
      put({ kind: 'rent', tenantId: f.tenantId.value, amount: paise(f.amount.value), account: f.account.value, date: f.date.value, month: $('#month').value });
      f.amount.value = '';
    };
    el.addEventListener('click', e => e.target.dataset.del && remove(e.target.dataset.del));
  },
  update() {
    const tenants = list('tenant'), month = $('#month').value;
    const pays = list('rent').filter(p => p.month === month);
    options($('#pay').elements.tenantId, tenants.map(t => [t.id, t.name]));
    options($('#pay').elements.account, [['', 'Not linked'], ...list('account').map(a => [a.id, a.name])]);
    $('#status-list').innerHTML = tenants.map(t => {
      const paid = pays.filter(p => p.tenantId === t.id).reduce((s, p) => s + p.amount, 0);
      return `<li>${esc(t.name)} <small>${esc(t.unit)}</small>: paid ${rupees(paid)}, <b>pending ${rupees(Math.max(t.rent - paid, 0))}</b></li>`;
    }).join('');
    $('#pays').innerHTML = pays.map(p => `<li>${p.date} ${esc(get(p.tenantId)?.name)} ${rupees(p.amount)} <button data-del="${p.id}">✕</button></li>`).join('');
  }
};
