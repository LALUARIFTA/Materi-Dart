const $ = selector => document.querySelector(selector);
const {lessons, groups} = JSON.parse($('#lessons').textContent);
const icon = name => `<svg aria-hidden="true"><use href="#i-${name}"/></svg>`;
const pad = n => String(n).padStart(2, '0');
let lesson, number, code, runId = 0;
const done = new Set();
let dark = false;
try {
  dark = localStorage.getItem('dartlab-theme') === 'dark';
  for (let n = 1; n <= lessons.length; n++) {
    if (localStorage.getItem(`dartlab-quiz-${n}`)) done.add(n);
  }
} catch { /* Penyimpanan lokal tidak selalu diizinkan untuk file lokal. */ }
function save(key, value) {
  try { localStorage.setItem(`dartlab-${key}`, value); } catch { /* Tetap bisa belajar tanpa penyimpanan. */ }
}
function theme() {
  document.documentElement.classList.toggle('dark', dark);
  $('#theme').innerHTML = icon(dark ? 'sun' : 'moon');
}
theme();
$('#theme').onclick = () => {
  dark = !dark;
  theme();
  save('theme', dark ? 'dark' : 'light');
};

function navigation() {
  $('#count').textContent = `${done.size} / ${lessons.length}`;
  $('#progress').max = lessons.length;
  $('#progress').value = done.size;
  $('#progress').title = 'Jawab kuis dengan benar untuk menuntaskan materi';
  $('#topics').innerHTML = groups.map((group, i) => {
    const rows = lessons.map(({title, group}, index) => {
      if (group !== i) return '';
      const n = index + 1;
      return `<a href="#${n}" ${n === number ? 'aria-current="page"' : ''}>
        <span class="${done.has(n) ? 'done' : ''}">${done.has(n) ? icon('check') : pad(n)}</span>${title}</a>`;
    }).join('');
    return `<details open><summary>${group}${icon('chevron')}</summary>${rows}</details>`;
  }).join('');
  $('#topics [aria-current]').scrollIntoView({block: 'nearest'});
}
const compact = matchMedia('(max-width: 890px)');
function menu(open) {
  document.body.classList.toggle('open', open);
  $('#menu').setAttribute('aria-expanded', open);
  $('main').inert = open;
  $('header').inert = open;
  if (open) {
    $('#topics [aria-current]').closest('details').open = true;
    $('#topics [aria-current]').focus();
  } else if (compact.matches) $('#menu').focus();
}
$('#menu').onclick = () => menu(true);
$('#shade').onclick = $('#close').onclick = () => menu(false);
$('#topics').onclick = event => {
  if (event.target.closest('a') && compact.matches) menu(false);
};
compact.onchange = () => menu(false);
addEventListener('keydown', event => {
  if (event.key === 'Escape' && document.body.classList.contains('open')) menu(false);
});

