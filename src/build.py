#!/usr/bin/env python3
"""Build the Edge Editor.
   app.html + tones.txt -> index.html (desktop app, = "AX-Edge Editor.html")
                         -> phone.html  (= "Phone Preview.html": the app inside an iPhone frame, for checking the phone layout on a Mac)
                         -> EditorHTML.swift (iOS app), if a path is given with --swift
                         -> the public web version (GitHub Pages), if a path is given with --web
"""
import json, re, shutil, sys, datetime, os
here = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(here, 'app.html')).read()
tones = open(os.path.join(here, 'tones.txt')).read()
read = lambda name: open(os.path.join(here, name), encoding='utf-8').read()
# features.js: tone editor, user tones, arranging, set lists, ZENOLOGY import. tonedata.json: maps used by it (MIT, see the note inside).
# simple.js: simple mode.
feats = read('features.js').replace('/*TONEDATA*/', read('tonedata.json')) + read('simple.js')
plain = src.replace('/*FEATURES*/', feats).replace('/*FEATURECSS*/', read('features.css') + read('simple.css')).replace('/*TONES*/', tones)

# Languages: lang/keys.txt holds the English text, lang/<code>.txt the translations, one "number=text" per line.
def table(code):
    rows = {}
    for line in open(os.path.join(here, 'lang', code + '.txt'), encoding='utf-8'):
        if line.strip():
            n, text = line.rstrip('\n').split('=', 1); n = int(n)
            assert n not in rows, (code, 'number used twice', n)
            rows[n] = text.replace('\\n', '\n')
    return rows
def lang_block():
    keys = table('keys'); order = sorted(keys)
    codes = re.findall(r"'?([a-zA-Z-]+)'?:'", re.search(r'const LANGS = \{(.*?)\};', src).group(1))
    assert len(set(keys.values())) == len(keys), 'the same English text is listed twice'
    out = {'keys': [keys[n] for n in order]}
    for c in codes[1:]:
        t = table(c); missing = [n for n in order if n not in t]; extra = [n for n in t if n not in keys]
        assert not missing and not extra, (c, 'missing', missing, 'extra', extra)
        for n in order:
            marks = lambda x: sorted(re.findall(r'\{\d|</?[a-z]+', x))
            assert marks(keys[n]) == marks(t[n]), (c, n, 'placeholders or tags differ', keys[n], t[n])
        out[c] = [t[n] for n in order]
    esc = lambda v: json.dumps(v, ensure_ascii=False, separators=(',', ':')).replace('<', '\\u003c').replace('#', '\\u0023')
    return ''.join(f'<script type="application/json" id="lang-{k}">{esc(v)}</script>\n' for k, v in out.items())
LANG = lang_block()
app = plain.replace('/*LANGDATA*/', LANG)
open(os.path.join(here, 'index.html'), 'w').write(app)

from zoneinfo import ZoneInfo
stamp = datetime.datetime.now(ZoneInfo('America/New_York')).strftime('%b %-d, %-I:%M %p')
# Inside the frame: phone layout (same as the iOS app), but MIDI still goes through Chrome (USB).
inner = app.replace('<head>', '<head><script>document.documentElement.classList.add("ios");window.__edgePreview=true;</script>'
                    '<style>::-webkit-scrollbar{display:none}:root{--sab:26px}</style>', 1)
payload = json.dumps(inner).replace('</', '<\\/')

