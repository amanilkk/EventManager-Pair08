async function api(path, options = {}) {
    const r = await fetch(path, options);
    if (!r.ok) throw new Error(`HTTP ${r.status}: ${await r.text()}`);
    return r.status === 204 ? null : r.json();
}
const post = (path, body) => api(path, {
    method: 'POST', headers: {'Content-Type': 'application/json'},
    body: JSON.stringify(body)
});
const $ = id => document.getElementById(id);
function message(e) { $('error').textContent = e.message || String(e); }
function add(parent, tag, value) {
    const el = document.createElement(tag);
    el.textContent = value;
    parent.appendChild(el);
    return el;
}
function localDate(d = new Date()) {
    return `${d.getFullYear()}-${String(d.getMonth()+1).padStart(2,'0')}-${String(d.getDate()).padStart(2,'0')}`;
}