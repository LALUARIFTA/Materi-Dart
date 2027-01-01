const $ = selector => document.querySelector(selector);
const {lessons, groups} = JSON.parse($('#lessons').textContent);
const icon = name => `<svg aria-hidden="true"><use href="#i-${name}"/></svg>`;
const pad = n => String(n).padStart(2, '0');
let lesson, number;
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
  const expanded = [...$('#topics').querySelectorAll('details')].map(item => item.open);
  $('#topics').innerHTML = groups.map(([level, name], i) => {
    const rows = lessons.map(({title, group}, index) => {
      if (group !== i) return '';
      const n = index + 1;
      return `<a href="#${n}" ${n === number ? 'aria-current="page"' : ''}>
        <span class="${done.has(n) ? 'done' : ''}">${done.has(n) ? icon('check') : pad(n)}</span>${title}</a>`;
    }).join('');
    const heading = groups[i - 1]?.[0] !== level ? `<h3>${level}</h3>` : '';
    const open = i === lesson.group || expanded[i];
    return `${heading}<details ${open ? 'open' : ''}><summary>${name}${icon('chevron')}</summary>${rows}</details>`;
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
function dartLiteral(value) {
  return typeof value === 'string' ? JSON.stringify(value).replaceAll('$', '\\$') : String(value);
}
function exampleCode() {
  if (!lesson.source) return lesson.terminal;
  const args = lesson.args.map(dartLiteral).join(', ');
  const start = lesson.source.startsWith('Future') ? 'Future<void> main() async {\n  await ' : 'void main() {\n  ';
  const imports = lesson.entry === 'bacaProduk' ? "import 'dart:convert';\n\n" : '';
  return `${imports}${start}${lesson.entry}(${args});\n}\n\n${lesson.source}`;
}

// DartPad tidak menyediakan stdin. Pertahankan logika program dan ganti hanya I/O.
function terminalSource() {
  if (!lesson.terminal.includes("'dart:io'")) return lesson.terminal;
  const inputs = lesson.args.map(value => dartLiteral(String(value)));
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
  $('#pad-status').textContent = 'Memuat editor DartPad…';
  $('#restore').disabled = true;
  $('#retry').hidden = true;
  frame = document.createElement('iframe');
  frame.title = 'Editor dan konsol DartPad';
  frame.inert = true;
  const url = new URL(padOrigin);
  url.search = new URLSearchParams({
    sample: 'dart', embed: 'true', sdk: 'dart', mode: 'console',
    panels: '+console,-preview', theme: 'dark',
  });
  frame.src = url;
  $('#workspace').append(frame);
  loadTimer = setTimeout(() => {
    $('#pad-status').textContent = 'DartPad belum siap. Periksa koneksi internet lalu coba lagi.';
    $('#retry').hidden = false;
  }, 30000);
}
function openEditor(source, file, replace = false) {
  if (replace && !$('#restore').disabled && !confirm('Ganti isi editor dengan contoh ini?')) return;
  $('#editor-title').textContent = file;
  initialCode = source;
  highlight($('#code'), source);
  // A new frame starts on Code instead of showing the previous lesson's output.
  loadEditor();
  if (replace) playground.scrollIntoView({block: 'start'});
}
$('#edit-terminal').onclick = () => openEditor(terminalSource(), lesson.file, true);
$('#retry').onclick = loadEditor;
$('#restore').onclick = () => {
  if (confirm('Ganti seluruh perubahan di editor dengan kode awal?')) loadEditor();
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
  const changed = nextNumber !== number;
  number = nextNumber;
  lesson = lessons[number - 1];
  document.title = `${lesson.title} · DartLab`;
  $('#number').textContent = `Materi ${pad(number)}`;
  $('#group').textContent = groups[lesson.group].join(' / ');
  $('h1').textContent = lesson.title;
  $('#intro').textContent = lesson.intro;
  $('#reading').innerHTML = lesson.reading;
  $('#localfile').textContent = lesson.file;
  $('#input-note').hidden = !lesson.terminal.includes("'dart:io'");
  $('#command').textContent = `dart run ${lesson.file}`;
  highlight($('#fullcode'), lesson.terminal);
  $('#prev').disabled = number === 1;
  navigation();
  $('#edit-terminal').hidden = !lesson.source;
  if (changed) openEditor(exampleCode(), lesson.entry ? lesson.entry + '.dart' : lesson.file);
  quiz();
  nextLabel();
  panel(section === 'contoh' ? 'terminal' : section === 'kuis' ? 'quiz' : 'reading');
  if (section) $('.tabs').scrollIntoView();
  else window.scrollTo(0, 0);
}
addEventListener('hashchange', render);
render();