phone = r'''<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><title>Edge Editor · Phone preview</title>
<style>
html,body{margin:0;height:100%;background:#2b2f36;font:13px -apple-system,BlinkMacSystemFont,sans-serif;color:#cfd3da;overflow:hidden}
.bar{position:fixed;top:0;left:0;right:0;display:flex;gap:8px;align-items:center;justify-content:center;padding:10px;z-index:2}
.bar select,.bar button{background:#1b1e24;color:#e8eaf0;border:1px solid #3a3f4a;border-radius:8px;padding:6px 10px;font:inherit;cursor:pointer}
.bar .stamp{color:#8b93a3;margin-left:8px}
.stage{position:absolute;inset:52px 0 0 0;display:flex;align-items:center;justify-content:center}
.phone{position:relative;background:#000;border-radius:var(--r);padding:12px;box-shadow:0 0 0 2px #50555f,0 30px 80px #000a;transform-origin:center}
.screen{position:relative;width:var(--w);height:var(--h);border-radius:calc(var(--r) - 12px);overflow:hidden;background:#0f1115;display:flex;flex-direction:column}
.status{height:var(--top);flex:none;display:flex;align-items:center;justify-content:space-between;padding:0 34px;color:#fff;font-weight:600;font-size:15px;background:#171a21;position:relative}
.island{position:absolute;left:50%;top:11px;transform:translateX(-50%);width:124px;height:36px;border-radius:20px;background:#000}
.status .r{display:flex;gap:6px;align-items:center;font-size:12px}
.batt{width:24px;height:11px;border:1.5px solid #fff;border-radius:3px;position:relative}.batt::after{content:"";position:absolute;inset:1.5px 4px 1.5px 1.5px;background:#fff;border-radius:1px}
iframe{border:0;width:100%;flex:1;background:#0f1115}
.home{position:absolute;bottom:8px;left:50%;transform:translateX(-50%);width:134px;height:5px;border-radius:3px;background:#fff;opacity:.85;pointer-events:none}
.phone.se .island,.phone.se .home{display:none}
.land .status{display:none} .land .island{display:none}
</style></head><body>
<div class="bar">
  <select id="dev">
    <option value="402,874,47,55">iPhone 16 Pro</option>
    <option value="440,956,47,60">iPhone 16 Pro Max</option>
    <option value="393,852,47,55">iPhone 15 / 16</option>
    <option value="375,667,20,30,se">iPhone SE</option>
    <option value="834,1194,24,30,se">iPad Pro 11"</option>
  </select>
  <button id="rot">Rotate</button>
  <button id="reload">Reload</button>
  <span class="stamp">Built __STAMP__ · Demo works here; Connect uses the keytar over USB</span>
</div>
<div class="stage"><div class="phone" id="phone"><div class="screen" id="screen">
  <div class="status"><span id="clock">9:41</span><div class="island"></div><span class="r">5G <span class="batt"></span></span></div>
  <iframe id="app" allow="midi *; clipboard-write *; autoplay *"></iframe>
</div><div class="home"></div></div></div>
<script>
const APP = __PAYLOAD__;
const $=id=>document.getElementById(id);
let land=false;
function layout(){
  const [w,h,top,r,kind]=$('dev').value.split(',');
  const W=land?+h:+w, H=land?+w:+h, ph=$('phone');
  ph.style.setProperty('--w',W+'px'); ph.style.setProperty('--h',H+'px'); ph.style.setProperty('--top',(land?0:top)+'px'); ph.style.setProperty('--r',r+'px');
  ph.classList.toggle('se',kind==='se'); ph.classList.toggle('land',land);
  const sw=innerWidth-40, sh=innerHeight-52-30, s=Math.min(1, sw/(W+24), sh/(H+24));
  ph.style.transform=`scale(${s})`;
  localStorage.previewDev=$('dev').value; localStorage.previewLand=land?'1':'';
}
function load(){ $('app').srcdoc=APP; }
$('dev').value=localStorage.previewDev||$('dev').value; land=!!localStorage.previewLand;
$('dev').onchange=layout; $('rot').onclick=()=>{ land=!land; layout(); }; $('reload').onclick=load;
addEventListener('resize',layout);
const tick=()=>{ const d=new Date(); $('clock').textContent=(d.getHours()%12||12)+':'+String(d.getMinutes()).padStart(2,'0'); }; tick(); setInterval(tick,10000);
layout(); load();
</script></body></html>'''
phone = phone.replace('__STAMP__', stamp).replace('__PAYLOAD__', payload)
open(os.path.join(here, 'phone.html'), 'w').write(phone)

if '--swift' in sys.argv:
    p = sys.argv[sys.argv.index('--swift') + 1]
    assert '"#' not in app, 'app HTML contains "# which would end the Swift raw string'
    s = open(p).read(); a = 'let editorHTML = #"""\n'; i = s.index(a) + len(a); j = s.index('\n"""#', i)
    open(p, 'w').write(s[:i] + app + s[j:])