// Teks kode berasal dari contoh dan masukan pelajar. Sisipkan sebagai teks, bukan HTML.
function highlight(target, source) {
  const tokens = /(?<str>'(?:\\.|[^'\\])*'|"(?:\\.|[^"\\])*")|(?<comment>\/\/.*)|(?<keyword>\b(?:void|final|const|var|late|if|else|for|while|return|in|switch|when|on|try|class|async|await|import|required|true|false|null)\b)|(?<type>\b(?:num|int|bool|String|double|Future|List|Object)\b)|(?<num>\b\d+(?:\.\d+)?\b)|(?<fn>\b\w+(?=\())/g;
  const fragment = document.createDocumentFragment();
  for (const line of source.split('\n')) {
    const row = document.createElement('span');
    row.className = 'line';
    let last = 0;
    for (const match of line.matchAll(tokens)) {
      const token = document.createElement('span');
      token.className = Object.keys(match.groups).find(name => match.groups[name]);
      token.textContent = match[0];
      row.append(line.slice(last, match.index), token);
      last = match.index + match[0].length;
    }
    row.append(line.slice(last));
    fragment.append(row);
  }
  target.replaceChildren(fragment);
}
function field([label, initial, min, max, step = 1], i) {
  const id = `value${i}`;
  let control;
  if (typeof initial === 'boolean') {
    control = `<select id="${id}"><option>${initial}</option><option>${!initial}</option></select>`;
  } else if (typeof initial === 'number') {
    control = `<input id="${id}" type="number" value="${initial}" min="${min}" max="${max}" step="${step}" required>`;
  } else {
    control = `<input id="${id}" type="text" maxlength="240" autocomplete="off">`;
  }
  return `<label>${label}${control}</label>`;
}
function values() {
  return lesson.fields.map(([,initial], i) => {
    const field = $(`#value${i}`);
    if (typeof initial === 'boolean') return field.value === 'true';
    if (typeof initial === 'number') return field.valueAsNumber;
    return field.value;
  });
}
function dartLiteral(value) {
  return typeof value === 'string' ? JSON.stringify(value).replaceAll('$', '\\$') : String(value);
}
function preview() {
  $('#copy').disabled = $('#edit').disabled = false;
  const args = values().map(dartLiteral).join(', ');
  const start = lesson.source.startsWith('Future') ? 'Future<void> main() async {\n  await ' : 'void main() {\n  ';
  const imports = lesson.entry === 'bacaProduk' ? "import 'dart:convert';\n\n" : '';
  code = `${imports}${start}${lesson.entry}(${args});\n}\n\n${lesson.source}`;
  highlight($('#code'), code);
}
function result(status, text) {
  $('#status').textContent = status;
  $('#output').textContent = text;
}
function edited() {
  runId++;
  $('#run').disabled = false;
  const invalid = $('#fields :invalid');
  if (invalid) {
    $('#copy').disabled = $('#edit').disabled = true;
    result('', `Masukkan ${invalid.step === 'any' ? 'angka' : 'bilangan bulat'} dari ${invalid.min} sampai ${invalid.max}.`);
    return;
  }
  preview();
  result('', 'Jalankan untuk melihat hasil baru.');
}
async function execute(showResult = false) {
  if (!$('#demo').reportValidity()) return;
  const id = ++runId;
  $('#run').disabled = true;
  result('Berjalan', 'Menunggu hasil…');
  try {
    const output = await window.runDemo(number, values());
    if (id === runId) result('Selesai', output);
  } catch (error) {
    if (id === runId) result('Gagal', `Demo tidak dapat dijalankan: ${error.message}`);
  } finally {
    if (id === runId) {
      $('#run').disabled = false;
      if (showResult) $('.result').scrollIntoView({block: 'nearest'});
    }
  }
}
$('#demo').onsubmit = event => { event.preventDefault(); execute(true); };
$('#demo').oninput = edited;
// Reset bawaan browser selesai setelah event reset, sebelum bingkai berikutnya.
$('#demo').onreset = () => requestAnimationFrame(() => { preview(); execute(); });
let copyTimer;
$('#copy').onclick = async () => {
  try {
    await navigator.clipboard.writeText(code);
    $('#copy span').textContent = 'Tersalin';
  } catch {
    const selection = getSelection();
    selection.selectAllChildren($('#code'));
    $('#copy span').textContent = 'Tekan Ctrl+C';
  }
  clearTimeout(copyTimer);
  copyTimer = setTimeout(() => $('#copy span').textContent = 'Salin', 2000);
};
// DartPad tidak menyediakan stdin. Pertahankan logika program dan ganti hanya I/O.
function terminalSource() {
  if (!lesson.terminal.includes("'dart:io'")) return lesson.terminal;
  const inputs = lesson.fields.map(([, initial], i) => {
    const field = $(`#value${i}`);
    return dartLiteral(field.validity.valid ? field.value : String(initial));
  });
  return lesson.terminal
    .replace("import 'dart:io';", `// Satu nilai untuk setiap baris input terminal.
final masukan = <String>[${inputs.join(', ')}].iterator;
String? bacaBaris() => masukan.moveNext() ? masukan.current : null;`)
    .replaceAll('stdin.readLineSync()', 'bacaBaris()')
    .replaceAll('stdout.write(', 'print(');
}

const padOrigin = 'https://dartpad.dev';
const playground = $('#playground');
let frame, initialCode, loadTimer;
function disposeEditor() {
  clearTimeout(loadTimer);
  frame?.remove();
  frame = null;
}
function sendSource() {
  frame.contentWindow.postMessage({type: 'sourceCode', sourceCode: initialCode}, padOrigin);
}
window.addEventListener('message', event => {
  if (!frame || event.source !== frame.contentWindow || event.origin !== padOrigin ||
      event.data?.type !== 'ready') return;
  clearTimeout(loadTimer);
  sendSource();
  $('#pad-loading').hidden = true;
  $('#restore').disabled = false;
  frame.inert = false;
});
function loadEditor() {
  disposeEditor();
  $('#pad-loading').hidden = false;
  $('#pad-status').textContent = 'Memuat DartPad… Editor membutuhkan koneksi internet.';
  $('#restore').disabled = true;
  $('#retry').hidden = true;
  frame = document.createElement('iframe');
  frame.title = 'Editor dan konsol DartPad';
  frame.inert = true;
  const url = new URL(padOrigin);
  url.search = new URLSearchParams({
    sample: 'dart', embed: 'true', sdk: 'dart', mode: 'console',
    panels: '+console,-preview', theme: dark ? 'dark' : 'light',
  });
  frame.src = url;
  $('#workspace').append(frame);
  loadTimer = setTimeout(() => {
    $('#pad-status').textContent = 'DartPad belum siap. Periksa koneksi internet atau kembali ke demo interaktif.';
    $('#retry').hidden = false;
  }, 30000);
}
function openEditor(source, file) {
  $('#editor-title').textContent = `Editor Dart · ${file}`;
  playground.showModal();
  if (frame && initialCode === source) return;
  initialCode = source;
  loadEditor();
}
$('#edit').onclick = () => openEditor(code, $('#filename').textContent);
$('#edit-terminal').onclick = () => openEditor(terminalSource(), lesson.file);
$('#retry').onclick = loadEditor;
$('#dismiss').onclick = () => playground.close();
$('#restore').onclick = () => {
  if (confirm('Ganti seluruh perubahan di editor dengan kode awal?')) sendSource();
};