# The page at jetpackjuggler.github.io/ez-edge-editor/app/: same editor, wording for any computer, and a pointer to the app where Web MIDI is missing.
if '--web' in sys.argv:
    import base64
    out = sys.argv[sys.argv.index('--web') + 1]
    web = plain
    def swap(a, b):
        global web
        assert web.count(a) == 1, ('web build: expected once', web.count(a), a[:60])
        web = web.replace(a, b)
    icon = base64.b64encode(open(os.path.join(here, 'icon.svg'), 'rb').read()).decode()
    desc = 'Edit your AX-Edge keytar in the browser: pick tones, shape effects and EQ, and save programs over USB MIDI. Nothing to install.'
    store = 'https://apps.apple.com/app/id6850044964'
    swap('<title>Edge Editor</title>', f'<title>EZ Edge Editor for the web</title>\n<meta name="description" content="{desc}">\n'
         f'<link rel="canonical" href="https://jetpackjuggler.github.io/ez-edge-editor/app/">\n<link rel="icon" type="image/svg+xml" href="data:image/svg+xml;base64,{icon}">\n'
         '<link rel="manifest" href="manifest.webmanifest">\n<meta name="theme-color" content="#171a21">')
    swap('Connect it to this Mac with a USB cable, then press <b>Connect</b>.<br>Chrome will ask to allow MIDI access: say yes.',
         'Plug the keytar into this computer with a USB cable, turn it on, then press <b>Connect keytar</b>.<br>When the browser asks to allow MIDI devices, choose Allow.')
    swap("setH($('emptyHint'),'This browser has no Web MIDI. Open this file in <b>Google Chrome</b> or Edge.')", 'noMidiHint()')
    # Android: USB only, so the Mac steps are left out of the "no port" message.
    no_port = "setH($('emptyHint'),'No AX-Edge MIDI port found. Check the USB cable and that the keytar is on, or pick the ports in <b>Tools › Connection</b>."
    swap(no_port, "if(ANDROID){ " + no_port + "'); return; } " + no_port)
    swap("(Bluetooth: pair it in <i>Audio MIDI Setup → MIDI Studio → Bluetooth</i> first.)", '(Using Bluetooth? Follow the steps under <b>Connect over Bluetooth on a Mac</b> first.)')
    swap('.empty{display:flex;', '.bthelp{max-width:460px;text-align:left;border:1px solid var(--line);border-radius:12px;background:var(--panel);padding:10px 14px;font-size:14px;line-height:1.5} .bthelp summary{cursor:pointer;color:var(--soft);font-weight:600} .bthelp ol{margin:10px 0;padding-left:20px} .bthelp li{margin:5px 0} .bthelp p{margin:8px 0 2px} .installcard{display:flex;flex-direction:column;align-items:center;gap:6px;text-align:center} #optInstall .installcard{align-items:flex-start;text-align:left}\n.empty{box-sizing:border-box;padding:16px;display:flex;')
    swap('gap:10px;height:60vh;color:var(--dim)', 'gap:10px;min-height:60vh;color:var(--dim)')
    swap('For Bluetooth, pair it in Audio MIDI', 'For Bluetooth on a Mac, pair it in Audio MIDI')
    swap("Then pair from inside the app, not from your phone's Bluetooth settings.", 'On a Mac, pair it in Audio MIDI Setup › MIDI Studio › Bluetooth. On an iPhone or iPad, pair from inside the EZ Edge Editor app.')
    swap('<div class="hint" id="emptyHint"></div>', '<div class="hint" id="emptyHint" role="status"></div>\n'
         '      <details class="bthelp" id="btHelp"><summary>Connect over Bluetooth on a Mac</summary><ol>'
         '<li data-h>Close EZ Edge Editor on your iPhone or iPad, so it isn\'t using the keytar\'s Bluetooth.</li>'
         '<li data-h>On the keytar, press MENU/WRITE, choose SYSTEM, and set Bluetooth to ON.</li>'
         '<li data-h>On the Mac, open <b>Audio MIDI Setup</b> and choose <b>Window › Show MIDI Studio</b>.</li>'
         '<li data-h>Click <b>Configure Bluetooth</b> in the toolbar, then <b>Connect</b> next to the keytar.</li>'
         '<li data-h>Come back to this page in Chrome or Edge and press <b>Connect keytar</b>.</li></ol>'
         '<p>On Windows, use a USB cable.</p></details>\n      <div id="installBox"></div>\n'
         f'      <div class="hint"><span id="storeHint" data-h>On iPhone or iPad, use the <a href="{store}" style="color:var(--accent)">free app</a>. </span><a href="../" style="color:var(--accent)">Help and privacy</a><br>'
         '<span>An independent editor, not made or endorsed by Roland Corporation.</span></div>')
    swap('async function connect(){', f"""function noMidiHint(){{
  const ios=/iPhone|iPad|iPod/.test(navigator.userAgent) || (/Mac/.test(navigator.platform) && navigator.maxTouchPoints>1);
  if(ios){{ setH(document.querySelector('#empty .desktopOnly'),'Pick the simulated keytar to look around.'); $('btnConnect').style.display=$('btnConnect2').style.display='none'; $('storeHint').style.display=$('btHelp').style.display='none'; }}
  setH($('emptyHint'), ios? 'Browsers on iPhone and iPad can\\'t reach MIDI devices. To edit a real keytar here, get the <a href="{store}" style="color:var(--accent)">free app</a>. The simulated keytar works in this browser.'
    : 'This browser can\\'t reach MIDI devices. Open this page in <b>Google Chrome</b> or <b>Microsoft Edge</b> to connect your keytar. The simulated keytar works in any browser.');
}}
if(!navigator.requestMIDIAccess) setTimeout(noMidiHint,0);
async function connect(){{""")
    legal = "  box.append(el('p',{class:'hint legal'},'EZ Edge Editor is an independent app."
    swap(legal, "  if(canInstall()) box.append(el('div',{class:'scard',id:'optInstall'}, installCard()));\n" + legal)
    swap('async function connect(){', read('web/install.js') + 'async function connect(){')
    folder = os.path.dirname(os.path.abspath(out)); os.makedirs(folder, exist_ok=True)
    open(out, 'w').write(web.replace('/*LANGDATA*/', LANG))
    for name in ('manifest.webmanifest', 'sw.js', 'icon-192.png', 'icon-512.png'):  # what makes it installable; icons are drawn from icon.svg
        shutil.copyfile(os.path.join(here, 'web', name), os.path.join(folder, name))
print('built', len(app), 'bytes;', stamp)