function panel(name) {
  for (const button of document.querySelectorAll('[data-panel]')) {
    const active = button.dataset.panel === name;
    button.setAttribute('aria-pressed', active);
    $(`#${button.dataset.panel}`).hidden = !active;
  }
}
for (const button of document.querySelectorAll('[data-panel]')) {
  button.onclick = () => panel(button.dataset.panel);
}
function quiz() {
  $('#question').textContent = lesson.question;
  $('#feedback').textContent = done.has(number) ? 'Kuis sudah tuntas. Coba lagi untuk mengulang.' : 'Pilih satu jawaban untuk mengecek pemahamanmu.';
  $('#options').replaceChildren(...lesson.options.map((label, i) => {
    const button = document.createElement('button');
    button.textContent = `${'ABC'[i]}.  ${label}`;
    button.onclick = () => {
      const correct = lesson.answer === i;
      for (const item of $('#options').children) item.className = '';
      button.className = correct ? 'correct' : 'wrong';
      $('#feedback').textContent = (correct ? 'Benar! ' : 'Belum tepat. ') + lesson.explanation;
      if (correct && !done.has(number)) {
        done.add(number);
        save(`quiz-${number}`, '1');
        navigation();
        nextLabel();
      }
    };
    return button;
  }));
}
function nextLabel() {
  const label = number < lessons.length ? 'Materi berikutnya' : done.size === lessons.length ? 'Ulangi dari awal' : 'Ke kuis yang belum tuntas';
  $('#next').innerHTML = `${label}${icon('next')}`;
}
$('#prev').onclick = () => location.hash = number - 1;
$('#next').onclick = () => {
  if (number < lessons.length) location.hash = number + 1;
  else if (done.size === lessons.length) location.hash = 1;
  else {
    const next = lessons.findIndex((_, i) => !done.has(i + 1)) + 1;
    if (next !== number) location.hash = `kuis-${next}`;
    else { panel('quiz'); $('.tabs').scrollIntoView(); }
  }
};
function render() {
  const [, section, n] = location.hash.match(/^#(?:(contoh|kuis)-)?(\d+)$/) || [];
  const nextNumber = lessons[Number(n) - 1] ? Number(n) : 1;
  if (nextNumber !== number) {
    if (playground.open) playground.close();
    disposeEditor();
  }
  number = nextNumber;
  lesson = lessons[number - 1];
  document.title = `${lesson.title} · DartLab`;
  $('#number').textContent = `Materi ${pad(number)}`;
  $('#group').textContent = groups[lesson.group];
  $('h1').textContent = lesson.title;
  $('#intro').textContent = lesson.intro;
  $('#filename').textContent = `${lesson.entry}.dart`;
  $('#fields').innerHTML = lesson.fields.map(field).join('');
  lesson.fields.forEach(([, initial], i) => {
    if (typeof initial === 'string') $(`#value${i}`).defaultValue = initial;
  });
  $('#reading').innerHTML = lesson.reading;
  $('#localfile').textContent = lesson.file;
  $('#input-note').hidden = !lesson.terminal.includes("'dart:io'");
  $('#command').textContent = `dart run ${lesson.file}`;
  highlight($('#fullcode'), lesson.terminal);
  $('#prev').disabled = number === 1;
  navigation();
  preview();
  $('#code').scrollTo(0, 0);
  execute();
  quiz();
  nextLabel();
  panel(section === 'contoh' ? 'terminal' : section === 'kuis' ? 'quiz' : 'reading');
  if (section) $('.tabs').scrollIntoView();
  else window.scrollTo(0, 0);
}
addEventListener('hashchange', render);
render();
