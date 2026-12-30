// Generated from the desktop editor (AX-Edge Editor.html). Do not edit by hand.

let editorHTML = #"""
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Edge Editor</title>
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover, user-scalable=no">
<script>
const themeOf = t => t==='auto'? (matchMedia('(prefers-color-scheme: light)').matches?'light':'dark') : t||'dark';
try{ document.documentElement.dataset.theme=themeOf(JSON.parse(localStorage.opts||'{}').theme); }catch(e){}
</script>
<style>
:root{
  color-scheme:dark;
  --bg:#0f1115; --panel:#171a21; --panel2:#1e222b; --line:#2f3541; --edge:#566074; --track:#434b5a; --pad:#12151b; --nav:#14171df2; --tint:#ffffff10;
  --text:#f1f3f7; --soft:#d5dae3; --dim:#b6bdca; --dim2:#98a1b2;
  --accent:#ff5a36; --accent2:#ffb02e; --ok:#38d39f; --warn:#ffcc4d; --bad:#ff5d6c; --pink:#ff4fa3;
  --l1:#ff5a36; --l2:#ffb02e; --l3:#38d39f; --l4:#4ea8ff; --l5:#b07cff;
  --on:#fff; --onl:#111; --knob:#fff; --pop:#f2f4f8; --popt:#14171d;  /* on: text on the accent color. onl: text on a layer or band color */
}
:root[data-theme=light]{
  color-scheme:light;
  --bg:#eef0f4; --panel:#fff; --panel2:#f3f5f8; --line:#d3d8e0; --edge:#8d97a8; --track:#b9c1cd; --pad:#f7f8fa; --nav:#fffffff2; --tint:#0000000d;
  --text:#14171d; --soft:#333a46; --dim:#4d5665; --dim2:#5c6675;
  --accent:#c93812; --accent2:#965300; --ok:#0a7d53; --warn:#8f5a00; --bad:#c4243a; --pink:#c0246f;
  --l1:#c93812; --l2:#965300; --l3:#0a7d53; --l4:#1766c2; --l5:#7440cf;
  --onl:#fff; --pop:#1d222b; --popt:#fff;
}
:root[data-theme=contrast]{
  color-scheme:dark;
  --bg:#000; --panel:#000; --panel2:#141414; --line:#8c8c8c; --edge:#c4c4c4; --track:#6e6e6e; --pad:#000; --nav:#000; --tint:#ffffff26;
  --text:#fff; --soft:#fff; --dim:#ececec; --dim2:#d6d6d6;
  --accent:#ffd60a; --accent2:#6fdcff; --ok:#4dffb0; --warn:#ffd60a; --bad:#ff8a94; --pink:#ff9ccb;
  --l1:#ff9a70; --l2:#ffd60a; --l3:#4dffb0; --l4:#7cc8ff; --l5:#d6b0ff;
  --on:#000; --onl:#000; --pop:#fff; --popt:#000;
}
[data-theme=contrast] :is(button,select,input,summary,.hp):focus-visible{outline:3px solid #fff;outline-offset:2px}
[data-theme=contrast] :is(.layer.off,.fxrowall.idle,.voc.off .vgrid,.fxblock.off .fxparams,.fxblock.off .sec,.lpick button.off){opacity:.85}
[data-theme=contrast] :is(button:disabled,.grpbody.dimmed){opacity:.6}
[data-theme=light] aside{box-shadow:none} [data-theme=light] body.drawer aside{box-shadow:0 0 40px #0005}
.calm *,.calm *::before,.calm *::after{transition-duration:0s!important} .calm .wiggle{animation:none!important}
.optrow{display:flex;align-items:center;justify-content:space-between;gap:14px;padding:11px 0;border-top:1px solid var(--line)} .sh + .optrow{border-top:none;padding-top:4px} .optrow > div:first-child{min-width:0} .optrow b{display:block;font-size:14.5px;font-weight:600} .optrow .hint{margin-top:2px} .scard .optrow select{width:auto;flex:none;max-width:48%;padding:8px 10px;font-size:14px}
.themes{display:grid;grid-template-columns:repeat(4,1fr);gap:8px} @media (max-width:820px){ .themes{grid-template-columns:repeat(2,1fr)} }
.themes button{display:flex;flex-direction:column;gap:7px;padding:8px;text-align:left;font-size:13.5px;font-weight:600} .themes button.on{border-color:var(--accent);box-shadow:0 0 0 1px var(--accent)}
.themes i{display:flex;align-items:center;gap:6px;height:44px;border-radius:6px;padding:0 9px;font-style:normal;font-size:15px;font-weight:700;border:1px solid var(--line)} .themes i::after{content:"";width:26px;height:8px;border-radius:4px;margin-left:auto;background:var(--sw)}
*{box-sizing:border-box}
html,body{margin:0;height:100%;background:var(--bg);color:var(--text);font:14px/1.35 -apple-system,BlinkMacSystemFont,"Segoe UI",Inter,sans-serif}
button,input,select{font:inherit;color:inherit} select,input{color:var(--text)}
button{background:var(--panel2);border:1px solid var(--line);border-radius:8px;padding:7px 12px;cursor:pointer}
button:hover{border-color:var(--edge)}
button.primary{background:var(--accent);border-color:var(--accent);color:var(--on);font-weight:600}
button.primary:disabled{opacity:.35;cursor:default}
button.ghost{background:none;border-color:transparent;color:var(--dim)}
button.ghost:hover{color:var(--text)}
input[type=text],input[type=number],select{background:var(--panel2);border:1px solid var(--line);border-radius:8px;padding:7px 10px;outline:none}
input[type=text]:focus,select:focus{border-color:var(--accent)}
.app{display:grid;grid-template-columns:260px 1fr;grid-template-rows:auto 1fr;height:100vh}
header{grid-column:1/3;display:flex;align-items:center;gap:14px;padding:10px 16px;border-bottom:1px solid var(--line);background:var(--panel)}
.logo{font-weight:800;letter-spacing:.5px}
.logo span{color:var(--accent)}
.status{display:flex;align-items:center;gap:8px;color:var(--dim);font-size:13px}
.hkey{width:92px;height:30px;overflow:visible;flex:0 1 auto;min-width:0} @media (max-width:409px){ header button.ghost.ib{padding:6px 4px!important} } @media (max-width:374px){ .hkey{display:none} }
.dot{width:9px;height:9px;border-radius:50%;background:var(--bad)}
.dot.on{background:var(--ok)} .dot.wait{background:var(--warn)}
.spacer{flex:1}
aside{border-right:1px solid var(--line);background:var(--panel);display:flex;flex-direction:column;min-height:0}
aside .search{padding:10px}
aside .search input{width:100%}
.plist{overflow:auto;flex:1;padding:0 6px 10px}
.pitem{display:flex;gap:8px;padding:6px 8px;border-radius:7px;cursor:pointer;color:var(--dim);white-space:nowrap;overflow:hidden}
.pitem b{width:32px;text-align:right;font-weight:500;color:var(--dim2);font-variant-numeric:tabular-nums}
.pitem:hover{background:var(--panel2);color:var(--text)}
.pitem.cur{background:var(--accent);color:var(--on)}.pitem.cur b{color:inherit}
.pitem .star{margin-left:auto;opacity:.0}
.pitem:hover .star,.pitem .star.on{opacity:1}
.pitem .star.on{color:var(--accent2)}
.ptabs{display:flex;gap:4px;padding:0 10px 8px}
.ptabs button{flex:1;padding:5px;font-size:12px}
.ptabs button.on{border-color:var(--accent);color:var(--accent)}
main{overflow:auto;padding:18px 20px 40px;min-height:0}
.phead{display:flex;align-items:center;gap:12px;margin-bottom:14px;flex-wrap:wrap}
.pnum{font-size:13px;color:var(--dim);font-variant-numeric:tabular-nums}
.pname{font-size:26px;font-weight:800;background:none;border:1px solid transparent;border-radius:8px;padding:2px 8px;width:340px;letter-spacing:.3px}
.pname:hover{border-color:var(--line)} .pname:focus{border-color:var(--accent);outline:none}
.nav button{font-size:18px;padding:4px 12px}
.pglobal{display:flex;gap:18px;align-items:center;margin-bottom:16px;color:var(--dim);flex-wrap:wrap}
.pglobal label{display:flex;gap:8px;align-items:center}
.dirty{color:var(--warn);font-size:13px}
.layers{display:grid;grid-template-columns:repeat(5,minmax(200px,1fr));gap:12px}
.layer{min-width:0;background:var(--panel);border:1px solid var(--line);border-radius:14px;padding:12px;display:flex;flex-direction:column;gap:10px;position:relative;transition:opacity .15s}
.layer.off{opacity:.65}
.layer .top{display:flex;align-items:center;gap:8px}
.layer .tag{font-weight:800;font-size:12px;letter-spacing:1px;color:var(--lc)}
.layer::before{content:"";position:absolute;left:12px;right:12px;top:0;height:3px;border-radius:0 0 3px 3px;background:var(--lc)}
.toggle{width:38px;height:22px;border-radius:11px;background:var(--track);position:relative;cursor:pointer;border:none;padding:0;flex:none}
.toggle::after{content:"";position:absolute;top:3px;left:3px;width:16px;height:16px;border-radius:50%;background:var(--knob);transition:left .15s}
.toggle.on{background:var(--lc,var(--accent))}
.toggle.on::after{left:19px;background:var(--on)}
.tone{background:var(--panel2);border:1px solid var(--line);border-radius:10px;padding:8px 10px;cursor:pointer;text-align:left;width:100%}
.tone:hover{border-color:var(--lc)}
.tone .tn{font-weight:700;font-size:15px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.tone .tc{font-size:11px;color:var(--dim)}
.tonenav{display:flex;gap:6px}
.tonenav button{flex:1;padding:3px;font-size:12px}
.sec{font-size:10.5px;letter-spacing:1.2px;color:var(--dim2);font-weight:700;margin-top:2px}
.ctl{display:grid;grid-template-columns:70px 1fr 38px;align-items:center;gap:6px;font-size:12.5px;color:var(--dim)}
/* longer words in other languages: labels hyphenate, and options in a row take the width their word needs */
html:not([lang=en]) .ctl > :not(button){min-width:0} html:not([lang=en]) .ctl > span:first-child{overflow-wrap:break-word;-webkit-hyphens:auto;hyphens:auto}
html:not([lang=en]) .ctl .seg{flex-wrap:wrap} html:not([lang=en]) .ctl.copyrow{grid-template-columns:minmax(0,110px) minmax(0,1fr) auto} html:not([lang=en]) .ctl .seg button{flex:1 1 auto;white-space:nowrap}
.ctl .v{text-align:right;color:var(--text);font-variant-numeric:tabular-nums;font-size:12px}
input[type=range]{-webkit-appearance:none;appearance:none;width:100%;height:4px;background:var(--track);border-radius:2px;outline:none;margin:0}
input[type=range]::-webkit-slider-thumb{-webkit-appearance:none;width:14px;height:14px;border-radius:50%;background:var(--lc,var(--accent));cursor:pointer;border:2px solid var(--panel)}
.seg{display:flex;border:1px solid var(--line);border-radius:8px;overflow:hidden}
.seg button{flex:1;border:none;border-radius:0;padding:4px 2px;font-size:11.5px;background:none;color:var(--dim)}
.seg button.on{background:var(--lc,var(--accent));color:var(--onl);font-weight:700}
.chips{display:flex;flex-wrap:wrap;gap:4px}
.chip{font-size:11px;padding:3px 7px;border-radius:12px;border:1px solid var(--line);background:none;color:var(--dim)}
.chip.on{border-color:var(--lc,var(--accent));color:var(--text);background:var(--tint)}
details summary{cursor:pointer;color:var(--dim);font-size:12px;list-style:none}
details summary::before{content:"▸ "} details[open] summary::before{content:"▾ "}
details > div{display:flex;flex-direction:column;gap:8px;margin-top:8px}
.range2{display:flex;gap:6px;align-items:center;font-size:12px;color:var(--dim)}
.range2 select{padding:3px 4px;font-size:12px;flex:1}
/* modal */
.modal{position:fixed;inset:0;background:#000a;display:none;align-items:center;justify-content:center;z-index:10}
.modal.show{display:flex} #linkModal{z-index:11}
.box{background:var(--panel);border:1px solid var(--line);border-radius:16px;width:min(860px,94vw);max-height:88vh;display:flex;flex-direction:column;overflow:hidden}
.box .bh{display:flex;align-items:center;gap:10px;padding:14px 16px;border-bottom:1px solid var(--line)}
.box .bh h3{margin:0;font-size:16px}
.box .bb{padding:14px 16px;overflow:auto}
.tp{display:grid;grid-template-columns:190px 1fr;gap:12px;min-height:0;flex:1;overflow:hidden;padding:12px 16px}
.cats{overflow:auto;display:flex;flex-direction:column;gap:2px}
.cats button{text-align:left;border:none;background:none;color:var(--dim);padding:5px 8px;font-size:13px}
.cats button.on{background:var(--panel2);color:var(--text)}
.tlist{overflow:auto;display:grid;grid-template-columns:repeat(auto-fill,minmax(180px,1fr));gap:4px;align-content:start}
.titem{padding:7px 9px;border-radius:8px;cursor:pointer;border:1px solid transparent;font-size:13px}
.titem small{display:block;color:var(--dim);font-size:10.5px}
.titem:hover{background:var(--panel2)}
.titem.cur{border-color:var(--lc,var(--accent));background:var(--panel2)}
.row{display:flex;gap:10px;align-items:center;margin:8px 0;flex-wrap:wrap}
.row label{color:var(--dim);min-width:120px}
table.map{border-collapse:collapse;width:100%;margin-top:8px}
table.map td,table.map th{border-bottom:1px solid var(--line);padding:6px;text-align:left;font-size:13px}
table.map th{color:var(--dim);font-weight:500}
.log{font:11px/1.4 ui-monospace,Menlo,monospace;color:var(--dim);background:var(--pad);border-radius:8px;padding:8px;height:220px;overflow:auto;white-space:pre}
.hint{color:var(--dim);font-size:12.5px}
.ib{display:inline-flex;align-items:center;gap:6px} .ib svg{width:21px;height:21px;flex:none;fill:none;stroke:currentColor;stroke-width:1.9;stroke-linecap:round;stroke-linejoin:round} .ib.lit{color:var(--accent2)}
.undo{display:flex} .undo button:not(:disabled){color:var(--text)} .undo button:disabled{opacity:.3;cursor:default} body:not(.live) .undo{display:none}
#undoBubble{position:fixed;z-index:21;max-width:min(280px,calc(100vw - 24px));background:var(--pop);color:var(--popt);border-radius:12px;padding:8px 12px;font-size:13px;line-height:1.35;box-shadow:0 8px 30px #000a;opacity:0;transform:translateY(-6px);transition:opacity .15s,transform .15s;pointer-events:none}
#undoBubble.show{opacity:1;transform:none} #undoBubble::before{content:"";position:absolute;top:-6px;left:var(--tip,20px);width:12px;height:12px;margin-left:-6px;background:inherit;transform:rotate(45deg);border-radius:2px}
#undoBubble b{display:block} #undoBubble .ub{color:inherit;opacity:.8;font-variant-numeric:tabular-nums}
.phdr{position:sticky;top:0;z-index:1;display:flex;align-items:center;gap:8px;width:100%;margin:0 0 2px;padding:9px 8px 7px;background:var(--panel);border:none;border-bottom:1px solid var(--line);border-radius:0;text-align:left;font-weight:800;font-size:12px;letter-spacing:.8px;text-transform:uppercase;color:var(--accent2)}
.phdr span{margin-left:auto;font-weight:500;letter-spacing:0;color:var(--dim);font-variant-numeric:tabular-nums} .phdr svg{width:12px;height:12px;flex:none;fill:none;stroke:var(--dim);stroke-width:2.5;stroke-linecap:round;stroke-linejoin:round;transition:transform .15s} .phdr.shut svg{transform:rotate(-90deg)}
.pitem{scroll-margin:40px 0 8px}
.legal{margin:18px 0 4px;padding-top:12px;border-top:1px solid var(--edge);line-height:1.5}
.axval{display:flex;align-items:center;justify-content:space-between;gap:8px;min-height:44px;padding:0 4px;cursor:pointer;-webkit-tap-highlight-color:transparent} .axval .v{font-size:18px;font-weight:700;color:var(--text);padding:2px 1px;font-variant-numeric:tabular-nums;border-bottom:1px dotted var(--edge)} .axval input{display:none}
.axcol{display:flex;flex-direction:column;gap:5px;font-size:12px;color:var(--dim);min-width:0} .axcol select{width:100%} .axcol small{font-size:11.5px}
#tour{position:fixed;inset:0;z-index:40;display:none} #tour.show{display:block}
#tourHole{position:absolute;border-radius:12px;box-shadow:0 0 0 9999px #05070bcc,0 0 0 2px var(--accent),0 0 24px #ff5a3680;transition:all .28s ease}
#tourArrow{position:absolute;inset:0;width:100%;height:100%;pointer-events:none} #tourArrow path{fill:none;stroke:#fff;stroke-width:3;stroke-linecap:round;stroke-linejoin:round}
#tourBox{position:absolute;width:min(320px,calc(100vw - 32px));background:var(--panel2);border:1px solid var(--edge);border-radius:16px;padding:16px;box-shadow:0 20px 60px #000c} #tourBox h3{margin:0 0 6px;font-size:18px} #tourBox p{margin:0;font-size:14.5px;line-height:1.45;color:var(--soft)}
.tfoot{display:flex;align-items:center;gap:8px;margin-top:14px} .tfoot .dots{display:flex;gap:5px;flex:1} .tfoot .dots i{width:7px;height:7px;border-radius:50%;background:var(--track)} .tfoot .dots i.on{background:var(--accent)}
#btnAB:disabled{opacity:.35;cursor:default} #btnAB.on{border-color:var(--accent2);color:var(--accent2)}
#toolsModal .bh .subtabs{margin:0;padding:0;border:none} #toolsModal details summary{cursor:pointer;color:var(--dim);margin:6px 0}
body.demo .notDemo{display:none}
.tstack{display:flex;flex-direction:column;gap:12px}
.checks{display:flex;flex-direction:column;gap:6px;margin-top:6px}
.chk{display:flex;gap:10px;align-items:flex-start;background:var(--panel2);border-radius:8px;padding:8px 10px}
.chk .ci{width:20px;height:20px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-weight:800;font-size:12px;flex:none;color:var(--onl)}
.chk.ok .ci{background:var(--ok)} .chk.warn .ci{background:var(--warn)} .chk.bad .ci{background:var(--bad)}
.pbar{height:6px;background:var(--panel2);border-radius:3px;overflow:hidden;margin:6px 0} .pbar div{height:100%;background:var(--accent);transition:width .2s}
.copyrow{display:grid;grid-template-columns:110px minmax(0,1fr) auto;gap:6px;align-items:center}
.banner{background:color-mix(in srgb,var(--accent2) 14%,var(--bg));border:1px solid color-mix(in srgb,var(--accent2) 45%,var(--bg));color:var(--text);border-radius:10px;padding:10px 14px;margin-bottom:14px;font-size:13px}
.toast{position:fixed;bottom:18px;left:50%;transform:translateX(-50%);background:#000d;color:#fff;border:1px solid var(--line);padding:9px 16px;border-radius:10px;opacity:0;transition:opacity .2s;pointer-events:none;z-index:20}
.toast.show{opacity:1}
.empty{display:flex;flex-direction:column;align-items:center;justify-content:center;gap:10px;height:60vh;color:var(--dim);text-align:center}
.empty h2{color:var(--text);margin:0}

.advOnly{display:none!important} body.adv .advOnly{display:revert!important}
.modesw{display:flex;align-items:center;gap:8px;background:none;border:1px solid var(--line);border-radius:999px;padding:4px 6px 4px 12px;color:var(--dim);font-size:13px}
.modesw .toggle{pointer-events:none} body.adv .modesw{color:var(--text)} body.adv .modesw .toggle{background:var(--accent)} body.adv .modesw .toggle::after{left:19px}
.ctl.segc{grid-template-columns:70px 1fr}
.pactions{display:flex;align-items:center;gap:10px;flex-wrap:wrap}
#btnSave .sm{display:none}
.pvol input{width:140px} .ptempo input{width:70px}
.lpick{display:none}
@keyframes wig{0%,100%{transform:translateX(0)}15%{transform:translateX(-9px) rotate(-1deg)}30%{transform:translateX(8px) rotate(1deg)}45%{transform:translateX(-6px)}60%{transform:translateX(5px)}75%{transform:translateX(-3px)}}
@keyframes spin{to{transform:rotate(1turn)}}
.pnumrow{display:flex;align-items:center;gap:8px}
.spin{width:13px;height:13px;border-radius:50%;border:2px solid var(--line);border-top-color:var(--accent);visibility:hidden}
body.loading .spin{visibility:visible;animation:spin .7s linear infinite}
#progView .pane,.pglobal,#playView{transition:opacity .12s}
body.loading #progView .pane,body.loading .pglobal,body.loading #playView{opacity:.4}
.nav button:active{background:var(--accent);border-color:var(--accent);color:var(--on);transform:scale(.94)}
.wiggle{animation:wig .5s ease}
#unsavedModal #unsavedBox.ubox{width:min(420px,92vw)!important;height:auto!important;max-height:none!important;border-radius:16px!important;padding-top:0!important}
.ubtns{display:flex;flex-direction:column;gap:8px;margin-top:16px} .ubtns button{padding:11px;font-size:15px}
#playView{max-width:640px}
.playhead{display:flex;align-items:center;gap:10px;margin-bottom:10px;flex-wrap:wrap} .playname{flex:1;font-size:20px;font-weight:800;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;min-width:0}
.playlay{width:270px} .playlay button.dim{opacity:.4} .playlay button.on{background:var(--lc,var(--accent));color:var(--onl)}
.playpre{margin-bottom:10px;flex-wrap:wrap}
.xypad{position:relative;width:100%;aspect-ratio:1/1;max-height:62vh;border-radius:18px;overflow:hidden;touch-action:none;user-select:none;-webkit-user-select:none;cursor:crosshair;
  background:radial-gradient(circle at 80% 15%,#ff5a3622,transparent 55%),radial-gradient(circle at 15% 85%,#3aa0ff1c,transparent 55%),
  linear-gradient(var(--tint) 1px,transparent 1px) 0 0/12.5% 12.5%,linear-gradient(90deg,var(--tint) 1px,transparent 1px) 0 0/12.5% 12.5%,var(--pad);border:1px solid var(--line)}
.xypad.active{border-color:var(--accent);box-shadow:0 0 0 3px #ff5a3630,inset 0 0 60px #ff5a3612}
.xypad canvas{position:absolute;inset:0;width:100%;height:100%;pointer-events:none}
.xypad .hx,.xypad .hy{position:absolute;background:#ff5a3640;pointer-events:none} .xypad .hx{left:0;right:0;height:1px} .xypad .hy{top:0;bottom:0;width:1px}
.pdot{position:absolute;width:34px;height:34px;margin:-17px 0 0 -17px;border-radius:50%;background:radial-gradient(circle,#fff 0 22%,var(--accent) 24% 60%,#ff5a3600 62%);box-shadow:0 0 24px var(--accent);pointer-events:none;transition:left .25s ease,top .25s ease}
.xypad.active .pdot{transition:none;width:46px;height:46px;margin:-23px 0 0 -23px}
.pax{position:absolute;display:flex;gap:6px;align-items:baseline;font-size:12px;color:var(--dim);pointer-events:none;background:color-mix(in srgb,var(--bg) 75%,transparent);padding:3px 8px;border-radius:8px}
.pax b{color:var(--text);font-variant-numeric:tabular-nums} .px{right:10px;bottom:10px} .py{left:10px;top:10px}
.axsel{display:grid;grid-template-columns:1fr 1fr;gap:10px;margin-top:12px}
.playfoot{display:flex;align-items:center;gap:8px;margin-top:12px;flex-wrap:wrap} .springlbl{display:flex;align-items:center;gap:8px;color:var(--dim);font-size:13px;cursor:pointer}
#bnav,#scrim{display:none}
.demoOnly{display:none!important} body.demo .demoOnly{display:flex!important}
#kbd{display:none;position:fixed;left:0;right:0;bottom:0;background:var(--panel);border-top:1px solid var(--line);padding:8px 14px 12px;z-index:5}
body.demo #kbd{display:block}
/* everything ends above the demo keys, so each page scrolls to its last line. --kbh: from the bottom of the window to the top of the keys */
body.demo .app{height:calc(100vh - var(--kbh,0px));height:calc(100dvh - var(--kbh,0px))}
.kbbar{display:flex;align-items:center;gap:8px;margin-bottom:8px}.kbbar button{padding:3px 10px;font-size:12px}
#keys{display:flex;height:120px;position:relative;user-select:none;-webkit-user-select:none;touch-action:none}
.key.w{flex:1;background:#e9ebf0;border:1px solid #9aa1ad;border-radius:0 0 6px 6px;margin-right:2px;display:flex;align-items:flex-end;justify-content:center;font-size:10px;color:#666;padding-bottom:4px;cursor:pointer}
.key.b{width:0;position:relative;z-index:2}
.key.b::before{content:"";position:absolute;left:-11px;width:22px;height:74px;background:#20232a;border-radius:0 0 4px 4px;border:1px solid #000}
.key.w.on{background:var(--accent)} .key.b.on::before{background:var(--accent)}

.iosOnly,.mobileOnly{display:none!important} html.ios .iosOnly{display:flex!important} html.ios .desktopOnly{display:none}
html.ios #btnConnect{display:none}
@media (max-width:820px){
  .mobileOnly{display:inline-block!important}
  .hideMobile,.tabs{display:none!important}
  .progbtn{display:flex!important;align-items:center;gap:6px;font-weight:700;font-size:14px;padding:6px 12px 6px 9px;border-radius:999px}
  .progbtn svg{width:19px;height:19px;fill:none;stroke:currentColor;stroke-width:2;stroke-linecap:round}
  :root{--sabv:max(var(--sab,0px),env(safe-area-inset-bottom));--navh:calc(58px + var(--sabv))}
  #bnav{display:flex;position:fixed;left:0;right:0;bottom:0;height:var(--navh);padding-bottom:var(--sabv);background:var(--nav);backdrop-filter:blur(12px);-webkit-backdrop-filter:blur(12px);border-top:1px solid var(--line);z-index:7}
  #bnav button{flex:1;background:none;border:none;border-radius:0;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:3px;color:var(--dim);font-size:10.5px;font-weight:600;padding:6px 0}
  #bnav svg{width:24px;height:24px;fill:none;stroke:currentColor;stroke-width:1.8;stroke-linecap:round;stroke-linejoin:round}
  #bnav button.on{color:var(--accent)}
  body.drawer #scrim{display:block;position:fixed;inset:0;background:#0008;z-index:7}
  main{padding-bottom:calc(var(--navh) + 24px)!important}
  body.demo #kbd{bottom:var(--navh);padding:6px 10px 8px} body.demo main{padding-bottom:20px!important}
  .modesw{padding:3px 4px 3px 9px;font-size:12px;gap:6px} .modesw span{font-size:11.5px}
  header button.ghost{font-size:18px;padding:6px 8px}
  .pitem{padding:10px 8px;font-size:15px} .pitem .star{opacity:.25;font-size:16px;padding:0 4px}
  /* program head */
  .phead{gap:8px;margin-bottom:10px}
  .phead > div:nth-child(2){flex:1;min-width:0}
  .pname{width:100%;box-sizing:border-box;font-size:21px;padding:2px 4px}
  .pactions{width:100%;gap:6px;flex-wrap:nowrap}
  .pactions .dirty{font-size:12px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;min-width:0;flex:1}
  #btnSave,#playSave,html.ios #btnBT{display:none!important} header #hSave{padding:8px 16px;font-size:14px;margin-left:4px} body:not(.live) #hSave{display:none!important}
  @media (max-width:374px){ header #hSave{padding:8px 10px;font-size:13px;margin-left:0} header #btnDrawer{min-width:0;flex:0 1 auto;font-size:13px;padding-left:9px;padding-right:9px} #btnDrawer span{overflow:hidden;text-overflow:ellipsis;white-space:nowrap} }
  #btnRevert,#btnAB{padding:7px 10px}
  .pglobal{flex-wrap:wrap;gap:10px 12px;margin-bottom:12px} .pglobal .pvol{order:1} .pglobal .ptempo{order:2} .pglobal .pvoice{order:3;width:100%} .pvol{flex:1;min-width:0} .pvol input{width:auto;flex:1;min-width:0}
  .ptempo{gap:6px!important} .ptempo input{width:66px;padding:6px 8px}
  /* sub-tabs stick under the header while you scroll */
  #progSubs{position:sticky;top:-12px;z-index:4;background:var(--bg);padding-top:8px;margin-top:-8px;scrollbar-width:none}
  .subtabs::-webkit-scrollbar{display:none}
  .subtabs button{padding:8px 14px;font-size:14px}
  /* one layer at a time */
  .lpick{display:grid;grid-template-columns:repeat(5,1fr);gap:6px;margin:0 12px 10px}
  .lpick button{display:flex;flex-direction:column;align-items:flex-start;gap:1px;padding:7px 7px 6px;border-radius:10px;border:1px solid var(--line);background:var(--panel);min-width:0;text-align:left;position:relative}
  .lpick b{font-size:11px;letter-spacing:.8px;color:var(--lc)} .lpick span{font-size:10.5px;color:var(--dim);white-space:nowrap;overflow:hidden;text-overflow:ellipsis;max-width:100%}
  .lpick button.off{opacity:.5} .lpick button.sel{border-color:var(--lc);background:var(--panel2);box-shadow:inset 0 -3px 0 var(--lc)}
  .layers{display:block!important;padding:0 12px 8px;overflow:visible}
  .layers .layer{display:none} .layers .layer.sel{display:flex}
  /* bigger touch targets */
  .ctl{grid-template-columns:96px 1fr 46px;min-height:34px;font-size:14px}
  .ctl .v{font-size:13.5px}
  input[type=range]{height:6px;border-radius:3px}
  input[type=range]::-webkit-slider-thumb{width:24px;height:24px}
  .toggle{width:46px;height:28px;border-radius:14px} .toggle::after{top:4px;left:4px;width:20px;height:20px} .toggle.on::after{left:22px}
  body.adv .modesw .toggle::after{left:22px}
  .seg button{padding:8px 4px;font-size:13px} .chip{padding:6px 10px;font-size:13px}
  select,input[type=text],input[type=number]{font-size:16px!important}
  .scard{padding:14px} .scard .sh{font-size:13.5px}
  .tone{padding:12px} .tone .tn{font-size:17px}
  .tonenav button{padding:8px;font-size:13px}
  .layer details summary,.scard details summary{padding:8px 0;font-size:14px}
  .ctl.fxctl{grid-template-columns:110px 1fr 58px}
  .ctl.segc{grid-template-columns:96px 1fr}
  .toast{bottom:calc(var(--navh) + 14px)}
  #playView{padding:0 12px}
  .playhead{margin-bottom:8px} .playname{font-size:17px} .playlay{width:100%}
  .xypad{max-height:none;border-radius:16px}
  .playfoot .spacer{display:none} .springlbl{flex:1} .playfoot > button{flex:1;padding:10px 12px}
  .playpre{flex-wrap:nowrap;overflow-x:auto;scrollbar-width:none} .playpre::-webkit-scrollbar{display:none} .playpre .chip{flex:none}
  body.demo .toast{bottom:calc(var(--navh) + 150px)}

  header{padding:8px 10px;gap:6px;padding-top:max(8px,env(safe-area-inset-top))}
  header .status span,header .lbl{display:none} header button{white-space:nowrap} header button{padding:6px 8px;font-size:13px}
  .app{grid-template-columns:1fr}
  aside{position:fixed;top:0;bottom:0;left:0;width:82vw;max-width:320px;z-index:8;transform:translateX(-100%);transition:transform .2s;padding-top:env(safe-area-inset-top)}
  body.drawer aside{transform:none;box-shadow:0 0 40px #000}
  main{grid-column:1;padding:12px 0 40px}
  .phead,.pglobal,.banner{margin-left:12px;margin-right:12px}
  .pname{width:62vw;font-size:21px}
  .pglobal .hint{display:none}
  .phead .spacer{display:none}
  .layers{display:flex;overflow-x:auto;scroll-snap-type:x mandatory;padding:0 12px 8px;gap:10px}
  .layer{flex:0 0 84vw;scroll-snap-align:center}
  .tp{grid-template-columns:1fr;grid-template-rows:auto 1fr}
  .cats{flex-direction:row;overflow-x:auto;gap:4px} .cats button{white-space:nowrap;border:1px solid var(--line)!important;border-radius:14px}
  .tlist{grid-template-columns:1fr 1fr}
  .box{width:100vw;max-height:100%;height:100%!important;border-radius:0;padding-top:env(safe-area-inset-top)}
  .box .bh{flex-wrap:wrap}
  #toolsModal{bottom:var(--navh);z-index:6;background:var(--bg)} #toolsModal .box{height:100%!important;max-height:100%!important} #setClose{display:none}
  #toolsModal #toolTabs{order:3;width:100%;flex-wrap:nowrap;overflow-x:auto} #toolsModal #toolTabs button{padding:6px 10px}
  #kbd .kbbar .hint{font-size:10.5px}
  #keys{height:96px}
  .row label{min-width:100%}
}

.voc{background:var(--panel);border:1px solid var(--line);border-radius:14px;padding:10px 12px;margin-bottom:12px;--lc:var(--pink)}
.voc .top{display:flex;align-items:center;gap:8px}.voc .tag{font-weight:800;font-size:12px;letter-spacing:1px;color:var(--lc)}
.voc.off .vgrid{opacity:.5}
.voc details > div{display:block}
.vgrid{display:grid;grid-template-columns:repeat(3,minmax(200px,1fr));gap:8px 22px;margin-top:4px}
.vgrid select{padding:3px 6px;font-size:12px}
.vtip{margin-top:10px;max-width:900px}
@media (max-width:820px){ .voc{margin:0 12px 12px} .vgrid{grid-template-columns:1fr} }

.tabs{display:flex;gap:6px;margin:0 0 14px}
.tabs button{padding:7px 14px;border-radius:10px;font-weight:600;color:var(--dim)}
.tabs button.on{background:var(--accent);border-color:var(--accent);color:var(--on)}
.sgrid{display:grid;grid-template-columns:repeat(auto-fill,minmax(330px,1fr));gap:12px;align-items:start}
.scard{background:var(--panel);border:1px solid var(--line);border-radius:14px;padding:12px;display:flex;flex-direction:column;gap:8px}
.scard .sh{font-weight:800;font-size:13px;letter-spacing:.6px;color:var(--accent2);text-transform:uppercase}
.scard select{padding:4px 6px;font-size:12.5px;width:100%}
.scard .seg button{font-size:11.5px;padding:5px 4px}
.fxp{display:flex;flex-direction:column;gap:5px;margin-top:6px}
.fxrow{display:grid;grid-template-columns:1fr 150px;align-items:center;gap:6px;font-size:12.5px;color:var(--dim)}
.stp{display:flex;gap:3px}.stp button{padding:2px 8px}.stp input{width:80px;padding:3px 6px;font-size:12px;text-align:right}
.subtabs{display:flex;gap:4px;flex-wrap:wrap;margin:0 0 14px;padding-bottom:10px;border-bottom:1px solid var(--line)}
.subtabs button{padding:6px 12px;border-radius:999px;font-size:13px;color:var(--dim);background:none;border:1px solid transparent;white-space:nowrap}
.subtabs button:hover{color:var(--text)}
.subtabs button.on{color:var(--text);border-color:var(--accent);background:color-mix(in srgb,var(--accent) 12%,transparent)}
/* EQ and compressor graphs: stay in view while the sliders below them scroll */
.viz{--vc:var(--accent);background:var(--panel);padding:4px 0;transition:opacity .15s}
.lcard .viz{--vc:var(--lc)}
.eqviz,.compviz{position:sticky;top:-18px;z-index:2}
.cband{display:flex;flex-direction:column;gap:8px;margin-top:6px}
.viz svg{display:block;width:100%;height:auto;overflow:visible}
.viz text{font-size:9.5px;fill:var(--dim);font-variant-numeric:tabular-nums} .viz .offt{font-size:11px;font-weight:700} .viz .zt{font-size:11px;font-weight:700;fill:var(--onl)}
.viz path{fill:none} .viz .gl{stroke:var(--line)} .viz .gz{stroke:var(--edge)} .viz .curve{stroke:var(--vc);stroke-width:2.2;stroke-linejoin:round} .viz path.fill{fill:var(--vc);opacity:.16}
.viz .pt{cursor:grab;touch-action:none} .viz .hit{fill:transparent;touch-action:none} .viz .dot{fill:var(--bc);stroke:var(--panel);stroke-width:1.5} .viz .pt text{font-size:10.5px;font-weight:800;fill:var(--onl);pointer-events:none;user-select:none;-webkit-user-select:none}
.viz .held{cursor:grabbing} .viz .held .dot{stroke:var(--text);stroke-width:2} .viz.off .dot{opacity:.6}
.btag{display:flex;align-items:center;gap:7px} .btag i{min-width:16px;height:16px;border-radius:8px;background:var(--bc);color:var(--onl);font-style:normal;font-size:10.5px;line-height:16px;font-weight:800;text-align:center;letter-spacing:0} .btag i:empty{min-width:10px;height:10px}
.linkrow{display:flex;align-items:center;justify-content:space-between;gap:12px;font-size:13px;padding:8px 0 2px;border-top:1px solid var(--line)}
.viz .unity{stroke:var(--edge);stroke-dasharray:3 3} .viz .thr{stroke:var(--vc);stroke-dasharray:2 3;opacity:.7} .viz .loud{fill:var(--text);opacity:.05}
.viz.off{--vc:var(--dim2)} .splitviz.off rect{opacity:.35}
.sgrid.wide{grid-template-columns:repeat(auto-fill,minmax(380px,1fr))}
.lcard{border-top:3px solid var(--lc)}
.lhead{display:flex;align-items:baseline;gap:8px}.lhead .tag{font-weight:800;font-size:12px;letter-spacing:1px}.ltone{color:var(--dim);font-size:12px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.fxblock{display:flex;flex-direction:column;gap:6px}
.fxall{margin-bottom:12px;border-top:3px solid var(--accent)}
.fxrowall{display:flex;align-items:center;justify-content:space-between;gap:10px;padding:7px 0 7px 10px;border-left:3px solid var(--lc,var(--line));border-bottom:1px solid var(--line)}
.fxrowall b{font-size:13.5px}.fxwhat{font-size:12px;color:var(--dim);margin-top:2px}
.fxrowall.off b,.fxrowall.idle b{color:var(--dim)} .fxrowall.idle{opacity:.6}
.fxnote{margin:4px 0 2px 13px;font-size:12px}
.fxbtns{display:flex;flex-wrap:wrap;gap:8px;margin-top:10px}
.fxwarn{background:#ffb02018;border:1px solid #ffb02066;border-radius:8px;padding:8px 10px;font-size:12.5px;margin:0 0 8px;display:flex;flex-wrap:wrap;gap:8px;align-items:center}
.fxwarn button{font-size:12px;padding:5px 10px}
.pvoice{display:flex;align-items:center;gap:8px}.pvoice .seg button{padding:5px 12px}.pvoice .mixed{font-size:11.5px;color:var(--dim)}
.fxblock.off .fxparams,.fxblock.off .sec{opacity:.5}
.fxparams{display:flex;flex-direction:column;gap:5px}
.ctl.fxctl{grid-template-columns:130px 1fr 74px}
.ctl.fxctl select{grid-column:2/4}
.typesel{width:100%}
.mfxctl{display:grid;grid-template-columns:70px 1fr 1fr;gap:6px;align-items:center;font-size:12.5px;color:var(--dim);margin-top:6px}
.mfxctl .ctl{grid-column:1/4;grid-template-columns:70px 1fr 38px}
.mfxctl select{padding:4px 6px;font-size:12px;min-width:0}
.lsel button{font-size:12px;padding:6px 4px}
.lsel button.on{background:var(--lc);color:var(--onl)}
.grpbody{display:flex;flex-direction:column;gap:8px}
.hwrow{display:flex;flex-direction:column;gap:7px;padding:9px 0;border-top:1px solid var(--line);border-radius:8px} .sh + .hwrow,.grpbody > .hwrow:first-child{border-top:none;padding-top:2px}
.hwhead{display:flex;align-items:center;gap:9px} .hwhead b{font-size:13.5px} .hwhead small{display:block;color:var(--dim);font-size:12px;margin-top:1px} .hwtag{background:var(--accent);color:var(--on);border-radius:6px;padding:3px 6px;font-size:12px!important;line-height:1.2}
.hwsel{display:grid;grid-template-columns:1fr 112px;gap:8px} @media (max-width:820px){ .hwsel{grid-template-columns:1fr 132px} }
.neck svg{display:block;width:100%;max-width:440px;margin:0 auto} .neck text{font-size:9px;fill:var(--dim);font-weight:600} .neck .nb{fill:var(--panel2);stroke:var(--edge)} .neck .hb{fill:var(--accent);stroke:none} .neck .hv{fill:var(--dim2)} .neck .hit{fill:transparent}
.neck .hp{cursor:pointer;outline:none} .neck .hp:focus-visible .hb,.neck .hp:hover .hb{fill:var(--accent2)} .neck .ht{fill:var(--on);text-anchor:middle;font-size:10px;font-weight:800;pointer-events:none} .neck .hk{fill:var(--text)}
.tut{background:var(--panel);border:1px solid var(--line);border-radius:12px;margin-bottom:8px} #toolsModal .tut summary{display:flex;align-items:center;gap:10px;margin:0;padding:13px 14px;font-size:15px;font-weight:600;color:var(--text)} .tut summary::before,.tut[open] summary::before{content:none!important} .tut summary::-webkit-details-marker{display:none} .tut summary::after{content:"";margin-left:auto;flex:none;width:8px;height:8px;border:solid var(--dim);border-width:0 2px 2px 0;transform:rotate(45deg) translate(-2px,-2px)} .tut[open] summary::after{transform:rotate(225deg) translate(-2px,-2px)}
.tut > div{margin:0;padding:0 14px 14px;gap:10px;font-size:14.5px;line-height:1.5;color:var(--soft)} .tut b{color:var(--text)} .tut p,.tut ol,.tut ul{margin:0} .tut ol,.tut ul{padding-left:20px} .tut li+li{margin-top:5px} .tut dl{margin:0;display:grid;grid-template-columns:auto 1fr;gap:7px 12px;align-items:baseline} .tut dt{font-weight:700;color:var(--text)} .tut dd{margin:0} .tut .go{display:flex;flex-wrap:wrap;gap:8px}
.ctl .v,#plevelV{cursor:pointer;border-bottom:1px dotted var(--edge);justify-self:end}
#nudge{position:fixed;z-index:22;display:none;align-items:center;gap:6px;background:var(--panel2);border:1px solid var(--edge);border-radius:14px;padding:7px;box-shadow:0 10px 34px #000a;user-select:none;-webkit-user-select:none;touch-action:manipulation} #nudge.show{display:flex}
#nudge b{min-width:76px;text-align:center;font-size:16px;font-variant-numeric:tabular-nums} #nudge button{min-width:46px;height:44px;font-size:21px;line-height:1;padding:0 10px;background:var(--panel)} #nudge .rst{font-size:13px} #nudge input{width:92px;height:44px;text-align:center;font-size:17px;font-weight:700;font-variant-numeric:tabular-nums;padding:4px;-moz-appearance:textfield;appearance:textfield;background:var(--panel)} #nudge input::-webkit-inner-spin-button{display:none}
.subtabs .more{position:sticky;right:0;margin-left:auto;padding:0 2px 0 22px!important;border:none!important;border-radius:0!important;font-size:19px!important;line-height:1;color:var(--text)!important;background:linear-gradient(90deg,transparent,var(--sbg,var(--bg)) 45%)!important} .subtabs .more[hidden]{display:none} #toolsModal .subtabs{--sbg:var(--panel)}
.onelayer .lpick{margin-left:0;margin-right:0} @media (max-width:820px){ .onelayer .lcard:not(.sel){display:none} }
.solo{padding:4px 11px;font-size:12px;border-radius:999px} .solo.on{background:var(--lc);border-color:var(--lc);color:var(--onl);font-weight:700} .lhead .solo{margin-left:auto;align-self:center}
.playnav{display:grid;grid-template-columns:auto 1fr auto;gap:8px;align-items:center;width:100%} .playnav > button{min-width:52px;height:46px;font-size:22px;line-height:1} .playnav .playname{background:none;border:none;padding:6px 2px;text-align:center;color:var(--text)}
.playnow{display:flex;align-items:center;justify-content:center;min-width:0} .playnow .playname{flex:0 1 auto} .fav{background:none!important;border:none!important;font-size:20px;line-height:1;padding:8px;color:var(--dim2);flex:none} .fav.on{color:var(--accent2)}
.pnumrow .fav{font-size:16px;padding:0 4px}
.pjump{display:flex;gap:5px;overflow-x:auto;padding:0 10px 8px;scrollbar-width:none;flex:none} .pjump::-webkit-scrollbar{display:none} .pjump button{flex:none;font-size:12.5px;padding:6px 10px;border-radius:999px;background:none;color:var(--dim)}
.favstep{display:flex;align-items:center;justify-content:space-between;gap:10px;padding:8px 10px 10px;font-size:13px;color:var(--soft)}
.linkbtn{background:none!important;border:none!important;padding:0!important;color:var(--text)!important;text-decoration:underline;text-underline-offset:3px;font-size:inherit}
.fxmore summary{padding:10px 0!important;font-size:13.5px}
#setSearch{width:100%;margin-bottom:10px} .fhit{display:flex;flex-direction:column;align-items:flex-start;gap:1px;width:100%;text-align:left;margin-bottom:6px;padding:10px 12px} .fhit small{color:var(--dim);font-size:12.5px}
.midg{display:flex;flex-direction:column;gap:8px} .midg + .midg{border-top:1px solid var(--line);padding-top:10px}
.tuth{margin:18px 0 8px} .tuth:first-child{margin-top:0}
@keyframes hwflash{0%,60%{background:color-mix(in srgb,var(--accent) 28%,transparent)}100%{background:transparent}} .flash{animation:hwflash 1.6s ease}
.grpbody.dimmed{opacity:.4;pointer-events:none}
.scard details > div{display:flex;flex-direction:column;gap:8px;margin-top:8px}
.matrix{display:grid;grid-template-columns:1fr repeat(5,34px);gap:4px 6px;align-items:center;font-size:12.5px;color:var(--dim)}
.matrix .mh{text-align:center;font-weight:800;font-size:11px}
.mcell{width:30px;height:22px;padding:0;border-radius:6px;background:none;justify-self:center}
.mcell.on{background:var(--lc);border-color:var(--lc)}
@media (max-width:820px){ .subtabs{flex-wrap:nowrap;overflow-x:auto;margin:0 12px 12px} #progView .pane:not([data-static]){padding:0 12px} .sgrid.wide{grid-template-columns:1fr} .ctl.fxctl{grid-template-columns:110px 1fr 64px} }
@media (max-width:820px){ .eqviz,.compviz{top:-12px} #progView .eqviz{top:36px} }  /* below the sticky tabs in Sound */
@media (max-width:820px){ .tabs{margin:0 12px 12px} #sysView{padding:0 12px} .sgrid{grid-template-columns:1fr} }
@media (max-width:1300px){.layers{grid-template-columns:repeat(3,minmax(200px,1fr))}}
/* ---- tone editor, set lists, arrange, sheets ---- */
.editTone{width:100%;font-weight:600} #chooseModal{z-index:13} #sheetModal{z-index:12} #teModal{z-index:11}
#chooseModal .box{width:min(420px,92vw)!important;height:auto!important;max-height:86vh!important;border-radius:16px!important;padding-top:0!important}
.box.sheet{width:min(620px,94vw);max-height:80vh} .box.sheet .bb{display:flex;flex-direction:column;min-height:0;flex:1} .sheet .bb > input{width:100%} .sheet .row input[type=text]{flex:1;min-width:0} .sheet .row select{flex:none}
.bf{display:flex;align-items:center;justify-content:flex-end;gap:12px;padding:12px 16px;border-top:1px solid var(--line)} .bf .hint{flex:1} .bf button{padding:10px 16px}
.slots{display:grid;grid-template-columns:repeat(auto-fill,minmax(150px,1fr));gap:4px;overflow:auto;min-height:0;margin-top:10px;align-content:start} .slots .hint{grid-column:1/-1}
.slots button{display:flex;gap:8px;text-align:left;padding:7px 9px;font-size:13px;background:none;border-color:transparent;min-width:0} .slots button b{min-width:26px;text-align:right;font-weight:500;color:var(--dim2);font-variant-numeric:tabular-nums} .slots button span{white-space:nowrap;overflow:hidden;text-overflow:ellipsis} .slots .free span{color:var(--dim2)} .slots button:hover{background:var(--panel2)} .slots button.on{border-color:var(--accent);background:var(--panel2)}
.tpbar{grid-column:1/-1;display:flex;flex-wrap:wrap;gap:8px;align-items:center;padding:0 0 8px} .tpbar .pbar{flex:1 0 100%;margin:0} .tpbar button{font-size:13px;padding:6px 11px}
.zen{gap:4px} .zlist{overflow:auto;min-height:120px;flex:1;margin:4px 0} .zrow{display:flex;align-items:center;gap:12px;padding:8px 4px;border-bottom:1px solid var(--line);cursor:pointer} .zrow > span{flex:1;min-width:0} .zrow small{display:block;color:var(--dim)} .zrow input{width:20px;height:20px;flex:none;accent-color:var(--accent)} .zrow.off{opacity:.55} .zrow button{padding:6px 12px;font-size:13px}
/* program list */
#btnArr{flex:none;width:38px;padding:4px} #btnArr svg{width:18px;height:18px;fill:none;stroke:currentColor;stroke-width:2;stroke-linecap:round;stroke-linejoin:round;vertical-align:middle}
.arranging .ptabs,.arranging #pjump{display:none} #arrTop:not(:empty){padding:0 10px 10px;display:flex;flex-direction:column;gap:8px;border-bottom:1px solid var(--line)} #arrTop .sh{font-weight:800;color:var(--accent2)} #arrTop .seg button{padding:8px 4px;font-size:13px}
#arrFoot:not(:empty){padding:10px 10px max(10px,env(safe-area-inset-bottom));border-top:1px solid var(--line)} .arrbtns{display:flex;gap:6px;margin-top:6px} .arrbtns button{flex:1 1 auto;padding:9px 8px;font-size:13px}
.pitem > span:nth-child(2){overflow:hidden;text-overflow:ellipsis;min-width:0} .pitem .was{margin-left:auto;color:var(--accent2);font-variant-numeric:tabular-nums} .pitem.moved:not(.cur) > span:nth-child(2){color:var(--accent2)} .pitem.cur .was{color:inherit}
.grip{margin-left:auto;padding:0 7px;color:var(--dim2);cursor:grab;touch-action:none;user-select:none;-webkit-user-select:none;font-size:17px;line-height:1.1} .was + .grip,.px + .grip{margin-left:0} .pitem.cur .grip,.pitem.cur .px{color:inherit} .pitem.lift{opacity:.45} .pitem.drop{box-shadow:inset 0 0 0 2px var(--accent)}
button.px{margin-left:auto;background:none;border:none;padding:0 6px;color:var(--dim2)} .addn{margin-left:auto;font-weight:700;color:var(--dim)} .addn.on{color:var(--ok)}
.favline{display:flex;gap:6px;padding:0 10px 8px} .favline select{flex:1;min-width:0} .favline button{font-size:13px;padding:6px 9px;white-space:nowrap} .favstep{padding:2px 10px 10px}
/* graphs */
.dg{border-radius:10px} .dg .zbg{fill:var(--pad);stroke:var(--line)} .dg .zc{fill:var(--vc);opacity:.55} .dg .zc.zf{opacity:.2} .dg .zo{fill:var(--text);opacity:.09} .dg .zo.zf{opacity:.05} .dg .kw{fill:var(--dim)} .dg .kb{fill:var(--bg);stroke:var(--dim2);stroke-width:.2} .stepviz{cursor:crosshair}
.lcard .dg,.te .dg{--vc:var(--lc)}
/* tone editor */
.box.te{width:min(860px,96vw);height:min(860px,92vh);max-height:none} .toning #kbd{z-index:12} .demo #teModal{bottom:var(--kbh,0px)} .demo #teModal .box.te{height:min(860px,96%)}
.te .bh{padding:10px 12px} .tetitle{flex:1;min-width:0} .tetitle small{display:block;color:var(--dim);font-size:11.5px;padding-left:7px} .tename{width:100%;max-width:300px;font-weight:800;font-size:17px;background:none!important;border-color:transparent!important;padding:1px 6px!important} .tename:focus{border-color:var(--accent)!important}
.te .bh button:disabled{opacity:.3} .te .subtabs{margin:0;padding:8px 0 8px 12px;--sbg:var(--panel)}
.teparts{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:6px;padding:10px 12px 0} .teparts.dim{opacity:.6}
.tepart{display:flex;align-items:center;gap:6px;padding:8px 9px;border:1px solid var(--line);border-radius:10px;cursor:pointer;min-width:0} .tepart > div{flex:1;min-width:0} .tepart b{display:block;font-size:12px} .tepart span{display:block;font-size:11px;color:var(--dim);white-space:nowrap;overflow:hidden;text-overflow:ellipsis} .tepart.off > div{opacity:.5} .tepart.sel{border-color:var(--lc);background:var(--panel2);box-shadow:inset 0 -3px 0 var(--lc)}
.tepage{display:flex;flex-direction:column;gap:9px;flex:1;min-height:0} .tepage > *{flex:none} .tepage > .dg{position:sticky;top:-15px;z-index:2} .teload{display:flex;align-items:center;justify-content:center;flex:1}
.ctl.tectl{grid-template-columns:minmax(0,170px) minmax(0,1fr) 62px} .ctl.tectl.wide{grid-template-columns:minmax(0,170px) minmax(0,1fr)} .tectl select{padding:6px 8px} .tepage details > div{gap:9px} .tepage .mxd{border-bottom:1px solid var(--line);padding-bottom:8px} .wavebtn{text-align:left;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.tepage .fxblock .ctl.fxctl{grid-template-columns:minmax(0,170px) minmax(0,1fr) 74px}
@media (min-width:821px){ .tepage > .dg{width:100%;max-width:520px;align-self:center} }
@media (max-width:820px){
  .box.te,.demo #teModal .box.te{width:100vw;height:100%!important;max-height:100%;border:none} .box.sheet{width:100vw;max-height:100%;border:none} .te .bh{flex-wrap:nowrap;gap:4px} .te .bh .ghost.ib{padding:6px} .te .subtabs{border-bottom:1px solid var(--line)}
  .tepart{flex-direction:column;align-items:stretch;gap:5px;padding:7px} .tepart .toggle{align-self:flex-start;width:38px;height:22px;border-radius:11px} .tepart .toggle::after{top:3px;left:3px;width:16px;height:16px} .tepart .toggle.on::after{left:19px}
  .ctl.tectl{grid-template-columns:minmax(0,122px) minmax(0,1fr) 58px} .ctl.tectl.wide{grid-template-columns:minmax(0,122px) minmax(0,1fr)} .seltop{grid-template-columns:1fr!important} .seltop > span{display:none} .tepage .seg button{padding:9px 2px;font-size:12px}
  .bf{padding-bottom:max(12px,env(safe-area-inset-bottom),var(--sab,0px))} .slots{grid-template-columns:1fr 1fr} .slots button{padding:10px 8px} button.px,.grip{font-size:18px;padding:0 9px}
}
/* low windows: the graph scrolls away with the settings */
@media (max-height:800px){ .tepage > .dg{position:static} }
/* phones held sideways: smaller demo keys, tighter tone editor */
@media (max-height:520px){
  .eqviz,.compviz{position:static} .arranging #arrTop .sh,.arranging #arrTop .hint,.arranging #arrFoot .hint{display:none} #arrTop:not(:empty){padding-bottom:6px} #arrFoot:not(:empty){padding-top:4px;padding-bottom:4px} .arrbtns{margin-top:0} .arrbtns button{padding:5px 8px}
  body.demo #kbd{display:flex;align-items:center;gap:8px;padding:5px 10px} #kbd .kbbar{order:2;flex:none;margin:0;flex-direction:column;gap:4px} #kbd .kbbar .hint,#kbd .kbbar .spacer{display:none} #kbd .kbbar button{padding:3px 8px} #keys{flex:1;height:62px} .key.b::before{height:38px}
  .box:not(.ubox){max-height:96%} .demo #teModal .box.te{height:100%} .te .bh{padding:4px 10px} .te .tetitle small{display:none} .te .bh .primary{padding:5px 12px} .teparts{padding:4px 10px 0} .tepart{flex-direction:row;align-items:center;padding:2px 8px} .tepart > div{display:flex;gap:6px;align-items:baseline} .tepart .toggle{align-self:center;transform:scale(.8)} .te .subtabs{padding-top:4px;padding-bottom:4px}
}
.utlist{display:grid;grid-template-columns:repeat(auto-fill,minmax(150px,1fr));gap:2px 12px;margin:2px 0 8px;font-size:13px} .utlist div{display:flex;gap:8px;min-width:0;padding:4px 0} .utlist b{min-width:26px;text-align:right;font-weight:500;color:var(--dim2);font-variant-numeric:tabular-nums} .utlist span{white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
/* Simple mode */
#simpleView{display:none} .simple #simpleView{display:block;max-width:760px}
.simple #progView .pane,.simple .pglobal,.simple #progSubs,.simple #btnAB,.simple #btnRevert,.simple #btnLink{display:none!important}
.optrow:first-child{border-top:none;padding-top:2px;padding-bottom:2px}
.fats{display:flex;flex-direction:column;gap:8px}
.fat{position:relative;height:52px;border-radius:15px;overflow:hidden;background:var(--panel2);border:1px solid var(--line);display:flex;align-items:center;justify-content:space-between;padding:0 18px;cursor:ew-resize;touch-action:none;user-select:none;-webkit-user-select:none;-webkit-touch-callout:none;font-size:17px}
.fat i{position:absolute;top:0;bottom:0;background:color-mix(in srgb,var(--fc) 42%,var(--panel));border-right:5px solid var(--fc);transition:left .18s,right .18s;min-width:5px} .fat i.neg{border-right:none;border-left:5px solid var(--fc)} .fat.drag i{transition:none} .fat.drag{border-color:var(--fc)}
.fat u{position:absolute;bottom:0;width:2px;height:9px;margin-left:-1px;background:var(--text);opacity:.55}
.fat span,.fat b{position:relative;pointer-events:none} .fat span{font-weight:700} .fat b{font-weight:600;font-variant-numeric:tabular-nums}
.fat input{position:absolute;inset:0;width:100%;height:100%;margin:0;opacity:0;pointer-events:none} .fat:has(input:focus-visible){outline:2px solid var(--accent);outline-offset:2px}
.simtop{display:flex;gap:10px;margin:0 0 12px} .simtop button{flex:1;min-height:50px;border-radius:14px;font-size:16px;font-weight:700} .simtop .simdice{flex:1.6} .simtop button:disabled{opacity:.45}
.bigtogs{display:grid;grid-template-columns:1.1fr 1.2fr 1fr;gap:10px;margin:12px 0}
.bigtog{display:flex;flex-direction:column;align-items:center;justify-content:center;gap:3px;min-height:62px;min-width:0;border-radius:14px;padding:8px 6px;background:var(--panel2);border:1px solid var(--line);font-size:14.5px;text-align:center} .bigtog span{font-weight:700;color:var(--soft)} .bigtog b{font-weight:600;font-size:13px;color:var(--dim)}
.bigtog.on{background:var(--accent);border-color:var(--accent)} .bigtog.on span,.bigtog.on b{color:var(--on)}
.bigtog.oct{padding:7px 6px 6px;gap:4px} .bigtog.oct div{display:flex;align-items:center;justify-content:space-between;width:100%} .bigtog.oct button{width:44px;height:32px;padding:0;font-size:20px;line-height:1;flex:none;border-radius:9px;background:var(--panel)} .bigtog.oct button:disabled{opacity:.35}
.simexit{text-align:center;padding:14px 0 2px} .simexit .linkbtn{padding:8px 14px!important;font-size:11.5px;font-weight:400;text-decoration:none;color:var(--dim2)!important;opacity:.6} .simexit .linkbtn:hover,.simexit .linkbtn:focus-visible{opacity:1;text-decoration:underline}
.arpbox{display:flex;flex-direction:column;gap:12px;margin:0 0 12px;padding:12px;border:1px solid var(--line);border-radius:15px;background:var(--panel)} .arprow > span{display:block;margin:0 0 6px;font-size:13px;font-weight:600;color:var(--dim)}
.arprow .chips{gap:6px} .arprow .chip{flex:1 0 auto;min-width:52px;min-height:42px;padding:6px 10px;border-radius:12px;font-size:14px;text-align:center} .arprow .chip.on{background:var(--accent);border-color:var(--accent);color:var(--on);font-weight:700}
.arphold{display:flex;align-items:center;justify-content:space-between;gap:12px;padding:0 4px}
.simfeel{margin:18px 0} .simfeel .hint{margin-top:8px} .bigseg button{min-height:52px;font-size:16px}
.simple #sysView .fats,.simple #sysView .simfeel,.simple #sysView .simtop{max-width:760px}
.simple #playView .playlay{display:none} .simple #playView .simtop{margin:12px 0 0;max-width:640px}
.simple .xypad{aspect-ratio:auto;max-height:none;height:clamp(200px,calc(100vh - var(--kbh,var(--navh,0px)) - 330px),620px);height:clamp(200px,calc(100dvh - var(--kbh,var(--navh,0px)) - 330px),620px)}
@media (max-width:820px){ .simple #simpleView{padding:0 12px} .simple .pactions{display:none} .simple .phead{margin-bottom:12px} .simple .playpre .chip{flex:1;text-align:center;padding-left:6px;padding-right:6px} }
@media (max-height:520px){ .fat{height:46px} .bigtog{min-height:50px} .simtop button{min-height:42px} }
@media(max-width:600px){.arprow:first-child .chip{flex-basis:28%}}
.fat.wait{opacity:.6;pointer-events:none}
.bigtog.duo{padding:7px 6px 6px;gap:4px} .bigtog.duo div{display:flex;gap:5px;width:100%} .bigtog.duo button{flex:1;min-width:0;height:32px;padding:0 4px;font-size:14px;border-radius:9px;background:var(--panel)} .bigtog.duo button.on{background:var(--accent);border-color:var(--accent);color:var(--on);font-weight:700}
@media(max-width:600px){ .bigtogs{grid-template-columns:1.2fr 1.2fr 1fr;gap:7px} .bigtog{padding:7px 4px;font-size:13px} .bigtog span{white-space:nowrap} .bigtog.oct,.bigtog.duo{padding:7px 5px 5px} .bigtog.oct button{width:36px;height:40px} .bigtog.duo div{gap:4px} .bigtog.duo button{height:40px;padding:0 2px;font-size:13px} }

</style>
</head>
<body>
<div class="app">
  <header>
    <button class="mobileOnly progbtn" id="btnDrawer"><svg viewBox="0 0 24 24"><path d="M4 6h16M4 12h16M4 18h10"/></svg><span>Programs</span></button>
    <div class="status"><div class="dot" id="dot"></div><span id="statusText">Not connected</span></div>
    <div class="spacer"></div>
    <svg class="hkey" viewBox="0 0 100 32" aria-hidden="true"><defs><linearGradient id="hkg"><stop offset="0" stop-color='#ff2f6d'/><stop offset=".5" stop-color='#ff4a36'/><stop offset="1" stop-color='#ffae2b'/></linearGradient></defs><g transform="rotate(-6 50 16)"><path d="M9,3 H94 Q97,3 96.2,5.4 L95,9 Q94.3,11 92,11 H69 C66,11 65,12.4 65,15 V21 Q65,27 59,27 H8 Q3,27 3.6,22 L5.4,6 Q5.8,3 9,3 Z" fill="url(#hkg)"/><rect x="9.0" y="6" width="5.6" height="15.5" rx="1.1" fill='#fff6e8'/><rect x="15.4" y="6" width="5.6" height="15.5" rx="1.1" fill='#fff6e8'/><rect x="21.8" y="6" width="5.6" height="15.5" rx="1.1" fill='#fff6e8'/><rect x="28.2" y="6" width="5.6" height="15.5" rx="1.1" fill='#fff6e8'/><rect x="34.6" y="6" width="5.6" height="15.5" rx="1.1" fill='#fff6e8'/><rect x="41.0" y="6" width="5.6" height="15.5" rx="1.1" fill='#fff6e8'/><rect x="47.4" y="6" width="5.6" height="15.5" rx="1.1" fill='#fff6e8'/><rect x="53.8" y="6" width="5.6" height="15.5" rx="1.1" fill='#fff6e8'/><rect x="13.3" y="13" width="3.6" height="8.8" rx=".8" fill='#1a1030'/><rect x="19.7" y="13" width="3.6" height="8.8" rx=".8" fill='#1a1030'/><rect x="32.5" y="13" width="3.6" height="8.8" rx=".8" fill='#1a1030'/><rect x="38.9" y="13" width="3.6" height="8.8" rx=".8" fill='#1a1030'/><rect x="45.3" y="13" width="3.6" height="8.8" rx=".8" fill='#1a1030'/></g></svg>
    <div class="spacer"></div>
    <div class="undo" id="undoGrp"><button id="btnUndo" class="ghost ib" title="Undo (⌘Z)" aria-label="Undo" disabled><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M8.5 5 4 9.5 8.5 14M4 9.5h10a5.5 5.5 0 0 1 0 11h-3.5"/></svg></button><button id="btnRedo" class="ghost ib" title="Redo (⇧⌘Z)" aria-label="Redo" disabled><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M15.5 5 20 9.5 15.5 14M20 9.5H10a5.5 5.5 0 0 0 0 11h3.5"/></svg></button></div>
    <button class="ghost ib hideMobile" id="btnLink" aria-label="MIDI Link" title="Follow preset changes from another MIDI device"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4.2 4.2 0 0 0 6 0l3.2-3.2a4.24 4.24 0 0 0-6-6L11.8 6.2M14 10a4.2 4.2 0 0 0-6 0l-3.2 3.2a4.24 4.24 0 0 0 6 6l1.4-1.4"/></svg><span class="lbl"> MIDI Link</span><span id="linkState" class="lbl"></span></button>
    <button class="ghost ib hideMobile" id="btnSettings" title="Connection, backup, MIDI log"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M14.5 6.5a4 4 0 0 0-5.3 5.3L4 17l3 3 5.2-5.2a4 4 0 0 0 5.3-5.3l-2.4 2.4-2.4-.6-.6-2.4z"/></svg><span class="lbl"> Tools</span></button>
    <button id="btnBT" class="ghost ib iosOnly" aria-label="Bluetooth" title="Bluetooth pairing"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M6.5 7.5 17 16.5 12 21V3l5 4.5L6.5 16.5"/></svg><span class="lbl"> Bluetooth</span></button>
    <button id="hSave" class="primary mobileOnly" disabled>Save</button>
    <button id="btnDemo" class="ghost hideMobile">▶ Demo</button>
    <button id="btnConnect" class="primary">Connect</button>
  </header>

  <aside>
    <div class="search"><input type="text" id="psearch" placeholder="Search programs…"></div>
    <div class="ptabs"><button id="tabAll" class="on">All</button><button id="tabFav">★ Favorites</button><button id="btnArr" aria-label="Arrange programs" title="Arrange programs"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M8 20V5M4.5 8.5 8 5l3.5 3.5M16 4v15M12.5 15.5 16 19l3.5-3.5"/></svg></button></div>
    <div id="arrTop"></div><div id="favTop"></div>
    <div class="pjump" id="pjump" aria-label="Jump to a category"></div>
    <div class="plist" id="plist"></div>
    <div id="arrFoot"></div>
  </aside>

  <main id="main">
    <div class="empty" id="empty">
      <h2>Connect your AX-Edge</h2>
      <div class="desktopOnly" data-h>Connect it to this Mac with a USB cable, then press <b>Connect</b>.<br>Chrome will ask to allow MIDI access: say yes.</div>
      <div class="iosOnly" style="flex-direction:column;gap:12px;align-items:center"><div data-h>Turn the keytar on, tap <b>Pair over Bluetooth</b> and pick AX-Edge from the list.<br>It connects by itself after that.</div><button class="primary" id="btnBT2">Pair over Bluetooth</button></div>
      <div class="row" style="justify-content:center"><button class="primary" id="btnConnect2" onclick="connect()">Connect keytar</button><button id="btnDemo2">▶ Try with a simulated keytar</button></div>
      <div class="hint" id="emptyHint"></div>
    </div>
    <div id="editor" style="display:none">
      <div class="tabs"><button data-t="play">Play</button><button data-t="program" class="on">Program</button><button data-t="system">Global settings</button></div>
      <div id="sysView" style="display:none"></div>
      <div id="playView" style="display:none"></div>
      <div id="progView">
      <div class="banner" id="banner" style="display:none"></div>
      <div class="phead">
        <div class="nav"><button id="prev" title="Previous program">‹</button></div>
        <div>
          <div class="pnumrow"><span class="pnum" id="pnum">PROGRAM —</span><button class="fav" id="favBtn" aria-label="Add to favorites">☆</button><span class="spin" role="status" aria-label="Loading program"></span></div>
          <input class="pname" id="pname" maxlength="16" spellcheck="false">
        </div>
        <div class="nav"><button id="next" title="Next program">›</button></div>
        <div class="spacer"></div>
        <div class="pactions">
        <span class="dirty" id="dirty"></span>
        <button id="btnAB" title="Hold the saved and edited versions side by side: click to hear the saved version, click again to go back to your edits" disabled>A/B</button>
        <button id="btnRevert" title="Throw away changes and reload this program from the keytar">Revert</button>
        <button id="btnSave" class="primary" disabled><span class="lg">Save to program</span><span class="sm">Save</span></button>
        </div>
      </div>
      <div class="pglobal">
        <label class="pvol">Volume <input type="range" id="plevel" min="0" max="127"> <span id="plevelV"></span></label>
        <div class="pvoice" id="pvoice"></div>
        <label class="ptempo"><span>Tempo</span> <input type="number" id="ptempo" min="20" max="250" inputmode="numeric"> BPM</label>
        <span class="hint">Tip: click a tone name to browse sounds; changes play live on the keytar.</span>
      </div>
      <div id="simpleView"></div>
      <div id="progSubs"></div>
      <div class="pane" data-p="layers" id="pane-layers" data-static="1"><div class="lpick" id="lpick"></div><div class="layers" id="layers"></div></div>
      <div class="pane" data-p="fx" id="pane-fx"></div>
      <div class="pane" data-p="eq" id="pane-eq"></div>
      <div class="pane" data-p="arp" id="pane-arp"></div>
      <div class="pane" data-p="ctl" id="pane-ctl"></div>
      <div class="pane" data-p="voc" id="pane-voc" data-static="1"><div id="vocoder"></div></div>
      <div class="pane" data-p="setup" id="pane-setup"></div>
      </div>
    </div>
  </main>
</div>

<!-- Tone picker -->
<div class="modal" id="toneModal">
  <div class="box" style="height:80vh">
    <div class="bh"><h3 id="tpTitle">Choose tone</h3><input type="text" id="tpSearch" placeholder="Search 1,296 tones… (e.g. saw lead, piano, pad)" style="flex:1"><button class="primary" id="tpDone">Done</button></div>
    <div class="tp">
      <div class="cats" id="tpCats"></div>
      <div class="tlist" id="tpList"></div>
    </div>
  </div>
</div>

<!-- MIDI Link -->
<div class="modal" id="linkModal">
  <div class="box">
    <div class="bh"><h3>MIDI Link</h3><div class="spacer"></div><button id="linkClose">Close</button></div>
    <div class="bb">
      <p class="hint" style="margin-top:0">When another MIDI device (a pedalboard, amp modeler, DAW…) changes preset, the keytar switches program to match.</p>
      <div class="row"><label>Enabled</label><button class="toggle" id="linkOn"></button></div>
      <div class="row"><label>Listen to device</label><select id="linkIn"></select></div>
      <div class="row"><label>Channel</label><select id="linkCh"></select></div>
      <div class="row"><label>Mode</label>
        <div class="seg" id="linkMode" style="width:320px"><button data-v="offset">Same number (+offset)</button><button data-v="map">Custom map</button></div>
      </div>
      <div id="linkOffsetRow" class="row"><label>Incoming preset N →</label><span>keytar program N +</span> <input type="number" id="linkOffset" style="width:70px" value="0"></div>
      <div id="linkMapBox">
        <table class="map"><thead><tr><th>Incoming preset # (1–128)</th><th>Keytar program</th><th></th></tr></thead><tbody id="linkMap"></tbody></table>
        <button id="linkAdd" style="margin-top:8px">+ Add row</button>
      </div>
      <div class="row demoOnly"><label>Test (demo)</label><span>Pretend a pedal sent preset</span> <input type="number" id="linkTestN" value="3" min="1" max="128" style="width:70px"><button id="linkTest">Send</button></div>
      <div class="row"><label>Last received</label><span id="linkLast" class="hint">—</span></div>
    </div>
  </div>
</div>

<!-- Tools -->
<div class="modal" id="toolsModal">
  <div class="box" style="height:84vh">
    <div class="bh"><h3>Tools</h3><div id="toolTabs"></div><div class="spacer"></div><button id="setClose">Close</button></div>
    <div class="bb">
      <div class="tpane" data-p="conn">
        <div class="row notDemo"><label>AX-Edge input</label><select id="selIn"></select></div>
        <div class="row notDemo"><label>AX-Edge output</label><select id="selOut"></select></div>
        <div class="sec" style="margin:4px 0 4px">CONNECTION CHECK</div>
        <div id="doctorBox"></div>
        <div class="iosOnly" style="flex-direction:column"><div class="sec" style="margin:18px 0 4px">BLUETOOTH</div>
        <div class="row"><button id="btnBT3">Pair over Bluetooth</button><span class="hint">Opens the list of nearby Bluetooth MIDI devices.</span></div></div>
        <div class="sec" style="margin:18px 0 4px">MIDI LINK</div>
        <div class="row"><button id="btnLink2">Set up MIDI Link</button><span class="hint">Lets another MIDI device switch the keytar's programs.</span> <span class="hint">Now: <b id="linkOnOff">off</b></span></div>
        <div class="sec" style="margin:18px 0 4px">STUCK NOTE?</div>
        <div class="row"><button id="btnPanic">Stop all notes</button><span class="hint">Silences any note that keeps ringing.</span></div>
        <details><summary>Advanced</summary>
        <div class="row"><label>Device ID</label><select id="selDev"></select><span class="hint">Default 17 (10H). Auto-detected on connect.</span></div>
        <div class="row"><label>Model ID</label><select id="selModel"><option value="4">00 00 00 52 (default)</option><option value="3">00 00 77 (alternate)</option></select></div>
        <div class="row"><label>Program change via</label><select id="selPcMode"><option value="sysex">SysEx (Setup block)</option><option value="pc">Bank Select + Program Change</option></select><span class="hint">PC channel</span><select id="selPcCh"></select></div>
        <div class="row"><button id="btnRescan">Re-read program names from keytar</button></div>
        <div class="row demoOnly"><button id="btnResetDemo">Reset simulated keytar</button><span class="hint">Demo saves are kept in this browser.</span></div>
        </details>
      </div>
      <div class="tpane" data-p="learn">
        <input type="text" id="setSearch" placeholder="Find a setting or tip…" aria-label="Find a setting or tip" autocomplete="off" spellcheck="false">
        <div id="setHits"></div><div id="learnBox"></div>
        <div class="row"><button id="btnTour">Show the tour again</button></div>
      </div>
      <div class="tpane" data-p="backup"><div id="backupBox" class="tstack"></div></div>
      <div class="tpane" data-p="tones"><div id="toneBox" class="tstack"></div></div>
      <div class="tpane" data-p="options"><div id="optBox" class="tstack"></div></div>
      <div class="tpane" data-p="log">
        <div class="row" id="logBar"></div>
        <div class="log" id="log" style="height:55vh"></div>
        <label class="hint"><input type="checkbox" id="logRawCb"> Show raw bytes</label>
      </div>
    </div>
  </div>
</div>
<div id="kbd"><div class="kbbar"><span class="hint" data-h><b style="color:var(--accent)">DEMO</b> · rough preview sound, not the real AX-Edge · play with mouse or keys A–L (Z/X = octave)</span><div class="spacer"></div><button id="kbDown">‹ oct</button><span id="kbOct" class="hint"></span><button id="kbUp">oct ›</button></div><div id="keys"></div></div>
<div class="toast" id="toast"></div>
<div id="undoBubble" role="status" aria-live="polite"></div>
<div id="tour" role="dialog" aria-modal="true" aria-labelledby="tourTitle"><div id="tourHole"></div><svg id="tourArrow"><path id="tourLine"/><path id="tourHead"/></svg><div id="tourBox"><h3 id="tourTitle"></h3><p id="tourText"></p><div class="tfoot"><div class="dots" id="tourDots"></div><button class="ghost" id="tourSkip">Skip</button><button class="primary" id="tourNext">Next</button></div></div></div>
<div id="scrim"></div>
<div class="modal" id="unsavedModal"><div class="box ubox" id="unsavedBox">
  <div class="bb"><h3 style="margin:0 0 8px">Unsaved changes</h3><div id="unsavedText" class="hint" style="font-size:14px"></div>
  <div class="ubtns"><button class="primary" id="unSave">Save and switch</button><button id="unDiscard">Discard changes</button><button class="ghost" id="unCancel">Stay here</button></div></div>
</div></div>

<nav id="bnav">
  <button data-b="play"><svg viewBox="0 0 24 24"><rect x="3.5" y="3.5" width="17" height="17" rx="3"/><path d="M12 3.5v17M3.5 12h17" opacity=".45"/><circle cx="15.5" cy="8.5" r="2.4" fill="currentColor"/></svg><span>Play</span></button>
  <button data-b="program" class="on"><svg viewBox="0 0 24 24"><path d="M5 4v16M12 4v16M19 4v16"/><circle cx="5" cy="14" r="2.3"/><circle cx="12" cy="8" r="2.3"/><circle cx="19" cy="16" r="2.3"/></svg><span>Sound</span></button>
  <button data-b="system"><svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="8.5"/><path d="M3.5 12h17M12 3.5c2.6 2.6 2.6 14.4 0 17M12 3.5c-2.6 2.6-2.6 14.4 0 17"/></svg><span>Global</span></button>
  <button data-b="tools"><svg viewBox="0 0 24 24"><path d="M14.5 6.5a4 4 0 0 0-5.3 5.3L4 17l3 3 5.2-5.2a4 4 0 0 0 5.3-5.3l-2.4 2.4-2.4-.6-.6-2.4z"/></svg><span>Tools</span></button>
</nav>

<script type="application/json" id="lang-keys">["Programs","Undo","Undo (⌘Z)","Redo","Redo (⇧⌘Z)","Follow preset changes from another MIDI device","Connection, backup, MIDI log","Bluetooth pairing","Save","▶ Demo","Connect","Not connected","Search programs…","All","★ Favorites","Jump to a category","Connect your AX-Edge","Connect it to this Mac with a USB cable, then press \u003cb>Connect\u003c/b>.\u003cbr>Chrome will ask to allow MIDI access: say yes.","Turn the keytar on, tap \u003cb>Pair over Bluetooth\u003c/b> and pick AX-Edge from the list.\u003cbr>It connects by itself after that.","Pair over Bluetooth","Connect keytar","▶ Try with a simulated keytar","Play","Program","Global settings","Previous program","Next program","Program {0}","Add to favorites","Remove from favorites","Loading program","Hold the saved and edited versions side by side: click to hear the saved version, click again to go back to your edits","Throw away changes and reload this program from the keytar","Revert","Save to program","Volume","Tempo","Tip: click a tone name to browse sounds; changes play live on the keytar.","Choose tone","Search 1,296 tones… (e.g. saw lead, piano, pad)","Done","Close","When another MIDI device (a pedalboard, amp modeler, DAW…) changes preset, the keytar switches program to match.","Enabled","Listen to device","Channel","Mode","Same number (+offset)","Custom map","Incoming preset N →","keytar program N +","Incoming preset \u0023 (1–128)","Keytar program","+ Add row","Test (demo)","Pretend a pedal sent preset","Send","Last received","Tools","AX-Edge input","AX-Edge output","Connection check","Opens the list of nearby Bluetooth MIDI devices.","Set up MIDI Link","Lets another MIDI device switch the keytar's programs.","Now:","on","Stuck note?","Stop all notes","Silences any note that keeps ringing.","Advanced","Device ID","Default 17 (10H). Auto-detected on connect.","Model ID","00 00 00 52 (default)","00 00 77 (alternate)","Program change via","SysEx (Setup block)","PC channel","Re-read program names from keytar","Reset simulated keytar","Demo saves are kept in this browser.","Find a setting or tip…","Find a setting or tip","Show the tour again","Show raw bytes","\u003cb style=\"color:var(--accent)\">DEMO\u003c/b> · rough preview sound, not the real AX-Edge · play with mouse or keys A–L (Z/X = octave)","‹ oct","oct ›","Skip","Next","Unsaved changes","Save and switch","Discard changes","Stay here","Sound","Global","This browser has no Web MIDI. Open this file in \u003cb>Google Chrome\u003c/b> or Edge.","MIDI access was blocked ({0!}). Click the icon in the address bar to allow MIDI, then try again.","Keytar disconnected","No AX-Edge found","No keytar yet. Tap \u003cb>Pair over Bluetooth\u003c/b>, choose AX-Edge, then come back.","No AX-Edge MIDI port found. Check the USB cable and that the keytar is on, or pick the ports in \u003cb>Tools › Connection\u003c/b>.\u003cbr>(Bluetooth: pair it in \u003ci>Audio MIDI Setup → MIDI Studio → Bluetooth\u003c/i> first.)","Talking to keytar…","Keytar not answering","The keytar is connected but didn't answer the editor.","Run connection check","DEMO · {0}","simulated keytar","Connected: {0!}","Unsaved changes were dropped: program changed on the keytar","Connect the keytar first","All notes stopped","The keytar didn't answer. Check the connection, then pick the program again.","Reading program names… {0}/320","You haven't backed up this keytar yet. Saving overwrites program {0}.\n\nOK saves anyway. Cancel opens Tools › Backup.","Saved to program {0}","Sent save, but the keytar did not confirm. Check the MIDI log.","Double-click to reset","Vocoder on/off","Voice mix","Synth level","Mic sens","Output","Clarity","Envelope","Clearer words: turn up Voice mix to blend in your dry voice, set Clarity (mic high-pass) to about 2.5–5 kHz to bring back the S and T sounds, use the Sharp envelope, and pull Synth level down a little if it buries the voice. Keep Mic sens just below where it gets noisy.","Vocoder","Settings","User tone {0}","Unknown tone","Poly","Mono","{0} on every layer. Save to keep it.","Voice","Layers are set differently (or follow their tone). See each layer card.","mixed","Loading…","Layer on/off","Layer {0}","Click to choose a tone","‹ prev","next ›","Pan","Octave","Brightness","Resonance","Attack","Decay","Release","Glide","Glide time","Effects","Chorus","Reverb","Key range","to","More","Legato","Unison","Bend range","Transpose","Fine tune","Velocity","Vib rate","Vib depth","Vib delay","Responds to","Ribbon","Ribbon press","Modulation bar","Assignable knob","Pedal","Aftertouch","Arpeggio","Off","Copies tone, sound edits, key range, EQ and effect onto the other layer. Undo with ⌘Z.","Copy","Copy layer to","Hearing the saved version","● Unsaved changes","This is your only favorite","Favorite","Arrows step through favorites only","‹ › arrows step through favorites only","No favorites yet. Use the ★ next to a program to add one.","No programs match.","Layer {0} tone","All tones","No tones match.","— choose —","Preset {0} on ch {1} → keytar program {2}","Preset {0} on ch {1} (no mapping)","MIDI Link: program {0}","Any channel","Reset the simulated keytar to its factory programs?","Mono/Poly","Program down","Program up","Octave down","Octave up","Transpose down","Transpose up","Chorus on/off","Reverb on/off","EQ on/off","Comp on/off","IFX on/off","Arp on/off","Arp hold","Unison on/off","Bend mode","Start/Stop","Tap tempo","Bend down","Bend up","Part fade 1","Part fade 2","Pitch bend","Tone","On","Sharp","Soft","Long","System","Light","Medium","Heavy","Latch","Momentary","Standard","Reverse","Single","Limit","Full","Normal","Custom","Up","Down","Up & down","Random","Note order","Shared by every program set to use the system chorus/delay, including program {0}.","Shared by every program set to use the system reverb, including program {0}.","Shared by every program set to use the system chorus/delay.","Shared by every program set to use the system reverb.","Program {0} doesn't use this one: it has its own chorus/delay, which is {1}. Switching this off won't change what you hear on that program.","Program {0} doesn't use this one: it has its own reverb, which is {1}. Switching this off won't change what you hear on that program.","Turn off program {0}'s own","Program {0}: chorus/delay off. Save the program to keep it.","Program {0}: reverb off. Save the program to keep it.","Make program {0} use this one","Save the program to keep it","This program","System (all programs)","Effect used","Editing the system effect, shared by every program set to System.","Editing program {0}'s own chorus/delay. Press Save to keep it.","Editing program {0}'s own reverb. Press Save to keep it.","Type","Level","Send to reverb","Show named only","Show all 20 slots","Type parameters (raw values)","Raw values as the keytar stores them. Roland doesn't publish which slot is which on the AX-Edge, so the names may not match exactly. To confirm one, change it on the keytar and watch which number moves.","Connect the keytar (or start the demo) to see its global settings.","Chorus / Delay","General","Master tune","Key shift","System tempo","Tempo from","Scale tune","Mic noise suppressor","Threshold","Keyboard","Velocity curve","Curve offset","Neck buttons S1–S7","Bar, ribbon, knob and pedal","Press","Slide sideways","Press harder","Turn","Polarity","If the pedal works backwards, switch the polarity.","These are the system defaults. A program can use its own in {0} › Controllers.","Channels","Basic channel","Layer 1 uses this channel. Layers 2 to 4 use the next three.","Program change ch","Another device can switch programs on this channel.","Switching programs","Receive prog change","Receive bank select","Send prog change","Send bank select","External keyboard","Remote keyboard","Turn on to play the keytar's sounds from another MIDI keyboard.","Control sources","Four MIDI controls that sounds and effects can react to.","Control source","Control {0}","Master EQ","Drag a numbered dot sideways for frequency, up or down for gain. Graphs show the settings, not the live sound. Curve shapes are approximate.","Graphs show the settings, not the live sound. Curve shapes are approximate.","Input gain","Low","Mid","High","Mid {0}","Gain","Frequency","Master compressor","Low / mid split","Mid / high split","These apply to every program.","How to keep them after a restart","Chorus send","Reverb send","Effect","Effect on/off","{0!} settings","Thru: no effect. Pick an effect type above.","Let a controller move this effect live. Source is the controller (CC number, bend, aftertouch, or the system control knobs); Sens is how far it moves the target.","Sens","Real-time control","Layers","EQ","Controllers","Layer setup","EQ & comp","Chorus & reverb","EQ is off","Level out","Level in (dB)","Turned down (dB)","loud","Low band","Mid band","High band","All bands","Ratio","Knee","Output gain","Mixed","The bands have different settings for {0!}. Each stays as it is until you move its control, which sets all three.","Every control here sets all three bands.","Adjust low, mid and high together","Settings from","Layer {0} effect","Tone's own effect (built into {0!})","Thru (no effect)","The program's own on/off is ignored while a layer uses its tone's effect. Turning it off here switches the layer to Custom with the effect off.","Pick an effect type for layer {0} below","Insert effect (IFX)","{0} · layers {1}","{0} · no layers sent to it","{0!} · from Global settings","{0!} · this program's own","This program uses the system chorus/delay, so this switch is the same one as in Global settings and affects every program set to System.","This program uses the system reverb, so this switch is the same one as in Global settings and affects every program set to System.","This program uses its own chorus/delay, so the one in Global settings does not affect it.","This program uses its own reverb, so the one in Global settings does not affect it.","Effects in this program","1 effect is on. Any of these can add an echo; turn off the ones you don't want.","{0} effects are on. Any of these can add an echo; turn off the ones you don't want.","Every effect in this program is off.","{0} on/off","{0} · layer off","{0} more not in use","{0!}. Pressing it on the keytar flips that effect, so it can come back on by itself (change it in {1} › Controllers).","Turn every effect off","…and reverb too","Turn every effect and reverb off","Delay, chorus and layer effects off. Reverb left on.","Every effect off","Check the keytar again","Effects match the keytar","Updated from the keytar","Tone's own effect","Layer effect (MFX)","Effect source","Layer {0} effect off","This layer plays the effect built into its tone (often a delay). Its settings can't be edited, and the keytar ignores this program's effect switch while it's used. Turn it off here, or choose Custom to pick your own effect.","One extra effect shared by the layers you route to it, applied after each layer's own effect.","Layers sent to IFX","Effect parameter names come from Roland's Parameter Guide. The keytar's own display may round some values slightly differently.","Width (Q)","Each layer has its own 3-band EQ, before the effects. Drag a numbered dot sideways for frequency, up or down for gain. The graph shows the settings, not the live sound, and its shape is approximate.","Hold","Pattern","Note length","Gate time","Octave range","Shuffle","Amount","On every","Speed follows the tempo ({0} BPM, set at the top).","Layers that arpeggiate","Only the layers switched on here play the arpeggio; the others play normally.","Portamento","Portamento button","Hold button","Unison button","Octave − button","Octave + button","Program − button","Program + button","Octave −","Octave +","Program −","Program +","Back of the neck","Front of the neck, near the keys","Front of the neck, near the tip","The raised bar on the neck. Press it down.","The flat strip beside the modulation bar.","On the edge of the neck, beside Master Volume.","A pedal plugged into the PEDAL jack.","Pressing harder on keys you are holding.","Latch: each press switches it on or off. Momentary: on only while held down.","Front of the neck","Where the controls are","Tap a part to jump to its setting.","Using the Global settings value. Switch to This program to set it just for this program.","Control sources 1–4","Used when Global settings › MIDI › Control source is set to Program.","Ribbon, slide","Ribbon, press","Which layers respond","Lit: the layer reacts to that control. Aftertouch means pressing harder on keys you are holding.","Prog change","Bank select","Poly aftertouch","Ch aftertouch","Modulation","Expression","Scale","Key","MIDI out (master keyboard)","Voice assign","Voice reserve","Key & velocity zone","Keys","Fade low","Fade high","Velocity low","Velocity high","Vel fade low","Vel fade high","Receives","Less common settings for each layer. Everything here is saved with the program.","Name","Setting","Pad","{0} · {1}","{0} → {1}","{0!} ({1})","and {0} more changes","Undid: {0}","Redid: {0}","{0} source","{0} mode","Control {0} sens","Control {0} target","{0} threshold","{0} ratio","{0} attack","{0} release","{0} knee","{0} output gain","{0} gain","{0} frequency","{0} width","Scale tune {0}","Receive {0}","Layer {0} voice reserve","Layer {0} EQ","Ribbon slide","Pedal polarity","Use tone's own effect","Scale key","Vibrato rate","Vibrato depth","Vibrato delay","Lowest key","Highest key","Velocity fade low","Velocity fade high","Volume knob","MIDI out","MIDI out {0}","On/off","Shuffle on every","Noise suppressor","Velocity curve offset","Global chorus/delay","Global reverb","Insert effect","Chorus/delay","Knob","Buttons","Only layer {0} is playing. Tap Solo again to hear them all.","Hear only this layer. Not saved.","Voice on every layer","Copy layer {0} to layer {1}","Layer {0} copied to layer {1}","Copied","Still reading program names. Try again in a moment.","Backup cancelled","Backup saved","Backup saved, but {0} items did not answer","This overwrites {0} on the keytar with the backup from {1}. It can't be undone unless you have another backup. Continue?","1 program","{0} programs","the global settings","Restore stopped part-way","Restore finished","Load \"{0!}\"","\"{0!}\" loaded. Press Save to keep it in program {1}.","Put program {0} back the way it was before your last save ({1})?","Program {0} restored","Using the simulated keytar (demo mode).","This browser has no Web MIDI.","Open the editor in Google Chrome or Microsoft Edge.","MIDI access allowed (with SysEx).","MIDI access was blocked.","Click the icon at the right of the address bar, allow MIDI devices, then reload the page.","No MIDI devices at all.","Check the USB cable and that the keytar is on. Try another USB port or cable (some are charge-only). For Bluetooth, pair it in Audio MIDI Setup › MIDI Studio › Bluetooth first.","MIDI ports: {0} / {1}.","no inputs","no outputs","No port is named AX-Edge. If the keytar shows up under another name, pick it in the Connection settings above.","No input/output port chosen for the keytar.","Pick the AX-Edge ports in the Connection settings above.","Using input \"{0!}\" and output \"{1!}\".","This looks like a Bluetooth connection.","Bluetooth MIDI works but is slower: backups take longer. USB is best for big jobs.","The keytar answered the identity request (Roland, device ID {0}).","No answer to the MIDI identity request.","Not a problem by itself if the next check passes.","The keytar does not answer editor (SysEx) requests.","Check Device ID in the Connection settings (default 17). Make sure no other app (Roland's editor, a DAW) is holding the port. Turn the keytar off and on.","The keytar answers editor requests (model ID {0}, device ID {1}).","Round trip: about {0} ms per request.","A bit slow. Bluetooth or a USB hub can cause this; editing still works.","Connection works, but the editor has not finished connecting.","Press Connect again.","Program change channel on the keytar: {0}.","With it Off, Bank Select + Program Change and MIDI Link cannot switch programs.","The keytar accepts program change and bank select.","The keytar ignores {0}.","program change and bank select","program change","The editor still switches programs over SysEx, but MIDI Link and \"Bank Select + Program Change\" mode need these on.","Turn them on","The editor sends program changes on Ch {0}, but the keytar listens on Ch {1}.","Use Ch {0}","All checks done.","Connection","Tips","Backup","Options","MIDI log","Copy results","Checking…","Finds out why the keytar isn't talking to the editor, and how to fix it.","Tip","Nothing matches. Try another word, such as “echo” or “tuning”.","Connect the keytar or start the demo first","This browser can't keep the screen on here","Theme","Dark","High contrast","Match device","Language","App language","Names printed on the keytar or shown on its screen stay in English.","Look","Match device follows the light or dark setting of your phone or computer.","Reduce motion","Turns off sliding, fading and shaking.","Playing and editing","Keep the screen on","Stops the screen from going dark while the editor is open. Uses more battery.","Start on","The screen that opens after connecting.","Switching with unsaved changes","What happens when you pick another program before saving.","Ask me","Discard them","Arrows step through","The ‹ › buttons beside the program name.","All programs","Favorites","Middle C is called","Brands number octaves differently. Roland uses C4.","Vibration","A short buzz with warnings.","Options reset","Reset options","Options stay on this device. They never change the keytar.","EZ Edge Editor is an independent app. It is not made, endorsed or supported by Roland Corporation. Roland and AX-Edge are trademarks of Roland Corporation.","Reading… {0}","Restoring… {0}","Cancel","Back up the whole keytar","Back up","Reads all 320 programs, your user tones and the global settings into one file, along with your favorites and set lists. Do this before you save anything to the real keytar. Takes a few minutes over USB.","Last backup: {0}","{0} failed","No backup yet.","That file is not an Edge Editor backup","Open backup file…","No backup is kept in this browser","Use last backup","Restore","Backup from {0}: {1}.","Program file from {0}: {1}.","{0} + global settings","Load into editor","One program","Loads it into program {0} in the editor so you can listen first. Nothing is written until you press Save.","Restore everything","Programs only","Global settings only","Export this program","Undo last save (program {0}, {1})","Undo last save","Export saves the program you are editing to a file you can share or load later. Undo last save puts back what a program held before your most recent save.","Everything","Edits","From keytar","Notes & CC","Resume","Pause","Clear","Nothing yet. Messages between the editor and the keytar show up here.","Program {0} has changes you haven't saved. Save them before going to {1!}?","Vibrato speed","Pitch (semitones)","Filter","Space","Shape","Vibrato","Pitch","Mix","Not available","Connect the keytar (or start the demo) to play with its sounds.","All on","Program list","Layer {0} effect: {1!}","{0} exact value","Not available on this layer","{0} to {1}","X (left–right)","Y (down–up)","Pad changes undone","Reset sound","Kept as an edit. Press Save to store it.","Keep as edit","Spring back when you let go","Tip: to put effect settings on the pad, set this layer's effect to Custom in Sound › Effects.","Drag on the pad while you play, or tap a number for exact values. Changes are live and reset when you change program, unless you press Keep as edit.","Changes discarded","Fine adjust","Type a value","Down one step","Up one step","Reset","Look again","Assignable Control knob","Master Volume knob","Ch {0}","Target {0}","Equal","Just major","Just minor","Pythagorean","Meantone","Arabic","Plug the keytar into this computer with a USB cable, turn it on, then press \u003cb>Connect keytar\u003c/b>.\u003cbr>When the browser asks to allow MIDI devices, choose Allow.","No AX-Edge MIDI port found. Check the USB cable and that the keytar is on, or pick the ports in \u003cb>Tools › Connection\u003c/b>.\u003cbr>(Using Bluetooth? Follow the steps under \u003cb>Connect over Bluetooth on a Mac\u003c/b> first.)","Connect over Bluetooth on a Mac","On Windows, use a USB cable.","Help and privacy","An independent editor, not made or endorsed by Roland Corporation.","Pick the simulated keytar to look around.","Close EZ Edge Editor on your iPhone or iPad, so it isn't using the keytar's Bluetooth.","On the keytar, press MENU/WRITE, choose SYSTEM, and set Bluetooth to ON.","On the Mac, open \u003cb>Audio MIDI Setup\u003c/b> and choose \u003cb>Window › Show MIDI Studio\u003c/b>.","Click \u003cb>Configure Bluetooth\u003c/b> in the toolbar, then \u003cb>Connect\u003c/b> next to the keytar.","Come back to this page in Chrome or Edge and press \u003cb>Connect keytar\u003c/b>.","On iPhone or iPad, use the \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">free app\u003c/a>.","Browsers on iPhone and iPad can't reach MIDI devices. To edit a real keytar here, get the \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">free app\u003c/a>. The simulated keytar works in this browser.","This browser can't reach MIDI devices. Open this page in \u003cb>Google Chrome\u003c/b> or \u003cb>Microsoft Edge\u003c/b> to connect your keytar. The simulated keytar works in any browser.","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Use the USB COMPUTER port. No driver is needed. It's the faster choice for backups.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>On the keytar, press MENU/WRITE, choose SYSTEM, and set Bluetooth to ON. On a Mac, pair it in Audio MIDI Setup › MIDI Studio › Bluetooth. On an iPhone or iPad, pair from inside the EZ Edge Editor app.\u003c/dd>\u003c/dl> \u003cp>Both carry MIDI only, not sound. To hear the keytar you still need headphones, an amp or a mixer.\u003c/p>","Using this app","Shortcuts worth knowing","\u003cdl>\u003cdt>Fine steps\u003c/dt>\u003cdd>Tap the number beside a slider for − and + buttons. Hold one down to keep moving. On Play you can also type a value there.\u003c/dd> \u003cdt>Solo\u003c/dt>\u003cdd>Plays one layer by itself while you work on it. It is never saved.\u003c/dd> \u003cdt>A/B\u003c/dt>\u003cdd>Switches between your edits and the saved version, so you can compare them.\u003c/dd> \u003cdt>Favorites\u003c/dt>\u003cdd>Tap the star beside a program's name. In the program list, open Favorites to make the ‹ › arrows step through only those.\u003c/dd> \u003cdt>Stuck note\u003c/dt>\u003cdd>Stop all notes is on the Play screen and in Tools › Connection.\u003c/dd>\u003c/dl>","Open the layers","Controls on the neck","Buttons S1 to S7","\u003cp>Seven buttons on the neck are numbered S1 to S7. This is what they do unless you change them:\u003c/p> \u003cdl>\u003cdt>S1\u003c/dt>\u003cdd>\u003cb>Portamento.\u003c/b> Notes glide into each other. Press for on, press again for off.\u003c/dd> \u003cdt>S2\u003c/dt>\u003cdd>\u003cb>Hold.\u003c/b> Notes keep ringing while you hold it down, like a piano's sustain pedal.\u003c/dd> \u003cdt>S3\u003c/dt>\u003cdd>\u003cb>Unison.\u003c/b> Thickens layer 1 by stacking slightly detuned copies of it.\u003c/dd> \u003cdt>S4, S5\u003c/dt>\u003cdd>\u003cb>Octave − and +.\u003c/b> Up to 3 octaves each way. Press both together to go back to normal.\u003c/dd> \u003cdt>S6, S7\u003c/dt>\u003cdd>\u003cb>Program − and +.\u003c/b> Previous or next program. With Favorite on, they step through your favorites instead.\u003c/dd>\u003c/dl> \u003cp>S1 to S3 are on the back of the neck, under your fingers. S4 to S7 are on the front.\u003c/p>","See the button settings","Modulation bar and ribbon","\u003cdl>\u003cdt>Bar\u003c/dt>\u003cdd>The raised bar. Press it down, harder for more. It normally adds vibrato.\u003c/dd> \u003cdt>Ribbon\u003c/dt>\u003cdd>The flat strip beside the bar. It senses two things: \u003cb>sliding\u003c/b> left or right, which normally bends the pitch, and \u003cb>pressing\u003c/b> harder, which normally adds vibrato.\u003c/dd>\u003c/dl> \u003cp>The two ribbon movements have separate settings. If you bend by accident when you only want to press, set \u003cb>Slide sideways\u003c/b> to Off.\u003c/p>","See the bar and ribbon settings","Knob and pedal","\u003cp>The \u003cb>Assignable Control\u003c/b> knob is on the edge of the neck, beside Master Volume. You choose what it does. A common choice is Cutoff (CC74), which makes the sound darker.\u003c/p> \u003cp>The knob doesn't spring back. If a program sounds dull or odd, check whether the knob was left turned up, and turn it back to 0.\u003c/p> \u003cp>A \u003cb>pedal\u003c/b> plugged into the PEDAL jack can do the same jobs. If it works backwards, switch its polarity.\u003c/p>","See the knob setting","See the pedal setting","Change what a control does","\u003col>\u003cli>Open \u003cb>Global › Controllers\u003c/b> and tap the control in the drawing.\u003c/li>\u003cli>Pick a function from its menu.\u003c/li>\u003cli>For a button, also pick how it behaves. \u003cb>Latch\u003c/b> switches on with one press and off with the next. \u003cb>Momentary\u003c/b> is on only while you hold it.\u003c/li>\u003cli>Play and try it. If it isn't right, undo is at the top of the screen.\u003c/li>\u003c/ol> \u003cp>Names with a CC number, such as Cutoff (CC74), are standard MIDI controls. The others, such as Tap tempo or Chorus on/off, are built into the keytar.\u003c/p>","Open Global controllers","One program, or every program","\u003cp>Each control can take its function from one of two places:\u003c/p> \u003cdl>\u003cdt>System\u003c/dt>\u003cdd>The setting in \u003cb>Global › Controllers\u003c/b>, shared by every program that uses it.\u003c/dd>\u003cdt>This program\u003c/dt>\u003cdd>A setting stored in the program, used only while that program is selected.\u003c/dd>\u003c/dl> \u003cp>You pick with the switch on each card in \u003cb>{P} › Controllers\u003c/b>. If you change a control in Global and nothing happens, the current program is probably using its own.\u003c/p>","Open this program's controllers","When a control does nothing","\u003cp>Check these in order:\u003c/p> \u003col>\u003cli>\u003cb>Its function.\u003c/b> It may be set to Off.\u003c/li>\u003cli>\u003cb>Where the function comes from.\u003c/b> The program may be using its own setting instead of the Global one.\u003c/li>\u003cli>\u003cb>Which layers respond.\u003c/b> Each layer can ignore each control. Lit squares mean the layer reacts.\u003c/li>\u003cli>\u003cb>The sound itself.\u003c/b> Some tones have little or no response to a given control. Try another program to compare.\u003c/li>\u003c/ol>","See which layers respond","How the keytar works","Programs, layers and tones","\u003cdl>\u003cdt>Tone\u003c/dt>\u003cdd>A single sound, such as one saw lead.\u003c/dd>\u003cdt>Layer\u003c/dt>\u003cdd>A slot that plays one tone, with its own level, pan and key range. Roland's manual calls it a part.\u003c/dd>\u003cdt>Program\u003c/dt>\u003cdd>All the layers together, plus effects, arpeggio and controller settings. This is what you pick on the keytar.\u003c/dd>\u003c/dl> \u003cp>There are 320 programs: ten categories of 32.\u003c/p>","What gets saved, and where","\u003cp>\u003cb>Program changes\u003c/b> are heard right away but are lost when you switch programs or turn the keytar off, unless you press \u003cb>Save\u003c/b>. Saving replaces what was in that program.\u003c/p> \u003cp>\u003cb>Global changes\u003c/b> also apply right away, and Save doesn't cover them. To keep them after a restart, use the keytar's own buttons:\u003c/p> \u003col>\u003cli>Press MENU/WRITE, choose SYSTEM and press ENTER.\u003c/li>\u003cli>Hold SHIFT and press MENU/WRITE.\u003c/li>\u003cli>Press ENTER to confirm.\u003c/li>\u003c/ol> \u003cp>For chorus, reverb, master EQ and compressor, choose SYSTEM EFFECT in step 1 instead.\u003c/p>","Open Backup","Connect by USB or Bluetooth","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Use the USB COMPUTER port. No driver is needed. It's the faster choice for backups.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>On the keytar, press MENU/WRITE, choose SYSTEM, and set Bluetooth to ON. Then pair from inside the app, not from your phone's Bluetooth settings.\u003c/dd>\u003c/dl> \u003cp>Both carry MIDI only, not sound. To hear the keytar you still need headphones, an amp or a mixer.\u003c/p>","Open Connection","Use it with other MIDI gear","\u003cul>\u003cli>\u003cb>Layer channels.\u003c/b> Layers 1 to 4 use four channels in a row, starting at the Basic channel. If that is 1, layer 1 is on channel 1, layer 2 on channel 2, and so on.\u003c/li> \u003cli>\u003cb>Switching programs from another device.\u003c/b> The keytar listens on its Program change channel. Set it to Off to ignore them.\u003c/li> \u003cli>\u003cb>Playing another synth.\u003c/b> In {P} › Layer setup, open MIDI out for a layer and set Send to MKB (master keyboard). That layer then controls the other device, with its own channel, bank and program.\u003c/li>\u003c/ul>","Open MIDI settings","Open Layer setup","Vocoder and microphone","\u003col>\u003cli>Plug a \u003cb>dynamic\u003c/b> microphone into MIC INPUT on the keytar. Condenser microphones aren't supported.\u003c/li>\u003cli>Set the MIC INPUT volume knob to about the middle.\u003c/li>\u003cli>Pick a program from the Vocoder/Voice category. Names that start with “Voc:” are ready to use.\u003c/li>\u003cli>Hold keys and speak or sing. The keys set the pitch.\u003c/li>\u003c/ol> \u003cp>If it picks up the room around you, turn on the mic noise suppressor in Global › General.\u003c/p>","Open Vocoder","Open noise suppressor","Handy buttons on the keytar","\u003cdl>\u003cdt>Lock\u003c/dt>\u003cdd>Hold LOCK until it lights. The panel buttons stop working so you can't change sounds by accident. The neck still works. Hold it again to unlock.\u003c/dd> \u003cdt>Favorites\u003c/dt>\u003cdd>Hold FAVORITE ON and press 0 to 9 to store the current program. After that, turn FAVORITE on and press the number.\u003c/dd> \u003cdt>Battery\u003c/dt>\u003cdd>Hold SHIFT and press FAVORITE BANK to see the charge.\u003c/dd> \u003cdt>Auto Off\u003c/dt>\u003cdd>The keytar can turn itself off when you stop playing. Change that in MENU › SYSTEM › Auto Off.\u003c/dd>\u003c/dl>","All 320 programs, grouped by category. Pick one and the keytar switches to it. Star the ones you use most.","Shape the program you picked: five layers, each with its own tone, plus effects, EQ, arpeggio and vocoder.","You hear every change right away, but it only stays on the keytar once you press Save. Undo and redo are at the top of the screen.","Drag on the pad to move two settings at once while you play, or tap a number below it for exact values. The arrows at the top change program.","Settings for the whole keytar: tuning, master EQ, shared reverb, controllers and MIDI.","Back up your keytar here before you save over anything. Tips explain what the knobs and buttons do and can find any setting. The connection check helps if it won't connect.","Check the USB cable and that the keytar is on. Try another USB port or cable (some are charge-only). For Bluetooth on a Mac, pair it in Audio MIDI Setup › MIDI Studio › Bluetooth first.","16th","8th","Control {0} source","Simulated AX-Edge","Light theme","Arrange programs","Swap","Insert","“{0!}” is picked. Tap where it should go.","Tap two programs to swap their places. Or drag one by its handle.","Tap a program, then the slot to copy it into.","Tap a program, then the slot to move it to. The ones in between shift.","{0} slots change. Nothing is written yet.","Write to keytar","Undo last arrange","Writing to the keytar. Keep it switched on.","Leave without writing?","The new order has not been sent to the keytar yet.","Leave","Keep arranging","Save or discard the changes to this program first","Write the new order?","{0} programs on the keytar will be overwritten. Favorites and set lists follow their programs. You can undo this afterwards.","The keytar stopped answering. Nothing was changed.","New order written and checked","Not everything was confirmed","The keytar did not confirm these programs: {0!}. Check them, or open Arrange again and press Undo last arrange.","{0} programs go back to what they held on {1}. Changes saved to them since then are lost.","The keytar did not confirm everything. Try Undo last arrange again.","Programs are back where they were","List","New set list…","New set list","Add programs","Set list options","Rename","Delete set list","‹ › arrows step through this list","Arrows step through this list","Remove","This set list is empty. Press Add programs, then tap the ones you want in the order you play them.","That is the only program in this set list","Added to “{0!}”","User tones","Edit tone…","Edit tone","Reading user tones…","Import from ZENOLOGY…","Read again","Undo last tone save","{0} of 256 slots used","No user tones yet. Import some, or make one with Edit tone in a layer's More menu.","The keytar didn't send its user tones","User tone {0} goes back to what it held before.","User tone {0} restored","The keytar did not confirm the tone. Check the MIDI log.","The keytar didn't send this tone. Try again.","Reading the tone…","Tone name","Keep the changes to this tone?","They are lost when you pick another program, unless you save them as a user tone.","Save as user tone…","Keep editing","Save tone","The keytar has 256 slots for your own tones. Any program can use them.","Empty","Save as user tone {0}","Replace user tone {0}","Replace this tone?","Replace","User tone {0} holds “{1!}”. Programs that use it will play the new sound.","Saving…","Saved as user tone {0}. Save the program too, so this layer keeps using it.","Import tones","From:","Search tones…","Select all","Select none","Listen","Stop","Listen plays a tone on layer {0} for now, without saving it.","Import 1 tone","Import {0} tones","Importing… {0}","Only {0} user slots are free.","{0} user slots are free. Imported tones go into the first ones.","Can't be used on the AX-Edge","Uses an expansion wave, may sound different","That is not a ZENOLOGY tone file (.svz or .bin)","There are no tones in that file","{0} tones could not be confirmed. Check them before you play.","{0} tones imported to the user tones","Tone imported to the user tones","1 user tone","{0} user tones","{0} programs + {1} user tones","User tones only","Restore finished, but {0} items could not be confirmed","Tone and ZENOLOGY data maps: ax-edge-editor by Kryštof Andráš, © 2026, used under the MIT License.","Search waves…","Wave bank","Reading the list of waves…","The keytar didn't send its wave names. Pick a wave by number instead.","Wave number","Partial","Partial {0}","Partials {0}","Partial {0} on/off","Partial {0} level","This partial shapes partial {0}, so some of its own settings have no effect. Change that in Whole tone.","Copy, swap or reset this partial","Copy to","More settings","Wave","Control","Whole tone","Pitch envelope","Filter envelope","Level envelope","key released","An LFO moves a setting up and down by itself: vibrato, wah or tremolo.","Step curves","Step {0}","Steps","Drag the corners. Left to right are the keys, bottom to top is how hard they are played.","All partials","Let a controller move this partial while you play. Each source can move up to four settings.","Combine partials","The second partial of a pair can shape the first one for metallic or harder sounds.","This layer plays its own effect, not the tone's, so changes here are not heard.","Use the tone's effect","Partials with their output set to MFX go through this effect.","Saw","Square","Triangle","Sine","Ramp","Triangle {0}","Sine {0}","Low-pass","Low-pass {0}","Band-pass","High-pass","Peak","Saw up","Saw down","Trapezoid","Sample & hold","Chaos","Vintage sine","Sync","Ring","Cross mod","Cross mod {0}","Below","Above","Both sides","All keys","Category","Note priority","Stretch tuning","Analog feel","Unison voices","Unison detune","Legato retrigger interval","Glide mode","Glide type","Glide starts from","Glide curve","Bend up, fine","Bend down, fine","Soft pedal level","Soft pedal tone","Simple envelope (ADSR)","Ring level","Cross mod depth","Lock oscillator phase","Switch partials by velocity","Fade curve","Source","Wave group","Wave (left)","Wave (right)","Waveform","Invert wave","Sync wave","Wave gain","Pulse width","Pulse width by LFO","Detune","Key click","Fat","Oscillator level","FXM (frequency modulation)","FXM color","FXM depth","Note delay mode","Note delay follows tempo","Note delay","Wave follows tempo","Random pitch","Follow the keys","Vibrato amount","Stereo detune","Envelope amount","Envelope amount, fine","Envelope by velocity","Attack by velocity","Release by velocity","Envelope time follows the keys","Envelope velocity curve","Envelope mode","LFO restarts the envelope","Time {0}","Level {0}","Start level","End level","Sustain","Filter model","Filter type","VCF type","Slope","Low cut","Cutoff","Cutoff by velocity","Follow the keys from","Resonance by velocity","Level by velocity","Level across the keys","Starting at key","Direction","Pan follows the keys","Random pan","Alternating pan","Stereo width","Follow tempo","Rate","Rate variation","Offset","Delay","Delay follows the keys","Fade mode","Fade time","Restart on every key","To pitch","To filter","To level","To pan","Start phase","Low gain","Mid gain","High gain","Low frequency","Mid frequency","High frequency","Mid width","Ring freely above key","Free ring decay","Redamper","Target","Lock LFOs together","Pitch drift","Pitch drift cycle","Condition (aging)","Pitch drop","Filter gain correction","Make your own tones","\u003col>\u003cli>Open \u003cb>More\u003c/b> on a layer and press \u003cb>Edit tone…\u003c/b>\u003c/li>\u003cli>A tone mixes up to four \u003cb>partials\u003c/b>. Pick one, choose its wave, then shape it with Filter and Level. You hear every change right away.\u003c/li>\u003cli>Press \u003cb>Save\u003c/b> and choose a slot. The keytar has 256 for your own tones.\u003c/li>\u003cli>Save the program too, so the layer keeps using the new tone.\u003c/li>\u003c/ol> \u003cp>Your tones are under \u003cb>User tones\u003c/b> in the tone list. You can also import tones made in Roland's ZENOLOGY there (.svz and .bin files).\u003c/p>","Rearrange programs, make set lists","\u003cdl>\u003cdt>Arrange\u003c/dt>\u003cdd>The button with two arrows above the program list lets you swap, copy or move programs. Nothing is written until you press Write to keytar, and you can undo it afterwards.\u003c/dd> \u003cdt>Set lists\u003c/dt>\u003cdd>In the program list, open Favorites and pick New set list… from the menu. Add programs in the order you play them, then let the ‹ › arrows step through them.\u003c/dd>\u003c/dl>","Open the program list","EZ Edge Editor is open source under the MIT License. Source code: github.com/jetpackjuggler/ez-edge-editor","Add tones made in Roland's ZENOLOGY, as .svz or .bin files. You pick which ones to import and can listen to them first.","To make a file, use ZENOLOGY's Export for Hardware function. Sounds made with a Model Expansion can't be exported.","Choose a file…","Try example tones","Example tones","To play one, open the tone list on a layer and choose User tones.","Simple mode","Play, Sound and Global show just a few big sliders and buttons. Nothing is lost: turn it off to see every control again.","Simple mode is off. It's in Tools › Options.","Show all controls","Start over","Surprise me","KEY FEEL","Light plays loud with a soft touch. Heavy needs a firmer one.","Tuning","This takes the place of another effect in the program. Undo brings it back.","A few big sliders for the program you picked. Surprise me jumps to a random program and mixes up its sound. Undo takes you back.","Drag on the pad to change the sound while you play.","Transpose, tuning and key feel for the whole keytar.","Speed","Octaves","Keeps playing after you let go.","One of this program's tones also plays notes late. That is off until you change program.","Install app","Opens full screen from its own icon and works without internet.","Open the browser menu and choose \u003cb>Add to Home screen\u003c/b> or \u003cb>Install app\u003c/b>.","Plug the keytar into this phone or tablet with a USB cable, turn it on, then press \u003cb>Connect keytar\u003c/b>.\u003cbr>You may need a USB-C adapter. When the browser asks to allow MIDI devices, choose Allow.","Installed. Open it from its icon.","No AX-Edge MIDI port found. Check the USB cable and that the keytar is on, or pick the ports in \u003cb>Tools › Connection\u003c/b>."]</script>
<script type="application/json" id="lang-de">["Programme","Rückgängig","Rückgängig (⌘Z)","Wiederholen","Wiederholen (⇧⌘Z)","Preset-Wechseln eines anderen MIDI-Geräts folgen","Verbindung, Backup, MIDI-Protokoll","Bluetooth-Kopplung","Speichern","▶ Demo","Verbinden","Nicht verbunden","Programme suchen…","Alle","★ Favoriten","Zu einer Kategorie springen","AX-Edge verbinden","Verbinde es per USB-Kabel mit diesem Mac und klicke auf \u003cb>Verbinden\u003c/b>.\u003cbr>Chrome fragt nach dem MIDI-Zugriff: bitte erlauben.","Schalte das Keytar ein, tippe auf \u003cb>Über Bluetooth koppeln\u003c/b> und wähle AX-Edge aus der Liste.\u003cbr>Danach verbindet es sich von selbst.","Über Bluetooth koppeln","Keytar verbinden","▶ Mit simuliertem Keytar testen","Spielen","Programm","Globale Einstellungen","Vorheriges Programm","Nächstes Programm","Programm {0}","Zu Favoriten hinzufügen","Aus Favoriten entfernen","Programm wird geladen","Gespeicherte und bearbeitete Version vergleichen: einmal klicken für die gespeicherte, noch einmal für deine Änderungen","Änderungen verwerfen und dieses Programm neu vom Keytar laden","Zurücksetzen","Ins Programm speichern","Lautstärke","Tempo","Tipp: Klicke auf einen Tone-Namen, um Klänge zu durchsuchen; Änderungen sind sofort auf dem Keytar zu hören.","Tone wählen","1.296 Tones durchsuchen… (z. B. saw lead, piano, pad)","Fertig","Schließen","Wechselt ein anderes MIDI-Gerät (Pedalboard, Amp-Modeler, DAW…) das Preset, wechselt das Keytar passend das Programm.","Aktiviert","Auf Gerät hören","Kanal","Modus","Gleiche Nummer (+ Versatz)","Eigene Zuordnung","Eingehendes Preset N →","Keytar-Programm N +","Eingehendes Preset (1–128)","Keytar-Programm","+ Zeile hinzufügen","Test (Demo)","So tun, als sende ein Pedal Preset","Senden","Zuletzt empfangen","Werkzeuge","AX-Edge-Eingang","AX-Edge-Ausgang","Verbindungstest","Öffnet die Liste der Bluetooth-MIDI-Geräte in der Nähe.","MIDI Link einrichten","Ein anderes MIDI-Gerät kann die Programme des Keytars umschalten.","Jetzt:","an","Hängender Ton?","Alle Noten stoppen","Beendet jede Note, die weiterklingt.","Erweitert","Geräte-ID","Standard 17 (10H). Wird beim Verbinden erkannt.","Modell-ID","00 00 00 52 (Standard)","00 00 77 (alternativ)","Programmwechsel über","SysEx (Setup-Block)","PC-Kanal","Programmnamen neu vom Keytar lesen","Simuliertes Keytar zurücksetzen","In der Demo Gespeichertes bleibt in diesem Browser.","Einstellung oder Tipp suchen…","Einstellung oder Tipp suchen","Tour noch einmal zeigen","Rohe Bytes anzeigen","\u003cb style=\"color:var(--accent)\">DEMO\u003c/b> · grobe Klangvorschau, nicht der echte AX-Edge · mit Maus oder Tasten A–L spielen (Z/X = Oktave)","‹ Okt","Okt ›","Überspringen","Weiter","Ungespeicherte Änderungen","Speichern und wechseln","Änderungen verwerfen","Hier bleiben","Klang","Global","Dieser Browser hat kein Web MIDI. Öffne diese Datei in \u003cb>Google Chrome\u003c/b> oder Edge.","Der MIDI-Zugriff wurde blockiert ({0}). Klicke auf das Symbol in der Adressleiste, erlaube MIDI und versuche es erneut.","Keytar getrennt","Kein AX-Edge gefunden","Noch kein Keytar. Tippe auf \u003cb>Über Bluetooth koppeln\u003c/b>, wähle AX-Edge und komm dann zurück.","Kein AX-Edge-MIDI-Port gefunden. Prüfe das USB-Kabel und ob das Keytar eingeschaltet ist, oder wähle die Ports unter \u003cb>Werkzeuge › Verbindung\u003c/b>.\u003cbr>(Bluetooth: zuerst im \u003ci>Audio-MIDI-Setup → MIDI-Studio → Bluetooth\u003c/i> koppeln.)","Verbindung zum Keytar…","Keytar antwortet nicht","Das Keytar ist verbunden, hat dem Editor aber nicht geantwortet.","Verbindungstest starten","DEMO · {0}","simuliertes Keytar","Verbunden: {0}","Ungespeicherte Änderungen verworfen: Programm am Keytar gewechselt","Verbinde zuerst das Keytar","Alle Noten gestoppt","Das Keytar hat nicht geantwortet. Prüfe die Verbindung und wähle das Programm noch einmal.","Programmnamen werden gelesen… {0}/320","Du hast von diesem Keytar noch kein Backup. Speichern überschreibt Programm {0}.\n\nOK speichert trotzdem. Abbrechen öffnet Werkzeuge › Backup.","In Programm {0} gespeichert","Gesendet, aber das Keytar hat das Speichern nicht bestätigt. Sieh im MIDI-Protokoll nach.","Doppelklick zum Zurücksetzen","Vocoder an/aus","Stimmanteil","Synth-Pegel","Mikro-Empf.","Ausgang","Klarheit","Hüllkurve","Für deutlichere Worte: Stimmanteil erhöhen, um deine trockene Stimme beizumischen, Klarheit (Hochpass des Mikrofons) auf etwa 2,5–5 kHz stellen, damit S und T zurückkommen, die Hüllkurve Scharf nutzen und Synth-Pegel etwas senken, wenn er die Stimme verdeckt. Mikro-Empf. knapp unter dem Punkt halten, an dem es rauscht.","Vocoder","Einstellungen","User-Tone {0}","Unbekannter Tone","Poly","Mono","{0} auf allen Layern. Zum Behalten speichern.","Stimme","Die Layer sind unterschiedlich eingestellt (oder folgen ihrem Tone). Siehe jede Layer-Karte.","gemischt","Lädt…","Layer an/aus","Layer {0}","Klicken, um einen Tone zu wählen","‹ zurück","weiter ›","Pan","Oktave","Helligkeit","Resonanz","Attack","Decay","Release","Glide","Glide-Zeit","Effekte","Chorus","Reverb","Tastenbereich","bis","Mehr","Legato","Unison","Bend-Bereich","Transponieren","Feinstimmung","Anschlag","Vib.-Rate","Vib.-Tiefe","Vib.-Delay","Reagiert auf","Ribbon","Ribbon-Druck","Modulationsleiste","Zuweisbarer Regler","Pedal","Aftertouch","Arpeggio","Aus","Kopiert Tone, Klangänderungen, Tastenbereich, EQ und Effekt auf den anderen Layer. Rückgängig mit ⌘Z.","Kopieren","Layer kopieren auf","Gespeicherte Version zu hören","● Ungespeicherte Änderungen","Das ist dein einziger Favorit","Favorit","Pfeile springen nur durch Favoriten","‹ › springen nur durch Favoriten","Noch keine Favoriten. Tippe auf den ★ neben einem Programm.","Kein passendes Programm.","Tone für Layer {0}","Alle Tones","Kein passender Tone.","— wählen —","Preset {0} auf Kanal {1} → Keytar-Programm {2}","Preset {0} auf Kanal {1} (keine Zuordnung)","MIDI Link: Programm {0}","Beliebiger Kanal","Das simulierte Keytar auf die Werksprogramme zurücksetzen?","Mono/Poly","Programm zurück","Programm vor","Oktave tiefer","Oktave höher","Transponieren tiefer","Transponieren höher","Chorus an/aus","Reverb an/aus","EQ an/aus","Kompressor an/aus","IFX an/aus","Arpeggio an/aus","Arpeggio halten","Unison an/aus","Bend-Modus","Start/Stopp","Tap-Tempo","Bend tiefer","Bend höher","Part-Fade 1","Part-Fade 2","Pitch Bend","Tone","An","Scharf","Weich","Lang","System","Leicht","Mittel","Schwer","Rastend","Tastend","Standard","Umgekehrt","Einzeln","Begrenzt","Voll","Normal","Eigener","Auf","Ab","Auf & ab","Zufall","Spielfolge","Gemeinsam genutzt von allen Programmen mit System-Chorus/Delay, auch von Programm {0}.","Gemeinsam genutzt von allen Programmen mit System-Reverb, auch von Programm {0}.","Gemeinsam genutzt von allen Programmen mit System-Chorus/Delay.","Gemeinsam genutzt von allen Programmen mit System-Reverb.","Programm {0} nutzt diesen Effekt nicht: Es hat ein eigenes Chorus/Delay (Status: {1}). Hier auszuschalten ändert an diesem Programm nichts.","Programm {0} nutzt diesen Effekt nicht: Es hat einen eigenen Reverb (Status: {1}). Hier auszuschalten ändert an diesem Programm nichts.","Eigenen Effekt von Programm {0} ausschalten","Programm {0}: Chorus/Delay aus. Zum Behalten das Programm speichern.","Programm {0}: Reverb aus. Zum Behalten das Programm speichern.","Programm {0} diesen Effekt nutzen lassen","Zum Behalten das Programm speichern","Dieses Programm","System (alle Programme)","Genutzter Effekt","Du bearbeitest den Systemeffekt, den alle auf System gestellten Programme teilen.","Du bearbeitest das eigene Chorus/Delay von Programm {0}. Zum Behalten Speichern drücken.","Du bearbeitest den eigenen Reverb von Programm {0}. Zum Behalten Speichern drücken.","Typ","Pegel","Anteil an Reverb","Nur benannte zeigen","Alle 20 Plätze zeigen","Typ-Parameter (Rohwerte)","Rohwerte, wie das Keytar sie speichert. Roland veröffentlicht nicht, welcher Platz beim AX-Edge wofür steht, daher passen die Namen eventuell nicht genau. Zum Prüfen den Wert am Keytar ändern und schauen, welche Zahl sich bewegt.","Verbinde das Keytar (oder starte die Demo), um die globalen Einstellungen zu sehen.","Chorus / Delay","Allgemein","Gesamtstimmung","Transponierung","System-Tempo","Tempo von","Skalenstimmung","Mikro-Rauschunterdrückung","Schwelle","Tastatur","Anschlagkurve","Kurvenversatz","Halstasten S1–S7","Leiste, Ribbon, Regler und Pedal","Drücken","Seitlich gleiten","Fester drücken","Drehen","Polarität","Wenn das Pedal verkehrt herum arbeitet, stelle die Polarität um.","Das sind die Systemvorgaben. Ein Programm kann unter {0} › Controller eigene nutzen.","Kanäle","Basiskanal","Layer 1 nutzt diesen Kanal, Layer 2 bis 4 die nächsten drei.","Prog.-Wechsel-Kanal","Auf diesem Kanal kann ein anderes Gerät Programme wechseln.","Programmwechsel","Prog.-Wechsel empf.","Bankwahl empfangen","Prog.-Wechsel senden","Bankwahl senden","Externe Tastatur","Remote-Keyboard","Einschalten, um die Klänge des Keytars von einem anderen MIDI-Keyboard zu spielen.","Steuerquellen","Vier MIDI-Steuerungen, auf die Klänge und Effekte reagieren können.","Steuerquelle","Steuerung {0}","Master-EQ","Ziehe einen nummerierten Punkt seitlich für die Frequenz, auf oder ab für den Gain. Die Grafiken zeigen die Einstellungen, nicht den Live-Klang. Die Kurven sind Näherungen.","Die Grafiken zeigen die Einstellungen, nicht den Live-Klang. Die Kurven sind Näherungen.","Eingangspegel","Tief","Mitte","Hoch","Mitte {0}","Gain","Frequenz","Master-Kompressor","Grenze Tief / Mitte","Grenze Mitte / Hoch","Gilt für alle Programme.","So bleiben sie nach einem Neustart erhalten","Chorus-Anteil","Reverb-Anteil","Effekt","Effekt an/aus","Einstellungen: {0}","Thru: kein Effekt. Wähle oben einen Effekttyp.","Lass einen Controller diesen Effekt live bewegen. Die Quelle ist der Controller (CC-Nummer, Bend, Aftertouch oder die System-Steuerungen); Empf. bestimmt, wie weit er das Ziel bewegt.","Empf.","Echtzeitsteuerung","Layer","EQ","Controller","Layer-Setup","EQ & Komp.","Chorus & Reverb","EQ ist aus","Pegel aus","Pegel ein (dB)","Absenkung (dB)","laut","Tiefes Band","Mittleres Band","Hohes Band","Alle Bänder","Ratio","Knie","Ausgangspegel","Gemischt","Die Bänder unterscheiden sich bei: {0}. Jedes bleibt, wie es ist, bis du den Regler bewegst; der setzt dann alle drei.","Jeder Regler hier setzt alle drei Bänder.","Tief, Mitte und Hoch zusammen einstellen","Einstellung von","Effekt von Layer {0}","Eigener Effekt des Tones (enthalten in {0})","Thru (kein Effekt)","Der Schalter des Programms wird ignoriert, solange ein Layer den Effekt seines Tones nutzt. Ausschalten stellt den Layer hier auf Eigener mit ausgeschaltetem Effekt.","Wähle unten einen Effekttyp für Layer {0}","Insert-Effekt (IFX)","{0} · Layer {1}","{0} · kein Layer geroutet","{0} · aus den globalen Einstellungen","{0} · eigener dieses Programms","Dieses Programm nutzt das System-Chorus/Delay. Dieser Schalter ist also derselbe wie in den globalen Einstellungen und gilt für alle auf System gestellten Programme.","Dieses Programm nutzt den System-Reverb. Dieser Schalter ist also derselbe wie in den globalen Einstellungen und gilt für alle auf System gestellten Programme.","Dieses Programm nutzt sein eigenes Chorus/Delay; was in den globalen Einstellungen steht, wirkt hier nicht.","Dieses Programm nutzt seinen eigenen Reverb; was in den globalen Einstellungen steht, wirkt hier nicht.","Effekte in diesem Programm","1 Effekt ist an. Jeder davon kann ein Echo erzeugen; schalte aus, was du nicht möchtest.","{0} Effekte sind an. Jeder davon kann ein Echo erzeugen; schalte aus, was du nicht möchtest.","Alle Effekte in diesem Programm sind aus.","{0} an/aus","{0} · Layer aus","{0} weitere ungenutzt","{0}. Ein Druck darauf am Keytar schaltet diesen Effekt um, er kann also von selbst wieder angehen (ändern unter {1} › Controller).","Alle Effekte ausschalten","…und auch den Reverb","Alle Effekte und Reverb ausschalten","Delay, Chorus und Layer-Effekte aus. Reverb bleibt an.","Alle Effekte aus","Keytar erneut abfragen","Effekte stimmen mit dem Keytar überein","Vom Keytar aktualisiert","Effekt des Tones","Layer-Effekt (MFX)","Effektquelle","Effekt von Layer {0} aus","Dieser Layer spielt den in seinem Tone eingebauten Effekt (oft ein Delay). Dessen Einstellungen lassen sich nicht ändern, und das Keytar ignoriert solange den Effektschalter des Programms. Schalte ihn hier aus oder wähle Eigener, um selbst einen Effekt auszusuchen.","Ein zusätzlicher Effekt für alle Layer, die du dorthin schickst, nach dem eigenen Effekt des Layers.","Layer an IFX","Die Namen der Effektparameter stammen aus Rolands Parameter Guide. Das Display des Keytars rundet manche Werte eventuell etwas anders.","Breite (Q)","Jeder Layer hat einen eigenen 3-Band-EQ vor den Effekten. Ziehe einen nummerierten Punkt seitlich für die Frequenz, auf oder ab für den Gain. Die Grafik zeigt die Einstellungen, nicht den Live-Klang, und ist eine Näherung.","Hold","Muster","Notenlänge","Gate-Zeit","Oktavbereich","Shuffle","Stärke","Bei jeder","Die Geschwindigkeit folgt dem Tempo ({0} BPM, oben einstellbar).","Layer mit Arpeggio","Nur die hier aktiven Layer spielen das Arpeggio; die anderen spielen normal.","Portamento","Taste Portamento","Taste Hold","Taste Unison","Taste Octave −","Taste Octave +","Taste Program −","Taste Program +","Octave −","Octave +","Program −","Program +","Rückseite des Halses","Vorderseite des Halses, nahe den Tasten","Vorderseite des Halses, nahe der Spitze","Die erhabene Leiste am Hals. Nach unten drücken.","Der flache Streifen neben der Modulationsleiste.","An der Kante des Halses, neben Master Volume.","Ein Pedal an der Buchse PEDAL.","Gehaltene Tasten fester drücken.","Rastend: jeder Druck schaltet an oder aus. Tastend: nur an, solange gedrückt.","Vorderseite des Halses","Wo die Bedienelemente sind","Tippe auf ein Teil, um zu seiner Einstellung zu springen.","Es gilt der Wert aus den globalen Einstellungen. Stelle auf Dieses Programm um, um ihn nur hier zu setzen.","Steuerquellen 1–4","Gilt, wenn Globale Einstellungen › MIDI › Steuerquelle auf Programm steht.","Ribbon, gleiten","Ribbon, drücken","Welche Layer reagieren","Leuchtet: Der Layer reagiert auf dieses Bedienelement. Aftertouch heißt, gehaltene Tasten fester zu drücken.","Prog.-Wechsel","Bankwahl","Poly-Aftertouch","Kanal-Aftertouch","Modulation","Expression","Skala","Grundton","MIDI-Ausgang (Master-Keyboard)","Stimmenzuweisung","Stimmenreserve","Tasten- & Anschlagzone","Tasten","Fade unten","Fade oben","Anschlag min.","Anschlag max.","Anschl.-Fade unten","Anschl.-Fade oben","Empfängt","Seltener gebrauchte Einstellungen je Layer. Alles hier wird mit dem Programm gespeichert.","Name","Einstellung","Pad","{0} · {1}","{0} → {1}","{0} ({1})","und {0} weitere Änderungen","Rückgängig: {0}","Wiederholt: {0}","Quelle: {0}","Modus: {0}","Steuerung {0}: Empfindlichkeit","Steuerung {0}: Ziel","{0}: Schwelle","{0}: Ratio","{0}: Attack","{0}: Release","{0}: Knie","{0}: Ausgangspegel","{0}: Gain","{0}: Frequenz","{0}: Breite","Skalenstimmung {0}","Empfang: {0}","Stimmenreserve Layer {0}","EQ von Layer {0}","Ribbon gleiten","Pedalpolarität","Eigenen Effekt des Tones nutzen","Grundton der Skala","Vibrato-Rate","Vibrato-Tiefe","Vibrato-Verzögerung","Tiefste Taste","Höchste Taste","Anschlag-Fade unten","Anschlag-Fade oben","Lautstärkeregler","MIDI-Ausgang","MIDI-Ausgang: {0}","An/aus","Shuffle bei jeder","Rauschunterdrückung","Versatz der Anschlagkurve","Globales Chorus/Delay","Globaler Reverb","Insert-Effekt","Chorus/Delay","Regler","Tasten","Nur Layer {0} spielt. Tippe noch einmal auf Solo, um alle zu hören.","Nur diesen Layer hören. Wird nicht gespeichert.","Stimme auf allen Layern","Layer {0} auf Layer {1} kopieren","Layer {0} auf Layer {1} kopiert","Kopiert","Die Programmnamen werden noch gelesen. Versuche es gleich noch einmal.","Backup abgebrochen","Backup gespeichert","Backup gespeichert, aber {0} Einträge haben nicht geantwortet","Das überschreibt {0} auf dem Keytar mit dem Backup vom {1}. Ohne ein weiteres Backup lässt es sich nicht rückgängig machen. Fortfahren?","1 Programm","{0} Programme","die globalen Einstellungen","Wiederherstellung mittendrin gestoppt","Wiederherstellung fertig","„{0}“ laden","„{0}“ geladen. Drücke Speichern, um es in Programm {1} zu behalten.","Programm {0} auf den Stand vor dem letzten Speichern ({1}) zurücksetzen?","Programm {0} wiederhergestellt","Das simulierte Keytar wird genutzt (Demo-Modus).","Dieser Browser hat kein Web MIDI.","Öffne den Editor in Google Chrome oder Microsoft Edge.","MIDI-Zugriff erlaubt (mit SysEx).","Der MIDI-Zugriff wurde blockiert.","Klicke auf das Symbol rechts in der Adressleiste, erlaube MIDI-Geräte und lade die Seite neu.","Gar keine MIDI-Geräte.","Prüfe das USB-Kabel und ob das Keytar eingeschaltet ist. Probiere einen anderen USB-Port oder ein anderes Kabel (manche laden nur). Für Bluetooth zuerst im Audio-MIDI-Setup › MIDI-Studio › Bluetooth koppeln.","MIDI-Ports: {0} / {1}.","keine Eingänge","keine Ausgänge","Kein Port heißt AX-Edge. Wenn das Keytar unter anderem Namen erscheint, wähle ihn oben in den Verbindungseinstellungen.","Kein Ein- oder Ausgangsport für das Keytar gewählt.","Wähle die AX-Edge-Ports oben in den Verbindungseinstellungen.","Eingang „{0}“ und Ausgang „{1}“ werden genutzt.","Das sieht nach einer Bluetooth-Verbindung aus.","MIDI über Bluetooth funktioniert, ist aber langsamer: Backups dauern länger. Für große Aufgaben ist USB besser.","Das Keytar hat auf die Identitätsanfrage geantwortet (Roland, Geräte-ID {0}).","Keine Antwort auf die MIDI-Identitätsanfrage.","Für sich kein Problem, wenn der nächste Test klappt.","Das Keytar antwortet nicht auf Editor-Anfragen (SysEx).","Prüfe die Geräte-ID in den Verbindungseinstellungen (Standard 17). Achte darauf, dass keine andere App (Rolands Editor, eine DAW) den Port belegt. Schalte das Keytar aus und wieder ein.","Das Keytar antwortet auf Editor-Anfragen (Modell-ID {0}, Geräte-ID {1}).","Antwortzeit: etwa {0} ms pro Anfrage.","Etwas langsam. Das kann an Bluetooth oder einem USB-Hub liegen; Bearbeiten geht trotzdem.","Die Verbindung funktioniert, aber der Editor ist noch nicht fertig verbunden.","Drücke noch einmal Verbinden.","Kanal für Programmwechsel am Keytar: {0}.","Ist er aus, können Bank Select + Program Change und MIDI Link keine Programme wechseln.","Das Keytar akzeptiert Programmwechsel und Bankwahl.","Das Keytar ignoriert: {0}.","Programmwechsel und Bankwahl","Programmwechsel","Der Editor wechselt Programme weiterhin über SysEx, aber MIDI Link und der Modus „Bank Select + Program Change“ brauchen diese Einstellungen.","Einschalten","Der Editor sendet Programmwechsel auf Kanal {0}, das Keytar hört aber auf Kanal {1}.","Kanal {0} nutzen","Alle Tests fertig.","Verbindung","Tipps","Backup","Optionen","MIDI-Protokoll","Ergebnisse kopieren","Wird geprüft…","Findet heraus, warum das Keytar nicht mit dem Editor spricht, und wie du es behebst.","Tipp","Nichts gefunden. Probiere ein anderes Wort, etwa „Echo“ oder „Stimmung“.","Verbinde zuerst das Keytar oder starte die Demo","Dieser Browser kann den Bildschirm hier nicht anlassen","Design","Dunkel","Hoher Kontrast","Wie Gerät","Sprache","App-Sprache","Auf dem Keytar aufgedruckte oder im Display gezeigte Namen bleiben Englisch.","Aussehen","Wie Gerät folgt der hellen oder dunklen Einstellung deines Telefons oder Computers.","Bewegung reduzieren","Schaltet Gleiten, Überblenden und Wackeln aus.","Spielen und Bearbeiten","Bildschirm anlassen","Verhindert, dass der Bildschirm dunkel wird, solange der Editor offen ist. Braucht mehr Akku.","Starten mit","Die Ansicht, die nach dem Verbinden erscheint.","Wechseln mit ungespeicherten Änderungen","Was passiert, wenn du vor dem Speichern ein anderes Programm wählst.","Nachfragen","Verwerfen","Pfeile springen durch","Die Tasten ‹ › neben dem Programmnamen.","Alle Programme","Favoriten","Das mittlere C heißt","Hersteller zählen Oktaven verschieden. Roland nutzt C4.","Vibration","Ein kurzes Summen bei Warnungen.","Optionen zurückgesetzt","Optionen zurücksetzen","Optionen bleiben auf diesem Gerät. Sie ändern nie etwas am Keytar.","EZ Edge Editor ist eine unabhängige App. Sie wird nicht von der Roland Corporation hergestellt, empfohlen oder unterstützt. Roland und AX-Edge sind Marken der Roland Corporation.","Wird gelesen… {0}","Wird wiederhergestellt… {0}","Abbrechen","Ganzes Keytar sichern","Sichern","Liest alle 320 Programme, deine User-Tones und die globalen Einstellungen in eine Datei, dazu deine Favoriten und Setlisten. Mach das, bevor du etwas auf dem echten Keytar speicherst. Dauert über USB ein paar Minuten.","Letztes Backup: {0}","{0} fehlgeschlagen","Noch kein Backup.","Diese Datei ist kein Edge-Editor-Backup","Backup-Datei öffnen…","In diesem Browser liegt kein Backup","Letztes Backup nutzen","Wiederherstellen","Backup vom {0}: {1}.","Programmdatei vom {0}: {1}.","{0} + globale Einstellungen","In den Editor laden","Ein Programm","Lädt es im Editor in Programm {0}, damit du erst hören kannst. Geschrieben wird erst, wenn du Speichern drückst.","Alles wiederherstellen","Nur Programme","Nur globale Einstellungen","Dieses Programm exportieren","Letztes Speichern rückgängig (Programm {0}, {1})","Letztes Speichern rückgängig","Exportieren sichert das bearbeitete Programm in eine Datei, die du teilen oder später laden kannst. Letztes Speichern rückgängig stellt her, was vor dem letzten Speichern im Programm war.","Alles","Änderungen","Vom Keytar","Noten & CC","Fortsetzen","Pause","Leeren","Noch nichts. Hier erscheinen die Nachrichten zwischen Editor und Keytar.","Programm {0} hat ungespeicherte Änderungen. Vor dem Wechsel zu {1} speichern?","Vibrato-Tempo","Tonhöhe (Halbtöne)","Filter","Raum","Form","Vibrato","Tonhöhe","Mix","Nicht verfügbar","Verbinde das Keytar (oder starte die Demo), um mit seinen Klängen zu spielen.","Aktive","Programmliste","Effekt von Layer {0}: {1}","{0}: genauer Wert","Auf diesem Layer nicht verfügbar","{0} bis {1}","X (links–rechts)","Y (unten–oben)","Pad-Änderungen rückgängig gemacht","Klang zurücksetzen","Als Änderung behalten. Zum Sichern Speichern drücken.","Behalten","Beim Loslassen zurückspringen","Tipp: Um Effekteinstellungen auf das Pad zu legen, stelle den Effekt dieses Layers unter Klang › Effekte auf Eigener.","Ziehe beim Spielen auf dem Pad oder tippe auf eine Zahl für genaue Werte. Änderungen wirken sofort und verfallen beim Programmwechsel, außer du drückst Behalten.","Änderungen verworfen","Feineinstellung","Wert eingeben","Einen Schritt runter","Einen Schritt rauf","Zurücksetzen","Erneut suchen","Regler Assignable Control","Regler Master Volume","Kanal {0}","Ziel {0}","Gleichstufig","Rein Dur","Rein Moll","Pythagoreisch","Mitteltönig","Arabisch","Schließe das Keytar per USB-Kabel an diesen Computer an, schalte es ein und klicke auf \u003cb>Keytar verbinden\u003c/b>.\u003cbr>Wenn der Browser nach MIDI-Geräten fragt, wähle Zulassen.","Kein AX-Edge-MIDI-Port gefunden. Prüfe das USB-Kabel und ob das Keytar eingeschaltet ist, oder wähle die Ports unter \u003cb>Werkzeuge › Verbindung\u003c/b>.\u003cbr>(Mit Bluetooth? Folge zuerst den Schritten unter \u003cb>Auf dem Mac über Bluetooth verbinden\u003c/b>.)","Auf dem Mac über Bluetooth verbinden","Unter Windows bitte ein USB-Kabel nutzen.","Hilfe und Datenschutz","Ein unabhängiger Editor, nicht von der Roland Corporation hergestellt oder empfohlen.","Wähle das simulierte Keytar, um dich umzusehen.","Schließe EZ Edge Editor auf iPhone oder iPad, damit es das Bluetooth des Keytars nicht belegt.","Drücke am Keytar MENU/WRITE, wähle SYSTEM und stelle Bluetooth auf ON.","Öffne am Mac das \u003cb>Audio-MIDI-Setup\u003c/b> und wähle \u003cb>Fenster › MIDI-Studio einblenden\u003c/b>.","Klicke in der Symbolleiste auf \u003cb>Bluetooth konfigurieren\u003c/b> und dann neben dem Keytar auf \u003cb>Verbinden\u003c/b>.","Kehre in Chrome oder Edge zu dieser Seite zurück und klicke auf \u003cb>Keytar verbinden\u003c/b>.","Auf iPhone oder iPad nutze die \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">kostenlose App\u003c/a>.","Browser auf iPhone und iPad können nicht auf MIDI-Geräte zugreifen. Um hier ein echtes Keytar zu bearbeiten, hol dir die \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">kostenlose App\u003c/a>. Das simulierte Keytar läuft in diesem Browser.","Dieser Browser kann nicht auf MIDI-Geräte zugreifen. Öffne diese Seite in \u003cb>Google Chrome\u003c/b> oder \u003cb>Microsoft Edge\u003c/b>, um dein Keytar zu verbinden. Das simulierte Keytar läuft in jedem Browser.","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Nutze den Port USB COMPUTER. Ein Treiber ist nicht nötig. Für Backups ist das der schnellere Weg.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>Drücke am Keytar MENU/WRITE, wähle SYSTEM und stelle Bluetooth auf ON. Am Mac koppelst du im Audio-MIDI-Setup › MIDI-Studio › Bluetooth, auf iPhone oder iPad in der App EZ Edge Editor.\u003c/dd>\u003c/dl> \u003cp>Beide übertragen nur MIDI, keinen Ton. Um das Keytar zu hören, brauchst du weiter Kopfhörer, einen Amp oder ein Mischpult.\u003c/p>","Diese App nutzen","Nützliche Kurzgriffe","\u003cdl>\u003cdt>Feine Schritte\u003c/dt>\u003cdd>Tippe auf die Zahl neben einem Regler, um die Tasten − und + zu öffnen. Halte eine gedrückt, um weiterzulaufen. Unter Spielen kannst du dort auch einen Wert eintippen.\u003c/dd> \u003cdt>Solo\u003c/dt>\u003cdd>Spielt nur einen Layer, während du daran arbeitest. Wird nie gespeichert.\u003c/dd> \u003cdt>A/B\u003c/dt>\u003cdd>Wechselt zwischen deinen Änderungen und der gespeicherten Version zum Vergleichen.\u003c/dd> \u003cdt>Favoriten\u003c/dt>\u003cdd>Tippe auf den Stern neben dem Programmnamen. Öffne in der Programmliste Favoriten, damit die Pfeile ‹ › nur durch diese springen.\u003c/dd> \u003cdt>Hängender Ton\u003c/dt>\u003cdd>Alle Noten stoppen findest du unter Spielen und unter Werkzeuge › Verbindung.\u003c/dd>\u003c/dl>","Layer öffnen","Bedienelemente am Hals","Tasten S1 bis S7","\u003cp>Die sieben Tasten am Hals sind von S1 bis S7 nummeriert. Das tun sie, solange du nichts änderst:\u003c/p> \u003cdl>\u003cdt>S1\u003c/dt>\u003cdd>\u003cb>Portamento.\u003c/b> Noten gleiten ineinander. Einmal drücken für an, noch einmal für aus.\u003c/dd> \u003cdt>S2\u003c/dt>\u003cdd>\u003cb>Hold.\u003c/b> Noten klingen weiter, solange du drückst, wie beim Haltepedal eines Klaviers.\u003c/dd> \u003cdt>S3\u003c/dt>\u003cdd>\u003cb>Unison.\u003c/b> Macht Layer 1 dicker, indem leicht verstimmte Kopien gestapelt werden.\u003c/dd> \u003cdt>S4, S5\u003c/dt>\u003cdd>\u003cb>Octave − und +.\u003c/b> Bis zu 3 Oktaven in jede Richtung. Beide zusammen drücken setzt zurück.\u003c/dd> \u003cdt>S6, S7\u003c/dt>\u003cdd>\u003cb>Program − und +.\u003c/b> Vorheriges oder nächstes Programm. Ist Favorite an, springen sie durch deine Favoriten.\u003c/dd>\u003c/dl> \u003cp>S1 bis S3 sitzen hinten am Hals unter deinen Fingern, S4 bis S7 vorne.\u003c/p>","Tasteneinstellungen ansehen","Modulationsleiste und Ribbon","\u003cdl>\u003cdt>Leiste\u003c/dt>\u003cdd>Die erhabene Leiste. Drücke sie nach unten, fester für mehr. Normalerweise fügt sie Vibrato hinzu.\u003c/dd> \u003cdt>Ribbon\u003c/dt>\u003cdd>Der flache Streifen neben der Leiste. Er erkennt zweierlei: \u003cb>Gleiten\u003c/b> nach links oder rechts, was normalerweise die Tonhöhe biegt, und festeres \u003cb>Drücken\u003c/b>, was normalerweise Vibrato hinzufügt.\u003c/dd>\u003c/dl> \u003cp>Beide Ribbon-Bewegungen werden getrennt eingestellt. Wenn du beim Drücken aus Versehen die Tonhöhe biegst, stelle \u003cb>Seitlich gleiten\u003c/b> auf Aus.\u003c/p>","Einstellungen für Leiste und Ribbon ansehen","Regler und Pedal","\u003cp>Der Regler \u003cb>Assignable Control\u003c/b> sitzt an der Kante des Halses neben Master Volume. Du bestimmst, was er tut. Beliebt ist Cutoff (CC74), das den Klang dunkler macht.\u003c/p> \u003cp>Der Regler springt nicht zurück. Klingt ein Programm dumpf oder seltsam, prüfe, ob er noch aufgedreht ist, und dreh ihn auf 0.\u003c/p> \u003cp>Ein \u003cb>Pedal\u003c/b> an der Buchse PEDAL kann dieselben Aufgaben übernehmen. Arbeitet es verkehrt herum, stelle die Polarität um.\u003c/p>","Reglereinstellung ansehen","Pedaleinstellung ansehen","Ändern, was ein Bedienelement tut","\u003col>\u003cli>Öffne \u003cb>Global › Controller\u003c/b> und tippe in der Zeichnung auf das Bedienelement.\u003c/li>\u003cli>Wähle im Menü eine Funktion.\u003c/li>\u003cli>Bei Tasten wählst du auch das Verhalten. \u003cb>Rastend\u003c/b> geht mit einem Druck an und mit dem nächsten aus. \u003cb>Tastend\u003c/b> ist nur an, solange du drückst.\u003c/li>\u003cli>Spiel und probier es aus. Passt es nicht, findest du Rückgängig oben am Bildschirm.\u003c/li>\u003c/ol> \u003cp>Namen mit CC-Nummer, etwa Cutoff (CC74), sind MIDI-Standard. Die anderen, etwa Tap-Tempo oder Chorus an/aus, sind Funktionen des Keytars.\u003c/p>","Globale Controller öffnen","Ein Programm oder alle","\u003cp>Jedes Bedienelement holt seine Funktion von einer von zwei Stellen:\u003c/p> \u003cdl>\u003cdt>System\u003c/dt>\u003cdd>Die Einstellung in \u003cb>Global › Controller\u003c/b>, geteilt von allen Programmen, die sie nutzen.\u003c/dd>\u003cdt>Dieses Programm\u003c/dt>\u003cdd>Eine im Programm gespeicherte Einstellung, die nur gilt, solange es gewählt ist.\u003c/dd>\u003c/dl> \u003cp>Du wählst mit dem Schalter auf jeder Karte unter \u003cb>{P} › Controller\u003c/b>. Änderst du etwas in Global und nichts passiert, nutzt das aktuelle Programm vermutlich seine eigene Einstellung.\u003c/p>","Controller dieses Programms öffnen","Wenn ein Bedienelement nichts tut","\u003cp>Prüfe der Reihe nach:\u003c/p> \u003col>\u003cli>\u003cb>Seine Funktion.\u003c/b> Sie steht vielleicht auf Aus.\u003c/li>\u003cli>\u003cb>Woher die Funktion kommt.\u003c/b> Das Programm nutzt vielleicht seine eigene Einstellung statt der globalen.\u003c/li>\u003cli>\u003cb>Welche Layer reagieren.\u003c/b> Jeder Layer kann jedes Bedienelement ignorieren. Leuchtende Felder heißen: Der Layer reagiert.\u003c/li>\u003cli>\u003cb>Den Klang selbst.\u003c/b> Manche Tones reagieren kaum oder gar nicht. Vergleiche mit einem anderen Programm.\u003c/li>\u003c/ol>","Ansehen, welche Layer reagieren","So funktioniert das Keytar","Programme, Layer und Tones","\u003cdl>\u003cdt>Tone\u003c/dt>\u003cdd>Ein einzelner Klang, etwa ein Saw Lead.\u003c/dd>\u003cdt>Layer\u003c/dt>\u003cdd>Ein Platz, der einen Tone spielt, mit eigenem Pegel, Pan und Tastenbereich. In Rolands Handbuch heißt er Part.\u003c/dd>\u003cdt>Programm\u003c/dt>\u003cdd>Alle Layer zusammen, dazu Effekte, Arpeggio und Controller. Das wählst du am Keytar aus.\u003c/dd>\u003c/dl> \u003cp>Es gibt 320 Programme: zehn Kategorien mit je 32.\u003c/p>","Was wo gespeichert wird","\u003cp>\u003cb>Programmänderungen\u003c/b> hörst du sofort, sie gehen aber beim Programmwechsel oder Ausschalten verloren, wenn du nicht \u003cb>Speichern\u003c/b> drückst. Speichern ersetzt, was im Programm war.\u003c/p> \u003cp>\u003cb>Globale Änderungen\u003c/b> wirken auch sofort, werden aber von Speichern nicht erfasst. Um sie über einen Neustart zu behalten, nutze die Tasten am Keytar:\u003c/p> \u003col>\u003cli>Drücke MENU/WRITE, wähle SYSTEM und drücke ENTER.\u003c/li>\u003cli>Halte SHIFT und drücke MENU/WRITE.\u003c/li>\u003cli>Bestätige mit ENTER.\u003c/li>\u003c/ol> \u003cp>Für Chorus, Reverb, Master-EQ und Kompressor wähle in Schritt 1 SYSTEM EFFECT.\u003c/p>","Backup öffnen","Über USB oder Bluetooth verbinden","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Nutze den Port USB COMPUTER. Ein Treiber ist nicht nötig. Für Backups ist das der schnellere Weg.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>Drücke am Keytar MENU/WRITE, wähle SYSTEM und stelle Bluetooth auf ON. Kopple dann in der App, nicht in den Bluetooth-Einstellungen des Telefons.\u003c/dd>\u003c/dl> \u003cp>Beide übertragen nur MIDI, keinen Ton. Um das Keytar zu hören, brauchst du weiter Kopfhörer, einen Amp oder ein Mischpult.\u003c/p>","Verbindung öffnen","Mit anderem MIDI-Equipment nutzen","\u003cul>\u003cli>\u003cb>Layer-Kanäle.\u003c/b> Layer 1 bis 4 nutzen vier Kanäle in Folge ab dem Basiskanal. Ist der 1, liegt Layer 1 auf Kanal 1, Layer 2 auf Kanal 2 und so weiter.\u003c/li> \u003cli>\u003cb>Programme von einem anderen Gerät wechseln.\u003c/b> Das Keytar hört auf seinem Kanal für Programmwechsel. Stelle ihn auf Aus, um sie zu ignorieren.\u003c/li> \u003cli>\u003cb>Einen anderen Synth spielen.\u003c/b> Öffne unter {P} › Layer-Setup den MIDI-Ausgang eines Layers und stelle Senden auf MKB (Master-Keyboard). Dieser Layer steuert dann das andere Gerät, mit eigenem Kanal, eigener Bank und eigenem Programm.\u003c/li>\u003c/ul>","MIDI-Einstellungen öffnen","Layer-Setup öffnen","Vocoder und Mikrofon","\u003col>\u003cli>Schließe ein \u003cb>dynamisches\u003c/b> Mikrofon an MIC INPUT am Keytar an. Kondensatormikrofone werden nicht unterstützt.\u003c/li>\u003cli>Stelle den Lautstärkeregler MIC INPUT etwa auf die Mitte.\u003c/li>\u003cli>Wähle ein Programm aus der Kategorie Vocoder/Voice. Namen, die mit „Voc:“ beginnen, sind sofort einsatzbereit.\u003c/li>\u003cli>Halte Tasten und sprich oder singe. Die Tasten bestimmen die Tonhöhe.\u003c/li>\u003c/ol> \u003cp>Nimmt es den Raum mit auf, schalte unter Global › Allgemein die Mikro-Rauschunterdrückung ein.\u003c/p>","Vocoder öffnen","Rauschunterdrückung öffnen","Praktische Tasten am Keytar","\u003cdl>\u003cdt>Sperre\u003c/dt>\u003cdd>Halte LOCK, bis es leuchtet. Die Tasten am Bedienfeld sind dann gesperrt, damit du nicht aus Versehen Klänge wechselst. Der Hals funktioniert weiter. Zum Entsperren erneut halten.\u003c/dd> \u003cdt>Favoriten\u003c/dt>\u003cdd>Halte FAVORITE ON und drücke 0 bis 9, um das aktuelle Programm abzulegen. Danach schalte FAVORITE ein und drücke die Zahl.\u003c/dd> \u003cdt>Batterie\u003c/dt>\u003cdd>Halte SHIFT und drücke FAVORITE BANK, um den Ladestand zu sehen.\u003c/dd> \u003cdt>Auto Off\u003c/dt>\u003cdd>Das Keytar kann sich selbst ausschalten, wenn du nicht mehr spielst. Ändern unter MENU › SYSTEM › Auto Off.\u003c/dd>\u003c/dl>","Alle 320 Programme, nach Kategorie sortiert. Wähle eins, und das Keytar wechselt dorthin. Markiere deine liebsten mit einem Stern.","Forme das gewählte Programm: fünf Layer mit je eigenem Tone, dazu Effekte, EQ, Arpeggio und Vocoder.","Du hörst jede Änderung sofort, aber auf dem Keytar bleibt sie erst, wenn du Speichern drückst. Rückgängig und Wiederholen sind oben am Bildschirm.","Ziehe auf dem Pad, um beim Spielen zwei Einstellungen zugleich zu bewegen, oder tippe darunter auf eine Zahl für genaue Werte. Die Pfeile oben wechseln das Programm.","Einstellungen für das ganze Keytar: Stimmung, Master-EQ, gemeinsamer Reverb, Controller und MIDI.","Sichere hier dein Keytar, bevor du etwas überschreibst. Die Tipps erklären Regler und Tasten und finden jede Einstellung. Der Verbindungstest hilft, wenn keine Verbindung klappt.","Prüfe das USB-Kabel und ob das Keytar eingeschaltet ist. Probiere einen anderen USB-Port oder ein anderes Kabel (manche laden nur). Für Bluetooth am Mac zuerst im Audio-MIDI-Setup › MIDI-Studio › Bluetooth koppeln.","1/16","1/8","Steuerung {0}: Quelle","Simuliertes AX-Edge","Hell","Programme anordnen","Tauschen","Einfügen","„{0}“ ist ausgewählt. Tippe an, wohin es soll.","Tippe zwei Programme an, um sie zu tauschen. Oder zieh eins am Griff.","Tippe ein Programm an, dann den Platz, auf den es kopiert werden soll.","Tippe ein Programm an, dann den neuen Platz. Die dazwischen rücken nach.","{0} Plätze ändern sich. Noch ist nichts geschrieben.","Auf Keytar schreiben","Letztes Anordnen rückgängig","Schreibt auf das Keytar. Lass es eingeschaltet.","Verlassen, ohne zu schreiben?","Die neue Reihenfolge wurde noch nicht an das Keytar gesendet.","Verlassen","Weiter anordnen","Speichere oder verwirf zuerst die Änderungen an diesem Programm","Neue Reihenfolge schreiben?","{0} Programme auf dem Keytar werden überschrieben. Favoriten und Setlisten folgen ihren Programmen. Du kannst das danach rückgängig machen.","Das Keytar antwortet nicht mehr. Es wurde nichts geändert.","Neue Reihenfolge geschrieben und geprüft","Nicht alles wurde bestätigt","Das Keytar hat diese Programme nicht bestätigt: {0}. Prüfe sie, oder öffne das Anordnen erneut und drücke „Letztes Anordnen rückgängig“.","{0} Programme bekommen wieder ihren Inhalt vom {1}. Seitdem darin gespeicherte Änderungen gehen verloren.","Das Keytar hat nicht alles bestätigt. Versuche „Letztes Anordnen rückgängig“ noch einmal.","Die Programme sind wieder an ihrem alten Platz","Liste","Neue Setliste…","Neue Setliste","Programme hinzufügen","Optionen der Setliste","Umbenennen","Setliste löschen","‹ › Pfeile gehen durch diese Liste","Pfeile gehen durch diese Liste","Entfernen","Diese Setliste ist leer. Drücke „Programme hinzufügen“ und tippe die gewünschten in der Reihenfolge an, in der du sie spielst.","Das ist das einzige Programm in dieser Setliste","Zu „{0}“ hinzugefügt","User-Tones","Tone bearbeiten…","Tone bearbeiten","User-Tones werden gelesen…","Aus ZENOLOGY importieren…","Neu lesen","Letztes Tone-Speichern rückgängig","{0} von 256 Plätzen belegt","Noch keine User-Tones. Importiere welche oder erstelle einen mit „Tone bearbeiten“ im Mehr-Menü eines Layers.","Das Keytar hat seine User-Tones nicht gesendet","User-Tone {0} bekommt seinen vorherigen Inhalt zurück.","User-Tone {0} wiederhergestellt","Das Keytar hat den Tone nicht bestätigt. Sieh im MIDI-Protokoll nach.","Das Keytar hat diesen Tone nicht gesendet. Versuche es noch einmal.","Tone wird gelesen…","Tone-Name","Änderungen an diesem Tone behalten?","Sie gehen verloren, wenn du ein anderes Programm wählst, außer du speicherst sie als User-Tone.","Als User-Tone speichern…","Weiter bearbeiten","Tone speichern","Das Keytar hat 256 Plätze für eigene Tones. Jedes Programm kann sie benutzen.","Leer","Als User-Tone {0} speichern","User-Tone {0} ersetzen","Diesen Tone ersetzen?","Ersetzen","User-Tone {0} enthält „{1}“. Programme, die ihn benutzen, spielen dann den neuen Klang.","Wird gespeichert…","Als User-Tone {0} gespeichert. Speichere auch das Programm, damit dieser Layer ihn weiter benutzt.","Tones importieren","Aus:","Tones suchen…","Alle wählen","Keine wählen","Anhören","Stopp","„Anhören“ spielt einen Tone vorübergehend auf Layer {0}, ohne ihn zu speichern.","1 Tone importieren","{0} Tones importieren","Importiert… {0}","Nur {0} User-Plätze sind frei.","{0} User-Plätze sind frei. Importierte Tones kommen in die ersten davon.","Auf dem AX-Edge nicht nutzbar","Nutzt eine Erweiterungs-Wave, kann anders klingen","Das ist keine ZENOLOGY-Tone-Datei (.svz oder .bin)","In dieser Datei sind keine Tones","{0} Tones konnten nicht bestätigt werden. Prüfe sie, bevor du spielst.","{0} Tones in die User-Tones importiert","Tone in die User-Tones importiert","1 User-Tone","{0} User-Tones","{0} Programme + {1} User-Tones","Nur User-Tones","Wiederherstellung fertig, aber {0} Einträge konnten nicht bestätigt werden","Datentabellen für Tones und ZENOLOGY: ax-edge-editor von Kryštof Andráš, © 2026, genutzt unter der MIT-Lizenz.","Waves suchen…","Wave-Bank","Liste der Waves wird gelesen…","Das Keytar hat seine Wave-Namen nicht gesendet. Wähle stattdessen eine Wave nach Nummer.","Wave-Nummer","Partial","Partial {0}","Partials {0}","Partial {0} ein/aus","Pegel Partial {0}","Dieses Partial formt Partial {0}, daher wirken manche eigenen Einstellungen nicht. Ändern kannst du das unter „Ganzer Tone“.","Dieses Partial kopieren, tauschen oder zurücksetzen","Kopieren nach","Weitere Einstellungen","Wave","Steuerung","Ganzer Tone","Tonhöhen-Hüllkurve","Filter-Hüllkurve","Pegel-Hüllkurve","Taste losgelassen","Ein LFO bewegt eine Einstellung von selbst auf und ab: Vibrato, Wah oder Tremolo.","Stufenkurven","Stufe {0}","Stufen","Zieh an den Ecken. Von links nach rechts liegen die Tasten, von unten nach oben die Anschlagstärke.","Alle Partials","Lass einen Controller dieses Partial beim Spielen bewegen. Jede Quelle kann bis zu vier Einstellungen bewegen.","Partials kombinieren","Das zweite Partial eines Paars kann das erste formen, für metallische oder härtere Klänge.","Dieser Layer spielt seinen eigenen Effekt, nicht den des Tones. Änderungen hier sind daher nicht zu hören.","Effekt des Tones benutzen","Partials mit Ausgang MFX laufen durch diesen Effekt.","Sägezahn","Rechteck","Dreieck","Sinus","Rampe","Dreieck {0}","Sinus {0}","Tiefpass","Tiefpass {0}","Bandpass","Hochpass","Peak","Säge aufwärts","Säge abwärts","Trapez","Sample & Hold","Chaos","Vintage-Sinus","Sync","Ring","Cross-Mod","Cross-Mod {0}","Darunter","Darüber","Beide Seiten","Alle Tasten","Kategorie","Notenpriorität","Gestreckte Stimmung","Analog-Feeling","Unison-Stimmen","Unison-Verstimmung","Legato-Retrigger-Intervall","Glide-Modus","Glide-Typ","Glide beginnt bei","Glide-Kurve","Bend auf, fein","Bend ab, fein","Soft-Pedal-Pegel","Soft-Pedal-Klang","Einfache Hüllkurve (ADSR)","Ring-Pegel","Cross-Mod-Tiefe","Oszillatorphase koppeln","Partials nach Anschlag umschalten","Fade-Kurve","Quelle","Wave-Gruppe","Wave (links)","Wave (rechts)","Wellenform","Wave invertieren","Sync-Wave","Wave-Verstärkung","Pulsbreite","Pulsbreite durch LFO","Verstimmung","Tastenklick","Fett","Oszillatorpegel","FXM (Frequenzmodulation)","FXM-Farbe","FXM-Tiefe","Notenverzögerung, Modus","Notenverzögerung folgt Tempo","Notenverzögerung","Wave folgt dem Tempo","Zufällige Tonhöhe","Folgt den Tasten","Vibrato-Stärke","Stereo-Verstimmung","Hüllkurvenstärke","Hüllkurvenstärke, fein","Hüllkurve durch Anschlag","Attack durch Anschlag","Release durch Anschlag","Hüllkurvenzeit folgt den Tasten","Anschlagkurve der Hüllkurve","Hüllkurvenmodus","LFO startet die Hüllkurve neu","Zeit {0}","Pegel {0}","Startpegel","Endpegel","Sustain","Filtermodell","Filtertyp","VCF-Typ","Flankensteilheit","Low Cut","Cutoff","Cutoff durch Anschlag","Folgt den Tasten ab","Resonanz durch Anschlag","Pegel durch Anschlag","Pegel über die Tasten","Ab Taste","Richtung","Panorama folgt den Tasten","Zufälliges Panorama","Wechselndes Panorama","Stereobreite","Dem Tempo folgen","Rate","Raten-Streuung","Versatz","Verzögerung","Verzögerung folgt den Tasten","Fade-Modus","Fade-Zeit","Neustart bei jeder Taste","Auf Tonhöhe","Auf Filter","Auf Pegel","Auf Panorama","Startphase","Verstärkung tief","Verstärkung mittel","Verstärkung hoch","Frequenz tief","Frequenz mittel","Frequenz hoch","Breite mittel","Frei ausklingen über Taste","Freies Ausklingen","Redamper","Ziel","LFOs koppeln","Tonhöhendrift","Drift-Zyklus","Zustand (Alterung)","Tonhöhenabfall","Filterpegel-Korrektur","Eigene Tones erstellen","\u003col>\u003cli>Öffne \u003cb>Mehr\u003c/b> auf einem Layer und drücke \u003cb>Tone bearbeiten…\u003c/b>\u003c/li>\u003cli>Ein Tone mischt bis zu vier \u003cb>Partials\u003c/b>. Wähle eins, such seine Wave aus und forme es dann mit Filter und Pegel. Jede Änderung hörst du sofort.\u003c/li>\u003cli>Drücke \u003cb>Speichern\u003c/b> und wähle einen Platz. Das Keytar hat 256 für eigene Tones.\u003c/li>\u003cli>Speichere auch das Programm, damit der Layer den neuen Tone weiter benutzt.\u003c/li>\u003c/ol> \u003cp>Deine Tones stehen unter \u003cb>User-Tones\u003c/b> in der Tone-Liste. Dort kannst du auch Tones aus Rolands ZENOLOGY importieren (.svz- und .bin-Dateien).\u003c/p>","Programme anordnen, Setlisten erstellen","\u003cdl>\u003cdt>Anordnen\u003c/dt>\u003cdd>Mit dem Knopf mit zwei Pfeilen über der Programmliste kannst du Programme tauschen, kopieren oder verschieben. Es wird nichts geschrieben, bis du „Auf Keytar schreiben“ drückst, und danach kannst du es rückgängig machen.\u003c/dd> \u003cdt>Setlisten\u003c/dt>\u003cdd>Öffne in der Programmliste die Favoriten und wähle im Menü „Neue Setliste…“. Füge Programme in Spielreihenfolge hinzu, dann gehen die Pfeile ‹ › sie durch.\u003c/dd>\u003c/dl>","Programmliste öffnen","EZ Edge Editor ist Open Source unter der MIT-Lizenz. Quellcode: github.com/jetpackjuggler/ez-edge-editor","Füge Tones aus Rolands ZENOLOGY hinzu (.svz- oder .bin-Dateien). Du wählst aus, welche importiert werden, und kannst sie vorher anhören.","Eine Datei erstellst du in ZENOLOGY mit der Funktion „Export for Hardware“. Sounds aus einer Model Expansion lassen sich nicht exportieren.","Datei auswählen…","Beispiel-Tones testen","Beispiel-Tones","Zum Spielen öffnest du auf einem Layer die Tone-Liste und wählst User-Tones.","Einfacher Modus","Spielen, Klang und Global zeigen nur ein paar große Regler und Tasten. Nichts geht verloren: Schalte ihn aus, um wieder alles zu sehen.","Der einfache Modus ist aus. Du findest ihn unter Werkzeuge › Optionen.","Alle Regler zeigen","Von vorn","Überrasch mich","TASTENGEFÜHL","Leicht klingt schon bei sanftem Anschlag laut. Schwer braucht einen festeren.","Stimmung","Das ersetzt einen anderen Effekt im Programm. Rückgängig holt ihn zurück.","Ein paar große Regler für das gewählte Programm. „Überrasch mich“ springt zu einem zufälligen Programm und mischt den Klang neu. Rückgängig bringt dich zurück.","Zieh auf dem Pad, um den Klang beim Spielen zu verändern.","Transponierung, Stimmung und Tastengefühl für das ganze Keytar.","Geschwindigkeit","Oktaven","Spielt weiter, wenn du loslässt.","Ein Tone dieses Programms spielt Noten auch verzögert. Das ist aus, bis du das Programm wechselst.","App installieren","Öffnet sich über ein eigenes Symbol im Vollbild und funktioniert ohne Internet.","Öffne das Browsermenü und wähle \u003cb>Zum Startbildschirm hinzufügen\u003c/b> oder \u003cb>App installieren\u003c/b>.","Schließe das Keytar per USB-Kabel an dieses Handy oder Tablet an, schalte es ein und tippe auf \u003cb>Keytar verbinden\u003c/b>.\u003cbr>Eventuell brauchst du einen USB-C-Adapter. Wenn der Browser nach MIDI-Geräten fragt, wähle Zulassen.","Installiert. Öffne die App über ihr Symbol.","Kein AX-Edge-MIDI-Port gefunden. Prüfe das USB-Kabel und ob das Keytar eingeschaltet ist, oder wähle die Ports unter \u003cb>Werkzeuge › Verbindung\u003c/b>."]</script>
<script type="application/json" id="lang-es">["Programas","Deshacer","Deshacer (⌘Z)","Rehacer","Rehacer (⇧⌘Z)","Seguir los cambios de preset de otro dispositivo MIDI","Conexión, copia de seguridad, registro MIDI","Emparejar por Bluetooth","Guardar","▶ Demo","Conectar","Sin conexión","Buscar programas…","Todos","★ Favoritos","Ir a una categoría","Conecta tu AX-Edge","Conéctalo a este Mac con un cable USB y pulsa \u003cb>Conectar\u003c/b>.\u003cbr>Chrome pedirá permiso para usar MIDI: acepta.","Enciende el keytar, toca \u003cb>Emparejar por Bluetooth\u003c/b> y elige AX-Edge en la lista.\u003cbr>Después se conecta solo.","Emparejar por Bluetooth","Conectar keytar","▶ Probar con un keytar simulado","Tocar","Programa","Ajustes globales","Programa anterior","Programa siguiente","Programa {0}","Añadir a favoritos","Quitar de favoritos","Cargando programa","Compara la versión guardada y la editada: pulsa para oír la guardada y vuelve a pulsar para regresar a tus cambios","Descartar los cambios y volver a cargar este programa desde el keytar","Revertir","Guardar en el programa","Volumen","Tempo","Consejo: pulsa el nombre de un tono para explorar sonidos; los cambios suenan al momento en el keytar.","Elegir tono","Buscar entre 1296 tonos… (p. ej. saw lead, piano, pad)","Listo","Cerrar","Cuando otro dispositivo MIDI (pedalera, modelador de amplis, DAW…) cambia de preset, el keytar cambia de programa a la vez.","Activado","Dispositivo a escuchar","Canal","Modo","Mismo número (+ desfase)","Mapa propio","Preset entrante N →","programa del keytar N +","Preset entrante (1–128)","Programa del keytar","+ Añadir fila","Prueba (demo)","Simular que un pedal envía el preset","Enviar","Último recibido","Herramientas","Entrada AX-Edge","Salida AX-Edge","Comprobar conexión","Abre la lista de dispositivos MIDI Bluetooth cercanos.","Configurar MIDI Link","Permite que otro dispositivo MIDI cambie los programas del keytar.","Ahora:","activado","¿Nota colgada?","Parar todas las notas","Silencia cualquier nota que siga sonando.","Avanzado","ID de dispositivo","Por defecto 17 (10H). Se detecta al conectar.","ID de modelo","00 00 00 52 (por defecto)","00 00 77 (alternativo)","Cambio de programa por","SysEx (bloque Setup)","Canal PC","Volver a leer los nombres de programa del keytar","Restablecer el keytar simulado","Lo que guardes en la demo queda en este navegador.","Buscar un ajuste o consejo…","Buscar un ajuste o consejo","Ver el recorrido otra vez","Mostrar bytes sin procesar","\u003cb style=\"color:var(--accent)\">DEMO\u003c/b> · sonido de prueba aproximado, no el AX-Edge real · toca con el ratón o las teclas A–L (Z/X = octava)","‹ oct","oct ›","Saltar","Siguiente","Cambios sin guardar","Guardar y cambiar","Descartar cambios","Quedarme aquí","Sonido","Global","Este navegador no tiene Web MIDI. Abre este archivo en \u003cb>Google Chrome\u003c/b> o Edge.","Se bloqueó el acceso MIDI ({0}). Pulsa el icono de la barra de direcciones para permitir MIDI y vuelve a intentarlo.","Keytar desconectado","No se encontró el AX-Edge","Aún no hay keytar. Toca \u003cb>Emparejar por Bluetooth\u003c/b>, elige AX-Edge y vuelve aquí.","No se encontró un puerto MIDI AX-Edge. Comprueba el cable USB y que el keytar esté encendido, o elige los puertos en \u003cb>Herramientas › Conexión\u003c/b>.\u003cbr>(Bluetooth: emparéjalo antes en \u003ci>Configuración de Audio MIDI → Estudio MIDI → Bluetooth\u003c/i>.)","Hablando con el keytar…","El keytar no responde","El keytar está conectado pero no respondió al editor.","Comprobar la conexión","DEMO · {0}","keytar simulado","Conectado: {0}","Se perdieron los cambios sin guardar: el programa se cambió en el keytar","Conecta antes el keytar","Todas las notas paradas","El keytar no respondió. Comprueba la conexión y vuelve a elegir el programa.","Leyendo nombres de programa… {0}/320","Aún no has hecho una copia de seguridad de este keytar. Al guardar se sobrescribe el programa {0}.\n\nOK guarda de todos modos. Cancelar abre Herramientas › Copia.","Guardado en el programa {0}","Se envió, pero el keytar no confirmó el guardado. Mira el registro MIDI.","Doble clic para restablecer","Activar o desactivar el vocoder","Mezcla de voz","Nivel sinte","Sens. micro","Salida","Claridad","Envolvente","Palabras más claras: sube Mezcla de voz para añadir tu voz directa, pon Claridad (filtro paso alto del micro) en 2,5–5 kHz para recuperar las S y las T, usa la envolvente Nítida y baja un poco Nivel sinte si tapa la voz. Deja Sens. micro justo por debajo de donde empieza el ruido.","Vocoder","Ajustes","Tono de usuario {0}","Tono desconocido","Poly","Mono","{0} en todas las capas. Guarda para conservarlo.","Voz","Las capas tienen ajustes distintos (o siguen su tono). Míralo en cada capa.","mixto","Cargando…","Activar o desactivar la capa","Capa {0}","Pulsa para elegir un tono","‹ ant.","sig. ›","Pan","Octava","Brillo","Resonancia","Ataque","Caída","Relajación","Glide","Tiempo glide","Efectos","Chorus","Reverb","Rango de teclas","a","Más","Legato","Unísono","Rango bend","Transposición","Afinación fina","Velocidad","Vel. vibrato","Prof. vibrato","Ret. vibrato","Responde a","Ribbon","Presión del ribbon","Barra de modulación","Mando asignable","Pedal","Aftertouch","Arpegio","Off","Copia el tono, el sonido, el rango de teclas, el EQ y el efecto a la otra capa. Se deshace con ⌘Z.","Copiar","Copiar capa a","Suena la versión guardada","● Cambios sin guardar","Es tu único favorito","Favorito","Las flechas recorren solo los favoritos","‹ › recorren solo los favoritos","Aún no hay favoritos. Usa la ★ junto a un programa para añadirlo.","Ningún programa coincide.","Tono de la capa {0}","Todos los tonos","Ningún tono coincide.","— elegir —","Preset {0} en canal {1} → programa del keytar {2}","Preset {0} en canal {1} (sin asignar)","MIDI Link: programa {0}","Cualquier canal","¿Restablecer el keytar simulado a sus programas de fábrica?","Mono/Poly","Programa anterior","Programa siguiente","Octava abajo","Octava arriba","Transposición abajo","Transposición arriba","Chorus sí/no","Reverb sí/no","EQ sí/no","Compresor sí/no","IFX sí/no","Arpegio sí/no","Hold del arpegio","Unísono sí/no","Modo bend","Iniciar/Parar","Tap tempo","Bend abajo","Bend arriba","Fundido de partes 1","Fundido de partes 2","Pitch bend","Tono","On","Nítida","Suave","Larga","Sistema","Ligera","Media","Pesada","Fijo","Momentáneo","Estándar","Invertida","Single","Límite","Completo","Normal","Propio","Arriba","Abajo","Arriba y abajo","Aleatorio","Orden de notas","Compartido por todos los programas que usan el chorus/delay del sistema, incluido el programa {0}.","Compartido por todos los programas que usan la reverb del sistema, incluido el programa {0}.","Compartido por todos los programas que usan el chorus/delay del sistema.","Compartido por todos los programas que usan la reverb del sistema.","El programa {0} no usa este efecto: tiene su propio chorus/delay (estado: {1}). Apagar este no cambia lo que oyes en ese programa.","El programa {0} no usa este efecto: tiene su propia reverb (estado: {1}). Apagar este no cambia lo que oyes en ese programa.","Apagar el del programa {0}","Programa {0}: chorus/delay apagado. Guarda el programa para conservarlo.","Programa {0}: reverb apagada. Guarda el programa para conservarlo.","Hacer que el programa {0} use este","Guarda el programa para conservarlo","Este programa","Sistema (todos los programas)","Efecto usado","Editas el efecto del sistema, compartido por todos los programas puestos en Sistema.","Editas el chorus/delay propio del programa {0}. Pulsa Guardar para conservarlo.","Editas la reverb propia del programa {0}. Pulsa Guardar para conservarlo.","Tipo","Nivel","Envío a reverb","Solo los que tienen nombre","Mostrar los 20 parámetros","Parámetros del tipo (valores internos)","Valores tal como los guarda el keytar. Roland no publica qué posición corresponde a cada parámetro del AX-Edge, así que los nombres pueden no coincidir. Para confirmarlo, cambia uno en el keytar y mira qué número se mueve.","Conecta el keytar (o inicia la demo) para ver sus ajustes globales.","Chorus / Delay","General","Afinación general","Transposición","Tempo del sistema","Origen del tempo","Afinación de escala","Supresor de ruido del micro","Umbral","Teclado","Curva de velocidad","Ajuste de curva","Botones del mástil S1–S7","Barra, ribbon, mando y pedal","Pulsar","Deslizar a los lados","Apretar más","Girar","Polaridad","Si el pedal funciona al revés, cambia la polaridad.","Son los valores del sistema. Un programa puede usar los suyos en {0} › Controles.","Canales","Canal básico","La capa 1 usa este canal. Las capas 2 a 4 usan los tres siguientes.","Canal cambio prog.","Otro dispositivo puede cambiar de programa por este canal.","Cambio de programa","Recibir cambio prog.","Recibir banco","Enviar cambio prog.","Enviar banco","Teclado externo","Teclado remoto","Actívalo para tocar los sonidos del keytar desde otro teclado MIDI.","Fuentes de control","Cuatro controles MIDI a los que pueden reaccionar sonidos y efectos.","Fuente de control","Control {0}","EQ master","Arrastra un punto numerado a los lados para la frecuencia y arriba o abajo para la ganancia. Los gráficos muestran los ajustes, no el sonido en vivo. Las curvas son aproximadas.","Los gráficos muestran los ajustes, no el sonido en vivo. Las curvas son aproximadas.","Ganancia de entrada","Graves","Medios","Agudos","Medios {0}","Ganancia","Frecuencia","Compresor master","Corte graves / medios","Corte medios / agudos","Se aplican a todos los programas.","Cómo conservarlos al reiniciar","Envío a chorus","Envío a reverb","Efecto","Activar o desactivar el efecto","Ajustes de {0}","Thru: sin efecto. Elige arriba un tipo de efecto.","Deja que un controlador mueva este efecto en vivo. La fuente es el controlador (número CC, bend, aftertouch o los controles del sistema); Sens. es cuánto mueve el destino.","Sens.","Control en tiempo real","Capas","EQ","Controles","Ajustes de capa","EQ y comp.","Chorus y reverb","EQ apagado","Nivel de salida","Nivel de entrada (dB)","Reducción (dB)","fuerte","Banda grave","Banda media","Banda aguda","Todas las bandas","Ratio","Rodilla","Ganancia de salida","Mixto","Las bandas tienen ajustes distintos en: {0}. Cada una se queda como está hasta que muevas su control, que ajusta las tres.","Aquí cada control ajusta las tres bandas.","Ajustar graves, medios y agudos a la vez","Ajustes de","Efecto de la capa {0}","Efecto propio del tono (incluido en {0})","Thru (sin efecto)","El interruptor del programa se ignora mientras una capa usa el efecto de su tono. Si lo apagas aquí, la capa pasa a Propio con el efecto apagado.","Elige abajo un tipo de efecto para la capa {0}","Efecto de inserción (IFX)","{0} · capas {1}","{0} · ninguna capa enviada","{0} · de los ajustes globales","{0} · propio de este programa","Este programa usa el chorus/delay del sistema, así que este interruptor es el mismo de Ajustes globales y afecta a todos los programas puestos en Sistema.","Este programa usa la reverb del sistema, así que este interruptor es el mismo de Ajustes globales y afecta a todos los programas puestos en Sistema.","Este programa usa su propio chorus/delay, así que lo que haya en Ajustes globales no le afecta.","Este programa usa su propia reverb, así que lo que haya en Ajustes globales no le afecta.","Efectos de este programa","Hay 1 efecto activo. Cualquiera de ellos puede añadir eco; apaga los que no quieras.","Hay {0} efectos activos. Cualquiera de ellos puede añadir eco; apaga los que no quieras.","Todos los efectos de este programa están apagados.","{0} sí/no","{0} · capa apagada","{0} más sin usar","{0}. Al pulsarlo en el keytar ese efecto cambia, así que puede volver a encenderse solo (cámbialo en {1} › Controles).","Apagar todos los efectos","…y también la reverb","Apagar todos los efectos y la reverb","Delay, chorus y efectos de capa apagados. La reverb sigue activa.","Todos los efectos apagados","Volver a leer el keytar","Los efectos coinciden con el keytar","Actualizado desde el keytar","Efecto propio del tono","Efecto de capa (MFX)","Origen del efecto","Efecto de la capa {0} apagado","Esta capa usa el efecto incluido en su tono (a menudo un delay). Sus ajustes no se pueden editar y el keytar ignora el interruptor de efecto del programa mientras se usa. Apágalo aquí o elige Propio para escoger tu efecto.","Un efecto adicional compartido por las capas que le envíes, aplicado después del efecto de cada capa.","Capas enviadas a IFX","Los nombres de los parámetros vienen de la Parameter Guide de Roland. La pantalla del keytar puede redondear algunos valores de forma algo distinta.","Ancho (Q)","Cada capa tiene su propio EQ de 3 bandas, antes de los efectos. Arrastra un punto numerado a los lados para la frecuencia y arriba o abajo para la ganancia. El gráfico muestra los ajustes, no el sonido en vivo, y su forma es aproximada.","Hold","Patrón","Duración de nota","Tiempo de gate","Rango de octavas","Shuffle","Cantidad","En cada","La velocidad sigue el tempo ({0} BPM, se ajusta arriba).","Capas que arpegian","Solo las capas activadas aquí tocan el arpegio; las demás suenan normal.","Portamento","Botón Portamento","Botón Hold","Botón Unison","Botón Octave −","Botón Octave +","Botón Program −","Botón Program +","Octave −","Octave +","Program −","Program +","Detrás del mástil","Delante del mástil, cerca de las teclas","Delante del mástil, cerca de la punta","La barra en relieve del mástil. Apriétala hacia abajo.","La tira plana junto a la barra de modulación.","En el borde del mástil, junto a Master Volume.","Un pedal conectado a la toma PEDAL.","Apretar más las teclas que ya mantienes pulsadas.","Fijo: cada pulsación lo enciende o lo apaga. Momentáneo: encendido solo mientras lo mantienes.","Parte delantera del mástil","Dónde están los controles","Toca una parte para ir a su ajuste.","Usa el valor de Ajustes globales. Cambia a Este programa para ajustarlo solo aquí.","Fuentes de control 1–4","Se usa cuando Ajustes globales › MIDI › Fuente de control está en Programa.","Ribbon, deslizar","Ribbon, apretar","Qué capas responden","Iluminado: la capa reacciona a ese control. Aftertouch es apretar más las teclas que mantienes pulsadas.","Cambio de prog.","Selección de banco","Aftertouch poly","Aftertouch de canal","Modulación","Expresión","Escala","Tonalidad","Salida MIDI (teclado maestro)","Asignación de voces","Reserva de voces","Zona de teclas y velocidad","Teclas","Fundido grave","Fundido agudo","Velocidad mín.","Velocidad máx.","Fund. vel. mín.","Fund. vel. máx.","Recibe","Ajustes menos habituales de cada capa. Todo se guarda con el programa.","Nombre","Ajuste","Pad","{0} · {1}","{0} → {1}","{0} ({1})","y {0} cambios más","Deshecho: {0}","Rehecho: {0}","Origen: {0}","Modo: {0}","Control {0}: sensibilidad","Control {0}: destino","{0}: umbral","{0}: ratio","{0}: ataque","{0}: relajación","{0}: rodilla","{0}: ganancia de salida","{0}: ganancia","{0}: frecuencia","{0}: ancho","Afinación de escala {0}","Recibir: {0}","Reserva de voces de la capa {0}","EQ de la capa {0}","Deslizar el ribbon","Polaridad del pedal","Usar el efecto propio del tono","Tonalidad de la escala","Velocidad del vibrato","Profundidad del vibrato","Retardo del vibrato","Tecla más grave","Tecla más aguda","Fundido de velocidad mín.","Fundido de velocidad máx.","Mando de volumen","Salida MIDI","Salida MIDI: {0}","Encendido/apagado","Shuffle en cada","Supresor de ruido","Ajuste de la curva de velocidad","Chorus/delay global","Reverb global","Efecto de inserción","Chorus/delay","Mando","Botones","Solo suena la capa {0}. Toca Solo otra vez para oírlas todas.","Oír solo esta capa. No se guarda.","Voz en todas las capas","Copiar la capa {0} a la capa {1}","Capa {0} copiada a la capa {1}","Copiado","Aún se están leyendo los nombres. Inténtalo en un momento.","Copia cancelada","Copia guardada","Copia guardada, pero {0} elementos no respondieron","Esto sobrescribe {0} en el keytar con la copia del {1}. No se puede deshacer salvo que tengas otra copia. ¿Continuar?","1 programa","{0} programas","los ajustes globales","La restauración se detuvo a medias","Restauración terminada","Cargar «{0}»","«{0}» cargado. Pulsa Guardar para conservarlo en el programa {1}.","¿Dejar el programa {0} como estaba antes de tu último guardado ({1})?","Programa {0} restaurado","Usando el keytar simulado (modo demo).","Este navegador no tiene Web MIDI.","Abre el editor en Google Chrome o Microsoft Edge.","Acceso MIDI permitido (con SysEx).","Se bloqueó el acceso MIDI.","Pulsa el icono a la derecha de la barra de direcciones, permite los dispositivos MIDI y recarga la página.","No hay ningún dispositivo MIDI.","Comprueba el cable USB y que el keytar esté encendido. Prueba otro puerto USB u otro cable (algunos solo cargan). Para Bluetooth, emparéjalo antes en Configuración de Audio MIDI › Estudio MIDI › Bluetooth.","Puertos MIDI: {0} / {1}.","sin entradas","sin salidas","Ningún puerto se llama AX-Edge. Si el keytar aparece con otro nombre, elígelo arriba en los ajustes de Conexión.","No se ha elegido puerto de entrada o salida para el keytar.","Elige los puertos AX-Edge arriba en los ajustes de Conexión.","Usando la entrada «{0}» y la salida «{1}».","Parece una conexión Bluetooth.","El MIDI por Bluetooth funciona, pero es más lento: las copias tardan más. USB es mejor para tareas grandes.","El keytar respondió a la petición de identidad (Roland, ID de dispositivo {0}).","Sin respuesta a la petición de identidad MIDI.","No es un problema si la siguiente comprobación sale bien.","El keytar no responde a las peticiones del editor (SysEx).","Revisa el ID de dispositivo en los ajustes de Conexión (por defecto 17). Asegúrate de que ninguna otra app (el editor de Roland, un DAW) esté usando el puerto. Apaga y enciende el keytar.","El keytar responde a las peticiones del editor (ID de modelo {0}, ID de dispositivo {1}).","Ida y vuelta: unos {0} ms por petición.","Algo lento. Puede deberse a Bluetooth o a un hub USB; se puede editar igualmente.","La conexión funciona, pero el editor no ha terminado de conectarse.","Pulsa Conectar otra vez.","Canal de cambio de programa en el keytar: {0}.","Si está apagado, Bank Select + Program Change y MIDI Link no pueden cambiar de programa.","El keytar acepta cambio de programa y selección de banco.","El keytar ignora: {0}.","cambio de programa y selección de banco","cambio de programa","El editor sigue cambiando de programa por SysEx, pero MIDI Link y el modo «Bank Select + Program Change» los necesitan activados.","Activarlos","El editor envía los cambios de programa por el canal {0}, pero el keytar escucha en el canal {1}.","Usar canal {0}","Comprobaciones terminadas.","Conexión","Consejos","Copia","Opciones","Registro MIDI","Copiar resultados","Comprobando…","Averigua por qué el keytar no se comunica con el editor y cómo arreglarlo.","Consejo","Sin resultados. Prueba otra palabra, como «eco» o «afinación».","Conecta antes el keytar o inicia la demo","Este navegador no puede mantener la pantalla encendida aquí","Tema","Oscuro","Alto contraste","Según el dispositivo","Idioma","Idioma de la app","Los nombres impresos en el keytar o que salen en su pantalla se quedan en inglés.","Aspecto","Según el dispositivo sigue el modo claro u oscuro de tu teléfono u ordenador.","Reducir movimiento","Quita deslizamientos, fundidos y sacudidas.","Tocar y editar","Mantener la pantalla encendida","Evita que la pantalla se apague con el editor abierto. Gasta más batería.","Empezar en","La pantalla que se abre al conectar.","Cambiar con cambios sin guardar","Qué pasa al elegir otro programa antes de guardar.","Preguntarme","Descartarlos","Las flechas recorren","Los botones ‹ › junto al nombre del programa.","Todos los programas","Favoritos","El do central se llama","Las marcas numeran las octavas de forma distinta. Roland usa C4.","Vibración","Un toque breve con los avisos.","Opciones restablecidas","Restablecer opciones","Las opciones se quedan en este dispositivo. Nunca cambian el keytar.","EZ Edge Editor es una app independiente. No está hecha, respaldada ni mantenida por Roland Corporation. Roland y AX-Edge son marcas de Roland Corporation.","Leyendo… {0}","Restaurando… {0}","Cancelar","Hacer copia de todo el keytar","Copia de seguridad","Lee los 320 programas, tus tonos de usuario y los ajustes globales en un solo archivo, junto con tus favoritos y listas de temas. Hazlo antes de guardar nada en el keytar real. Tarda unos minutos por USB.","Última copia: {0}","{0} fallidos","Aún no hay copia.","Ese archivo no es una copia de Edge Editor","Abrir copia…","No hay ninguna copia en este navegador","Usar la última copia","Restaurar","Copia del {0}: {1}.","Archivo de programa del {0}: {1}.","{0} + ajustes globales","Cargar en el editor","Un programa","Lo carga en el programa {0} del editor para que lo oigas antes. No se escribe nada hasta que pulses Guardar.","Restaurar todo","Solo programas","Solo ajustes globales","Exportar este programa","Deshacer último guardado (programa {0}, {1})","Deshacer último guardado","Exportar guarda el programa que editas en un archivo que puedes compartir o cargar más tarde. Deshacer último guardado recupera lo que tenía el programa antes de tu último guardado.","Todo","Ediciones","Del keytar","Notas y CC","Reanudar","Pausa","Borrar","Nada todavía. Aquí aparecen los mensajes entre el editor y el keytar.","El programa {0} tiene cambios sin guardar. ¿Guardarlos antes de ir a {1}?","Velocidad del vibrato","Afinación (semitonos)","Filtro","Espacio","Forma","Vibrato","Afinación","Mezcla","No disponible","Conecta el keytar (o inicia la demo) para tocar con sus sonidos.","Activas","Lista de programas","Efecto de la capa {0}: {1}","{0}: valor exacto","No disponible en esta capa","{0} a {1}","X (izq.–der.)","Y (abajo–arriba)","Cambios del pad deshechos","Restablecer sonido","Se conserva como edición. Pulsa Guardar para almacenarla.","Conservar","Volver al soltar","Consejo: para poner ajustes de efecto en el pad, elige Propio como efecto de esta capa en Sonido › Efectos.","Arrastra en el pad mientras tocas, o toca un número para valores exactos. Los cambios suenan al momento y se pierden al cambiar de programa, salvo que pulses Conservar.","Cambios descartados","Ajuste fino","Escribe un valor","Bajar un paso","Subir un paso","Restablecer","Buscar otra vez","Mando Assignable Control","Mando Master Volume","Canal {0}","Destino {0}","Temperado","Justa mayor","Justa menor","Pitagórica","Mesotónica","Árabe","Conecta el keytar a este ordenador con un cable USB, enciéndelo y pulsa \u003cb>Conectar keytar\u003c/b>.\u003cbr>Cuando el navegador pida usar dispositivos MIDI, elige Permitir.","No se encontró un puerto MIDI AX-Edge. Comprueba el cable USB y que el keytar esté encendido, o elige los puertos en \u003cb>Herramientas › Conexión\u003c/b>.\u003cbr>(¿Usas Bluetooth? Sigue antes los pasos de \u003cb>Conectar por Bluetooth en un Mac\u003c/b>.)","Conectar por Bluetooth en un Mac","En Windows, usa un cable USB.","Ayuda y privacidad","Un editor independiente, no hecho ni respaldado por Roland Corporation.","Elige el keytar simulado para echar un vistazo.","Cierra EZ Edge Editor en tu iPhone o iPad para que no ocupe el Bluetooth del keytar.","En el keytar, pulsa MENU/WRITE, elige SYSTEM y pon Bluetooth en ON.","En el Mac, abre \u003cb>Configuración de Audio MIDI\u003c/b> y elige \u003cb>Ventana › Mostrar estudio MIDI\u003c/b>.","Pulsa \u003cb>Configurar Bluetooth\u003c/b> en la barra de herramientas y luego \u003cb>Conectar\u003c/b> junto al keytar.","Vuelve a esta página en Chrome o Edge y pulsa \u003cb>Conectar keytar\u003c/b>.","En iPhone o iPad, usa la \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">app gratuita\u003c/a>.","Los navegadores del iPhone y el iPad no pueden usar dispositivos MIDI. Para editar un keytar real aquí, descarga la \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">app gratuita\u003c/a>. El keytar simulado sí funciona en este navegador.","Este navegador no puede usar dispositivos MIDI. Abre esta página en \u003cb>Google Chrome\u003c/b> o \u003cb>Microsoft Edge\u003c/b> para conectar tu keytar. El keytar simulado funciona en cualquier navegador.","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Usa el puerto USB COMPUTER. No hace falta driver. Es lo más rápido para las copias de seguridad.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>En el keytar, pulsa MENU/WRITE, elige SYSTEM y pon Bluetooth en ON. En un Mac, emparéjalo en Configuración de Audio MIDI › Estudio MIDI › Bluetooth. En un iPhone o iPad, empareja desde la app EZ Edge Editor.\u003c/dd>\u003c/dl> \u003cp>Ambos llevan solo MIDI, no sonido. Para oír el keytar necesitas auriculares, un ampli o una mesa de mezclas.\u003c/p>","Usar esta app","Atajos útiles","\u003cdl>\u003cdt>Pasos finos\u003c/dt>\u003cdd>Toca el número junto a un control deslizante para ver los botones − y +. Mantén uno pulsado para seguir. En Tocar también puedes escribir un valor.\u003c/dd> \u003cdt>Solo\u003c/dt>\u003cdd>Suena una sola capa mientras trabajas en ella. Nunca se guarda.\u003c/dd> \u003cdt>A/B\u003c/dt>\u003cdd>Alterna entre tus cambios y la versión guardada para compararlos.\u003c/dd> \u003cdt>Favoritos\u003c/dt>\u003cdd>Toca la estrella junto al nombre de un programa. En la lista de programas, abre Favoritos para que las flechas ‹ › recorran solo esos.\u003c/dd> \u003cdt>Nota colgada\u003c/dt>\u003cdd>Parar todas las notas está en la pantalla Tocar y en Herramientas › Conexión.\u003c/dd>\u003c/dl>","Abrir las capas","Controles del mástil","Botones S1 a S7","\u003cp>Los siete botones del mástil van numerados de S1 a S7. Esto es lo que hacen si no los cambias:\u003c/p> \u003cdl>\u003cdt>S1\u003c/dt>\u003cdd>\u003cb>Portamento.\u003c/b> Las notas se deslizan de una a otra. Pulsa para encender y otra vez para apagar.\u003c/dd> \u003cdt>S2\u003c/dt>\u003cdd>\u003cb>Hold.\u003c/b> Las notas siguen sonando mientras lo mantienes, como el pedal de sustain de un piano.\u003c/dd> \u003cdt>S3\u003c/dt>\u003cdd>\u003cb>Unison.\u003c/b> Engorda la capa 1 apilando copias ligeramente desafinadas.\u003c/dd> \u003cdt>S4, S5\u003c/dt>\u003cdd>\u003cb>Octave − y +.\u003c/b> Hasta 3 octavas en cada sentido. Pulsa los dos a la vez para volver a lo normal.\u003c/dd> \u003cdt>S6, S7\u003c/dt>\u003cdd>\u003cb>Program − y +.\u003c/b> Programa anterior o siguiente. Con Favorite encendido, recorren tus favoritos.\u003c/dd>\u003c/dl> \u003cp>S1 a S3 están detrás del mástil, bajo tus dedos. S4 a S7 están delante.\u003c/p>","Ver los ajustes de los botones","Barra de modulación y ribbon","\u003cdl>\u003cdt>Barra\u003c/dt>\u003cdd>La barra en relieve. Apriétala, más fuerte para más efecto. Normalmente añade vibrato.\u003c/dd> \u003cdt>Ribbon\u003c/dt>\u003cdd>La tira plana junto a la barra. Detecta dos cosas: \u003cb>deslizar\u003c/b> a izquierda o derecha, que normalmente sube o baja la afinación, y \u003cb>apretar\u003c/b> más, que normalmente añade vibrato.\u003c/dd>\u003c/dl> \u003cp>Los dos movimientos del ribbon tienen ajustes separados. Si cambias la afinación sin querer cuando solo quieres apretar, pon \u003cb>Deslizar a los lados\u003c/b> en Off.\u003c/p>","Ver los ajustes de barra y ribbon","Mando y pedal","\u003cp>El mando \u003cb>Assignable Control\u003c/b> está en el borde del mástil, junto a Master Volume. Tú eliges qué hace. Lo habitual es Cutoff (CC74), que oscurece el sonido.\u003c/p> \u003cp>El mando no vuelve solo. Si un programa suena apagado o raro, mira si el mando quedó subido y vuelve a ponerlo en 0.\u003c/p> \u003cp>Un \u003cb>pedal\u003c/b> conectado a la toma PEDAL puede hacer lo mismo. Si funciona al revés, cambia su polaridad.\u003c/p>","Ver el ajuste del mando","Ver el ajuste del pedal","Cambiar lo que hace un control","\u003col>\u003cli>Abre \u003cb>Global › Controles\u003c/b> y toca el control en el dibujo.\u003c/li>\u003cli>Elige una función en su menú.\u003c/li>\u003cli>Si es un botón, elige también cómo actúa. \u003cb>Fijo\u003c/b> se enciende con una pulsación y se apaga con la siguiente. \u003cb>Momentáneo\u003c/b> solo está encendido mientras lo mantienes.\u003c/li>\u003cli>Toca y pruébalo. Si no te convence, deshacer está arriba en la pantalla.\u003c/li>\u003c/ol> \u003cp>Los nombres con número CC, como Cutoff (CC74), son controles MIDI estándar. Los demás, como Tap tempo o Chorus sí/no, son propios del keytar.\u003c/p>","Abrir los controles globales","Un programa o todos","\u003cp>Cada control puede tomar su función de uno de dos sitios:\u003c/p> \u003cdl>\u003cdt>Sistema\u003c/dt>\u003cdd>El ajuste de \u003cb>Global › Controles\u003c/b>, compartido por todos los programas que lo usan.\u003c/dd>\u003cdt>Este programa\u003c/dt>\u003cdd>Un ajuste guardado en el programa, que solo vale mientras ese programa está elegido.\u003c/dd>\u003c/dl> \u003cp>Se elige con el selector de cada tarjeta en \u003cb>{P} › Controles\u003c/b>. Si cambias un control en Global y no pasa nada, seguramente el programa actual usa el suyo.\u003c/p>","Abrir los controles de este programa","Cuando un control no hace nada","\u003cp>Revisa esto por orden:\u003c/p> \u003col>\u003cli>\u003cb>Su función.\u003c/b> Puede estar en Off.\u003c/li>\u003cli>\u003cb>De dónde viene la función.\u003c/b> El programa puede usar su propio ajuste en lugar del global.\u003c/li>\u003cli>\u003cb>Qué capas responden.\u003c/b> Cada capa puede ignorar cada control. Los cuadros iluminados indican que la capa reacciona.\u003c/li>\u003cli>\u003cb>El propio sonido.\u003c/b> Algunos tonos responden poco o nada a un control. Compara con otro programa.\u003c/li>\u003c/ol>","Ver qué capas responden","Cómo funciona el keytar","Programas, capas y tonos","\u003cdl>\u003cdt>Tono\u003c/dt>\u003cdd>Un solo sonido, como un saw lead.\u003c/dd>\u003cdt>Capa\u003c/dt>\u003cdd>Un hueco que toca un tono, con su nivel, pan y rango de teclas. El manual de Roland lo llama parte.\u003c/dd>\u003cdt>Programa\u003c/dt>\u003cdd>Todas las capas juntas, más los efectos, el arpegio y los controles. Es lo que eliges en el keytar.\u003c/dd>\u003c/dl> \u003cp>Hay 320 programas: diez categorías de 32.\u003c/p>","Qué se guarda y dónde","\u003cp>\u003cb>Los cambios del programa\u003c/b> se oyen al momento, pero se pierden al cambiar de programa o apagar el keytar, salvo que pulses \u003cb>Guardar\u003c/b>. Guardar sustituye lo que había en ese programa.\u003c/p> \u003cp>\u003cb>Los cambios globales\u003c/b> también se aplican al momento, y Guardar no los incluye. Para conservarlos al reiniciar, usa los botones del keytar:\u003c/p> \u003col>\u003cli>Pulsa MENU/WRITE, elige SYSTEM y pulsa ENTER.\u003c/li>\u003cli>Mantén SHIFT y pulsa MENU/WRITE.\u003c/li>\u003cli>Pulsa ENTER para confirmar.\u003c/li>\u003c/ol> \u003cp>Para chorus, reverb, EQ master y compresor, elige SYSTEM EFFECT en el paso 1.\u003c/p>","Abrir Copia","Conectar por USB o Bluetooth","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Usa el puerto USB COMPUTER. No hace falta driver. Es lo más rápido para las copias de seguridad.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>En el keytar, pulsa MENU/WRITE, elige SYSTEM y pon Bluetooth en ON. Después empareja desde la app, no desde los ajustes de Bluetooth del teléfono.\u003c/dd>\u003c/dl> \u003cp>Ambos llevan solo MIDI, no sonido. Para oír el keytar necesitas auriculares, un ampli o una mesa de mezclas.\u003c/p>","Abrir Conexión","Usarlo con otros equipos MIDI","\u003cul>\u003cli>\u003cb>Canales de las capas.\u003c/b> Las capas 1 a 4 usan cuatro canales seguidos, desde el Canal básico. Si es el 1, la capa 1 está en el canal 1, la capa 2 en el canal 2, y así.\u003c/li> \u003cli>\u003cb>Cambiar de programa desde otro dispositivo.\u003c/b> El keytar escucha en su canal de cambio de programa. Ponlo en Off para ignorarlo.\u003c/li> \u003cli>\u003cb>Tocar otro sinte.\u003c/b> En {P} › Ajustes de capa, abre la salida MIDI de una capa y pon Enviar en MKB (teclado maestro). Esa capa controla entonces el otro equipo, con su canal, banco y programa.\u003c/li>\u003c/ul>","Abrir ajustes MIDI","Abrir Ajustes de capa","Vocoder y micrófono","\u003col>\u003cli>Conecta un micrófono \u003cb>dinámico\u003c/b> a MIC INPUT en el keytar. No admite micrófonos de condensador.\u003c/li>\u003cli>Pon el mando de volumen MIC INPUT más o menos a la mitad.\u003c/li>\u003cli>Elige un programa de la categoría Vocoder/Voice. Los que empiezan por «Voc:» están listos para usar.\u003c/li>\u003cli>Mantén teclas pulsadas y habla o canta. Las teclas marcan la afinación.\u003c/li>\u003c/ol> \u003cp>Si capta el ruido de la sala, activa el supresor de ruido del micro en Global › General.\u003c/p>","Abrir Vocoder","Abrir supresor de ruido","Botones útiles del keytar","\u003cdl>\u003cdt>Bloqueo\u003c/dt>\u003cdd>Mantén LOCK hasta que se ilumine. Los botones del panel dejan de funcionar para que no cambies sonidos sin querer. El mástil sigue funcionando. Mantenlo otra vez para desbloquear.\u003c/dd> \u003cdt>Favoritos\u003c/dt>\u003cdd>Mantén FAVORITE ON y pulsa de 0 a 9 para guardar el programa actual. Después, enciende FAVORITE y pulsa el número.\u003c/dd> \u003cdt>Batería\u003c/dt>\u003cdd>Mantén SHIFT y pulsa FAVORITE BANK para ver la carga.\u003c/dd> \u003cdt>Apagado automático\u003c/dt>\u003cdd>El keytar puede apagarse solo cuando dejas de tocar. Se cambia en MENU › SYSTEM › Auto Off.\u003c/dd>\u003c/dl>","Los 320 programas, por categorías. Elige uno y el keytar cambia a él. Marca con estrella los que más uses.","Da forma al programa elegido: cinco capas, cada una con su tono, más efectos, EQ, arpegio y vocoder.","Oyes cada cambio al momento, pero solo se queda en el keytar cuando pulsas Guardar. Deshacer y rehacer están arriba en la pantalla.","Arrastra en el pad para mover dos ajustes a la vez mientras tocas, o toca un número debajo para valores exactos. Las flechas de arriba cambian de programa.","Ajustes de todo el keytar: afinación, EQ master, reverb compartida, controles y MIDI.","Haz aquí una copia de tu keytar antes de guardar encima de nada. Los consejos explican qué hacen los mandos y botones y encuentran cualquier ajuste. La comprobación de conexión ayuda si no conecta.","Comprueba el cable USB y que el keytar esté encendido. Prueba otro puerto USB u otro cable (algunos solo cargan). Para Bluetooth en un Mac, emparéjalo antes en Configuración de Audio MIDI › Estudio MIDI › Bluetooth.","1/16","1/8","Control {0}: origen","AX-Edge simulado","Claro","Ordenar programas","Intercambiar","Insertar","«{0}» está elegido. Toca dónde debe ir.","Toca dos programas para intercambiarlos. O arrastra uno por su asa.","Toca un programa y luego el hueco donde copiarlo.","Toca un programa y luego el hueco al que moverlo. Los de en medio se desplazan.","Cambian {0} huecos. Aún no se ha escrito nada.","Escribir en el keytar","Deshacer última ordenación","Escribiendo en el keytar. No lo apagues.","¿Salir sin escribir?","El nuevo orden aún no se ha enviado al keytar.","Salir","Seguir ordenando","Primero guarda o descarta los cambios de este programa","¿Escribir el nuevo orden?","Se sobrescribirán {0} programas del keytar. Los favoritos y las listas siguen a sus programas. Puedes deshacerlo después.","El keytar dejó de responder. No se cambió nada.","Nuevo orden escrito y comprobado","No todo se confirmó","El keytar no confirmó estos programas: {0}. Compruébalos, o abre Ordenar otra vez y pulsa Deshacer última ordenación.","{0} programas vuelven a lo que tenían el {1}. Se pierden los cambios guardados en ellos desde entonces.","El keytar no lo confirmó todo. Prueba otra vez Deshacer última ordenación.","Los programas vuelven a estar donde estaban","Lista","Nueva lista de temas…","Nueva lista de temas","Añadir programas","Opciones de la lista","Cambiar nombre","Eliminar lista","Las flechas ‹ › recorren esta lista","Las flechas recorren esta lista","Quitar","Esta lista está vacía. Pulsa Añadir programas y toca los que quieras en el orden en que los tocas.","Es el único programa de esta lista","Añadido a «{0}»","Tonos de usuario","Editar tono…","Editar tono","Leyendo los tonos de usuario…","Importar de ZENOLOGY…","Leer de nuevo","Deshacer último tono guardado","{0} de 256 huecos usados","Aún no hay tonos de usuario. Importa algunos o crea uno con Editar tono en el menú Más de una capa.","El keytar no envió sus tonos de usuario","El tono de usuario {0} vuelve a lo que tenía antes.","Tono de usuario {0} restaurado","El keytar no confirmó el tono. Mira el registro MIDI.","El keytar no envió este tono. Inténtalo de nuevo.","Leyendo el tono…","Nombre del tono","¿Conservar los cambios de este tono?","Se pierden al elegir otro programa, salvo que los guardes como tono de usuario.","Guardar como tono de usuario…","Seguir editando","Guardar tono","El keytar tiene 256 huecos para tus propios tonos. Cualquier programa puede usarlos.","Vacío","Guardar como tono de usuario {0}","Reemplazar tono de usuario {0}","¿Reemplazar este tono?","Reemplazar","El tono de usuario {0} contiene «{1}». Los programas que lo usan tocarán el sonido nuevo.","Guardando…","Guardado como tono de usuario {0}. Guarda también el programa para que esta capa lo siga usando.","Importar tonos","De:","Buscar tonos…","Elegir todos","No elegir ninguno","Escuchar","Parar","Escuchar toca un tono en la capa {0} de momento, sin guardarlo.","Importar 1 tono","Importar {0} tonos","Importando… {0}","Solo hay {0} huecos de usuario libres.","Hay {0} huecos de usuario libres. Los tonos importados van a los primeros.","No se puede usar en el AX-Edge","Usa una onda de expansión, puede sonar distinto","No es un archivo de tonos de ZENOLOGY (.svz o .bin)","No hay tonos en ese archivo","No se pudieron confirmar {0} tonos. Compruébalos antes de tocar.","{0} tonos importados a los tonos de usuario","Tono importado a los tonos de usuario","1 tono de usuario","{0} tonos de usuario","{0} programas + {1} tonos de usuario","Solo tonos de usuario","Restauración terminada, pero no se pudieron confirmar {0} elementos","Mapas de datos de tonos y ZENOLOGY: ax-edge-editor de Kryštof Andráš, © 2026, usado bajo la licencia MIT.","Buscar ondas…","Banco de ondas","Leyendo la lista de ondas…","El keytar no envió los nombres de sus ondas. Elige una por número.","Número de onda","Parcial","Parcial {0}","Parciales {0}","Parcial {0} on/off","Nivel del parcial {0}","Este parcial da forma al parcial {0}, así que algunos de sus ajustes no tienen efecto. Cámbialo en Tono completo.","Copiar, intercambiar o restablecer este parcial","Copiar a","Más ajustes","Onda","Control","Tono completo","Envolvente de tono","Envolvente de filtro","Envolvente de nivel","tecla soltada","Un LFO sube y baja un ajuste por sí solo: vibrato, wah o trémolo.","Curvas de los pasos","Paso {0}","Pasos","Arrastra las esquinas. De izquierda a derecha están las teclas; de abajo arriba, la fuerza con que se tocan.","Todos los parciales","Deja que un controlador mueva este parcial mientras tocas. Cada fuente puede mover hasta cuatro ajustes.","Combinar parciales","El segundo parcial de un par puede dar forma al primero para sonidos metálicos o más duros.","Esta capa usa su propio efecto, no el del tono, así que los cambios de aquí no se oyen.","Usar el efecto del tono","Los parciales con salida MFX pasan por este efecto.","Sierra","Cuadrada","Triángulo","Seno","Rampa","Triángulo {0}","Seno {0}","Paso bajo","Paso bajo {0}","Paso banda","Paso alto","Pico","Sierra ascendente","Sierra descendente","Trapecio","Sample & hold","Caos","Seno vintage","Sync","Anillo","Mod. cruzada","Mod. cruzada {0}","Por debajo","Por encima","Ambos lados","Todas las teclas","Categoría","Prioridad de notas","Afinación estirada","Carácter analógico","Voces de unísono","Desafinación de unísono","Intervalo de redisparo legato","Modo de glide","Tipo de glide","El glide empieza en","Curva de glide","Bend arriba, fino","Bend abajo, fino","Nivel del pedal suave","Timbre del pedal suave","Envolvente simple (ADSR)","Nivel de anillo","Profundidad de mod. cruzada","Fijar fase de osciladores","Cambiar parciales por velocidad","Curva de fundido","Fuente","Grupo de ondas","Onda (izquierda)","Onda (derecha)","Forma de onda","Invertir onda","Onda de sync","Ganancia de onda","Ancho de pulso","Ancho de pulso por LFO","Desafinación","Clic de tecla","Grosor","Nivel del oscilador","FXM (modulación de frecuencia)","Color FXM","Profundidad FXM","Modo de retardo de nota","El retardo de nota sigue el tempo","Retardo de nota","La onda sigue el tempo","Tono aleatorio","Seguir las teclas","Cantidad de vibrato","Desafinación estéreo","Cantidad de envolvente","Cantidad de envolvente, fina","Envolvente por velocidad","Ataque por velocidad","Release por velocidad","El tiempo de envolvente sigue las teclas","Curva de velocidad de envolvente","Modo de envolvente","El LFO reinicia la envolvente","Tiempo {0}","Nivel {0}","Nivel inicial","Nivel final","Sustain","Modelo de filtro","Tipo de filtro","Tipo de VCF","Pendiente","Corte de graves","Corte","Corte por velocidad","Seguir las teclas desde","Resonancia por velocidad","Nivel por velocidad","Nivel a lo largo del teclado","Desde la tecla","Dirección","El pan sigue las teclas","Pan aleatorio","Pan alterno","Ancho estéreo","Seguir el tempo","Velocidad (rate)","Variación de velocidad","Desplazamiento","Retardo","El retardo sigue las teclas","Modo de fundido","Tiempo de fundido","Reiniciar en cada tecla","Al tono","Al filtro","Al nivel","Al pan","Fase inicial","Ganancia de graves","Ganancia de medios","Ganancia de agudos","Frecuencia de graves","Frecuencia de medios","Frecuencia de agudos","Ancho de medios","Resonar libre sobre la tecla","Caída de resonancia libre","Redamper","Destino","Vincular los LFO","Deriva de tono","Ciclo de deriva","Estado (envejecimiento)","Caída de tono","Corrección de ganancia del filtro","Crea tus propios tonos","\u003col>\u003cli>Abre \u003cb>Más\u003c/b> en una capa y pulsa \u003cb>Editar tono…\u003c/b>\u003c/li>\u003cli>Un tono mezcla hasta cuatro \u003cb>parciales\u003c/b>. Elige uno, escoge su onda y dale forma con Filtro y Nivel. Oyes cada cambio al momento.\u003c/li>\u003cli>Pulsa \u003cb>Guardar\u003c/b> y elige un hueco. El keytar tiene 256 para tus tonos.\u003c/li>\u003cli>Guarda también el programa para que la capa siga usando el tono nuevo.\u003c/li>\u003c/ol> \u003cp>Tus tonos están en \u003cb>Tonos de usuario\u003c/b>, en la lista de tonos. Ahí también puedes importar tonos hechos en ZENOLOGY de Roland (archivos .svz y .bin).\u003c/p>","Ordenar programas y crear listas de temas","\u003cdl>\u003cdt>Ordenar\u003c/dt>\u003cdd>El botón con dos flechas encima de la lista de programas permite intercambiar, copiar o mover programas. No se escribe nada hasta que pulsas Escribir en el keytar, y después puedes deshacerlo.\u003c/dd> \u003cdt>Listas de temas\u003c/dt>\u003cdd>En la lista de programas, abre Favoritos y elige Nueva lista de temas… en el menú. Añade programas en el orden en que los tocas y las flechas ‹ › los recorrerán.\u003c/dd>\u003c/dl>","Abrir la lista de programas","EZ Edge Editor es de código abierto bajo la licencia MIT. Código fuente: github.com/jetpackjuggler/ez-edge-editor","Añade tonos hechos en ZENOLOGY de Roland, en archivos .svz o .bin. Eliges cuáles importar y puedes escucharlos antes.","Para crear un archivo, usa la función Export for Hardware de ZENOLOGY. Los sonidos hechos con una Model Expansion no se pueden exportar.","Elegir un archivo…","Probar tonos de ejemplo","Tonos de ejemplo","Para tocar uno, abre la lista de tonos en una capa y elige Tonos de usuario.","Modo sencillo","Tocar, Sonido y Global muestran solo unos pocos controles y botones grandes. No se pierde nada: desactívalo para volver a verlo todo.","El modo sencillo está desactivado. Está en Herramientas › Opciones.","Mostrar todos los controles","Empezar de nuevo","Sorpréndeme","TACTO DE LAS TECLAS","Ligera suena fuerte con un toque suave. Pesada necesita uno más firme.","Afinación","Esto ocupa el lugar de otro efecto del programa. Deshacer lo recupera.","Unos pocos controles grandes para el programa elegido. Sorpréndeme salta a un programa al azar y mezcla su sonido. Deshacer te devuelve al anterior.","Arrastra en el pad para cambiar el sonido mientras tocas.","Transposición, afinación y tacto de las teclas de todo el keytar.","Velocidad","Octavas","Sigue sonando al soltar las teclas.","Un tono de este programa también toca notas con retardo. Eso queda desactivado hasta que cambies de programa.","Instalar app","Se abre a pantalla completa desde su propio icono y funciona sin internet.","Abre el menú del navegador y elige \u003cb>Añadir a pantalla de inicio\u003c/b> o \u003cb>Instalar aplicación\u003c/b>.","Conecta el keytar a este teléfono o tableta con un cable USB, enciéndelo y pulsa \u003cb>Conectar keytar\u003c/b>.\u003cbr>Puede que necesites un adaptador USB-C. Cuando el navegador pida usar dispositivos MIDI, elige Permitir.","Instalada. Ábrela desde su icono.","No se encontró un puerto MIDI AX-Edge. Comprueba el cable USB y que el keytar esté encendido, o elige los puertos en \u003cb>Herramientas › Conexión\u003c/b>."]</script>
<script type="application/json" id="lang-fr">["Programmes","Annuler","Annuler (⌘Z)","Rétablir","Rétablir (⇧⌘Z)","Suivre les changements de preset d'un autre appareil MIDI","Connexion, sauvegarde, journal MIDI","Jumelage Bluetooth","Enregistrer","▶ Démo","Connecter","Non connecté","Rechercher un programme…","Tous","★ Favoris","Aller à une catégorie","Connectez votre AX-Edge","Reliez-le à ce Mac avec un câble USB, puis cliquez sur \u003cb>Connecter\u003c/b>.\u003cbr>Chrome demandera l'accès MIDI : acceptez.","Allumez le keytar, touchez \u003cb>Jumeler en Bluetooth\u003c/b> et choisissez AX-Edge dans la liste.\u003cbr>Ensuite, il se connecte tout seul.","Jumeler en Bluetooth","Connecter le keytar","▶ Essayer avec un keytar simulé","Jouer","Programme","Réglages globaux","Programme précédent","Programme suivant","Programme {0}","Ajouter aux favoris","Retirer des favoris","Chargement du programme","Comparer la version enregistrée et la version modifiée : cliquez pour entendre l'enregistrée, cliquez encore pour revenir à vos modifications","Abandonner les modifications et recharger ce programme depuis le keytar","Rétablir l'original","Enregistrer dans le programme","Volume","Tempo","Astuce : cliquez sur le nom d'un tone pour parcourir les sons ; les changements s'entendent aussitôt sur le keytar.","Choisir un tone","Rechercher parmi 1 296 tones… (ex. saw lead, piano, pad)","OK","Fermer","Quand un autre appareil MIDI (pédalier, modélisateur d'ampli, DAW…) change de preset, le keytar change de programme en même temps.","Activé","Appareil à écouter","Canal","Mode","Même numéro (+ décalage)","Table personnalisée","Preset entrant N →","programme du keytar N +","Preset entrant (1–128)","Programme du keytar","+ Ajouter une ligne","Test (démo)","Simuler une pédale qui envoie le preset","Envoyer","Dernier reçu","Outils","Entrée AX-Edge","Sortie AX-Edge","Test de connexion","Ouvre la liste des appareils MIDI Bluetooth à proximité.","Configurer MIDI Link","Permet à un autre appareil MIDI de changer les programmes du keytar.","Actuellement :","activé","Note bloquée ?","Couper toutes les notes","Coupe toute note qui continue de sonner.","Avancé","ID d'appareil","17 (10H) par défaut. Détecté à la connexion.","ID de modèle","00 00 00 52 (par défaut)","00 00 77 (alternatif)","Changement de programme par","SysEx (bloc Setup)","Canal PC","Relire les noms de programmes du keytar","Réinitialiser le keytar simulé","Les enregistrements de la démo restent dans ce navigateur.","Chercher un réglage ou une astuce…","Chercher un réglage ou une astuce","Revoir la visite guidée","Afficher les octets bruts","\u003cb style=\"color:var(--accent)\">DÉMO\u003c/b> · aperçu sonore approximatif, pas le vrai AX-Edge · jouez à la souris ou avec les touches A–L (Z/X = octave)","‹ oct","oct ›","Passer","Suivant","Modifications non enregistrées","Enregistrer et changer","Abandonner les modifications","Rester ici","Son","Global","Ce navigateur n'a pas Web MIDI. Ouvrez ce fichier dans \u003cb>Google Chrome\u003c/b> ou Edge.","L'accès MIDI a été bloqué ({0}). Cliquez sur l'icône de la barre d'adresse pour autoriser le MIDI, puis réessayez.","Keytar déconnecté","Aucun AX-Edge trouvé","Pas encore de keytar. Touchez \u003cb>Jumeler en Bluetooth\u003c/b>, choisissez AX-Edge, puis revenez ici.","Aucun port MIDI AX-Edge trouvé. Vérifiez le câble USB et que le keytar est allumé, ou choisissez les ports dans \u003cb>Outils › Connexion\u003c/b>.\u003cbr>(Bluetooth : jumelez-le d'abord dans \u003ci>Configuration audio et MIDI → Studio MIDI → Bluetooth\u003c/i>.)","Communication avec le keytar…","Le keytar ne répond pas","Le keytar est connecté mais n'a pas répondu à l'éditeur.","Lancer le test de connexion","DÉMO · {0}","keytar simulé","Connecté : {0}","Modifications non enregistrées perdues : programme changé sur le keytar","Connectez d'abord le keytar","Toutes les notes sont coupées","Le keytar n'a pas répondu. Vérifiez la connexion, puis choisissez à nouveau le programme.","Lecture des noms de programmes… {0}/320","Vous n'avez pas encore sauvegardé ce keytar. L'enregistrement remplace le programme {0}.\n\nOK enregistre quand même. Annuler ouvre Outils › Sauvegarde.","Enregistré dans le programme {0}","Envoyé, mais le keytar n'a pas confirmé l'enregistrement. Consultez le journal MIDI.","Double-cliquez pour réinitialiser","Vocodeur oui/non","Dosage voix","Niveau synthé","Sens. micro","Sortie","Clarté","Enveloppe","Pour des mots plus clairs : montez Dosage voix pour ajouter votre voix directe, réglez Clarté (passe-haut du micro) vers 2,5–5 kHz pour retrouver les S et les T, utilisez l'enveloppe Nette et baissez un peu Niveau synthé s'il couvre la voix. Gardez Sens. micro juste sous le seuil où le bruit apparaît.","Vocodeur","Réglages","Tone utilisateur {0}","Tone inconnu","Poly","Mono","{0} sur toutes les couches. Enregistrez pour garder.","Voix","Les couches sont réglées différemment (ou suivent leur tone). Voyez la carte de chaque couche.","mixte","Chargement…","Couche oui/non","Couche {0}","Cliquez pour choisir un tone","‹ préc.","suiv. ›","Pan","Octave","Brillance","Résonance","Attaque","Decay","Relâchement","Glide","Temps de glide","Effets","Chorus","Réverb","Étendue du clavier","à","Plus","Legato","Unisson","Plage de bend","Transposition","Accord fin","Vélocité","Vit. vibrato","Prof. vibrato","Délai vibrato","Réagit à","Ruban","Pression du ruban","Barre de modulation","Bouton assignable","Pédale","Aftertouch","Arpège","Off","Copie le tone, le son, l'étendue, l'EQ et l'effet sur l'autre couche. S'annule avec ⌘Z.","Copier","Copier la couche vers","Vous entendez la version enregistrée","● Modifications non enregistrées","C'est votre seul favori","Favori","Les flèches parcourent seulement les favoris","‹ › parcourent seulement les favoris","Pas encore de favoris. Utilisez la ★ à côté d'un programme pour en ajouter.","Aucun programme trouvé.","Tone de la couche {0}","Tous les tones","Aucun tone trouvé.","— choisir —","Preset {0} sur canal {1} → programme du keytar {2}","Preset {0} sur canal {1} (non assigné)","MIDI Link : programme {0}","Tous les canaux","Remettre le keytar simulé à ses programmes d'usine ?","Mono/Poly","Programme précédent","Programme suivant","Octave inférieure","Octave supérieure","Transposition −","Transposition +","Chorus oui/non","Réverb oui/non","EQ oui/non","Compresseur oui/non","IFX oui/non","Arpège oui/non","Maintien de l'arpège","Unisson oui/non","Mode de bend","Démarrer/Arrêter","Tap tempo","Bend vers le bas","Bend vers le haut","Fondu de parties 1","Fondu de parties 2","Pitch bend","Tone","On","Nette","Douce","Longue","Système","Léger","Moyen","Lourd","Verrouillé","Momentané","Standard","Inversée","Simple","Limité","Complet","Normal","Perso","Haut","Bas","Haut et bas","Aléatoire","Ordre joué","Partagé par tous les programmes qui utilisent le chorus/delay du système, y compris le programme {0}.","Partagé par tous les programmes qui utilisent la réverb du système, y compris le programme {0}.","Partagé par tous les programmes qui utilisent le chorus/delay du système.","Partagé par tous les programmes qui utilisent la réverb du système.","Le programme {0} n'utilise pas cet effet : il a son propre chorus/delay (état : {1}). Couper celui-ci ne changera rien pour ce programme.","Le programme {0} n'utilise pas cet effet : il a sa propre réverb (état : {1}). Couper celui-ci ne changera rien pour ce programme.","Couper l'effet propre au programme {0}","Programme {0} : chorus/delay coupé. Enregistrez le programme pour garder.","Programme {0} : réverb coupée. Enregistrez le programme pour garder.","Faire utiliser cet effet au programme {0}","Enregistrez le programme pour garder","Ce programme","Système (tous les programmes)","Effet utilisé","Vous modifiez l'effet du système, partagé par tous les programmes réglés sur Système.","Vous modifiez le chorus/delay propre au programme {0}. Touchez Enregistrer pour garder.","Vous modifiez la réverb propre au programme {0}. Touchez Enregistrer pour garder.","Type","Niveau","Envoi vers réverb","Seulement les paramètres nommés","Afficher les 20 emplacements","Paramètres du type (valeurs brutes)","Valeurs brutes telles que le keytar les stocke. Roland ne publie pas la correspondance des emplacements sur l'AX-Edge, donc les noms peuvent être inexacts. Pour vérifier, changez un réglage sur le keytar et regardez quel nombre bouge.","Connectez le keytar (ou lancez la démo) pour voir ses réglages globaux.","Chorus / Delay","Général","Accord général","Transposition","Tempo système","Source du tempo","Accord de gamme","Réducteur de bruit du micro","Seuil","Clavier","Courbe de vélocité","Décalage courbe","Boutons du manche S1–S7","Barre, ruban, bouton rotatif et pédale","Appuyer","Glisser sur le côté","Appuyer plus fort","Tourner","Polarité","Si la pédale fonctionne à l'envers, inversez la polarité.","Ce sont les valeurs du système. Un programme peut avoir les siennes dans {0} › Contrôleurs.","Canaux","Canal de base","La couche 1 utilise ce canal. Les couches 2 à 4 utilisent les trois suivants.","Canal chgt prog.","Un autre appareil peut changer de programme sur ce canal.","Changement de programme","Recevoir chgt prog.","Recevoir banque","Envoyer chgt prog.","Envoyer banque","Clavier externe","Clavier distant","Activez pour jouer les sons du keytar depuis un autre clavier MIDI.","Sources de contrôle","Quatre contrôles MIDI auxquels sons et effets peuvent réagir.","Source de contrôle","Contrôle {0}","EQ master","Glissez un point numéroté sur le côté pour la fréquence, vers le haut ou le bas pour le gain. Les graphiques montrent les réglages, pas le son en direct. Les courbes sont approximatives.","Les graphiques montrent les réglages, pas le son en direct. Les courbes sont approximatives.","Gain d'entrée","Grave","Médium","Aigu","Médium {0}","Gain","Fréquence","Compresseur master","Coupure grave / médium","Coupure médium / aigu","Valables pour tous les programmes.","Comment les garder après un redémarrage","Envoi chorus","Envoi réverb","Effet","Effet oui/non","Réglages : {0}","Thru : aucun effet. Choisissez un type d'effet ci-dessus.","Laissez un contrôleur piloter cet effet en direct. La source est le contrôleur (numéro CC, bend, aftertouch ou contrôles du système) ; Sens. règle l'amplitude du mouvement.","Sens.","Contrôle en temps réel","Couches","EQ","Contrôleurs","Config. couches","EQ et comp.","Chorus et réverb","EQ désactivé","Niveau de sortie","Niveau d'entrée (dB)","Réduction (dB)","fort","Bande grave","Bande médium","Bande aiguë","Toutes les bandes","Ratio","Knee","Gain de sortie","Mixte","Les bandes diffèrent pour : {0}. Chacune reste telle quelle jusqu'à ce que vous bougiez son contrôle, qui règle alors les trois.","Ici, chaque contrôle règle les trois bandes.","Régler grave, médium et aigu ensemble","Réglages de","Effet de la couche {0}","Effet propre au tone (intégré à {0})","Thru (aucun effet)","L'interrupteur du programme est ignoré tant qu'une couche utilise l'effet de son tone. Le couper ici fait passer la couche en Perso avec l'effet coupé.","Choisissez ci-dessous un type d'effet pour la couche {0}","Effet d'insertion (IFX)","{0} · couches {1}","{0} · aucune couche envoyée","{0} · des réglages globaux","{0} · propre à ce programme","Ce programme utilise le chorus/delay du système : cet interrupteur est le même que dans Réglages globaux et agit sur tous les programmes réglés sur Système.","Ce programme utilise la réverb du système : cet interrupteur est le même que dans Réglages globaux et agit sur tous les programmes réglés sur Système.","Ce programme utilise son propre chorus/delay : les Réglages globaux n'ont pas d'effet ici.","Ce programme utilise sa propre réverb : les Réglages globaux n'ont pas d'effet ici.","Effets de ce programme","1 effet est actif. Chacun peut ajouter un écho ; coupez ceux dont vous ne voulez pas.","{0} effets sont actifs. Chacun peut ajouter un écho ; coupez ceux dont vous ne voulez pas.","Tous les effets de ce programme sont coupés.","{0} oui/non","{0} · couche coupée","{0} autres non utilisés","{0}. Appuyer dessus sur le keytar bascule cet effet : il peut donc revenir tout seul (à changer dans {1} › Contrôleurs).","Couper tous les effets","…et la réverb aussi","Couper tous les effets et la réverb","Delay, chorus et effets de couche coupés. La réverb reste active.","Tous les effets sont coupés","Relire le keytar","Les effets correspondent au keytar","Mis à jour depuis le keytar","Effet du tone","Effet de couche (MFX)","Source de l'effet","Effet de la couche {0} coupé","Cette couche joue l'effet intégré à son tone (souvent un delay). Ses réglages ne sont pas modifiables et le keytar ignore l'interrupteur d'effet du programme pendant ce temps. Coupez-le ici, ou choisissez Perso pour prendre votre propre effet.","Un effet supplémentaire partagé par les couches que vous y envoyez, appliqué après l'effet de chaque couche.","Couches envoyées à l'IFX","Les noms des paramètres viennent du Parameter Guide de Roland. L'écran du keytar peut arrondir certaines valeurs un peu différemment.","Largeur (Q)","Chaque couche a son EQ 3 bandes, avant les effets. Glissez un point numéroté sur le côté pour la fréquence, vers le haut ou le bas pour le gain. Le graphique montre les réglages, pas le son en direct, et sa forme est approximative.","Hold","Motif","Durée des notes","Temps de gate","Étendue en octaves","Shuffle","Quantité","Toutes les","La vitesse suit le tempo ({0} BPM, réglé en haut).","Couches arpégées","Seules les couches activées ici jouent l'arpège ; les autres jouent normalement.","Portamento","Bouton Portamento","Bouton Hold","Bouton Unison","Bouton Octave −","Bouton Octave +","Bouton Program −","Bouton Program +","Octave −","Octave +","Program −","Program +","Arrière du manche","Avant du manche, près des touches","Avant du manche, près du bout","La barre en relief du manche. Appuyez dessus.","La bande plate à côté de la barre de modulation.","Sur le bord du manche, à côté de Master Volume.","Une pédale branchée sur la prise PEDAL.","Appuyer plus fort sur des touches déjà enfoncées.","Verrouillé : chaque appui active ou coupe. Momentané : actif seulement pendant l'appui.","Avant du manche","Où se trouvent les contrôles","Touchez une partie pour aller à son réglage.","Suit les Réglages globaux. Passez à Ce programme pour le régler seulement ici.","Sources de contrôle 1–4","Utilisé quand Réglages globaux › MIDI › Source de contrôle est sur Programme.","Ruban, glisser","Ruban, appuyer","Quelles couches réagissent","Allumé : la couche réagit à ce contrôle. L'aftertouch consiste à appuyer plus fort sur des touches déjà enfoncées.","Chgt de prog.","Sélection de banque","Aftertouch poly","Aftertouch de canal","Modulation","Expression","Gamme","Tonalité","Sortie MIDI (clavier maître)","Affectation des voix","Réserve de voix","Zone de touches et vélocité","Touches","Fondu grave","Fondu aigu","Vélocité min.","Vélocité max.","Fondu vél. min.","Fondu vél. max.","Reçoit","Réglages moins courants de chaque couche. Tout est enregistré avec le programme.","Nom","Réglage","Pad","{0} · {1}","{0} → {1}","{0} ({1})","et {0} autres changements","Annulé : {0}","Rétabli : {0}","Source : {0}","Mode : {0}","Contrôle {0} : sensibilité","Contrôle {0} : cible","{0} : seuil","{0} : ratio","{0} : attaque","{0} : relâchement","{0} : knee","{0} : gain de sortie","{0} : gain","{0} : fréquence","{0} : largeur","Accord de gamme {0}","Réception : {0}","Réserve de voix de la couche {0}","EQ de la couche {0}","Glissement du ruban","Polarité de la pédale","Utiliser l'effet du tone","Tonalité de la gamme","Vitesse du vibrato","Profondeur du vibrato","Délai du vibrato","Touche la plus basse","Touche la plus haute","Fondu de vélocité min.","Fondu de vélocité max.","Bouton de volume","Sortie MIDI","Sortie MIDI : {0}","Oui/non","Shuffle toutes les","Réducteur de bruit","Décalage de la courbe de vélocité","Chorus/delay global","Réverb globale","Effet d'insertion","Chorus/delay","Bouton rotatif","Boutons","Seule la couche {0} joue. Touchez Solo à nouveau pour toutes les entendre.","Écouter seulement cette couche. Non enregistré.","Voix sur toutes les couches","Copier la couche {0} vers la couche {1}","Couche {0} copiée vers la couche {1}","Copié","Lecture des noms de programmes en cours. Réessayez dans un instant.","Sauvegarde annulée","Sauvegarde terminée","Sauvegarde terminée, mais {0} éléments n'ont pas répondu","Cela remplace {0} sur le keytar par la sauvegarde du {1}. C'est irréversible sans une autre sauvegarde. Continuer ?","1 programme","{0} programmes","les réglages globaux","Restauration arrêtée en cours de route","Restauration terminée","Charger « {0} »","« {0} » chargé. Touchez Enregistrer pour le garder dans le programme {1}.","Remettre le programme {0} tel qu'il était avant votre dernier enregistrement ({1}) ?","Programme {0} restauré","Keytar simulé utilisé (mode démo).","Ce navigateur n'a pas Web MIDI.","Ouvrez l'éditeur dans Google Chrome ou Microsoft Edge.","Accès MIDI autorisé (avec SysEx).","L'accès MIDI a été bloqué.","Cliquez sur l'icône à droite de la barre d'adresse, autorisez les appareils MIDI, puis rechargez la page.","Aucun appareil MIDI.","Vérifiez le câble USB et que le keytar est allumé. Essayez un autre port USB ou un autre câble (certains ne font que charger). En Bluetooth, jumelez-le d'abord dans Configuration audio et MIDI › Studio MIDI › Bluetooth.","Ports MIDI : {0} / {1}.","aucune entrée","aucune sortie","Aucun port ne s'appelle AX-Edge. Si le keytar apparaît sous un autre nom, choisissez-le plus haut dans les réglages de Connexion.","Aucun port d'entrée ou de sortie choisi pour le keytar.","Choisissez les ports AX-Edge plus haut dans les réglages de Connexion.","Entrée utilisée : « {0} », sortie : « {1} ».","On dirait une connexion Bluetooth.","Le MIDI Bluetooth fonctionne mais il est plus lent : les sauvegardes prennent plus de temps. L'USB convient mieux aux gros travaux.","Le keytar a répondu à la demande d'identité (Roland, ID d'appareil {0}).","Pas de réponse à la demande d'identité MIDI.","Ce n'est pas un problème si le test suivant réussit.","Le keytar ne répond pas aux demandes de l'éditeur (SysEx).","Vérifiez l'ID d'appareil dans les réglages de Connexion (17 par défaut). Assurez-vous qu'aucune autre app (l'éditeur de Roland, un DAW) n'occupe le port. Éteignez puis rallumez le keytar.","Le keytar répond aux demandes de l'éditeur (ID de modèle {0}, ID d'appareil {1}).","Aller-retour : environ {0} ms par demande.","Un peu lent. Le Bluetooth ou un hub USB peut en être la cause ; l'édition fonctionne quand même.","La connexion fonctionne, mais l'éditeur n'a pas fini de se connecter.","Touchez Connecter à nouveau.","Canal de changement de programme sur le keytar : {0}.","S'il est sur Off, Bank Select + Program Change et MIDI Link ne peuvent pas changer de programme.","Le keytar accepte le changement de programme et la sélection de banque.","Le keytar ignore : {0}.","changement de programme et sélection de banque","changement de programme","L'éditeur change toujours de programme par SysEx, mais MIDI Link et le mode « Bank Select + Program Change » en ont besoin.","Les activer","L'éditeur envoie les changements de programme sur le canal {0}, mais le keytar écoute le canal {1}.","Utiliser le canal {0}","Tests terminés.","Connexion","Astuces","Sauvegarde","Options","Journal MIDI","Copier les résultats","Test en cours…","Trouve pourquoi le keytar ne communique pas avec l'éditeur, et comment y remédier.","Astuce","Aucun résultat. Essayez un autre mot, comme « écho » ou « accord ».","Connectez d'abord le keytar ou lancez la démo","Ce navigateur ne peut pas garder l'écran allumé ici","Thème","Sombre","Contraste élevé","Comme l'appareil","Langue","Langue de l'app","Les noms imprimés sur le keytar ou affichés sur son écran restent en anglais.","Apparence","Comme l'appareil suit le réglage clair ou sombre de votre téléphone ou ordinateur.","Réduire les animations","Supprime les glissements, fondus et secousses.","Jeu et édition","Garder l'écran allumé","Empêche l'écran de s'éteindre quand l'éditeur est ouvert. Consomme plus de batterie.","Démarrer sur","L'écran qui s'ouvre après la connexion.","Changer avec des modifications non enregistrées","Ce qui se passe quand vous choisissez un autre programme avant d'enregistrer.","Demander","Les abandonner","Les flèches parcourent","Les boutons ‹ › à côté du nom du programme.","Tous les programmes","Favoris","Le do central s'appelle","Les marques numérotent les octaves différemment. Roland utilise C4.","Vibration","Une brève vibration avec les avertissements.","Options réinitialisées","Réinitialiser les options","Les options restent sur cet appareil. Elles ne changent jamais le keytar.","EZ Edge Editor est une app indépendante. Elle n'est ni créée, ni approuvée, ni prise en charge par Roland Corporation. Roland et AX-Edge sont des marques de Roland Corporation.","Lecture… {0}","Restauration… {0}","Annuler","Sauvegarder tout le keytar","Sauvegarder","Lit les 320 programmes, vos tones utilisateur et les réglages globaux dans un seul fichier, avec vos favoris et vos setlists. Faites-le avant d'enregistrer quoi que ce soit sur le vrai keytar. Prend quelques minutes en USB.","Dernière sauvegarde : {0}","{0} en échec","Pas encore de sauvegarde.","Ce fichier n'est pas une sauvegarde Edge Editor","Ouvrir une sauvegarde…","Aucune sauvegarde dans ce navigateur","Utiliser la dernière sauvegarde","Restaurer","Sauvegarde du {0} : {1}.","Fichier de programme du {0} : {1}.","{0} + réglages globaux","Charger dans l'éditeur","Un programme","Le charge dans le programme {0} de l'éditeur pour l'écouter d'abord. Rien n'est écrit avant que vous touchiez Enregistrer.","Tout restaurer","Programmes seulement","Réglages globaux seulement","Exporter ce programme","Annuler le dernier enregistrement (programme {0}, {1})","Annuler le dernier enregistrement","Exporter place le programme en cours dans un fichier à partager ou à recharger plus tard. Annuler le dernier enregistrement remet ce que le programme contenait juste avant.","Tout","Modifications","Du keytar","Notes et CC","Reprendre","Pause","Effacer","Rien pour l'instant. Les messages entre l'éditeur et le keytar s'affichent ici.","Le programme {0} a des modifications non enregistrées. Les enregistrer avant de passer à {1} ?","Vitesse du vibrato","Hauteur (demi-tons)","Filtre","Espace","Forme","Vibrato","Hauteur","Mix","Non disponible","Connectez le keytar (ou lancez la démo) pour jouer avec ses sons.","Actives","Liste des programmes","Effet de la couche {0} : {1}","{0} : valeur exacte","Non disponible sur cette couche","{0} à {1}","X (gauche–droite)","Y (bas–haut)","Changements du pad annulés","Réinitialiser le son","Gardé comme modification. Touchez Enregistrer pour le stocker.","Garder","Revenir au relâchement","Astuce : pour mettre des réglages d'effet sur le pad, réglez l'effet de cette couche sur Perso dans Son › Effets.","Glissez sur le pad en jouant, ou touchez un nombre pour une valeur exacte. Les changements sont immédiats et se perdent au changement de programme, sauf si vous touchez Garder.","Modifications abandonnées","Réglage fin","Saisir une valeur","Un pas de moins","Un pas de plus","Réinitialiser","Chercher à nouveau","Bouton Assignable Control","Bouton Master Volume","Canal {0}","Cible {0}","Tempéré","Juste majeur","Juste mineur","Pythagoricien","Mésotonique","Arabe","Branchez le keytar à cet ordinateur avec un câble USB, allumez-le, puis cliquez sur \u003cb>Connecter le keytar\u003c/b>.\u003cbr>Quand le navigateur demande l'accès aux appareils MIDI, choisissez Autoriser.","Aucun port MIDI AX-Edge trouvé. Vérifiez le câble USB et que le keytar est allumé, ou choisissez les ports dans \u003cb>Outils › Connexion\u003c/b>.\u003cbr>(En Bluetooth ? Suivez d'abord les étapes de \u003cb>Se connecter en Bluetooth sur un Mac\u003c/b>.)","Se connecter en Bluetooth sur un Mac","Sous Windows, utilisez un câble USB.","Aide et confidentialité","Un éditeur indépendant, ni créé ni approuvé par Roland Corporation.","Choisissez le keytar simulé pour découvrir l'éditeur.","Fermez EZ Edge Editor sur votre iPhone ou iPad pour libérer le Bluetooth du keytar.","Sur le keytar, appuyez sur MENU/WRITE, choisissez SYSTEM et réglez Bluetooth sur ON.","Sur le Mac, ouvrez \u003cb>Configuration audio et MIDI\u003c/b> et choisissez \u003cb>Fenêtre › Afficher le studio MIDI\u003c/b>.","Cliquez sur \u003cb>Configurer Bluetooth\u003c/b> dans la barre d'outils, puis sur \u003cb>Connecter\u003c/b> à côté du keytar.","Revenez sur cette page dans Chrome ou Edge et cliquez sur \u003cb>Connecter le keytar\u003c/b>.","Sur iPhone ou iPad, utilisez l'\u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">app gratuite\u003c/a>.","Les navigateurs de l'iPhone et de l'iPad n'ont pas accès aux appareils MIDI. Pour éditer un vrai keytar ici, téléchargez l'\u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">app gratuite\u003c/a>. Le keytar simulé fonctionne dans ce navigateur.","Ce navigateur n'a pas accès aux appareils MIDI. Ouvrez cette page dans \u003cb>Google Chrome\u003c/b> ou \u003cb>Microsoft Edge\u003c/b> pour connecter votre keytar. Le keytar simulé fonctionne dans tous les navigateurs.","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Utilisez le port USB COMPUTER. Aucun pilote n'est nécessaire. C'est le plus rapide pour les sauvegardes.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>Sur le keytar, appuyez sur MENU/WRITE, choisissez SYSTEM et réglez Bluetooth sur ON. Sur un Mac, jumelez-le dans Configuration audio et MIDI › Studio MIDI › Bluetooth. Sur un iPhone ou iPad, jumelez depuis l'app EZ Edge Editor.\u003c/dd>\u003c/dl> \u003cp>Les deux ne transportent que le MIDI, pas le son. Pour entendre le keytar, il faut un casque, un ampli ou une table de mixage.\u003c/p>","Utiliser cette app","Raccourcis utiles","\u003cdl>\u003cdt>Pas fins\u003c/dt>\u003cdd>Touchez le nombre à côté d'un curseur pour avoir les boutons − et +. Gardez le doigt dessus pour continuer. Dans Jouer, vous pouvez aussi y saisir une valeur.\u003c/dd> \u003cdt>Solo\u003c/dt>\u003cdd>Joue une seule couche pendant que vous la travaillez. Jamais enregistré.\u003c/dd> \u003cdt>A/B\u003c/dt>\u003cdd>Passe de vos modifications à la version enregistrée, pour comparer.\u003c/dd> \u003cdt>Favoris\u003c/dt>\u003cdd>Touchez l'étoile à côté du nom d'un programme. Dans la liste, ouvrez Favoris pour que les flèches ‹ › ne parcourent qu'eux.\u003c/dd> \u003cdt>Note bloquée\u003c/dt>\u003cdd>Couper toutes les notes se trouve dans l'écran Jouer et dans Outils › Connexion.\u003c/dd>\u003c/dl>","Ouvrir les couches","Contrôles du manche","Boutons S1 à S7","\u003cp>Les sept boutons du manche sont numérotés de S1 à S7. Voici leur rôle si vous n'y touchez pas :\u003c/p> \u003cdl>\u003cdt>S1\u003c/dt>\u003cdd>\u003cb>Portamento.\u003c/b> Les notes glissent de l'une à l'autre. Un appui active, un autre coupe.\u003c/dd> \u003cdt>S2\u003c/dt>\u003cdd>\u003cb>Hold.\u003c/b> Les notes continuent de sonner tant que vous appuyez, comme la pédale de sustain d'un piano.\u003c/dd> \u003cdt>S3\u003c/dt>\u003cdd>\u003cb>Unison.\u003c/b> Épaissit la couche 1 en empilant des copies légèrement désaccordées.\u003c/dd> \u003cdt>S4, S5\u003c/dt>\u003cdd>\u003cb>Octave − et +.\u003c/b> Jusqu'à 3 octaves dans chaque sens. Appuyez sur les deux pour revenir à la normale.\u003c/dd> \u003cdt>S6, S7\u003c/dt>\u003cdd>\u003cb>Program − et +.\u003c/b> Programme précédent ou suivant. Avec Favorite activé, ils parcourent vos favoris.\u003c/dd>\u003c/dl> \u003cp>S1 à S3 sont à l'arrière du manche, sous vos doigts. S4 à S7 sont à l'avant.\u003c/p>","Voir les réglages des boutons","Barre de modulation et ruban","\u003cdl>\u003cdt>Barre\u003c/dt>\u003cdd>La barre en relief. Appuyez dessus, plus fort pour plus d'effet. Elle ajoute normalement du vibrato.\u003c/dd> \u003cdt>Ruban\u003c/dt>\u003cdd>La bande plate à côté de la barre. Elle détecte deux gestes : \u003cb>glisser\u003c/b> à gauche ou à droite, qui change normalement la hauteur, et \u003cb>appuyer\u003c/b> plus fort, qui ajoute normalement du vibrato.\u003c/dd>\u003c/dl> \u003cp>Les deux gestes du ruban ont des réglages séparés. Si vous changez la hauteur par accident en voulant seulement appuyer, mettez \u003cb>Glisser sur le côté\u003c/b> sur Off.\u003c/p>","Voir les réglages de la barre et du ruban","Bouton rotatif et pédale","\u003cp>Le bouton rotatif \u003cb>Assignable Control\u003c/b> est sur le bord du manche, à côté de Master Volume. Vous choisissez son rôle. Un choix courant est Cutoff (CC74), qui assombrit le son.\u003c/p> \u003cp>Il ne revient pas tout seul. Si un programme sonne sourd ou bizarre, vérifiez qu'il n'est pas resté ouvert et ramenez-le à 0.\u003c/p> \u003cp>Une \u003cb>pédale\u003c/b> branchée sur la prise PEDAL peut faire la même chose. Si elle fonctionne à l'envers, inversez sa polarité.\u003c/p>","Voir le réglage du bouton rotatif","Voir le réglage de la pédale","Changer le rôle d'un contrôle","\u003col>\u003cli>Ouvrez \u003cb>Global › Contrôleurs\u003c/b> et touchez le contrôle sur le dessin.\u003c/li>\u003cli>Choisissez une fonction dans son menu.\u003c/li>\u003cli>Pour un bouton, choisissez aussi son comportement. \u003cb>Verrouillé\u003c/b> s'active d'un appui et se coupe au suivant. \u003cb>Momentané\u003c/b> n'est actif que pendant l'appui.\u003c/li>\u003cli>Jouez et essayez. Si cela ne convient pas, Annuler est en haut de l'écran.\u003c/li>\u003c/ol> \u003cp>Les noms avec un numéro CC, comme Cutoff (CC74), sont des contrôles MIDI standard. Les autres, comme Tap tempo ou Chorus oui/non, sont propres au keytar.\u003c/p>","Ouvrir les contrôleurs globaux","Un programme, ou tous","\u003cp>Chaque contrôle peut prendre sa fonction à l'un de ces deux endroits :\u003c/p> \u003cdl>\u003cdt>Système\u003c/dt>\u003cdd>Le réglage de \u003cb>Global › Contrôleurs\u003c/b>, partagé par tous les programmes qui l'utilisent.\u003c/dd>\u003cdt>Ce programme\u003c/dt>\u003cdd>Un réglage stocké dans le programme, valable seulement quand il est sélectionné.\u003c/dd>\u003c/dl> \u003cp>Le choix se fait avec le sélecteur de chaque carte dans \u003cb>{P} › Contrôleurs\u003c/b>. Si vous changez un contrôle dans Global et que rien ne se passe, le programme actuel utilise sans doute le sien.\u003c/p>","Ouvrir les contrôleurs de ce programme","Quand un contrôle ne fait rien","\u003cp>Vérifiez dans l'ordre :\u003c/p> \u003col>\u003cli>\u003cb>Sa fonction.\u003c/b> Elle est peut-être sur Off.\u003c/li>\u003cli>\u003cb>D'où vient la fonction.\u003c/b> Le programme utilise peut-être son propre réglage au lieu du réglage global.\u003c/li>\u003cli>\u003cb>Quelles couches réagissent.\u003c/b> Chaque couche peut ignorer chaque contrôle. Une case allumée signifie que la couche réagit.\u003c/li>\u003cli>\u003cb>Le son lui-même.\u003c/b> Certains tones réagissent peu ou pas à un contrôle. Comparez avec un autre programme.\u003c/li>\u003c/ol>","Voir quelles couches réagissent","Comment fonctionne le keytar","Programmes, couches et tones","\u003cdl>\u003cdt>Tone\u003c/dt>\u003cdd>Un seul son, par exemple un saw lead.\u003c/dd>\u003cdt>Couche\u003c/dt>\u003cdd>Un emplacement qui joue un tone, avec son niveau, son pan et son étendue. Le manuel de Roland l'appelle une partie.\u003c/dd>\u003cdt>Programme\u003c/dt>\u003cdd>Toutes les couches ensemble, plus les effets, l'arpège et les contrôleurs. C'est ce que vous choisissez sur le keytar.\u003c/dd>\u003c/dl> \u003cp>Il y a 320 programmes : dix catégories de 32.\u003c/p>","Ce qui est enregistré, et où","\u003cp>\u003cb>Les changements de programme\u003c/b> s'entendent aussitôt, mais sont perdus si vous changez de programme ou éteignez le keytar sans toucher \u003cb>Enregistrer\u003c/b>. Enregistrer remplace ce que contenait le programme.\u003c/p> \u003cp>\u003cb>Les changements globaux\u003c/b> s'appliquent aussi aussitôt, et Enregistrer ne les couvre pas. Pour les garder après un redémarrage, utilisez les boutons du keytar :\u003c/p> \u003col>\u003cli>Appuyez sur MENU/WRITE, choisissez SYSTEM et appuyez sur ENTER.\u003c/li>\u003cli>Maintenez SHIFT et appuyez sur MENU/WRITE.\u003c/li>\u003cli>Appuyez sur ENTER pour confirmer.\u003c/li>\u003c/ol> \u003cp>Pour le chorus, la réverb, l'EQ master et le compresseur, choisissez SYSTEM EFFECT à l'étape 1.\u003c/p>","Ouvrir Sauvegarde","Se connecter en USB ou Bluetooth","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Utilisez le port USB COMPUTER. Aucun pilote n'est nécessaire. C'est le plus rapide pour les sauvegardes.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>Sur le keytar, appuyez sur MENU/WRITE, choisissez SYSTEM et réglez Bluetooth sur ON. Jumelez ensuite depuis l'app, pas depuis les réglages Bluetooth du téléphone.\u003c/dd>\u003c/dl> \u003cp>Les deux ne transportent que le MIDI, pas le son. Pour entendre le keytar, il faut un casque, un ampli ou une table de mixage.\u003c/p>","Ouvrir Connexion","L'utiliser avec d'autres appareils MIDI","\u003cul>\u003cli>\u003cb>Canaux des couches.\u003c/b> Les couches 1 à 4 utilisent quatre canaux de suite à partir du Canal de base. S'il vaut 1, la couche 1 est sur le canal 1, la couche 2 sur le canal 2, etc.\u003c/li> \u003cli>\u003cb>Changer de programme depuis un autre appareil.\u003c/b> Le keytar écoute sur son canal de changement de programme. Mettez-le sur Off pour les ignorer.\u003c/li> \u003cli>\u003cb>Jouer un autre synthé.\u003c/b> Dans {P} › Config. couches, ouvrez la sortie MIDI d'une couche et réglez Envoyer sur MKB (clavier maître). Cette couche pilote alors l'autre appareil, avec son canal, sa banque et son programme.\u003c/li>\u003c/ul>","Ouvrir les réglages MIDI","Ouvrir Config. couches","Vocodeur et micro","\u003col>\u003cli>Branchez un micro \u003cb>dynamique\u003c/b> sur MIC INPUT. Les micros à condensateur ne sont pas pris en charge.\u003c/li>\u003cli>Réglez le volume MIC INPUT vers le milieu.\u003c/li>\u003cli>Choisissez un programme de la catégorie Vocoder/Voice. Ceux dont le nom commence par « Voc: » sont prêts à l'emploi.\u003c/li>\u003cli>Tenez des touches et parlez ou chantez. Les touches donnent la hauteur.\u003c/li>\u003c/ol> \u003cp>S'il capte la pièce autour de vous, activez le réducteur de bruit du micro dans Global › Général.\u003c/p>","Ouvrir Vocodeur","Ouvrir le réducteur de bruit","Boutons pratiques du keytar","\u003cdl>\u003cdt>Verrou\u003c/dt>\u003cdd>Maintenez LOCK jusqu'à ce qu'il s'allume. Les boutons du panneau ne répondent plus, pour éviter de changer de son par accident. Le manche fonctionne toujours. Maintenez encore pour déverrouiller.\u003c/dd> \u003cdt>Favoris\u003c/dt>\u003cdd>Maintenez FAVORITE ON et appuyez sur 0 à 9 pour stocker le programme actuel. Ensuite, activez FAVORITE et appuyez sur le chiffre.\u003c/dd> \u003cdt>Batterie\u003c/dt>\u003cdd>Maintenez SHIFT et appuyez sur FAVORITE BANK pour voir la charge.\u003c/dd> \u003cdt>Extinction auto\u003c/dt>\u003cdd>Le keytar peut s'éteindre seul quand vous arrêtez de jouer. Cela se change dans MENU › SYSTEM › Auto Off.\u003c/dd>\u003c/dl>","Les 320 programmes, par catégorie. Choisissez-en un et le keytar y passe. Mettez une étoile à ceux que vous utilisez le plus.","Façonnez le programme choisi : cinq couches, chacune avec son tone, plus effets, EQ, arpège et vocodeur.","Chaque changement s'entend aussitôt, mais ne reste sur le keytar que si vous touchez Enregistrer. Annuler et Rétablir sont en haut de l'écran.","Glissez sur le pad pour bouger deux réglages à la fois en jouant, ou touchez un nombre en dessous pour une valeur exacte. Les flèches du haut changent de programme.","Réglages de tout le keytar : accord, EQ master, réverb partagée, contrôleurs et MIDI.","Sauvegardez votre keytar ici avant d'écraser quoi que ce soit. Les astuces expliquent boutons et contrôles et trouvent n'importe quel réglage. Le test de connexion aide en cas de problème.","Vérifiez le câble USB et que le keytar est allumé. Essayez un autre port USB ou un autre câble (certains ne font que charger). En Bluetooth sur un Mac, jumelez-le d'abord dans Configuration audio et MIDI › Studio MIDI › Bluetooth.","1/16","1/8","Contrôle {0} : source","AX-Edge simulé","Clair","Organiser les programmes","Échanger","Insérer","« {0} » est choisi. Touchez l'endroit où il doit aller.","Touchez deux programmes pour les échanger. Ou faites-en glisser un par sa poignée.","Touchez un programme, puis l'emplacement où le copier.","Touchez un programme, puis son nouvel emplacement. Ceux entre les deux se décalent.","{0} emplacements changent. Rien n'est encore écrit.","Écrire sur le keytar","Annuler la dernière organisation","Écriture sur le keytar. Laissez-le allumé.","Quitter sans écrire ?","Le nouvel ordre n'a pas encore été envoyé au keytar.","Quitter","Continuer","Enregistrez ou abandonnez d'abord les changements de ce programme","Écrire le nouvel ordre ?","{0} programmes du keytar seront remplacés. Les favoris et les setlists suivent leurs programmes. Vous pourrez annuler ensuite.","Le keytar ne répond plus. Rien n'a été changé.","Nouvel ordre écrit et vérifié","Tout n'a pas été confirmé","Le keytar n'a pas confirmé ces programmes : {0}. Vérifiez-les, ou rouvrez Organiser et appuyez sur Annuler la dernière organisation.","{0} programmes retrouvent leur contenu du {1}. Les changements enregistrés depuis sont perdus.","Le keytar n'a pas tout confirmé. Réessayez Annuler la dernière organisation.","Les programmes ont retrouvé leur place","Liste","Nouvelle setlist…","Nouvelle setlist","Ajouter des programmes","Options de la setlist","Renommer","Supprimer la setlist","Les flèches ‹ › parcourent cette liste","Les flèches parcourent cette liste","Retirer","Cette setlist est vide. Appuyez sur Ajouter des programmes, puis touchez ceux que vous voulez dans l'ordre où vous les jouez.","C'est le seul programme de cette setlist","Ajouté à « {0} »","Tones utilisateur","Modifier le tone…","Modifier le tone","Lecture des tones utilisateur…","Importer de ZENOLOGY…","Relire","Annuler le dernier tone enregistré","{0} emplacements utilisés sur 256","Aucun tone utilisateur. Importez-en, ou créez-en un avec Modifier le tone dans le menu Plus d'une couche.","Le keytar n'a pas envoyé ses tones utilisateur","Le tone utilisateur {0} retrouve son contenu précédent.","Tone utilisateur {0} restauré","Le keytar n'a pas confirmé le tone. Consultez le journal MIDI.","Le keytar n'a pas envoyé ce tone. Réessayez.","Lecture du tone…","Nom du tone","Garder les changements de ce tone ?","Ils sont perdus si vous choisissez un autre programme, sauf si vous les enregistrez comme tone utilisateur.","Enregistrer comme tone utilisateur…","Continuer","Enregistrer le tone","Le keytar a 256 emplacements pour vos propres tones. Tous les programmes peuvent les utiliser.","Vide","Enregistrer comme tone utilisateur {0}","Remplacer le tone utilisateur {0}","Remplacer ce tone ?","Remplacer","Le tone utilisateur {0} contient « {1} ». Les programmes qui l'utilisent joueront le nouveau son.","Enregistrement…","Enregistré comme tone utilisateur {0}. Enregistrez aussi le programme pour que cette couche continue à l'utiliser.","Importer des tones","De :","Chercher des tones…","Tout choisir","Ne rien choisir","Écouter","Arrêter","Écouter joue un tone sur la couche {0} pour l'instant, sans l'enregistrer.","Importer 1 tone","Importer {0} tones","Importation… {0}","Seulement {0} emplacements utilisateur sont libres.","{0} emplacements utilisateur sont libres. Les tones importés vont dans les premiers.","Inutilisable sur l'AX-Edge","Utilise une onde d'extension, le son peut être différent","Ce n'est pas un fichier de tones ZENOLOGY (.svz ou .bin)","Ce fichier ne contient aucun tone","{0} tones n'ont pas pu être confirmés. Vérifiez-les avant de jouer.","{0} tones importés dans les tones utilisateur","Tone importé dans les tones utilisateur","1 tone utilisateur","{0} tones utilisateur","{0} programmes + {1} tones utilisateur","Tones utilisateur seulement","Restauration terminée, mais {0} éléments n'ont pas pu être confirmés","Tables de données des tones et de ZENOLOGY : ax-edge-editor de Kryštof Andráš, © 2026, utilisé sous licence MIT.","Chercher des ondes…","Banque d'ondes","Lecture de la liste des ondes…","Le keytar n'a pas envoyé les noms de ses ondes. Choisissez-en une par numéro.","Numéro d'onde","Partiel","Partiel {0}","Partiels {0}","Partiel {0} on/off","Niveau du partiel {0}","Ce partiel façonne le partiel {0}, donc certains de ses réglages n'ont pas d'effet. Changez cela dans Tone entier.","Copier, échanger ou réinitialiser ce partiel","Copier vers","Plus de réglages","Onde","Contrôle","Tone entier","Enveloppe de hauteur","Enveloppe de filtre","Enveloppe de niveau","touche relâchée","Un LFO fait monter et descendre un réglage tout seul : vibrato, wah ou trémolo.","Courbes des pas","Pas {0}","Pas","Faites glisser les coins. De gauche à droite, les touches ; de bas en haut, la force du jeu.","Tous les partiels","Laissez un contrôleur modifier ce partiel pendant que vous jouez. Chaque source peut agir sur quatre réglages au plus.","Combiner les partiels","Le second partiel d'une paire peut façonner le premier pour des sons métalliques ou plus durs.","Cette couche joue son propre effet, pas celui du tone : les changements faits ici ne s'entendent pas.","Utiliser l'effet du tone","Les partiels dont la sortie est sur MFX passent par cet effet.","Dent de scie","Carré","Triangle","Sinus","Rampe","Triangle {0}","Sinus {0}","Passe-bas","Passe-bas {0}","Passe-bande","Passe-haut","Pic","Scie montante","Scie descendante","Trapèze","Sample & hold","Chaos","Sinus vintage","Sync","Ring","Mod. croisée","Mod. croisée {0}","En dessous","Au-dessus","Des deux côtés","Toutes les touches","Catégorie","Priorité des notes","Accord étiré","Caractère analogique","Voix d'unisson","Désaccord d'unisson","Intervalle de redéclenchement legato","Mode de glide","Type de glide","Le glide part de","Courbe de glide","Bend haut, fin","Bend bas, fin","Niveau pédale douce","Timbre pédale douce","Enveloppe simple (ADSR)","Niveau du ring","Profondeur mod. croisée","Verrouiller la phase des oscillateurs","Changer de partiel selon la vélocité","Courbe de fondu","Source","Groupe d'ondes","Onde (gauche)","Onde (droite)","Forme d'onde","Inverser l'onde","Onde de sync","Gain de l'onde","Largeur d'impulsion","Largeur d'impulsion par LFO","Désaccord","Clic de touche","Épaisseur","Niveau de l'oscillateur","FXM (modulation de fréquence)","Couleur FXM","Profondeur FXM","Mode de retard de note","Le retard de note suit le tempo","Retard de note","L'onde suit le tempo","Hauteur aléatoire","Suivre les touches","Quantité de vibrato","Désaccord stéréo","Quantité d'enveloppe","Quantité d'enveloppe, fine","Enveloppe selon vélocité","Attaque selon vélocité","Release selon vélocité","Le temps d'enveloppe suit les touches","Courbe de vélocité d'enveloppe","Mode d'enveloppe","Le LFO relance l'enveloppe","Temps {0}","Niveau {0}","Niveau de départ","Niveau de fin","Sustain","Modèle de filtre","Type de filtre","Type de VCF","Pente","Coupe-bas","Coupure","Coupure selon vélocité","Suivre les touches à partir de","Résonance selon vélocité","Niveau selon vélocité","Niveau le long du clavier","À partir de la touche","Direction","Le pan suit les touches","Pan aléatoire","Pan alterné","Largeur stéréo","Suivre le tempo","Vitesse","Variation de vitesse","Décalage","Retard","Le retard suit les touches","Mode de fondu","Temps de fondu","Relancer à chaque touche","Vers la hauteur","Vers le filtre","Vers le niveau","Vers le pan","Phase de départ","Gain grave","Gain médium","Gain aigu","Fréquence grave","Fréquence médium","Fréquence aigu","Largeur médium","Résonance libre au-dessus de la touche","Déclin de résonance libre","Redamper","Cible","Lier les LFO","Dérive de hauteur","Cycle de dérive","État (vieillissement)","Chute de hauteur","Correction du gain du filtre","Créer vos propres tones","\u003col>\u003cli>Ouvrez \u003cb>Plus\u003c/b> sur une couche et appuyez sur \u003cb>Modifier le tone…\u003c/b>\u003c/li>\u003cli>Un tone mélange jusqu'à quatre \u003cb>partiels\u003c/b>. Choisissez-en un, son onde, puis façonnez-le avec Filtre et Niveau. Chaque changement s'entend aussitôt.\u003c/li>\u003cli>Appuyez sur \u003cb>Enregistrer\u003c/b> et choisissez un emplacement. Le keytar en a 256 pour vos tones.\u003c/li>\u003cli>Enregistrez aussi le programme pour que la couche continue à utiliser le nouveau tone.\u003c/li>\u003c/ol> \u003cp>Vos tones sont sous \u003cb>Tones utilisateur\u003c/b> dans la liste des tones. Vous pouvez aussi y importer des tones créés dans ZENOLOGY de Roland (fichiers .svz et .bin).\u003c/p>","Organiser les programmes, créer des setlists","\u003cdl>\u003cdt>Organiser\u003c/dt>\u003cdd>Le bouton aux deux flèches au-dessus de la liste des programmes permet d'échanger, copier ou déplacer des programmes. Rien n'est écrit tant que vous n'appuyez pas sur Écrire sur le keytar, et vous pouvez annuler ensuite.\u003c/dd> \u003cdt>Setlists\u003c/dt>\u003cdd>Dans la liste des programmes, ouvrez Favoris et choisissez Nouvelle setlist… dans le menu. Ajoutez les programmes dans l'ordre où vous les jouez, puis les flèches ‹ › les parcourent.\u003c/dd>\u003c/dl>","Ouvrir la liste des programmes","EZ Edge Editor est open source sous licence MIT. Code source : github.com/jetpackjuggler/ez-edge-editor","Ajoutez des tones créés dans ZENOLOGY de Roland (fichiers .svz ou .bin). Vous choisissez lesquels importer et pouvez les écouter avant.","Pour créer un fichier, utilisez la fonction Export for Hardware de ZENOLOGY. Les sons créés avec une Model Expansion ne peuvent pas être exportés.","Choisir un fichier…","Essayer des exemples","Tones d'exemple","Pour en jouer un, ouvrez la liste des tones sur une couche et choisissez Tones utilisateur.","Mode simple","Jouer, Son et Global n'affichent que quelques grands curseurs et boutons. Rien n'est perdu : désactivez-le pour tout revoir.","Le mode simple est désactivé. Il se trouve dans Outils › Options.","Afficher tous les réglages","Recommencer","Surprise","TOUCHER DU CLAVIER","Léger joue fort même en douceur. Lourd demande un toucher plus ferme.","Accord","Ceci remplace un autre effet du programme. Annuler le rétablit.","Quelques grands curseurs pour le programme choisi. Surprise passe à un programme au hasard et mélange le son. Annuler vous ramène au précédent.","Glissez sur le pad pour changer le son pendant que vous jouez.","Transposition, accord et toucher du clavier pour tout le keytar.","Vitesse","Octaves","Continue de jouer quand vous relâchez.","Un Tone de ce programme joue aussi des notes en retard. C'est désactivé jusqu'au prochain changement de programme.","Installer l'app","S'ouvre en plein écran depuis sa propre icône et fonctionne sans Internet.","Ouvrez le menu du navigateur et choisissez \u003cb>Ajouter à l'écran d'accueil\u003c/b> ou \u003cb>Installer l'application\u003c/b>.","Branchez le keytar à ce téléphone ou cette tablette avec un câble USB, allumez-le, puis touchez \u003cb>Connecter le keytar\u003c/b>.\u003cbr>Un adaptateur USB-C peut être nécessaire. Quand le navigateur demande l'accès aux appareils MIDI, choisissez Autoriser.","Installée. Ouvrez-la depuis son icône.","Aucun port MIDI AX-Edge trouvé. Vérifiez le câble USB et que le keytar est allumé, ou choisissez les ports dans \u003cb>Outils › Connexion\u003c/b>."]</script>
<script type="application/json" id="lang-it">["Programmi","Annulla","Annulla (⌘Z)","Ripeti","Ripeti (⇧⌘Z)","Segui i cambi di preset di un altro dispositivo MIDI","Connessione, backup, registro MIDI","Abbinamento Bluetooth","Salva","▶ Demo","Connetti","Non connesso","Cerca programmi…","Tutti","★ Preferiti","Vai a una categoria","Connetti il tuo AX-Edge","Collegalo a questo Mac con un cavo USB, poi premi \u003cb>Connetti\u003c/b>.\u003cbr>Chrome chiederà l'accesso MIDI: accetta.","Accendi la keytar, tocca \u003cb>Abbina via Bluetooth\u003c/b> e scegli AX-Edge dall'elenco.\u003cbr>Poi si connette da sola.","Abbina via Bluetooth","Connetti la keytar","▶ Prova con una keytar simulata","Suona","Programma","Impostazioni globali","Programma precedente","Programma successivo","Programma {0}","Aggiungi ai preferiti","Togli dai preferiti","Caricamento del programma","Confronta la versione salvata e quella modificata: clicca per sentire la salvata, clicca di nuovo per tornare alle tue modifiche","Scarta le modifiche e ricarica questo programma dalla keytar","Ripristina","Salva nel programma","Volume","Tempo","Suggerimento: clicca sul nome di un timbro per sfogliare i suoni; le modifiche si sentono subito sulla keytar.","Scegli timbro","Cerca tra 1.296 timbri… (es. saw lead, piano, pad)","Fatto","Chiudi","Quando un altro dispositivo MIDI (pedaliera, modeler, DAW…) cambia preset, la keytar cambia programma di conseguenza.","Attivo","Dispositivo da ascoltare","Canale","Modo","Stesso numero (+ scarto)","Mappa personalizzata","Preset in arrivo N →","programma keytar N +","Preset in arrivo (1–128)","Programma keytar","+ Aggiungi riga","Prova (demo)","Simula un pedale che invia il preset","Invia","Ultimo ricevuto","Strumenti","Ingresso AX-Edge","Uscita AX-Edge","Verifica connessione","Apre l'elenco dei dispositivi MIDI Bluetooth vicini.","Configura MIDI Link","Permette a un altro dispositivo MIDI di cambiare i programmi della keytar.","Ora:","attivo","Nota bloccata?","Ferma tutte le note","Spegne qualsiasi nota che continua a suonare.","Avanzate","ID dispositivo","Predefinito 17 (10H). Rilevato alla connessione.","ID modello","00 00 00 52 (predefinito)","00 00 77 (alternativo)","Cambio programma via","SysEx (blocco Setup)","Canale PC","Rileggi i nomi dei programmi dalla keytar","Reimposta la keytar simulata","I salvataggi della demo restano in questo browser.","Trova un'impostazione o un consiglio…","Trova un'impostazione o un consiglio","Rivedi il tour","Mostra i byte grezzi","\u003cb style=\"color:var(--accent)\">DEMO\u003c/b> · anteprima sonora approssimativa, non il vero AX-Edge · suona col mouse o i tasti A–L (Z/X = ottava)","‹ ott","ott ›","Salta","Avanti","Modifiche non salvate","Salva e cambia","Scarta le modifiche","Resta qui","Suono","Globale","Questo browser non ha Web MIDI. Apri questo file in \u003cb>Google Chrome\u003c/b> o Edge.","L'accesso MIDI è stato bloccato ({0}). Clicca sull'icona nella barra degli indirizzi per consentire il MIDI, poi riprova.","Keytar disconnessa","Nessun AX-Edge trovato","Ancora nessuna keytar. Tocca \u003cb>Abbina via Bluetooth\u003c/b>, scegli AX-Edge, poi torna qui.","Nessuna porta MIDI AX-Edge trovata. Controlla il cavo USB e che la keytar sia accesa, oppure scegli le porte in \u003cb>Strumenti › Connessione\u003c/b>.\u003cbr>(Bluetooth: abbinala prima in \u003ci>Configurazione MIDI Audio → Studio MIDI → Bluetooth\u003c/i>.)","Comunicazione con la keytar…","La keytar non risponde","La keytar è connessa ma non ha risposto all'editor.","Avvia la verifica","DEMO · {0}","keytar simulata","Connesso: {0}","Modifiche non salvate perse: programma cambiato sulla keytar","Prima connetti la keytar","Tutte le note fermate","La keytar non ha risposto. Controlla la connessione, poi scegli di nuovo il programma.","Lettura dei nomi dei programmi… {0}/320","Non hai ancora fatto un backup di questa keytar. Salvando si sovrascrive il programma {0}.\n\nOK salva comunque. Annulla apre Strumenti › Backup.","Salvato nel programma {0}","Inviato, ma la keytar non ha confermato il salvataggio. Controlla il registro MIDI.","Doppio clic per reimpostare","Vocoder sì/no","Mix voce","Livello synth","Sens. mic","Uscita","Chiarezza","Inviluppo","Per parole più chiare: alza Mix voce per aggiungere la tua voce diretta, imposta Chiarezza (passa-alto del microfono) su circa 2,5–5 kHz per recuperare S e T, usa l'inviluppo Netto e abbassa un po' Livello synth se copre la voce. Tieni Sens. mic appena sotto il punto in cui diventa rumoroso.","Vocoder","Impostazioni","Timbro utente {0}","Timbro sconosciuto","Poly","Mono","{0} su tutti i livelli. Salva per mantenerlo.","Voce","I livelli sono impostati in modo diverso (o seguono il loro timbro). Guarda la scheda di ogni livello.","misto","Caricamento…","Livello sì/no","Livello {0}","Clicca per scegliere un timbro","‹ prec.","succ. ›","Pan","Ottava","Brillantezza","Risonanza","Attacco","Decay","Rilascio","Glide","Tempo di glide","Effetti","Chorus","Riverbero","Estensione tasti","a","Altro","Legato","Unisono","Gamma bend","Trasposizione","Accordatura fine","Velocity","Vel. vibrato","Prof. vibrato","Rit. vibrato","Risponde a","Ribbon","Pressione ribbon","Barra di modulazione","Manopola assegnabile","Pedale","Aftertouch","Arpeggio","Off","Copia timbro, suono, estensione tasti, EQ ed effetto sull'altro livello. Si annulla con ⌘Z.","Copia","Copia livello su","Stai ascoltando la versione salvata","● Modifiche non salvate","È il tuo unico preferito","Preferito","Le frecce scorrono solo i preferiti","‹ › scorrono solo i preferiti","Ancora nessun preferito. Usa la ★ accanto a un programma per aggiungerlo.","Nessun programma trovato.","Timbro del livello {0}","Tutti i timbri","Nessun timbro trovato.","— scegli —","Preset {0} sul canale {1} → programma keytar {2}","Preset {0} sul canale {1} (non assegnato)","MIDI Link: programma {0}","Qualsiasi canale","Riportare la keytar simulata ai programmi di fabbrica?","Mono/Poly","Programma precedente","Programma successivo","Ottava giù","Ottava su","Trasposizione giù","Trasposizione su","Chorus sì/no","Riverbero sì/no","EQ sì/no","Compressore sì/no","IFX sì/no","Arpeggio sì/no","Hold arpeggio","Unisono sì/no","Modo bend","Avvia/Ferma","Tap tempo","Bend giù","Bend su","Dissolvenza parti 1","Dissolvenza parti 2","Pitch bend","Timbro","On","Netto","Morbido","Lungo","Sistema","Leggera","Media","Pesante","Fisso","Momentaneo","Standard","Invertita","Singolo","Limite","Pieno","Normale","Personale","Su","Giù","Su e giù","Casuale","Ordine note","Condiviso da tutti i programmi che usano il chorus/delay di sistema, compreso il programma {0}.","Condiviso da tutti i programmi che usano il riverbero di sistema, compreso il programma {0}.","Condiviso da tutti i programmi che usano il chorus/delay di sistema.","Condiviso da tutti i programmi che usano il riverbero di sistema.","Il programma {0} non usa questo effetto: ha un suo chorus/delay (stato: {1}). Spegnere questo non cambia ciò che senti in quel programma.","Il programma {0} non usa questo effetto: ha un suo riverbero (stato: {1}). Spegnere questo non cambia ciò che senti in quel programma.","Spegni quello del programma {0}","Programma {0}: chorus/delay spento. Salva il programma per mantenerlo.","Programma {0}: riverbero spento. Salva il programma per mantenerlo.","Fai usare questo al programma {0}","Salva il programma per mantenerlo","Questo programma","Sistema (tutti i programmi)","Effetto usato","Stai modificando l'effetto di sistema, condiviso da tutti i programmi impostati su Sistema.","Stai modificando il chorus/delay proprio del programma {0}. Premi Salva per mantenerlo.","Stai modificando il riverbero proprio del programma {0}. Premi Salva per mantenerlo.","Tipo","Livello","Mandata al riverbero","Solo quelli con nome","Mostra tutti i 20 slot","Parametri del tipo (valori grezzi)","Valori grezzi così come li salva la keytar. Roland non pubblica a cosa corrisponde ogni slot dell'AX-Edge, quindi i nomi potrebbero non coincidere. Per verificarne uno, cambialo sulla keytar e guarda quale numero si muove.","Connetti la keytar (o avvia la demo) per vedere le sue impostazioni globali.","Chorus / Delay","Generale","Accordatura generale","Trasposizione tasti","Tempo di sistema","Tempo da","Accordatura scala","Riduzione rumore microfono","Soglia","Tastiera","Curva di velocity","Scarto curva","Pulsanti del manico S1–S7","Barra, ribbon, manopola e pedale","Premi","Scorri di lato","Premi più forte","Ruota","Polarità","Se il pedale funziona al contrario, inverti la polarità.","Sono i valori di sistema. Un programma può usare i propri in {0} › Controlli.","Canali","Canale base","Il livello 1 usa questo canale. I livelli da 2 a 4 usano i tre successivi.","Canale cambio progr.","Un altro dispositivo può cambiare programma su questo canale.","Cambio di programma","Ricevi cambio progr.","Ricevi banco","Invia cambio progr.","Invia banco","Tastiera esterna","Tastiera remota","Attiva per suonare i suoni della keytar da un'altra tastiera MIDI.","Sorgenti di controllo","Quattro controlli MIDI a cui suoni ed effetti possono reagire.","Sorgente di controllo","Controllo {0}","EQ master","Trascina un punto numerato di lato per la frequenza, su o giù per il guadagno. I grafici mostrano le impostazioni, non il suono dal vivo. Le curve sono approssimative.","I grafici mostrano le impostazioni, non il suono dal vivo. Le curve sono approssimative.","Guadagno in ingresso","Bassi","Medi","Alti","Medi {0}","Guadagno","Frequenza","Compressore master","Taglio bassi / medi","Taglio medi / alti","Valgono per tutti i programmi.","Come mantenerle dopo un riavvio","Mandata chorus","Mandata riverbero","Effetto","Effetto sì/no","Impostazioni: {0}","Thru: nessun effetto. Scegli un tipo di effetto qui sopra.","Lascia che un controller muova questo effetto dal vivo. La sorgente è il controller (numero CC, bend, aftertouch o i controlli di sistema); Sens. è quanto muove la destinazione.","Sens.","Controllo in tempo reale","Livelli","EQ","Controlli","Config. livelli","EQ e comp.","Chorus e riverbero","EQ spento","Livello in uscita","Livello in ingresso (dB)","Riduzione (dB)","forte","Banda bassa","Banda media","Banda alta","Tutte le bande","Rapporto","Knee","Guadagno in uscita","Misto","Le bande differiscono per: {0}. Ognuna resta com'è finché non muovi il suo controllo, che le imposta tutte e tre.","Qui ogni controllo imposta tutte e tre le bande.","Regola bassi, medi e alti insieme","Impostazioni da","Effetto del livello {0}","Effetto proprio del timbro (incluso in {0})","Thru (nessun effetto)","L'interruttore del programma viene ignorato mentre un livello usa l'effetto del suo timbro. Spegnendolo qui, il livello passa a Personale con l'effetto spento.","Scegli qui sotto un tipo di effetto per il livello {0}","Effetto insert (IFX)","{0} · livelli {1}","{0} · nessun livello inviato","{0} · dalle impostazioni globali","{0} · proprio di questo programma","Questo programma usa il chorus/delay di sistema, quindi questo interruttore è lo stesso delle Impostazioni globali e vale per tutti i programmi impostati su Sistema.","Questo programma usa il riverbero di sistema, quindi questo interruttore è lo stesso delle Impostazioni globali e vale per tutti i programmi impostati su Sistema.","Questo programma usa un suo chorus/delay, quindi quello nelle Impostazioni globali non lo influenza.","Questo programma usa un suo riverbero, quindi quello nelle Impostazioni globali non lo influenza.","Effetti in questo programma","1 effetto è attivo. Ognuno di questi può aggiungere un'eco; spegni quelli che non vuoi.","{0} effetti sono attivi. Ognuno di questi può aggiungere un'eco; spegni quelli che non vuoi.","Tutti gli effetti di questo programma sono spenti.","{0} sì/no","{0} · livello spento","Altri {0} non in uso","{0}. Premendolo sulla keytar l'effetto si inverte, quindi può riaccendersi da solo (cambialo in {1} › Controlli).","Spegni tutti gli effetti","…e anche il riverbero","Spegni tutti gli effetti e il riverbero","Delay, chorus ed effetti dei livelli spenti. Il riverbero resta attivo.","Tutti gli effetti spenti","Rileggi la keytar","Gli effetti corrispondono alla keytar","Aggiornato dalla keytar","Effetto del timbro","Effetto del livello (MFX)","Origine effetto","Effetto del livello {0} spento","Questo livello usa l'effetto incluso nel suo timbro (spesso un delay). Le sue impostazioni non si possono modificare e intanto la keytar ignora l'interruttore effetti del programma. Spegnilo qui, o scegli Personale per usare un effetto a tua scelta.","Un effetto in più condiviso dai livelli che gli invii, applicato dopo l'effetto di ciascun livello.","Livelli inviati a IFX","I nomi dei parametri vengono dalla Parameter Guide di Roland. Il display della keytar può arrotondare alcuni valori in modo leggermente diverso.","Larghezza (Q)","Ogni livello ha il suo EQ a 3 bande, prima degli effetti. Trascina un punto numerato di lato per la frequenza, su o giù per il guadagno. Il grafico mostra le impostazioni, non il suono dal vivo, e la forma è approssimativa.","Hold","Schema","Durata nota","Tempo di gate","Estensione in ottave","Shuffle","Quantità","Ogni","La velocità segue il tempo ({0} BPM, impostato in alto).","Livelli che arpeggiano","Solo i livelli attivi qui suonano l'arpeggio; gli altri suonano normalmente.","Portamento","Pulsante Portamento","Pulsante Hold","Pulsante Unison","Pulsante Octave −","Pulsante Octave +","Pulsante Program −","Pulsante Program +","Octave −","Octave +","Program −","Program +","Retro del manico","Fronte del manico, vicino ai tasti","Fronte del manico, vicino alla punta","La barra in rilievo sul manico. Premila verso il basso.","La striscia piatta accanto alla barra di modulazione.","Sul bordo del manico, accanto a Master Volume.","Un pedale collegato alla presa PEDAL.","Premere più forte i tasti già abbassati.","Fisso: ogni pressione accende o spegne. Momentaneo: acceso solo mentre lo tieni premuto.","Fronte del manico","Dove sono i controlli","Tocca una parte per andare alla sua impostazione.","Usa il valore delle Impostazioni globali. Passa a Questo programma per impostarlo solo qui.","Sorgenti di controllo 1–4","Usate quando Impostazioni globali › MIDI › Sorgente di controllo è su Programma.","Ribbon, scorrere","Ribbon, premere","Quali livelli rispondono","Acceso: il livello reagisce a quel controllo. Aftertouch significa premere più forte i tasti già abbassati.","Cambio progr.","Selezione banco","Aftertouch poly","Aftertouch di canale","Modulazione","Espressione","Scala","Tonalità","Uscita MIDI (master keyboard)","Assegnazione voci","Riserva voci","Zona tasti e velocity","Tasti","Dissolv. bassa","Dissolv. alta","Velocity min.","Velocity max.","Diss. vel. min.","Diss. vel. max.","Riceve","Impostazioni meno comuni di ogni livello. Tutto viene salvato con il programma.","Nome","Impostazione","Pad","{0} · {1}","{0} → {1}","{0} ({1})","e altre {0} modifiche","Annullato: {0}","Ripetuto: {0}","Origine: {0}","Modo: {0}","Controllo {0}: sensibilità","Controllo {0}: destinazione","{0}: soglia","{0}: rapporto","{0}: attacco","{0}: rilascio","{0}: knee","{0}: guadagno in uscita","{0}: guadagno","{0}: frequenza","{0}: larghezza","Accordatura scala {0}","Ricezione: {0}","Riserva voci del livello {0}","EQ del livello {0}","Scorrimento ribbon","Polarità del pedale","Usa l'effetto del timbro","Tonalità della scala","Velocità del vibrato","Profondità del vibrato","Ritardo del vibrato","Tasto più basso","Tasto più alto","Dissolvenza velocity min.","Dissolvenza velocity max.","Manopola del volume","Uscita MIDI","Uscita MIDI: {0}","Sì/no","Shuffle ogni","Riduzione rumore","Scarto della curva di velocity","Chorus/delay globale","Riverbero globale","Effetto insert","Chorus/delay","Manopola","Pulsanti","Suona solo il livello {0}. Tocca di nuovo Solo per sentirli tutti.","Ascolta solo questo livello. Non viene salvato.","Voce su tutti i livelli","Copia il livello {0} sul livello {1}","Livello {0} copiato sul livello {1}","Copiato","Sto ancora leggendo i nomi dei programmi. Riprova tra poco.","Backup annullato","Backup salvato","Backup salvato, ma {0} elementi non hanno risposto","Questo sovrascrive {0} sulla keytar con il backup del {1}. Non si può annullare se non hai un altro backup. Continuare?","1 programma","{0} programmi","le impostazioni globali","Ripristino interrotto a metà","Ripristino completato","Carica \"{0}\"","\"{0}\" caricato. Premi Salva per tenerlo nel programma {1}.","Riportare il programma {0} a com'era prima dell'ultimo salvataggio ({1})?","Programma {0} ripristinato","In uso la keytar simulata (modalità demo).","Questo browser non ha Web MIDI.","Apri l'editor in Google Chrome o Microsoft Edge.","Accesso MIDI consentito (con SysEx).","L'accesso MIDI è stato bloccato.","Clicca sull'icona a destra della barra degli indirizzi, consenti i dispositivi MIDI, poi ricarica la pagina.","Nessun dispositivo MIDI.","Controlla il cavo USB e che la keytar sia accesa. Prova un'altra porta USB o un altro cavo (alcuni servono solo a caricare). Per il Bluetooth, abbinala prima in Configurazione MIDI Audio › Studio MIDI › Bluetooth.","Porte MIDI: {0} / {1}.","nessun ingresso","nessuna uscita","Nessuna porta si chiama AX-Edge. Se la keytar compare con un altro nome, sceglila qui sopra nelle impostazioni di Connessione.","Nessuna porta di ingresso/uscita scelta per la keytar.","Scegli le porte AX-Edge qui sopra nelle impostazioni di Connessione.","In uso l'ingresso \"{0}\" e l'uscita \"{1}\".","Sembra una connessione Bluetooth.","Il MIDI via Bluetooth funziona ma è più lento: i backup richiedono più tempo. Per i lavori grandi è meglio l'USB.","La keytar ha risposto alla richiesta di identità (Roland, ID dispositivo {0}).","Nessuna risposta alla richiesta di identità MIDI.","Non è un problema se la verifica successiva riesce.","La keytar non risponde alle richieste dell'editor (SysEx).","Controlla l'ID dispositivo nelle impostazioni di Connessione (predefinito 17). Assicurati che nessun'altra app (l'editor di Roland, una DAW) stia usando la porta. Spegni e riaccendi la keytar.","La keytar risponde alle richieste dell'editor (ID modello {0}, ID dispositivo {1}).","Andata e ritorno: circa {0} ms per richiesta.","Un po' lento. Può dipendere dal Bluetooth o da un hub USB; si può modificare comunque.","La connessione funziona, ma l'editor non ha finito di connettersi.","Premi di nuovo Connetti.","Canale di cambio programma sulla keytar: {0}.","Se è su Off, Bank Select + Program Change e MIDI Link non possono cambiare programma.","La keytar accetta cambio programma e selezione banco.","La keytar ignora: {0}.","cambio programma e selezione banco","cambio programma","L'editor cambia comunque programma via SysEx, ma MIDI Link e la modalità \"Bank Select + Program Change\" li richiedono attivi.","Attivali","L'editor invia i cambi di programma sul canale {0}, ma la keytar ascolta sul canale {1}.","Usa il canale {0}","Verifiche completate.","Connessione","Consigli","Backup","Opzioni","Registro MIDI","Copia i risultati","Verifica in corso…","Scopre perché la keytar non comunica con l'editor e come rimediare.","Consiglio","Nessun risultato. Prova un'altra parola, come \"eco\" o \"accordatura\".","Prima connetti la keytar o avvia la demo","Questo browser non può tenere acceso lo schermo qui","Tema","Scuro","Contrasto elevato","Come il dispositivo","Lingua","Lingua dell'app","I nomi stampati sulla keytar o mostrati sul suo display restano in inglese.","Aspetto","Come il dispositivo segue l'impostazione chiara o scura del telefono o del computer.","Riduci movimento","Elimina scorrimenti, dissolvenze e scosse.","Suonare e modificare","Tieni acceso lo schermo","Evita che lo schermo si spenga mentre l'editor è aperto. Consuma più batteria.","Inizia da","La schermata che si apre dopo la connessione.","Cambio con modifiche non salvate","Cosa succede se scegli un altro programma prima di salvare.","Chiedi","Scartale","Le frecce scorrono","I pulsanti ‹ › accanto al nome del programma.","Tutti i programmi","Preferiti","Il Do centrale si chiama","Le marche numerano le ottave in modo diverso. Roland usa C4.","Vibrazione","Una breve vibrazione con gli avvisi.","Opzioni reimpostate","Reimposta le opzioni","Le opzioni restano su questo dispositivo. Non modificano mai la keytar.","EZ Edge Editor è un'app indipendente. Non è prodotta, approvata o supportata da Roland Corporation. Roland e AX-Edge sono marchi di Roland Corporation.","Lettura… {0}","Ripristino… {0}","Annulla","Backup di tutta la keytar","Backup","Legge tutti i 320 programmi, i tuoi timbri utente e le impostazioni globali in un unico file, insieme ai preferiti e alle scalette. Fallo prima di salvare qualcosa sulla keytar vera. Richiede qualche minuto via USB.","Ultimo backup: {0}","{0} non riusciti","Ancora nessun backup.","Questo file non è un backup di Edge Editor","Apri file di backup…","In questo browser non c'è alcun backup","Usa l'ultimo backup","Ripristino","Backup del {0}: {1}.","File di programma del {0}: {1}.","{0} + impostazioni globali","Carica nell'editor","Un programma","Lo carica nel programma {0} dell'editor così puoi ascoltarlo prima. Non viene scritto nulla finché non premi Salva.","Ripristina tutto","Solo i programmi","Solo impostazioni globali","Esporta questo programma","Annulla ultimo salvataggio (programma {0}, {1})","Annulla ultimo salvataggio","Esporta salva il programma che stai modificando in un file da condividere o caricare più tardi. Annulla ultimo salvataggio rimette ciò che il programma conteneva prima dell'ultimo salvataggio.","Tutto","Modifiche","Dalla keytar","Note e CC","Riprendi","Pausa","Svuota","Ancora niente. Qui compaiono i messaggi tra l'editor e la keytar.","Il programma {0} ha modifiche non salvate. Salvarle prima di passare a {1}?","Velocità del vibrato","Intonazione (semitoni)","Filtro","Spazio","Forma","Vibrato","Intonazione","Mix","Non disponibile","Connetti la keytar (o avvia la demo) per suonare con i suoi suoni.","Attivi","Elenco programmi","Effetto del livello {0}: {1}","{0}: valore esatto","Non disponibile su questo livello","da {0} a {1}","X (sinistra–destra)","Y (giù–su)","Modifiche del pad annullate","Reimposta suono","Tenuto come modifica. Premi Salva per memorizzarlo.","Mantieni","Torna indietro al rilascio","Suggerimento: per mettere le impostazioni dell'effetto sul pad, imposta l'effetto di questo livello su Personale in Suono › Effetti.","Trascina sul pad mentre suoni, o tocca un numero per i valori esatti. Le modifiche sono immediate e si perdono cambiando programma, a meno che tu non prema Mantieni.","Modifiche scartate","Regolazione fine","Scrivi un valore","Un passo in meno","Un passo in più","Reimposta","Cerca di nuovo","Manopola Assignable Control","Manopola Master Volume","Canale {0}","Destinazione {0}","Equabile","Naturale magg.","Naturale min.","Pitagorica","Mesotonica","Araba","Collega la keytar a questo computer con un cavo USB, accendila, poi premi \u003cb>Connetti la keytar\u003c/b>.\u003cbr>Quando il browser chiede di consentire i dispositivi MIDI, scegli Consenti.","Nessuna porta MIDI AX-Edge trovata. Controlla il cavo USB e che la keytar sia accesa, oppure scegli le porte in \u003cb>Strumenti › Connessione\u003c/b>.\u003cbr>(Usi il Bluetooth? Segui prima i passaggi in \u003cb>Connettersi via Bluetooth su Mac\u003c/b>.)","Connettersi via Bluetooth su Mac","Su Windows usa un cavo USB.","Aiuto e privacy","Un editor indipendente, non prodotto né approvato da Roland Corporation.","Scegli la keytar simulata per dare un'occhiata.","Chiudi EZ Edge Editor su iPhone o iPad, così non occupa il Bluetooth della keytar.","Sulla keytar premi MENU/WRITE, scegli SYSTEM e imposta Bluetooth su ON.","Sul Mac apri \u003cb>Configurazione MIDI Audio\u003c/b> e scegli \u003cb>Finestra › Mostra Studio MIDI\u003c/b>.","Clicca su \u003cb>Configura Bluetooth\u003c/b> nella barra degli strumenti, poi su \u003cb>Connetti\u003c/b> accanto alla keytar.","Torna a questa pagina in Chrome o Edge e premi \u003cb>Connetti la keytar\u003c/b>.","Su iPhone o iPad usa l'\u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">app gratuita\u003c/a>.","I browser su iPhone e iPad non possono usare dispositivi MIDI. Per modificare una keytar vera qui, scarica l'\u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">app gratuita\u003c/a>. La keytar simulata funziona in questo browser.","Questo browser non può usare dispositivi MIDI. Apri questa pagina in \u003cb>Google Chrome\u003c/b> o \u003cb>Microsoft Edge\u003c/b> per connettere la keytar. La keytar simulata funziona in qualsiasi browser.","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Usa la porta USB COMPUTER. Non serve alcun driver. È la scelta più veloce per i backup.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>Sulla keytar premi MENU/WRITE, scegli SYSTEM e imposta Bluetooth su ON. Su Mac, abbinala in Configurazione MIDI Audio › Studio MIDI › Bluetooth. Su iPhone o iPad, abbina dall'app EZ Edge Editor.\u003c/dd>\u003c/dl> \u003cp>Entrambi trasportano solo MIDI, non il suono. Per sentire la keytar servono comunque cuffie, un ampli o un mixer.\u003c/p>","Usare questa app","Scorciatoie utili","\u003cdl>\u003cdt>Passi fini\u003c/dt>\u003cdd>Tocca il numero accanto a un cursore per i pulsanti − e +. Tienine premuto uno per continuare. In Suona puoi anche scrivere un valore.\u003c/dd> \u003cdt>Solo\u003c/dt>\u003cdd>Suona un solo livello mentre ci lavori. Non viene mai salvato.\u003c/dd> \u003cdt>A/B\u003c/dt>\u003cdd>Passa dalle tue modifiche alla versione salvata, per confrontarle.\u003c/dd> \u003cdt>Preferiti\u003c/dt>\u003cdd>Tocca la stella accanto al nome di un programma. Nell'elenco dei programmi apri Preferiti per far scorrere alle frecce ‹ › solo quelli.\u003c/dd> \u003cdt>Nota bloccata\u003c/dt>\u003cdd>Ferma tutte le note si trova nella schermata Suona e in Strumenti › Connessione.\u003c/dd>\u003c/dl>","Apri i livelli","Controlli sul manico","Pulsanti da S1 a S7","\u003cp>I sette pulsanti sul manico sono numerati da S1 a S7. Ecco cosa fanno se non li cambi:\u003c/p> \u003cdl>\u003cdt>S1\u003c/dt>\u003cdd>\u003cb>Portamento.\u003c/b> Le note scivolano l'una nell'altra. Premi per attivare, premi ancora per disattivare.\u003c/dd> \u003cdt>S2\u003c/dt>\u003cdd>\u003cb>Hold.\u003c/b> Le note continuano a suonare finché lo tieni premuto, come il pedale sustain di un pianoforte.\u003c/dd> \u003cdt>S3\u003c/dt>\u003cdd>\u003cb>Unison.\u003c/b> Ispessisce il livello 1 sovrapponendo copie leggermente scordate.\u003c/dd> \u003cdt>S4, S5\u003c/dt>\u003cdd>\u003cb>Octave − e +.\u003c/b> Fino a 3 ottave in ogni direzione. Premili insieme per tornare alla normalità.\u003c/dd> \u003cdt>S6, S7\u003c/dt>\u003cdd>\u003cb>Program − e +.\u003c/b> Programma precedente o successivo. Con Favorite attivo scorrono i tuoi preferiti.\u003c/dd>\u003c/dl> \u003cp>S1–S3 sono sul retro del manico, sotto le dita. S4–S7 sono sul fronte.\u003c/p>","Vedi le impostazioni dei pulsanti","Barra di modulazione e ribbon","\u003cdl>\u003cdt>Barra\u003c/dt>\u003cdd>La barra in rilievo. Premila, più forte per avere di più. Di norma aggiunge vibrato.\u003c/dd> \u003cdt>Ribbon\u003c/dt>\u003cdd>La striscia piatta accanto alla barra. Rileva due gesti: \u003cb>scorrere\u003c/b> a sinistra o a destra, che di norma piega l'intonazione, e \u003cb>premere\u003c/b> più forte, che di norma aggiunge vibrato.\u003c/dd>\u003c/dl> \u003cp>I due gesti del ribbon hanno impostazioni separate. Se pieghi l'intonazione per sbaglio quando vuoi solo premere, imposta \u003cb>Scorri di lato\u003c/b> su Off.\u003c/p>","Vedi le impostazioni di barra e ribbon","Manopola e pedale","\u003cp>La manopola \u003cb>Assignable Control\u003c/b> è sul bordo del manico, accanto a Master Volume. Decidi tu cosa fa. Una scelta comune è Cutoff (CC74), che scurisce il suono.\u003c/p> \u003cp>La manopola non torna indietro da sola. Se un programma suona cupo o strano, controlla se è rimasta alzata e riportala a 0.\u003c/p> \u003cp>Un \u003cb>pedale\u003c/b> collegato alla presa PEDAL può fare le stesse cose. Se funziona al contrario, invertine la polarità.\u003c/p>","Vedi l'impostazione della manopola","Vedi l'impostazione del pedale","Cambiare cosa fa un controllo","\u003col>\u003cli>Apri \u003cb>Globale › Controlli\u003c/b> e tocca il controllo nel disegno.\u003c/li>\u003cli>Scegli una funzione dal suo menu.\u003c/li>\u003cli>Per un pulsante, scegli anche come si comporta. \u003cb>Fisso\u003c/b> si accende con una pressione e si spegne con la successiva. \u003cb>Momentaneo\u003c/b> è acceso solo mentre lo tieni premuto.\u003c/li>\u003cli>Suona e prova. Se non va bene, Annulla è in cima allo schermo.\u003c/li>\u003c/ol> \u003cp>I nomi con un numero CC, come Cutoff (CC74), sono controlli MIDI standard. Gli altri, come Tap tempo o Chorus sì/no, sono propri della keytar.\u003c/p>","Apri i controlli globali","Un programma, o tutti","\u003cp>Ogni controllo può prendere la sua funzione da uno di due posti:\u003c/p> \u003cdl>\u003cdt>Sistema\u003c/dt>\u003cdd>L'impostazione in \u003cb>Globale › Controlli\u003c/b>, condivisa da tutti i programmi che la usano.\u003c/dd>\u003cdt>Questo programma\u003c/dt>\u003cdd>Un'impostazione salvata nel programma, usata solo mentre è selezionato.\u003c/dd>\u003c/dl> \u003cp>Si sceglie con il selettore di ogni scheda in \u003cb>{P} › Controlli\u003c/b>. Se cambi un controllo in Globale e non succede nulla, probabilmente il programma attuale usa il suo.\u003c/p>","Apri i controlli di questo programma","Quando un controllo non fa nulla","\u003cp>Controlla in quest'ordine:\u003c/p> \u003col>\u003cli>\u003cb>La sua funzione.\u003c/b> Potrebbe essere su Off.\u003c/li>\u003cli>\u003cb>Da dove viene la funzione.\u003c/b> Il programma potrebbe usare la sua impostazione invece di quella globale.\u003c/li>\u003cli>\u003cb>Quali livelli rispondono.\u003c/b> Ogni livello può ignorare ogni controllo. I quadratini accesi indicano che il livello reagisce.\u003c/li>\u003cli>\u003cb>Il suono stesso.\u003c/b> Alcuni timbri rispondono poco o per niente a un controllo. Prova un altro programma per confronto.\u003c/li>\u003c/ol>","Vedi quali livelli rispondono","Come funziona la keytar","Programmi, livelli e timbri","\u003cdl>\u003cdt>Timbro\u003c/dt>\u003cdd>Un singolo suono, per esempio un saw lead.\u003c/dd>\u003cdt>Livello\u003c/dt>\u003cdd>Uno spazio che suona un timbro, con il suo volume, pan ed estensione. Il manuale di Roland lo chiama parte.\u003c/dd>\u003cdt>Programma\u003c/dt>\u003cdd>Tutti i livelli insieme, più effetti, arpeggio e controlli. È ciò che scegli sulla keytar.\u003c/dd>\u003c/dl> \u003cp>Ci sono 320 programmi: dieci categorie da 32.\u003c/p>","Cosa viene salvato, e dove","\u003cp>\u003cb>Le modifiche al programma\u003c/b> si sentono subito, ma si perdono se cambi programma o spegni la keytar senza premere \u003cb>Salva\u003c/b>. Salvando sostituisci ciò che c'era in quel programma.\u003c/p> \u003cp>\u003cb>Le modifiche globali\u003c/b> si applicano subito, ma Salva non le comprende. Per mantenerle dopo un riavvio usa i pulsanti della keytar:\u003c/p> \u003col>\u003cli>Premi MENU/WRITE, scegli SYSTEM e premi ENTER.\u003c/li>\u003cli>Tieni premuto SHIFT e premi MENU/WRITE.\u003c/li>\u003cli>Premi ENTER per confermare.\u003c/li>\u003c/ol> \u003cp>Per chorus, riverbero, EQ master e compressore scegli SYSTEM EFFECT al passo 1.\u003c/p>","Apri Backup","Connettersi via USB o Bluetooth","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Usa la porta USB COMPUTER. Non serve alcun driver. È la scelta più veloce per i backup.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>Sulla keytar premi MENU/WRITE, scegli SYSTEM e imposta Bluetooth su ON. Poi abbina dall'app, non dalle impostazioni Bluetooth del telefono.\u003c/dd>\u003c/dl> \u003cp>Entrambi trasportano solo MIDI, non il suono. Per sentire la keytar servono comunque cuffie, un ampli o un mixer.\u003c/p>","Apri Connessione","Usarla con altri apparecchi MIDI","\u003cul>\u003cli>\u003cb>Canali dei livelli.\u003c/b> I livelli da 1 a 4 usano quattro canali di fila, a partire dal Canale base. Se è 1, il livello 1 è sul canale 1, il livello 2 sul canale 2 e così via.\u003c/li> \u003cli>\u003cb>Cambiare programma da un altro dispositivo.\u003c/b> La keytar ascolta sul suo canale di cambio programma. Impostalo su Off per ignorarli.\u003c/li> \u003cli>\u003cb>Suonare un altro synth.\u003c/b> In {P} › Config. livelli, apri l'uscita MIDI di un livello e imposta Invia su MKB (master keyboard). Quel livello controlla allora l'altro dispositivo, con canale, banco e programma propri.\u003c/li>\u003c/ul>","Apri le impostazioni MIDI","Apri Config. livelli","Vocoder e microfono","\u003col>\u003cli>Collega un microfono \u003cb>dinamico\u003c/b> a MIC INPUT sulla keytar. I microfoni a condensatore non sono supportati.\u003c/li>\u003cli>Metti la manopola del volume MIC INPUT circa a metà.\u003c/li>\u003cli>Scegli un programma della categoria Vocoder/Voice. Quelli che iniziano con \"Voc:\" sono pronti all'uso.\u003c/li>\u003cli>Tieni premuti dei tasti e parla o canta. I tasti danno l'intonazione.\u003c/li>\u003c/ol> \u003cp>Se capta il rumore della stanza, attiva la riduzione rumore del microfono in Globale › Generale.\u003c/p>","Apri Vocoder","Apri la riduzione rumore","Pulsanti comodi sulla keytar","\u003cdl>\u003cdt>Blocco\u003c/dt>\u003cdd>Tieni premuto LOCK finché si accende. I pulsanti del pannello smettono di funzionare, così non cambi suono per sbaglio. Il manico funziona ancora. Tienilo premuto di nuovo per sbloccare.\u003c/dd> \u003cdt>Preferiti\u003c/dt>\u003cdd>Tieni premuto FAVORITE ON e premi da 0 a 9 per memorizzare il programma attuale. Poi attiva FAVORITE e premi il numero.\u003c/dd> \u003cdt>Batteria\u003c/dt>\u003cdd>Tieni premuto SHIFT e premi FAVORITE BANK per vedere la carica.\u003c/dd> \u003cdt>Spegnimento automatico\u003c/dt>\u003cdd>La keytar può spegnersi da sola quando smetti di suonare. Si cambia in MENU › SYSTEM › Auto Off.\u003c/dd>\u003c/dl>","Tutti i 320 programmi, divisi per categoria. Scegline uno e la keytar ci passa. Metti una stella a quelli che usi di più.","Modella il programma scelto: cinque livelli, ognuno con il suo timbro, più effetti, EQ, arpeggio e vocoder.","Senti subito ogni modifica, ma resta sulla keytar solo quando premi Salva. Annulla e Ripeti sono in cima allo schermo.","Trascina sul pad per muovere due impostazioni insieme mentre suoni, o tocca un numero qui sotto per i valori esatti. Le frecce in alto cambiano programma.","Impostazioni di tutta la keytar: accordatura, EQ master, riverbero condiviso, controlli e MIDI.","Fai qui il backup della keytar prima di sovrascrivere qualcosa. I consigli spiegano a cosa servono manopole e pulsanti e trovano qualsiasi impostazione. La verifica della connessione aiuta se non si connette.","Controlla il cavo USB e che la keytar sia accesa. Prova un'altra porta USB o un altro cavo (alcuni servono solo a caricare). Per il Bluetooth su Mac, abbinala prima in Configurazione MIDI Audio › Studio MIDI › Bluetooth.","1/16","1/8","Controllo {0}: sorgente","AX-Edge simulato","Chiaro","Riordina programmi","Scambia","Inserisci","“{0}” è selezionato. Tocca dove deve andare.","Tocca due programmi per scambiarli. Oppure trascinane uno dalla maniglia.","Tocca un programma, poi lo slot in cui copiarlo.","Tocca un programma, poi lo slot in cui spostarlo. Quelli in mezzo scorrono.","Cambiano {0} slot. Non è ancora stato scritto nulla.","Scrivi sulla keytar","Annulla ultimo riordino","Scrittura sulla keytar in corso. Non spegnerla.","Uscire senza scrivere?","Il nuovo ordine non è ancora stato inviato alla keytar.","Esci","Continua a riordinare","Prima salva o scarta le modifiche a questo programma","Scrivere il nuovo ordine?","{0} programmi sulla keytar verranno sovrascritti. Preferiti e scalette seguono i loro programmi. Potrai annullare in seguito.","La keytar ha smesso di rispondere. Non è cambiato nulla.","Nuovo ordine scritto e verificato","Non tutto è stato confermato","La keytar non ha confermato questi programmi: {0}. Controllali, oppure riapri Riordina e premi Annulla ultimo riordino.","{0} programmi tornano al contenuto del {1}. Le modifiche salvate da allora si perdono.","La keytar non ha confermato tutto. Riprova Annulla ultimo riordino.","I programmi sono tornati dov'erano","Elenco","Nuova scaletta…","Nuova scaletta","Aggiungi programmi","Opzioni scaletta","Rinomina","Elimina scaletta","Le frecce ‹ › scorrono questo elenco","Le frecce scorrono questo elenco","Rimuovi","Questa scaletta è vuota. Premi Aggiungi programmi, poi tocca quelli che vuoi nell'ordine in cui li suoni.","È l'unico programma in questa scaletta","Aggiunto a “{0}”","Timbri utente","Modifica timbro…","Modifica timbro","Lettura dei timbri utente…","Importa da ZENOLOGY…","Rileggi","Annulla ultimo timbro salvato","{0} slot usati su 256","Ancora nessun timbro utente. Importane qualcuno o creane uno con Modifica timbro nel menu Altro di un livello.","La keytar non ha inviato i suoi timbri utente","Il timbro utente {0} torna al contenuto precedente.","Timbro utente {0} ripristinato","La keytar non ha confermato il timbro. Controlla il registro MIDI.","La keytar non ha inviato questo timbro. Riprova.","Lettura del timbro…","Nome del timbro","Mantenere le modifiche a questo timbro?","Si perdono quando scegli un altro programma, a meno di salvarle come timbro utente.","Salva come timbro utente…","Continua a modificare","Salva timbro","La keytar ha 256 slot per i tuoi timbri. Qualsiasi programma può usarli.","Vuoto","Salva come timbro utente {0}","Sostituisci timbro utente {0}","Sostituire questo timbro?","Sostituisci","Il timbro utente {0} contiene “{1}”. I programmi che lo usano suoneranno il nuovo suono.","Salvataggio…","Salvato come timbro utente {0}. Salva anche il programma, così questo livello continua a usarlo.","Importa timbri","Da:","Cerca timbri…","Seleziona tutti","Deseleziona tutti","Ascolta","Ferma","Ascolta suona per ora un timbro sul livello {0}, senza salvarlo.","Importa 1 timbro","Importa {0} timbri","Importazione… {0}","Solo {0} slot utente sono liberi.","{0} slot utente sono liberi. I timbri importati vanno nei primi.","Non utilizzabile sull'AX-Edge","Usa un'onda di espansione, può suonare diverso","Non è un file di timbri ZENOLOGY (.svz o .bin)","In quel file non ci sono timbri","Non è stato possibile confermare {0} timbri. Controllali prima di suonare.","{0} timbri importati nei timbri utente","Timbro importato nei timbri utente","1 timbro utente","{0} timbri utente","{0} programmi + {1} timbri utente","Solo timbri utente","Ripristino completato, ma {0} elementi non sono stati confermati","Mappe dei dati di timbri e ZENOLOGY: ax-edge-editor di Kryštof Andráš, © 2026, usato con licenza MIT.","Cerca onde…","Banco di onde","Lettura dell'elenco delle onde…","La keytar non ha inviato i nomi delle onde. Scegline una per numero.","Numero dell'onda","Parziale","Parziale {0}","Parziali {0}","Parziale {0} on/off","Volume parziale {0}","Questo parziale modella il parziale {0}, quindi alcune sue impostazioni non hanno effetto. Cambialo in Timbro intero.","Copia, scambia o reimposta questo parziale","Copia in","Altre impostazioni","Onda","Controllo","Timbro intero","Inviluppo di intonazione","Inviluppo del filtro","Inviluppo di volume","tasto rilasciato","Un LFO muove da solo un'impostazione su e giù: vibrato, wah o tremolo.","Curve dei passi","Passo {0}","Passi","Trascina gli angoli. Da sinistra a destra ci sono i tasti, dal basso in alto la forza con cui li suoni.","Tutti i parziali","Lascia che un controller muova questo parziale mentre suoni. Ogni sorgente può muovere fino a quattro impostazioni.","Combina i parziali","Il secondo parziale di una coppia può modellare il primo per suoni metallici o più duri.","Questo livello usa il proprio effetto, non quello del timbro, quindi le modifiche qui non si sentono.","Usa l'effetto del timbro","I parziali con uscita su MFX passano da questo effetto.","Dente di sega","Quadra","Triangolo","Sinusoide","Rampa","Triangolo {0}","Sinusoide {0}","Passa-basso","Passa-basso {0}","Passa-banda","Passa-alto","Picco","Sega ascendente","Sega discendente","Trapezio","Sample & hold","Caos","Sinusoide vintage","Sync","Ring","Cross mod","Cross mod {0}","Sotto","Sopra","Entrambi i lati","Tutti i tasti","Categoria","Priorità delle note","Accordatura allargata","Carattere analogico","Voci unisono","Scordatura unisono","Intervallo di retrigger legato","Modo glide","Tipo di glide","Il glide parte da","Curva del glide","Bend su, fine","Bend giù, fine","Volume pedale una corda","Timbro pedale una corda","Inviluppo semplice (ADSR)","Volume ring","Profondità cross mod","Blocca la fase degli oscillatori","Cambia parziale con la velocity","Curva di dissolvenza","Sorgente","Gruppo di onde","Onda (sinistra)","Onda (destra)","Forma d'onda","Inverti onda","Onda di sync","Guadagno dell'onda","Larghezza d'impulso","Larghezza d'impulso da LFO","Scordatura","Clic del tasto","Corposità","Volume oscillatore","FXM (modulazione di frequenza)","Colore FXM","Profondità FXM","Modo ritardo nota","Il ritardo nota segue il tempo","Ritardo nota","L'onda segue il tempo","Intonazione casuale","Segui i tasti","Quantità di vibrato","Scordatura stereo","Quantità di inviluppo","Quantità di inviluppo, fine","Inviluppo da velocity","Attacco da velocity","Release da velocity","Il tempo dell'inviluppo segue i tasti","Curva di velocity dell'inviluppo","Modo inviluppo","L'LFO riavvia l'inviluppo","Tempo {0}","Volume {0}","Volume iniziale","Volume finale","Sustain","Modello di filtro","Tipo di filtro","Tipo di VCF","Pendenza","Taglio bassi","Cutoff","Cutoff da velocity","Segui i tasti da","Risonanza da velocity","Volume da velocity","Volume lungo la tastiera","A partire dal tasto","Direzione","Il pan segue i tasti","Pan casuale","Pan alternato","Ampiezza stereo","Segui il tempo","Velocità","Variazione di velocità","Scostamento","Ritardo","Il ritardo segue i tasti","Modo dissolvenza","Tempo di dissolvenza","Riavvia a ogni tasto","Su intonazione","Su filtro","Su volume","Su pan","Fase iniziale","Guadagno bassi","Guadagno medi","Guadagno alti","Frequenza bassi","Frequenza medi","Frequenza alti","Larghezza medi","Risuona libero sopra il tasto","Decadimento risonanza libera","Redamper","Destinazione","Collega gli LFO","Deriva di intonazione","Ciclo della deriva","Condizione (usura)","Calo di intonazione","Correzione guadagno filtro","Crea i tuoi timbri","\u003col>\u003cli>Apri \u003cb>Altro\u003c/b> su un livello e premi \u003cb>Modifica timbro…\u003c/b>\u003c/li>\u003cli>Un timbro mescola fino a quattro \u003cb>parziali\u003c/b>. Scegline uno, la sua onda, poi modellalo con Filtro e Livello. Senti subito ogni modifica.\u003c/li>\u003cli>Premi \u003cb>Salva\u003c/b> e scegli uno slot. La keytar ne ha 256 per i tuoi timbri.\u003c/li>\u003cli>Salva anche il programma, così il livello continua a usare il nuovo timbro.\u003c/li>\u003c/ol> \u003cp>I tuoi timbri sono in \u003cb>Timbri utente\u003c/b> nell'elenco dei timbri. Lì puoi anche importare timbri creati con ZENOLOGY di Roland (file .svz e .bin).\u003c/p>","Riordina i programmi, crea scalette","\u003cdl>\u003cdt>Riordina\u003c/dt>\u003cdd>Il pulsante con due frecce sopra l'elenco dei programmi permette di scambiare, copiare o spostare i programmi. Non viene scritto nulla finché non premi Scrivi sulla keytar, e dopo puoi annullare.\u003c/dd> \u003cdt>Scalette\u003c/dt>\u003cdd>Nell'elenco dei programmi, apri Preferiti e scegli Nuova scaletta… dal menu. Aggiungi i programmi nell'ordine in cui li suoni, poi le frecce ‹ › li scorrono.\u003c/dd>\u003c/dl>","Apri l'elenco dei programmi","EZ Edge Editor è open source con licenza MIT. Codice sorgente: github.com/jetpackjuggler/ez-edge-editor","Aggiungi timbri creati con ZENOLOGY di Roland, in file .svz o .bin. Scegli quali importare e puoi ascoltarli prima.","Per creare un file, usa la funzione Export for Hardware di ZENOLOGY. I suoni creati con una Model Expansion non si possono esportare.","Scegli un file…","Prova timbri di esempio","Timbri di esempio","Per suonarne uno, apri l'elenco dei timbri su un livello e scegli Timbri utente.","Modalità semplice","Suona, Suono e Globale mostrano solo pochi cursori e pulsanti grandi. Non si perde nulla: disattivala per rivedere tutti i controlli.","La modalità semplice è disattivata. La trovi in Strumenti › Opzioni.","Mostra tutti i controlli","Ricomincia","Sorprendimi","TOCCO DEI TASTI","Leggera suona forte anche con un tocco delicato. Pesante ne richiede uno più deciso.","Accordatura","Prende il posto di un altro effetto del programma. Annulla lo ripristina.","Pochi cursori grandi per il programma scelto. Sorprendimi passa a un programma a caso e ne rimescola il suono. Annulla ti riporta indietro.","Trascina sul pad per cambiare il suono mentre suoni.","Trasposizione, accordatura e tocco dei tasti per tutta la keytar.","Velocità","Ottave","Continua a suonare quando lasci i tasti.","Uno dei timbri di questo programma suona anche note in ritardo. È disattivato finché non cambi programma.","Installa app","Si apre a schermo intero dalla propria icona e funziona senza internet.","Apri il menu del browser e scegli \u003cb>Aggiungi a schermata Home\u003c/b> o \u003cb>Installa app\u003c/b>.","Collega la keytar a questo telefono o tablet con un cavo USB, accendila, poi tocca \u003cb>Connetti la keytar\u003c/b>.\u003cbr>Potrebbe servire un adattatore USB-C. Quando il browser chiede di consentire i dispositivi MIDI, scegli Consenti.","Installata. Aprila dalla sua icona.","Nessuna porta MIDI AX-Edge trovata. Controlla il cavo USB e che la keytar sia accesa, oppure scegli le porte in \u003cb>Strumenti › Connessione\u003c/b>."]</script>
<script type="application/json" id="lang-nl">["Programma's","Ongedaan maken","Ongedaan maken (⌘Z)","Opnieuw","Opnieuw (⇧⌘Z)","Presetwissels van een ander MIDI-apparaat volgen","Verbinding, back-up, MIDI-log","Bluetooth-koppeling","Bewaar","▶ Demo","Verbind","Niet verbonden","Zoek programma's…","Alle","★ Favorieten","Ga naar een categorie","Verbind je AX-Edge","Sluit hem met een USB-kabel aan op deze Mac en klik op \u003cb>Verbind\u003c/b>.\u003cbr>Chrome vraagt om MIDI-toegang: sta dat toe.","Zet de keytar aan, tik op \u003cb>Koppel via Bluetooth\u003c/b> en kies AX-Edge in de lijst.\u003cbr>Daarna verbindt hij vanzelf.","Koppel via Bluetooth","Verbind keytar","▶ Probeer met een gesimuleerde keytar","Spelen","Programma","Algemene instellingen","Vorig programma","Volgend programma","Programma {0}","Voeg toe aan favorieten","Verwijder uit favorieten","Programma laden","Vergelijk de bewaarde en bewerkte versie: klik om de bewaarde te horen, klik nog eens voor je bewerkingen","Gooi wijzigingen weg en laad dit programma opnieuw van de keytar","Herstel","Bewaar in programma","Volume","Tempo","Tip: klik op de naam van een tone om klanken te bekijken; wijzigingen hoor je meteen op de keytar.","Kies tone","Zoek in 1.296 tones… (bijv. saw lead, piano, pad)","Klaar","Sluit","Als een ander MIDI-apparaat (pedalboard, amp-modeler, DAW…) van preset wisselt, wisselt de keytar mee van programma.","Aan","Luister naar apparaat","Kanaal","Modus","Zelfde nummer (+ verschil)","Eigen tabel","Inkomende preset N →","keytarprogramma N +","Inkomende preset (1–128)","Keytarprogramma","+ Rij toevoegen","Test (demo)","Doe alsof een pedaal dit stuurt: preset","Stuur","Laatst ontvangen","Extra","AX-Edge-ingang","AX-Edge-uitgang","Verbindingstest","Opent de lijst met Bluetooth-MIDI-apparaten in de buurt.","MIDI Link instellen","Laat een ander MIDI-apparaat de programma's van de keytar wisselen.","Nu:","aan","Hangende noot?","Stop alle noten","Stopt elke noot die blijft klinken.","Geavanceerd","Apparaat-ID","Standaard 17 (10H). Wordt bij verbinden herkend.","Model-ID","00 00 00 52 (standaard)","00 00 77 (alternatief)","Programmawissel via","SysEx (Setup-blok)","PC-kanaal","Lees programmanamen opnieuw van de keytar","Reset gesimuleerde keytar","Wat je in de demo bewaart, blijft in deze browser.","Zoek een instelling of tip…","Zoek een instelling of tip","Toon de rondleiding opnieuw","Toon ruwe bytes","\u003cb style=\"color:var(--accent)\">DEMO\u003c/b> · ruwe klankindruk, niet de echte AX-Edge · speel met de muis of toetsen A–L (Z/X = octaaf)","‹ oct","oct ›","Sla over","Volgende","Niet-bewaarde wijzigingen","Bewaar en wissel","Gooi wijzigingen weg","Blijf hier","Klank","Algemeen","Deze browser heeft geen Web MIDI. Open dit bestand in \u003cb>Google Chrome\u003c/b> of Edge.","MIDI-toegang is geblokkeerd ({0}). Klik op het symbool in de adresbalk om MIDI toe te staan en probeer het opnieuw.","Keytar losgekoppeld","Geen AX-Edge gevonden","Nog geen keytar. Tik op \u003cb>Koppel via Bluetooth\u003c/b>, kies AX-Edge en kom dan terug.","Geen AX-Edge-MIDI-poort gevonden. Controleer de USB-kabel en of de keytar aanstaat, of kies de poorten in \u003cb>Extra › Verbinding\u003c/b>.\u003cbr>(Bluetooth: koppel eerst in \u003ci>Audio/MIDI-configuratie → MIDI-studio → Bluetooth\u003c/i>.)","Contact met keytar…","Keytar antwoordt niet","De keytar is verbonden, maar gaf de editor geen antwoord.","Start verbindingstest","DEMO · {0}","gesimuleerde keytar","Verbonden: {0}","Niet-bewaarde wijzigingen vervallen: programma gewisseld op de keytar","Verbind eerst de keytar","Alle noten gestopt","De keytar gaf geen antwoord. Controleer de verbinding en kies het programma opnieuw.","Programmanamen lezen… {0}/320","Je hebt nog geen back-up van deze keytar. Bewaren overschrijft programma {0}.\n\nOK bewaart toch. Annuleer opent Extra › Back-up.","Bewaard in programma {0}","Verstuurd, maar de keytar bevestigde het bewaren niet. Bekijk de MIDI-log.","Dubbelklik om te resetten","Vocoder aan/uit","Stemmix","Synthniveau","Micgevoel.","Uitgang","Helderheid stem","Envelope","Voor duidelijkere woorden: draai Stemmix op om je droge stem bij te mengen, zet Helderheid stem (high-pass van de microfoon) op zo'n 2,5–5 kHz om de S en T terug te halen, gebruik de envelope Scherp en draai Synthniveau iets terug als het de stem overstemt. Houd Micgevoel. net onder het punt waar het gaat ruisen.","Vocoder","Instellingen","Usertone {0}","Onbekende tone","Poly","Mono","{0} op elke laag. Bewaar om dit te houden.","Stem","De lagen staan verschillend (of volgen hun tone). Zie de kaart van elke laag.","gemengd","Laden…","Laag aan/uit","Laag {0}","Klik om een tone te kiezen","‹ vorige","volgende ›","Pan","Octaaf","Helderheid","Resonantie","Attack","Decay","Release","Glide","Glidetijd","Effecten","Chorus","Reverb","Toetsbereik","tot","Meer","Legato","Unisono","Bendbereik","Transponeren","Fijnstemming","Aanslag","Vib.-snelheid","Vib.-diepte","Vib.-vertraging","Reageert op","Ribbon","Ribbon-druk","Modulatiebalk","Toewijsbare knop","Pedaal","Aftertouch","Arpeggio","Uit","Kopieert tone, klank, toetsbereik, EQ en effect naar de andere laag. Ongedaan maken met ⌘Z.","Kopieer","Kopieer laag naar","Je hoort de bewaarde versie","● Niet-bewaarde wijzigingen","Dit is je enige favoriet","Favoriet","Pijlen gaan alleen langs favorieten","‹ › gaan alleen langs favorieten","Nog geen favorieten. Gebruik de ★ naast een programma om er een toe te voegen.","Geen programma's gevonden.","Tone van laag {0}","Alle tones","Geen tones gevonden.","— kies —","Preset {0} op kanaal {1} → keytarprogramma {2}","Preset {0} op kanaal {1} (niet toegewezen)","MIDI Link: programma {0}","Elk kanaal","De gesimuleerde keytar terugzetten naar de fabrieksprogramma's?","Mono/Poly","Programma terug","Programma verder","Octaaf omlaag","Octaaf omhoog","Transponeer omlaag","Transponeer omhoog","Chorus aan/uit","Reverb aan/uit","EQ aan/uit","Compressor aan/uit","IFX aan/uit","Arpeggio aan/uit","Arpeggio vasthouden","Unisono aan/uit","Bendmodus","Start/Stop","Taptempo","Bend omlaag","Bend omhoog","Partfade 1","Partfade 2","Pitchbend","Tone","Aan","Scherp","Zacht","Lang","Systeem","Licht","Middel","Zwaar","Vast","Tijdelijk","Standaard","Omgekeerd","Enkel","Beperkt","Vol","Normaal","Eigen","Op","Neer","Op en neer","Willekeurig","Speelvolgorde","Gedeeld door elk programma dat de chorus/delay van het systeem gebruikt, ook programma {0}.","Gedeeld door elk programma dat de reverb van het systeem gebruikt, ook programma {0}.","Gedeeld door elk programma dat de chorus/delay van het systeem gebruikt.","Gedeeld door elk programma dat de reverb van het systeem gebruikt.","Programma {0} gebruikt deze niet: het heeft een eigen chorus/delay (status: {1}). Deze uitzetten verandert niets aan dat programma.","Programma {0} gebruikt deze niet: het heeft een eigen reverb (status: {1}). Deze uitzetten verandert niets aan dat programma.","Zet die van programma {0} uit","Programma {0}: chorus/delay uit. Bewaar het programma om dit te houden.","Programma {0}: reverb uit. Bewaar het programma om dit te houden.","Laat programma {0} deze gebruiken","Bewaar het programma om dit te houden","Dit programma","Systeem (alle programma's)","Gebruikt effect","Je bewerkt het systeemeffect, gedeeld door elk programma dat op Systeem staat.","Je bewerkt de eigen chorus/delay van programma {0}. Tik op Bewaar om dit te houden.","Je bewerkt de eigen reverb van programma {0}. Tik op Bewaar om dit te houden.","Type","Niveau","Naar reverb sturen","Toon alleen met naam","Toon alle 20 plekken","Typeparameters (ruwe waarden)","Ruwe waarden zoals de keytar ze opslaat. Roland maakt niet bekend welke plek wat is op de AX-Edge, dus de namen kloppen misschien niet precies. Controleer er een door hem op de keytar te wijzigen en te kijken welk getal beweegt.","Verbind de keytar (of start de demo) om de algemene instellingen te zien.","Chorus / Delay","Basis","Hoofdstemming","Toonverschuiving","Systeemtempo","Tempo van","Toonladderstemming","Ruisonderdrukking microfoon","Drempel","Klavier","Aanslagcurve","Curveverschuiving","Halsknoppen S1–S7","Balk, ribbon, draaiknop en pedaal","Drukken","Opzij schuiven","Harder drukken","Draaien","Polariteit","Werkt het pedaal omgekeerd, wissel dan de polariteit.","Dit zijn de systeemwaarden. Een programma kan eigen waarden gebruiken in {0} › Bediening.","Kanalen","Basiskanaal","Laag 1 gebruikt dit kanaal. Laag 2 tot 4 gebruiken de volgende drie.","Kanaal prog.wissel","Een ander apparaat kan op dit kanaal van programma wisselen.","Programma's wisselen","Prog.wissel ontvangen","Bankkeuze ontvangen","Prog.wissel sturen","Bankkeuze sturen","Extern klavier","Remote-klavier","Zet aan om de klanken van de keytar met een ander MIDI-klavier te spelen.","Regelbronnen","Vier MIDI-regelaars waar klanken en effecten op kunnen reageren.","Regelbron","Regelaar {0}","Master-EQ","Sleep een genummerde stip opzij voor de frequentie, omhoog of omlaag voor de gain. Grafieken tonen de instellingen, niet de live klank. De curves zijn bij benadering.","Grafieken tonen de instellingen, niet de live klank. De curves zijn bij benadering.","Ingangsgain","Laag","Midden","Hoog","Midden {0}","Gain","Frequentie","Mastercompressor","Grens laag / midden","Grens midden / hoog","Deze gelden voor elk programma.","Zo blijven ze na een herstart","Chorus-send","Reverb-send","Effect","Effect aan/uit","Instellingen: {0}","Thru: geen effect. Kies hierboven een effecttype.","Laat een regelaar dit effect live bewegen. De bron is de regelaar (CC-nummer, bend, aftertouch of de systeemregelaars); Gevoel. bepaalt hoe ver het doel beweegt.","Gevoel.","Realtime bediening","Lagen","EQ","Bediening","Laagsetup","EQ & comp","Chorus & reverb","EQ staat uit","Niveau uit","Niveau in (dB)","Demping (dB)","luid","Lage band","Middenband","Hoge band","Alle banden","Ratio","Knee","Uitgangsgain","Gemengd","De banden verschillen in: {0}. Elke band blijft zoals hij is tot je de regelaar beweegt; die zet dan alle drie.","Elke regelaar hier zet alle drie de banden.","Laag, midden en hoog samen regelen","Instelling van","Effect van laag {0}","Eigen effect van de tone (ingebouwd in {0})","Thru (geen effect)","De schakelaar van het programma wordt genegeerd zolang een laag het effect van zijn tone gebruikt. Hier uitzetten zet de laag op Eigen met het effect uit.","Kies hieronder een effecttype voor laag {0}","Insert-effect (IFX)","{0} · lagen {1}","{0} · geen laag hiernaartoe","{0} · uit de algemene instellingen","{0} · eigen aan dit programma","Dit programma gebruikt de chorus/delay van het systeem. Deze schakelaar is dus dezelfde als in Algemene instellingen en geldt voor elk programma dat op Systeem staat.","Dit programma gebruikt de reverb van het systeem. Deze schakelaar is dus dezelfde als in Algemene instellingen en geldt voor elk programma dat op Systeem staat.","Dit programma gebruikt een eigen chorus/delay, dus die in Algemene instellingen heeft hier geen invloed.","Dit programma gebruikt een eigen reverb, dus die in Algemene instellingen heeft hier geen invloed.","Effecten in dit programma","1 effect staat aan. Elk hiervan kan een echo geven; zet uit wat je niet wilt.","{0} effecten staan aan. Elk hiervan kan een echo geven; zet uit wat je niet wilt.","Alle effecten in dit programma staan uit.","{0} aan/uit","{0} · laag uit","Nog {0} niet in gebruik","{0}. Erop drukken op de keytar schakelt dat effect om, dus het kan vanzelf weer aangaan (wijzig dit in {1} › Bediening).","Zet alle effecten uit","…en ook de reverb","Zet alle effecten en reverb uit","Delay, chorus en laageffecten uit. Reverb blijft aan.","Alle effecten uit","Lees de keytar opnieuw","Effecten komen overeen met de keytar","Bijgewerkt van de keytar","Effect van de tone","Laageffect (MFX)","Effectbron","Effect van laag {0} uit","Deze laag speelt het effect dat in zijn tone zit (vaak een delay). De instellingen daarvan zijn niet te bewerken en de keytar negeert zolang de effectschakelaar van dit programma. Zet het hier uit, of kies Eigen om zelf een effect te kiezen.","Eén extra effect, gedeeld door de lagen die je ernaartoe stuurt, na het eigen effect van elke laag.","Lagen naar IFX","De parameternamen komen uit Rolands Parameter Guide. Het scherm van de keytar rondt sommige waarden misschien iets anders af.","Breedte (Q)","Elke laag heeft een eigen 3-bands EQ, vóór de effecten. Sleep een genummerde stip opzij voor de frequentie, omhoog of omlaag voor de gain. De grafiek toont de instellingen, niet de live klank, en is bij benadering.","Hold","Patroon","Nootlengte","Gatetijd","Octaafbereik","Shuffle","Sterkte","Op elke","De snelheid volgt het tempo ({0} BPM, bovenaan in te stellen).","Lagen met arpeggio","Alleen de lagen die hier aanstaan spelen het arpeggio; de andere spelen gewoon.","Portamento","Knop Portamento","Knop Hold","Knop Unison","Knop Octave −","Knop Octave +","Knop Program −","Knop Program +","Octave −","Octave +","Program −","Program +","Achterkant van de hals","Voorkant van de hals, bij de toetsen","Voorkant van de hals, bij de punt","De verhoogde balk op de hals. Druk hem in.","De platte strook naast de modulatiebalk.","Op de rand van de hals, naast Master Volume.","Een pedaal in de PEDAL-aansluiting.","Harder drukken op toetsen die je vasthoudt.","Vast: elke druk zet hem aan of uit. Tijdelijk: alleen aan zolang je drukt.","Voorkant van de hals","Waar de bediening zit","Tik op een onderdeel om naar de instelling te gaan.","Volgt de algemene instellingen. Kies Dit programma om het alleen hier in te stellen.","Regelbronnen 1–4","Geldt als Algemene instellingen › MIDI › Regelbron op Programma staat.","Ribbon, schuiven","Ribbon, drukken","Welke lagen reageren","Verlicht: de laag reageert op die bediening. Aftertouch is harder drukken op toetsen die je vasthoudt.","Prog.wissel","Bankkeuze","Poly-aftertouch","Kanaal-aftertouch","Modulatie","Expressie","Toonladder","Grondtoon","MIDI-uitgang (masterkeyboard)","Stemtoewijzing","Stemreserve","Toets- en aanslagzone","Toetsen","Fade laag","Fade hoog","Aanslag min.","Aanslag max.","Aansl.fade laag","Aansl.fade hoog","Ontvangt","Minder gebruikte instellingen per laag. Alles hier wordt met het programma bewaard.","Naam","Instelling","Pad","{0} · {1}","{0} → {1}","{0} ({1})","en nog {0} wijzigingen","Ongedaan gemaakt: {0}","Opnieuw gedaan: {0}","Bron: {0}","Modus: {0}","Regelaar {0}: gevoeligheid","Regelaar {0}: doel","{0}: drempel","{0}: ratio","{0}: attack","{0}: release","{0}: knee","{0}: uitgangsgain","{0}: gain","{0}: frequentie","{0}: breedte","Toonladderstemming {0}","Ontvangst: {0}","Stemreserve laag {0}","EQ van laag {0}","Ribbon schuiven","Pedaalpolariteit","Gebruik het effect van de tone","Grondtoon van de ladder","Vibratosnelheid","Vibratodiepte","Vibratovertraging","Laagste toets","Hoogste toets","Aanslagfade laag","Aanslagfade hoog","Volumeknop","MIDI-uitgang","MIDI-uitgang: {0}","Aan/uit","Shuffle op elke","Ruisonderdrukking","Verschuiving aanslagcurve","Algemene chorus/delay","Algemene reverb","Insert-effect","Chorus/delay","Draaiknop","Knoppen","Alleen laag {0} speelt. Tik nog eens op Solo om alles te horen.","Hoor alleen deze laag. Wordt niet bewaard.","Stem op elke laag","Kopieer laag {0} naar laag {1}","Laag {0} gekopieerd naar laag {1}","Gekopieerd","De programmanamen worden nog gelezen. Probeer het zo opnieuw.","Back-up geannuleerd","Back-up bewaard","Back-up bewaard, maar {0} onderdelen gaven geen antwoord","Dit overschrijft {0} op de keytar met de back-up van {1}. Zonder een andere back-up kun je dit niet terugdraaien. Doorgaan?","1 programma","{0} programma's","de algemene instellingen","Terugzetten halverwege gestopt","Terugzetten klaar","Laad \"{0}\"","\"{0}\" geladen. Tik op Bewaar om het in programma {1} te houden.","Programma {0} terugzetten naar hoe het was vóór je laatste bewaring ({1})?","Programma {0} teruggezet","De gesimuleerde keytar wordt gebruikt (demomodus).","Deze browser heeft geen Web MIDI.","Open de editor in Google Chrome of Microsoft Edge.","MIDI-toegang toegestaan (met SysEx).","MIDI-toegang is geblokkeerd.","Klik op het symbool rechts in de adresbalk, sta MIDI-apparaten toe en laad de pagina opnieuw.","Helemaal geen MIDI-apparaten.","Controleer de USB-kabel en of de keytar aanstaat. Probeer een andere USB-poort of kabel (sommige laden alleen). Koppel voor Bluetooth eerst in Audio/MIDI-configuratie › MIDI-studio › Bluetooth.","MIDI-poorten: {0} / {1}.","geen ingangen","geen uitgangen","Geen poort heet AX-Edge. Staat de keytar er onder een andere naam, kies die dan hierboven bij de verbindingsinstellingen.","Geen in- of uitgangspoort gekozen voor de keytar.","Kies de AX-Edge-poorten hierboven bij de verbindingsinstellingen.","Ingang \"{0}\" en uitgang \"{1}\" worden gebruikt.","Dit lijkt een Bluetooth-verbinding.","MIDI via Bluetooth werkt, maar is trager: back-ups duren langer. Voor grote klussen is USB beter.","De keytar beantwoordde het identiteitsverzoek (Roland, apparaat-ID {0}).","Geen antwoord op het MIDI-identiteitsverzoek.","Op zich geen probleem als de volgende test slaagt.","De keytar beantwoordt geen editorverzoeken (SysEx).","Controleer de apparaat-ID bij de verbindingsinstellingen (standaard 17). Zorg dat geen andere app (de editor van Roland, een DAW) de poort bezet houdt. Zet de keytar uit en weer aan.","De keytar beantwoordt editorverzoeken (model-ID {0}, apparaat-ID {1}).","Heen en terug: ongeveer {0} ms per verzoek.","Een beetje traag. Dat kan door Bluetooth of een USB-hub komen; bewerken werkt gewoon.","De verbinding werkt, maar de editor is nog niet klaar met verbinden.","Tik nog eens op Verbind.","Kanaal voor programmawissel op de keytar: {0}.","Staat dit op Uit, dan kunnen Bank Select + Program Change en MIDI Link geen programma's wisselen.","De keytar accepteert programmawissel en bankkeuze.","De keytar negeert: {0}.","programmawissel en bankkeuze","programmawissel","De editor wisselt nog steeds via SysEx, maar MIDI Link en de modus \"Bank Select + Program Change\" hebben deze nodig.","Zet ze aan","De editor stuurt programmawissels op kanaal {0}, maar de keytar luistert op kanaal {1}.","Gebruik kanaal {0}","Alle tests klaar.","Verbinding","Tips","Back-up","Opties","MIDI-log","Kopieer resultaten","Testen…","Zoekt uit waarom de keytar niet met de editor praat en hoe je dat oplost.","Tip","Niets gevonden. Probeer een ander woord, zoals 'echo' of 'stemming'.","Verbind eerst de keytar of start de demo","Deze browser kan het scherm hier niet aanhouden","Thema","Donker","Hoog contrast","Als apparaat","Taal","App-taal","Namen die op de keytar gedrukt staan of op het scherm ervan verschijnen, blijven Engels.","Uiterlijk","Als apparaat volgt de lichte of donkere stand van je telefoon of computer.","Minder beweging","Zet schuiven, vervagen en schudden uit.","Spelen en bewerken","Houd het scherm aan","Voorkomt dat het scherm uitgaat terwijl de editor open is. Kost meer batterij.","Begin bij","Het scherm dat na het verbinden opent.","Wisselen met niet-bewaarde wijzigingen","Wat er gebeurt als je een ander programma kiest voordat je bewaart.","Vraag het mij","Gooi ze weg","Pijlen gaan langs","De knoppen ‹ › naast de programmanaam.","Alle programma's","Favorieten","De centrale C heet","Merken nummeren octaven verschillend. Roland gebruikt C4.","Trilling","Een korte trilling bij waarschuwingen.","Opties gereset","Reset opties","Opties blijven op dit apparaat. Ze veranderen nooit iets aan de keytar.","EZ Edge Editor is een onafhankelijke app. Hij is niet gemaakt, goedgekeurd of ondersteund door Roland Corporation. Roland en AX-Edge zijn handelsmerken van Roland Corporation.","Lezen… {0}","Terugzetten… {0}","Annuleer","Maak een back-up van de hele keytar","Back-up maken","Leest alle 320 programma's, je usertones en de algemene instellingen in één bestand, samen met je favorieten en setlijsten. Doe dit voordat je iets op de echte keytar bewaart. Duurt via USB een paar minuten.","Laatste back-up: {0}","{0} mislukt","Nog geen back-up.","Dat bestand is geen back-up van Edge Editor","Open back-upbestand…","Er staat geen back-up in deze browser","Gebruik laatste back-up","Terugzetten","Back-up van {0}: {1}.","Programmabestand van {0}: {1}.","{0} + algemene instellingen","Laad in editor","Eén programma","Laadt het in de editor in programma {0}, zodat je eerst kunt luisteren. Er wordt niets geschreven tot je op Bewaar tikt.","Zet alles terug","Alleen programma's","Alleen algemene instellingen","Exporteer dit programma","Maak laatste bewaring ongedaan (programma {0}, {1})","Maak laatste bewaring ongedaan","Exporteren zet het programma dat je bewerkt in een bestand om te delen of later te laden. Laatste bewaring ongedaan maken zet terug wat er vóór die bewaring in het programma stond.","Alles","Bewerkingen","Van keytar","Noten & CC","Hervat","Pauze","Wis","Nog niets. Berichten tussen de editor en de keytar verschijnen hier.","Programma {0} heeft niet-bewaarde wijzigingen. Bewaren voordat je naar {1} gaat?","Vibratosnelheid","Toonhoogte (halve tonen)","Filter","Ruimte","Vorm","Vibrato","Toonhoogte","Mix","Niet beschikbaar","Verbind de keytar (of start de demo) om met de klanken te spelen.","Actieve","Programmalijst","Effect van laag {0}: {1}","{0}: exacte waarde","Niet beschikbaar op deze laag","{0} tot {1}","X (links–rechts)","Y (onder–boven)","Padwijzigingen ongedaan gemaakt","Reset klank","Gehouden als bewerking. Tik op Bewaar om op te slaan.","Houd","Terugveren bij loslaten","Tip: zet het effect van deze laag op Eigen in Klank › Effecten om effectinstellingen op het pad te zetten.","Sleep op het pad terwijl je speelt, of tik op een getal voor exacte waarden. Wijzigingen zijn direct en vervallen als je van programma wisselt, tenzij je op Houd tikt.","Wijzigingen weggegooid","Fijn afstellen","Typ een waarde","Eén stap omlaag","Eén stap omhoog","Reset","Zoek opnieuw","Knop Assignable Control","Knop Master Volume","Kanaal {0}","Doel {0}","Gelijkzwevend","Rein majeur","Rein mineur","Pythagoreïsch","Middentoon","Arabisch","Sluit de keytar met een USB-kabel aan op deze computer, zet hem aan en klik op \u003cb>Verbind keytar\u003c/b>.\u003cbr>Kies Toestaan als de browser om MIDI-apparaten vraagt.","Geen AX-Edge-MIDI-poort gevonden. Controleer de USB-kabel en of de keytar aanstaat, of kies de poorten in \u003cb>Extra › Verbinding\u003c/b>.\u003cbr>(Gebruik je Bluetooth? Volg eerst de stappen bij \u003cb>Verbinden via Bluetooth op een Mac\u003c/b>.)","Verbinden via Bluetooth op een Mac","Gebruik onder Windows een USB-kabel.","Hulp en privacy","Een onafhankelijke editor, niet gemaakt of goedgekeurd door Roland Corporation.","Kies de gesimuleerde keytar om rond te kijken.","Sluit EZ Edge Editor op je iPhone of iPad, zodat die de Bluetooth van de keytar niet bezet.","Druk op de keytar op MENU/WRITE, kies SYSTEM en zet Bluetooth op ON.","Open op de Mac \u003cb>Audio/MIDI-configuratie\u003c/b> en kies \u003cb>Venster › Toon MIDI-studio\u003c/b>.","Klik op \u003cb>Configureer Bluetooth\u003c/b> in de knoppenbalk en dan op \u003cb>Verbind\u003c/b> naast de keytar.","Ga terug naar deze pagina in Chrome of Edge en klik op \u003cb>Verbind keytar\u003c/b>.","Gebruik op iPhone of iPad de \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">gratis app\u003c/a>.","Browsers op iPhone en iPad kunnen niet bij MIDI-apparaten. Haal de \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">gratis app\u003c/a> om hier een echte keytar te bewerken. De gesimuleerde keytar werkt in deze browser.","Deze browser kan niet bij MIDI-apparaten. Open deze pagina in \u003cb>Google Chrome\u003c/b> of \u003cb>Microsoft Edge\u003c/b> om je keytar te verbinden. De gesimuleerde keytar werkt in elke browser.","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Gebruik de USB COMPUTER-poort. Je hebt geen driver nodig. Dit is de snelste keuze voor back-ups.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>Druk op de keytar op MENU/WRITE, kies SYSTEM en zet Bluetooth op ON. Koppel op een Mac in Audio/MIDI-configuratie › MIDI-studio › Bluetooth. Koppel op een iPhone of iPad in de app EZ Edge Editor.\u003c/dd>\u003c/dl> \u003cp>Beide sturen alleen MIDI, geen geluid. Om de keytar te horen heb je nog steeds een koptelefoon, versterker of mixer nodig.\u003c/p>","Deze app gebruiken","Handige sneltrucs","\u003cdl>\u003cdt>Fijne stappen\u003c/dt>\u003cdd>Tik op het getal naast een schuif voor de knoppen − en +. Houd er een ingedrukt om door te gaan. Bij Spelen kun je daar ook een waarde typen.\u003c/dd> \u003cdt>Solo\u003c/dt>\u003cdd>Speelt één laag terwijl je eraan werkt. Wordt nooit bewaard.\u003c/dd> \u003cdt>A/B\u003c/dt>\u003cdd>Wisselt tussen je bewerkingen en de bewaarde versie, om te vergelijken.\u003c/dd> \u003cdt>Favorieten\u003c/dt>\u003cdd>Tik op de ster naast een programmanaam. Open Favorieten in de programmalijst om de pijlen ‹ › alleen langs die te laten gaan.\u003c/dd> \u003cdt>Hangende noot\u003c/dt>\u003cdd>Stop alle noten staat op het scherm Spelen en in Extra › Verbinding.\u003c/dd>\u003c/dl>","Open de lagen","Bediening op de hals","Knoppen S1 tot S7","\u003cp>De zeven knoppen op de hals zijn genummerd van S1 tot S7. Dit doen ze zolang je niets verandert:\u003c/p> \u003cdl>\u003cdt>S1\u003c/dt>\u003cdd>\u003cb>Portamento.\u003c/b> Noten glijden in elkaar over. Druk voor aan, nog eens voor uit.\u003c/dd> \u003cdt>S2\u003c/dt>\u003cdd>\u003cb>Hold.\u003c/b> Noten blijven klinken zolang je drukt, zoals het sustainpedaal van een piano.\u003c/dd> \u003cdt>S3\u003c/dt>\u003cdd>\u003cb>Unison.\u003c/b> Maakt laag 1 dikker door licht ontstemde kopieën te stapelen.\u003c/dd> \u003cdt>S4, S5\u003c/dt>\u003cdd>\u003cb>Octave − en +.\u003c/b> Tot 3 octaven beide kanten op. Druk beide samen in om terug te gaan naar normaal.\u003c/dd> \u003cdt>S6, S7\u003c/dt>\u003cdd>\u003cb>Program − en +.\u003c/b> Vorig of volgend programma. Met Favorite aan gaan ze langs je favorieten.\u003c/dd>\u003c/dl> \u003cp>S1 tot S3 zitten achter op de hals, onder je vingers. S4 tot S7 zitten voorop.\u003c/p>","Bekijk de knopinstellingen","Modulatiebalk en ribbon","\u003cdl>\u003cdt>Balk\u003c/dt>\u003cdd>De verhoogde balk. Druk hem in, harder voor meer. Normaal voegt hij vibrato toe.\u003c/dd> \u003cdt>Ribbon\u003c/dt>\u003cdd>De platte strook naast de balk. Die voelt twee dingen: naar links of rechts \u003cb>schuiven\u003c/b>, wat normaal de toonhoogte buigt, en harder \u003cb>drukken\u003c/b>, wat normaal vibrato toevoegt.\u003c/dd>\u003c/dl> \u003cp>De twee ribbonbewegingen hebben aparte instellingen. Buig je per ongeluk terwijl je alleen wilt drukken, zet dan \u003cb>Opzij schuiven\u003c/b> op Uit.\u003c/p>","Bekijk de instellingen van balk en ribbon","Draaiknop en pedaal","\u003cp>De draaiknop \u003cb>Assignable Control\u003c/b> zit op de rand van de hals, naast Master Volume. Jij kiest wat hij doet. Een gangbare keuze is Cutoff (CC74), die de klank donkerder maakt.\u003c/p> \u003cp>De knop veert niet terug. Klinkt een programma dof of vreemd, kijk dan of de knop nog openstaat en draai hem terug naar 0.\u003c/p> \u003cp>Een \u003cb>pedaal\u003c/b> in de PEDAL-aansluiting kan hetzelfde doen. Werkt het omgekeerd, wissel dan de polariteit.\u003c/p>","Bekijk de instelling van de draaiknop","Bekijk de pedaalinstelling","Veranderen wat een regelaar doet","\u003col>\u003cli>Open \u003cb>Algemeen › Bediening\u003c/b> en tik op het onderdeel in de tekening.\u003c/li>\u003cli>Kies een functie in het menu.\u003c/li>\u003cli>Kies bij een knop ook hoe hij werkt. \u003cb>Vast\u003c/b> gaat aan met één druk en uit met de volgende. \u003cb>Tijdelijk\u003c/b> is alleen aan zolang je drukt.\u003c/li>\u003cli>Speel en probeer het. Is het niet goed, dan vind je ongedaan maken bovenaan het scherm.\u003c/li>\u003c/ol> \u003cp>Namen met een CC-nummer, zoals Cutoff (CC74), zijn standaard MIDI-regelaars. De andere, zoals Taptempo of Chorus aan/uit, zitten in de keytar zelf.\u003c/p>","Open algemene bediening","Eén programma of alle","\u003cp>Elke regelaar haalt zijn functie van een van twee plekken:\u003c/p> \u003cdl>\u003cdt>Systeem\u003c/dt>\u003cdd>De instelling in \u003cb>Algemeen › Bediening\u003c/b>, gedeeld door elk programma dat die gebruikt.\u003c/dd>\u003cdt>Dit programma\u003c/dt>\u003cdd>Een instelling in het programma zelf, alleen gebruikt zolang dat gekozen is.\u003c/dd>\u003c/dl> \u003cp>Je kiest met de schakelaar op elke kaart in \u003cb>{P} › Bediening\u003c/b>. Verander je iets in Algemeen en gebeurt er niets, dan gebruikt het huidige programma waarschijnlijk zijn eigen instelling.\u003c/p>","Open de bediening van dit programma","Als een regelaar niets doet","\u003cp>Controleer in deze volgorde:\u003c/p> \u003col>\u003cli>\u003cb>De functie.\u003c/b> Die staat misschien op Uit.\u003c/li>\u003cli>\u003cb>Waar de functie vandaan komt.\u003c/b> Het programma gebruikt misschien zijn eigen instelling in plaats van de algemene.\u003c/li>\u003cli>\u003cb>Welke lagen reageren.\u003c/b> Elke laag kan elke regelaar negeren. Verlichte vakjes betekenen dat de laag reageert.\u003c/li>\u003cli>\u003cb>De klank zelf.\u003c/b> Sommige tones reageren weinig of niet op een regelaar. Vergelijk met een ander programma.\u003c/li>\u003c/ol>","Bekijk welke lagen reageren","Hoe de keytar werkt","Programma's, lagen en tones","\u003cdl>\u003cdt>Tone\u003c/dt>\u003cdd>Eén klank, bijvoorbeeld een saw lead.\u003c/dd>\u003cdt>Laag\u003c/dt>\u003cdd>Een plek die één tone speelt, met een eigen niveau, pan en toetsbereik. Rolands handleiding noemt het een part.\u003c/dd>\u003cdt>Programma\u003c/dt>\u003cdd>Alle lagen samen, plus effecten, arpeggio en bediening. Dit kies je op de keytar.\u003c/dd>\u003c/dl> \u003cp>Er zijn 320 programma's: tien categorieën van 32.\u003c/p>","Wat wordt waar bewaard","\u003cp>\u003cb>Programmawijzigingen\u003c/b> hoor je meteen, maar ze gaan verloren als je van programma wisselt of de keytar uitzet zonder op \u003cb>Bewaar\u003c/b> te tikken. Bewaren vervangt wat er in dat programma stond.\u003c/p> \u003cp>\u003cb>Algemene wijzigingen\u003c/b> gelden ook meteen, maar vallen niet onder Bewaar. Gebruik de knoppen van de keytar om ze na een herstart te houden:\u003c/p> \u003col>\u003cli>Druk op MENU/WRITE, kies SYSTEM en druk op ENTER.\u003c/li>\u003cli>Houd SHIFT ingedrukt en druk op MENU/WRITE.\u003c/li>\u003cli>Druk op ENTER om te bevestigen.\u003c/li>\u003c/ol> \u003cp>Kies voor chorus, reverb, master-EQ en compressor bij stap 1 SYSTEM EFFECT.\u003c/p>","Open Back-up","Verbinden via USB of Bluetooth","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Gebruik de USB COMPUTER-poort. Je hebt geen driver nodig. Dit is de snelste keuze voor back-ups.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>Druk op de keytar op MENU/WRITE, kies SYSTEM en zet Bluetooth op ON. Koppel daarna in de app, niet in de Bluetooth-instellingen van je telefoon.\u003c/dd>\u003c/dl> \u003cp>Beide sturen alleen MIDI, geen geluid. Om de keytar te horen heb je nog steeds een koptelefoon, versterker of mixer nodig.\u003c/p>","Open Verbinding","Gebruiken met andere MIDI-apparatuur","\u003cul>\u003cli>\u003cb>Laagkanalen.\u003c/b> Laag 1 tot 4 gebruiken vier kanalen op rij, vanaf het Basiskanaal. Is dat 1, dan zit laag 1 op kanaal 1, laag 2 op kanaal 2, enzovoort.\u003c/li> \u003cli>\u003cb>Programma's wisselen vanaf een ander apparaat.\u003c/b> De keytar luistert op zijn kanaal voor programmawissel. Zet het op Uit om dat te negeren.\u003c/li> \u003cli>\u003cb>Een andere synth bespelen.\u003c/b> Open in {P} › Laagsetup de MIDI-uitgang van een laag en zet Stuur op MKB (masterkeyboard). Die laag bestuurt dan het andere apparaat, met een eigen kanaal, bank en programma.\u003c/li>\u003c/ul>","Open MIDI-instellingen","Open Laagsetup","Vocoder en microfoon","\u003col>\u003cli>Sluit een \u003cb>dynamische\u003c/b> microfoon aan op MIC INPUT van de keytar. Condensatormicrofoons werken niet.\u003c/li>\u003cli>Zet de volumeknop MIC INPUT ongeveer in het midden.\u003c/li>\u003cli>Kies een programma uit de categorie Vocoder/Voice. Namen die met 'Voc:' beginnen zijn direct bruikbaar.\u003c/li>\u003cli>Houd toetsen vast en praat of zing. De toetsen bepalen de toonhoogte.\u003c/li>\u003c/ol> \u003cp>Pikt hij de ruimte om je heen op, zet dan de ruisonderdrukking van de microfoon aan in Algemeen › Basis.\u003c/p>","Open Vocoder","Open ruisonderdrukking","Handige knoppen op de keytar","\u003cdl>\u003cdt>Vergrendeling\u003c/dt>\u003cdd>Houd LOCK vast tot hij oplicht. De paneelknoppen werken dan niet, zodat je niet per ongeluk van klank wisselt. De hals werkt nog wel. Houd nog eens vast om te ontgrendelen.\u003c/dd> \u003cdt>Favorieten\u003c/dt>\u003cdd>Houd FAVORITE ON vast en druk op 0 tot 9 om het huidige programma op te slaan. Zet daarna FAVORITE aan en druk op het nummer.\u003c/dd> \u003cdt>Batterij\u003c/dt>\u003cdd>Houd SHIFT vast en druk op FAVORITE BANK om de lading te zien.\u003c/dd> \u003cdt>Automatisch uit\u003c/dt>\u003cdd>De keytar kan zichzelf uitzetten als je stopt met spelen. Wijzig dat in MENU › SYSTEM › Auto Off.\u003c/dd>\u003c/dl>","Alle 320 programma's, per categorie. Kies er een en de keytar wisselt mee. Geef je favorieten een ster.","Vorm het gekozen programma: vijf lagen met elk een eigen tone, plus effecten, EQ, arpeggio en vocoder.","Je hoort elke wijziging meteen, maar die blijft pas op de keytar als je op Bewaar tikt. Ongedaan maken en opnieuw staan bovenaan het scherm.","Sleep op het pad om tijdens het spelen twee instellingen tegelijk te bewegen, of tik eronder op een getal voor exacte waarden. De pijlen bovenaan wisselen van programma.","Instellingen voor de hele keytar: stemming, master-EQ, gedeelde reverb, bediening en MIDI.","Maak hier een back-up van je keytar voordat je iets overschrijft. De tips leggen uit wat knoppen doen en vinden elke instelling. De verbindingstest helpt als verbinden niet lukt.","Controleer de USB-kabel en of de keytar aanstaat. Probeer een andere USB-poort of kabel (sommige laden alleen). Koppel voor Bluetooth op een Mac eerst in Audio/MIDI-configuratie › MIDI-studio › Bluetooth.","1/16","1/8","Regelaar {0}: bron","Gesimuleerde AX-Edge","Licht","Programma's ordenen","Wisselen","Invoegen","“{0}” is gekozen. Tik op de plek waar het heen moet.","Tik op twee programma's om ze te wisselen. Of sleep er een aan de greep.","Tik op een programma en dan op de plek om het naartoe te kopiëren.","Tik op een programma en dan op de nieuwe plek. Die ertussen schuiven op.","{0} plekken veranderen. Er is nog niets geschreven.","Schrijf naar keytar","Laatste ordening ongedaan maken","Schrijft naar de keytar. Laat hem aan staan.","Weggaan zonder te schrijven?","De nieuwe volgorde is nog niet naar de keytar gestuurd.","Weggaan","Verder ordenen","Bewaar of verwijder eerst de wijzigingen in dit programma","De nieuwe volgorde schrijven?","{0} programma's op de keytar worden overschreven. Favorieten en setlijsten volgen hun programma's. Je kunt dit daarna ongedaan maken.","De keytar antwoordt niet meer. Er is niets veranderd.","Nieuwe volgorde geschreven en gecontroleerd","Niet alles is bevestigd","De keytar bevestigde deze programma's niet: {0}. Controleer ze, of open Ordenen opnieuw en druk op Laatste ordening ongedaan maken.","{0} programma's krijgen hun inhoud van {1} terug. Wijzigingen die je daarna bewaarde gaan verloren.","De keytar bevestigde niet alles. Probeer Laatste ordening ongedaan maken opnieuw.","De programma's staan weer waar ze stonden","Lijst","Nieuwe setlijst…","Nieuwe setlijst","Programma's toevoegen","Opties van de setlijst","Naam wijzigen","Setlijst verwijderen","‹ › pijlen lopen door deze lijst","Pijlen lopen door deze lijst","Verwijderen","Deze setlijst is leeg. Druk op Programma's toevoegen en tik ze aan in de volgorde waarin je ze speelt.","Dat is het enige programma in deze setlijst","Toegevoegd aan “{0}”","Usertones","Tone bewerken…","Tone bewerken","Usertones worden gelezen…","Importeren uit ZENOLOGY…","Opnieuw lezen","Laatste tone-bewaring ongedaan maken","{0} van 256 plekken gebruikt","Nog geen usertones. Importeer er een paar, of maak er een met Tone bewerken in het menu Meer van een laag.","De keytar stuurde zijn usertones niet","Usertone {0} krijgt zijn vorige inhoud terug.","Usertone {0} teruggezet","De keytar bevestigde de tone niet. Bekijk de MIDI-log.","De keytar stuurde deze tone niet. Probeer het opnieuw.","Tone wordt gelezen…","Naam van de tone","De wijzigingen in deze tone houden?","Ze gaan verloren als je een ander programma kiest, tenzij je ze als usertone bewaart.","Bewaar als usertone…","Verder bewerken","Tone bewaren","De keytar heeft 256 plekken voor je eigen tones. Elk programma kan ze gebruiken.","Leeg","Bewaar als usertone {0}","Vervang usertone {0}","Deze tone vervangen?","Vervang","Usertone {0} bevat “{1}”. Programma's die hem gebruiken spelen dan het nieuwe geluid.","Bewaren…","Bewaard als usertone {0}. Bewaar ook het programma, zodat deze laag hem blijft gebruiken.","Tones importeren","Uit:","Zoek tones…","Alles kiezen","Niets kiezen","Luister","Stop","Luister speelt een tone tijdelijk op laag {0}, zonder hem te bewaren.","Importeer 1 tone","Importeer {0} tones","Importeren… {0}","Er zijn maar {0} userplekken vrij.","{0} userplekken zijn vrij. Geïmporteerde tones komen in de eerste.","Niet te gebruiken op de AX-Edge","Gebruikt een uitbreidingsgolf, kan anders klinken","Dat is geen ZENOLOGY-tonebestand (.svz of .bin)","Er staan geen tones in dat bestand","{0} tones konden niet worden bevestigd. Controleer ze voordat je speelt.","{0} tones geïmporteerd bij de usertones","Tone geïmporteerd bij de usertones","1 usertone","{0} usertones","{0} programma's + {1} usertones","Alleen usertones","Terugzetten klaar, maar {0} onderdelen konden niet worden bevestigd","Gegevenstabellen voor tones en ZENOLOGY: ax-edge-editor van Kryštof Andráš, © 2026, gebruikt onder de MIT-licentie.","Zoek golven…","Golfbank","De lijst met golven wordt gelezen…","De keytar stuurde zijn golfnamen niet. Kies een golf op nummer.","Golfnummer","Partial","Partial {0}","Partials {0}","Partial {0} aan/uit","Niveau partial {0}","Deze partial vormt partial {0}, dus sommige eigen instellingen doen niets. Wijzig dat in Hele tone.","Deze partial kopiëren, wisselen of resetten","Kopieer naar","Meer instellingen","Golf","Besturing","Hele tone","Toonhoogte-envelope","Filter-envelope","Niveau-envelope","toets losgelaten","Een LFO beweegt een instelling vanzelf op en neer: vibrato, wah of tremolo.","Stapcurves","Stap {0}","Stappen","Sleep de hoeken. Van links naar rechts zijn de toetsen, van onder naar boven hoe hard je ze speelt.","Alle partials","Laat een controller deze partial bewegen terwijl je speelt. Elke bron kan tot vier instellingen bewegen.","Partials combineren","De tweede partial van een paar kan de eerste vormen, voor metalige of hardere klanken.","Deze laag speelt zijn eigen effect, niet dat van de tone. Wijzigingen hier hoor je dus niet.","Gebruik het effect van de tone","Partials met uitgang MFX gaan door dit effect.","Zaagtand","Blok","Driehoek","Sinus","Helling","Driehoek {0}","Sinus {0}","Laagdoorlaat","Laagdoorlaat {0}","Banddoorlaat","Hoogdoorlaat","Piek","Zaag omhoog","Zaag omlaag","Trapezium","Sample & hold","Chaos","Vintage sinus","Sync","Ring","Crossmod","Crossmod {0}","Eronder","Erboven","Beide kanten","Alle toetsen","Categorie","Nootprioriteit","Gerekte stemming","Analoog gevoel","Unisonstemmen","Unison-ontstemming","Legato-hertriggerinterval","Glidemodus","Glidetype","Glide begint bij","Glidecurve","Bend omhoog, fijn","Bend omlaag, fijn","Softpedaal niveau","Softpedaal klank","Eenvoudige envelope (ADSR)","Ringniveau","Crossmoddiepte","Oscillatorfase vastzetten","Partials wisselen op aanslag","Fadecurve","Bron","Golfgroep","Golf (links)","Golf (rechts)","Golfvorm","Golf omkeren","Syncgolf","Golfversterking","Pulsbreedte","Pulsbreedte door LFO","Ontstemming","Toetsklik","Vet","Oscillatorniveau","FXM (frequentiemodulatie)","FXM-kleur","FXM-diepte","Nootvertraging, modus","Nootvertraging volgt tempo","Nootvertraging","Golf volgt tempo","Willekeurige toonhoogte","Volg de toetsen","Hoeveelheid vibrato","Stereo-ontstemming","Hoeveelheid envelope","Hoeveelheid envelope, fijn","Envelope door aanslag","Attack door aanslag","Release door aanslag","Envelopetijd volgt de toetsen","Aanslagcurve van envelope","Envelopemodus","LFO herstart de envelope","Tijd {0}","Niveau {0}","Beginniveau","Eindniveau","Sustain","Filtermodel","Filtertype","VCF-type","Steilheid","Low cut","Cutoff","Cutoff door aanslag","Volg de toetsen vanaf","Resonantie door aanslag","Niveau door aanslag","Niveau over de toetsen","Vanaf toets","Richting","Pan volgt de toetsen","Willekeurige pan","Wisselende pan","Stereobreedte","Volg tempo","Snelheid","Variatie in snelheid","Verschuiving","Vertraging","Vertraging volgt de toetsen","Fademodus","Fadetijd","Herstart bij elke toets","Naar toonhoogte","Naar filter","Naar niveau","Naar pan","Beginfase","Versterking laag","Versterking midden","Versterking hoog","Frequentie laag","Frequentie midden","Frequentie hoog","Breedte midden","Vrij uitklinken boven toets","Vrije uitklinktijd","Redamper","Doel","LFO's koppelen","Toonhoogtedrift","Driftcyclus","Staat (veroudering)","Toonhoogtedaling","Correctie filterversterking","Maak je eigen tones","\u003col>\u003cli>Open \u003cb>Meer\u003c/b> op een laag en druk op \u003cb>Tone bewerken…\u003c/b>\u003c/li>\u003cli>Een tone mengt tot vier \u003cb>partials\u003c/b>. Kies er een, kies zijn golf en vorm hem met Filter en Niveau. Je hoort elke wijziging meteen.\u003c/li>\u003cli>Druk op \u003cb>Bewaar\u003c/b> en kies een plek. De keytar heeft er 256 voor je eigen tones.\u003c/li>\u003cli>Bewaar ook het programma, zodat de laag de nieuwe tone blijft gebruiken.\u003c/li>\u003c/ol> \u003cp>Je tones staan onder \u003cb>Usertones\u003c/b> in de tonelijst. Daar kun je ook tones importeren die in Rolands ZENOLOGY zijn gemaakt (.svz- en .bin-bestanden).\u003c/p>","Programma's ordenen, setlijsten maken","\u003cdl>\u003cdt>Ordenen\u003c/dt>\u003cdd>Met de knop met twee pijlen boven de programmalijst kun je programma's wisselen, kopiëren of verplaatsen. Er wordt niets geschreven tot je op Schrijf naar keytar drukt, en daarna kun je het ongedaan maken.\u003c/dd> \u003cdt>Setlijsten\u003c/dt>\u003cdd>Open in de programmalijst Favorieten en kies Nieuwe setlijst… in het menu. Voeg programma's toe in de volgorde waarin je ze speelt; de pijlen ‹ › lopen er dan doorheen.\u003c/dd>\u003c/dl>","Open de programmalijst","EZ Edge Editor is open source onder de MIT-licentie. Broncode: github.com/jetpackjuggler/ez-edge-editor","Voeg tones toe die in Rolands ZENOLOGY zijn gemaakt (.svz- of .bin-bestanden). Je kiest welke je importeert en kunt ze eerst beluisteren.","Maak een bestand met de functie Export for Hardware in ZENOLOGY. Klanken gemaakt met een Model Expansion kunnen niet worden geëxporteerd.","Kies een bestand…","Voorbeeldtones proberen","Voorbeeldtones","Open de tonelijst op een laag en kies Usertones om er een te spelen.","Eenvoudige modus","Spelen, Klank en Algemeen tonen alleen een paar grote schuiven en knoppen. Er gaat niets verloren: zet hem uit om alles weer te zien.","De eenvoudige modus is uit. Je vindt hem in Extra › Opties.","Alle regelaars tonen","Opnieuw beginnen","Verras me","TOETSGEVOEL","Licht klinkt al luid bij een zachte aanslag. Zwaar vraagt een stevigere.","Stemming","Dit vervangt een ander effect in het programma. Ongedaan maken zet het terug.","Een paar grote schuiven voor het gekozen programma. Verras me springt naar een willekeurig programma en mixt de klank opnieuw. Ongedaan maken brengt je terug.","Sleep over het pad om de klank te veranderen terwijl je speelt.","Transponeren, stemming en toetsgevoel voor de hele keytar.","Snelheid","Octaven","Speelt door nadat je loslaat.","Een van de Tones van dit programma speelt noten ook vertraagd. Dat is uit tot je van programma wisselt.","App installeren","Opent op volledig scherm via een eigen pictogram en werkt zonder internet.","Open het browsermenu en kies \u003cb>Toevoegen aan startscherm\u003c/b> of \u003cb>App installeren\u003c/b>.","Sluit de keytar met een USB-kabel aan op deze telefoon of tablet, zet hem aan en tik op \u003cb>Verbind keytar\u003c/b>.\u003cbr>Mogelijk heb je een USB-C-adapter nodig. Kies Toestaan als de browser om MIDI-apparaten vraagt.","Geïnstalleerd. Open de app via het pictogram.","Geen AX-Edge-MIDI-poort gevonden. Controleer de USB-kabel en of de keytar aanstaat, of kies de poorten in \u003cb>Extra › Verbinding\u003c/b>."]</script>
<script type="application/json" id="lang-pl">["Programy","Cofnij","Cofnij (⌘Z)","Ponów","Ponów (⇧⌘Z)","Podążaj za zmianami presetów z innego urządzenia MIDI","Połączenie, kopia zapasowa, dziennik MIDI","Parowanie Bluetooth","Zapisz","▶ Demo","Połącz","Brak połączenia","Szukaj programów…","Wszystkie","★ Ulubione","Przejdź do kategorii","Podłącz AX-Edge","Podłącz go do tego Maca kablem USB i kliknij \u003cb>Połącz\u003c/b>.\u003cbr>Chrome zapyta o dostęp do MIDI: zezwól.","Włącz keytar, stuknij \u003cb>Sparuj przez Bluetooth\u003c/b> i wybierz AX-Edge z listy.\u003cbr>Potem połączy się samo.","Sparuj przez Bluetooth","Połącz keytar","▶ Wypróbuj z symulowanym keytarem","Graj","Program","Ustawienia globalne","Poprzedni program","Następny program","Program {0}","Dodaj do ulubionych","Usuń z ulubionych","Wczytywanie programu","Porównaj wersję zapisaną i zmienioną: kliknij, aby usłyszeć zapisaną, kliknij ponownie, aby wrócić do swoich zmian","Odrzuć zmiany i wczytaj ten program ponownie z keytara","Przywróć","Zapisz w programie","Głośność","Tempo","Wskazówka: kliknij nazwę barwy, aby przeglądać brzmienia; zmiany słychać od razu na keytarze.","Wybierz barwę","Szukaj wśród 1296 barw… (np. saw lead, piano, pad)","Gotowe","Zamknij","Gdy inne urządzenie MIDI (pedalboard, symulator wzmacniacza, DAW…) zmieni preset, keytar przełączy odpowiedni program.","Włączone","Słuchaj urządzenia","Kanał","Tryb","Ten sam numer (+ przesunięcie)","Własna mapa","Odebrany preset N →","program keytara N +","Odebrany preset (1–128)","Program keytara","+ Dodaj wiersz","Test (demo)","Udaj, że pedał wysłał preset","Wyślij","Ostatnio odebrane","Narzędzia","Wejście AX-Edge","Wyjście AX-Edge","Test połączenia","Otwiera listę pobliskich urządzeń MIDI Bluetooth.","Skonfiguruj MIDI Link","Pozwala innemu urządzeniu MIDI przełączać programy keytara.","Teraz:","wł.","Zawieszona nuta?","Zatrzymaj wszystkie nuty","Wycisza każdą nutę, która nadal brzmi.","Zaawansowane","ID urządzenia","Domyślnie 17 (10H). Wykrywane przy łączeniu.","ID modelu","00 00 00 52 (domyślne)","00 00 77 (alternatywne)","Zmiana programu przez","SysEx (blok Setup)","Kanał PC","Odczytaj ponownie nazwy programów z keytara","Zresetuj symulowany keytar","Zapisy z demo zostają w tej przeglądarce.","Znajdź ustawienie lub poradę…","Znajdź ustawienie lub poradę","Pokaż przewodnik ponownie","Pokaż surowe bajty","\u003cb style=\"color:var(--accent)\">DEMO\u003c/b> · przybliżony podgląd dźwięku, nie prawdziwy AX-Edge · graj myszą lub klawiszami A–L (Z/X = oktawa)","‹ okt","okt ›","Pomiń","Dalej","Niezapisane zmiany","Zapisz i przełącz","Odrzuć zmiany","Zostań tutaj","Brzmienie","Globalne","Ta przeglądarka nie ma Web MIDI. Otwórz ten plik w \u003cb>Google Chrome\u003c/b> lub Edge.","Dostęp do MIDI został zablokowany ({0}). Kliknij ikonę w pasku adresu, aby zezwolić na MIDI, i spróbuj ponownie.","Keytar odłączony","Nie znaleziono AX-Edge","Brak keytara. Stuknij \u003cb>Sparuj przez Bluetooth\u003c/b>, wybierz AX-Edge i wróć tutaj.","Nie znaleziono portu MIDI AX-Edge. Sprawdź kabel USB i czy keytar jest włączony albo wybierz porty w \u003cb>Narzędzia › Połączenie\u003c/b>.\u003cbr>(Bluetooth: najpierw sparuj go w \u003ci>Ustawienia audio MIDI → Studio MIDI → Bluetooth\u003c/i>.)","Łączenie z keytarem…","Keytar nie odpowiada","Keytar jest podłączony, ale nie odpowiedział edytorowi.","Uruchom test połączenia","DEMO · {0}","symulowany keytar","Połączono: {0}","Niezapisane zmiany przepadły: program zmieniono na keytarze","Najpierw połącz keytar","Zatrzymano wszystkie nuty","Keytar nie odpowiedział. Sprawdź połączenie i wybierz program ponownie.","Odczyt nazw programów… {0}/320","Ten keytar nie ma jeszcze kopii zapasowej. Zapis nadpisze program {0}.\n\nOK zapisuje mimo to. Anuluj otwiera Narzędzia › Kopia.","Zapisano w programie {0}","Wysłano, ale keytar nie potwierdził zapisu. Sprawdź dziennik MIDI.","Kliknij dwukrotnie, aby zresetować","Wokoder wł./wył.","Miks głosu","Poziom syntezatora","Czułość mikr.","Wyjście","Wyrazistość","Obwiednia","Wyraźniejsze słowa: zwiększ Miks głosu, aby dodać swój czysty głos, ustaw Wyrazistość (filtr górnoprzepustowy mikrofonu) na około 2,5–5 kHz, aby odzyskać głoski S i T, użyj obwiedni Ostra i trochę zmniejsz Poziom syntezatora, jeśli zagłusza głos. Trzymaj Czułość mikr. tuż poniżej miejsca, w którym pojawia się szum.","Wokoder","Ustawienia","Barwa użytkownika {0}","Nieznana barwa","Poly","Mono","{0} na wszystkich warstwach. Zapisz, aby zachować.","Głos","Warstwy mają różne ustawienia (lub podążają za swoją barwą). Zobacz kartę każdej warstwy.","mieszane","Wczytywanie…","Warstwa wł./wył.","Warstwa {0}","Kliknij, aby wybrać barwę","‹ poprz.","nast. ›","Pan","Oktawa","Jasność","Rezonans","Atak","Decay","Release","Glide","Czas glide","Efekty","Chorus","Reverb","Zakres klawiszy","do","Więcej","Legato","Unison","Zakres bend","Transpozycja","Dostrojenie","Dynamika","Szybk. vibrato","Głęb. vibrato","Opóźn. vibrato","Reaguje na","Ribbon","Nacisk ribbon","Listwa modulacji","Pokrętło przypisywalne","Pedał","Aftertouch","Arpeggio","Wył.","Kopiuje barwę, zmiany brzmienia, zakres klawiszy, EQ i efekt na inną warstwę. Cofniesz to przez ⌘Z.","Kopiuj","Kopiuj warstwę do","Słychać zapisaną wersję","● Niezapisane zmiany","To jedyny ulubiony program","Ulubiony","Strzałki przechodzą tylko po ulubionych","‹ › przechodzą tylko po ulubionych","Brak ulubionych. Użyj ★ obok programu, aby go dodać.","Nie znaleziono programów.","Barwa warstwy {0}","Wszystkie barwy","Nie znaleziono barw.","— wybierz —","Preset {0} na kanale {1} → program keytara {2}","Preset {0} na kanale {1} (bez przypisania)","MIDI Link: program {0}","Dowolny kanał","Przywrócić programy fabryczne symulowanego keytara?","Mono/Poly","Poprzedni program","Następny program","Oktawa w dół","Oktawa w górę","Transpozycja w dół","Transpozycja w górę","Chorus wł./wył.","Reverb wł./wył.","EQ wł./wył.","Kompresor wł./wył.","IFX wł./wył.","Arpeggio wł./wył.","Podtrzymanie arpeggio","Unison wł./wył.","Tryb bend","Start/Stop","Tap tempo","Bend w dół","Bend w górę","Przenikanie partii 1","Przenikanie partii 2","Pitch bend","Barwa","Wł.","Ostra","Miękka","Długa","System","Lekka","Średnia","Ciężka","Przełącznik","Chwilowy","Standard","Odwrócona","Pojedynczy","Limit","Pełny","Normalny","Własny","W górę","W dół","Góra i dół","Losowo","Kolejność nut","Wspólny dla wszystkich programów używających systemowego efektu chorus/delay, w tym programu {0}.","Wspólny dla wszystkich programów używających systemowego efektu reverb, w tym programu {0}.","Wspólny dla wszystkich programów używających systemowego efektu chorus/delay.","Wspólny dla wszystkich programów używających systemowego efektu reverb.","Program {0} nie używa tego efektu: ma własny chorus/delay (stan: {1}). Wyłączenie tego nie zmieni brzmienia tamtego programu.","Program {0} nie używa tego efektu: ma własny reverb (stan: {1}). Wyłączenie tego nie zmieni brzmienia tamtego programu.","Wyłącz efekt programu {0}","Program {0}: chorus/delay wyłączony. Zapisz program, aby zachować.","Program {0}: reverb wyłączony. Zapisz program, aby zachować.","Niech program {0} używa tego efektu","Zapisz program, aby zachować","Ten program","System (wszystkie programy)","Używany efekt","Edytujesz efekt systemowy, wspólny dla wszystkich programów ustawionych na System.","Edytujesz własny chorus/delay programu {0}. Naciśnij Zapisz, aby zachować.","Edytujesz własny reverb programu {0}. Naciśnij Zapisz, aby zachować.","Typ","Poziom","Wysyłka do reverb","Pokaż tylko nazwane","Pokaż wszystkie 20 pozycji","Parametry typu (surowe wartości)","Surowe wartości w postaci, w jakiej przechowuje je keytar. Roland nie podaje, która pozycja w AX-Edge co oznacza, więc nazwy mogą się nie zgadzać. Aby to sprawdzić, zmień coś na keytarze i zobacz, która liczba się ruszy.","Połącz keytar (lub uruchom demo), aby zobaczyć ustawienia globalne.","Chorus / Delay","Ogólne","Strojenie główne","Przesunięcie tonacji","Tempo systemowe","Źródło tempa","Strojenie skali","Redukcja szumu mikrofonu","Próg","Klawiatura","Krzywa dynamiki","Przesunięcie krzywej","Przyciski gryfu S1–S7","Listwa, ribbon, pokrętło i pedał","Naciśnięcie","Przesuwanie w bok","Mocniejszy nacisk","Obrót","Polaryzacja","Jeśli pedał działa odwrotnie, zmień polaryzację.","To wartości systemowe. Program może mieć własne w {0} › Sterowanie.","Kanały","Kanał podstawowy","Warstwa 1 używa tego kanału. Warstwy 2–4 używają trzech następnych.","Kanał zmiany prog.","Inne urządzenie może zmieniać programy na tym kanale.","Przełączanie programów","Odbieraj zmianę prog.","Odbieraj wybór banku","Wysyłaj zmianę prog.","Wysyłaj wybór banku","Klawiatura zewnętrzna","Klawiatura zdalna","Włącz, aby grać brzmieniami keytara z innej klawiatury MIDI.","Źródła sterowania","Cztery kontrolery MIDI, na które mogą reagować brzmienia i efekty.","Źródło sterowania","Sterowanie {0}","EQ master","Przeciągnij numerowany punkt w bok, aby zmienić częstotliwość, w górę lub w dół, aby zmienić wzmocnienie. Wykresy pokazują ustawienia, nie dźwięk na żywo. Krzywe są przybliżone.","Wykresy pokazują ustawienia, nie dźwięk na żywo. Krzywe są przybliżone.","Wzmocnienie wejścia","Niskie","Średnie","Wysokie","Średnie {0}","Wzmocnienie","Częstotliwość","Kompresor master","Podział niskie / średnie","Podział średnie / wysokie","Dotyczą wszystkich programów.","Jak zachować je po restarcie","Wysyłka chorus","Wysyłka reverb","Efekt","Efekt wł./wył.","Ustawienia: {0}","Thru: brak efektu. Wybierz typ efektu powyżej.","Pozwól kontrolerowi sterować tym efektem na żywo. Źródło to kontroler (numer CC, bend, aftertouch lub kontrolery systemowe); Czułość określa, jak mocno zmienia cel.","Czułość","Sterowanie na żywo","Warstwy","EQ","Sterowanie","Konfig. warstw","EQ i komp.","Chorus i reverb","EQ wyłączony","Poziom wyjścia","Poziom wejścia (dB)","Tłumienie (dB)","głośno","Pasmo niskie","Pasmo średnie","Pasmo wysokie","Wszystkie pasma","Ratio","Kolano","Wzmocnienie wyjścia","Mieszane","Pasma różnią się w: {0}. Każde zostaje bez zmian, dopóki nie ruszysz jego kontrolki, która ustawi wszystkie trzy.","Każda kontrolka tutaj ustawia wszystkie trzy pasma.","Reguluj niskie, średnie i wysokie razem","Ustawienia z","Efekt warstwy {0}","Własny efekt barwy (wbudowany w {0})","Thru (brak efektu)","Przełącznik programu jest ignorowany, gdy warstwa używa efektu swojej barwy. Wyłączenie go tutaj przestawia warstwę na Własny z wyłączonym efektem.","Wybierz poniżej typ efektu dla warstwy {0}","Efekt insertowy (IFX)","{0} · warstwy {1}","{0} · żadna warstwa tu nie trafia","{0} · z ustawień globalnych","{0} · własny tego programu","Ten program używa systemowego efektu chorus/delay, więc to ten sam przełącznik co w Ustawieniach globalnych i działa na wszystkie programy ustawione na System.","Ten program używa systemowego efektu reverb, więc to ten sam przełącznik co w Ustawieniach globalnych i działa na wszystkie programy ustawione na System.","Ten program używa własnego efektu chorus/delay, więc ten z Ustawień globalnych na niego nie wpływa.","Ten program używa własnego efektu reverb, więc ten z Ustawień globalnych na niego nie wpływa.","Efekty w tym programie","Włączone efekty: 1. Każdy z nich może dodawać echo; wyłącz te, których nie chcesz.","Włączone efekty: {0}. Każdy z nich może dodawać echo; wyłącz te, których nie chcesz.","Wszystkie efekty w tym programie są wyłączone.","{0} wł./wył.","{0} · warstwa wyłączona","Nieużywane: {0}","{0}. Naciśnięcie go na keytarze przełącza ten efekt, więc może włączyć się sam (zmień to w {1} › Sterowanie).","Wyłącz wszystkie efekty","…i reverb też","Wyłącz wszystkie efekty i reverb","Delay, chorus i efekty warstw wyłączone. Reverb zostaje.","Wszystkie efekty wyłączone","Odczytaj keytar ponownie","Efekty zgadzają się z keytarem","Zaktualizowano z keytara","Efekt barwy","Efekt warstwy (MFX)","Źródło efektu","Efekt warstwy {0} wyłączony","Ta warstwa gra efektem wbudowanym w jej barwę (często to delay). Jego ustawień nie można edytować, a keytar ignoruje wtedy przełącznik efektu programu. Wyłącz go tutaj albo wybierz Własny, aby dobrać inny efekt.","Jeden dodatkowy efekt wspólny dla warstw, które do niego skierujesz, stosowany po efekcie każdej warstwy.","Warstwy do IFX","Nazwy parametrów pochodzą z Parameter Guide firmy Roland. Wyświetlacz keytara może zaokrąglać niektóre wartości nieco inaczej.","Szerokość (Q)","Każda warstwa ma własny 3-pasmowy EQ przed efektami. Przeciągnij numerowany punkt w bok, aby zmienić częstotliwość, w górę lub w dół, aby zmienić wzmocnienie. Wykres pokazuje ustawienia, nie dźwięk na żywo, i jest przybliżony.","Hold","Wzór","Długość nuty","Czas gate","Zakres oktaw","Shuffle","Ilość","Na każdą","Szybkość zależy od tempa ({0} BPM, ustawiane u góry).","Warstwy z arpeggio","Arpeggio grają tylko warstwy włączone tutaj; pozostałe grają normalnie.","Portamento","Przycisk Portamento","Przycisk Hold","Przycisk Unison","Przycisk Octave −","Przycisk Octave +","Przycisk Program −","Przycisk Program +","Octave −","Octave +","Program −","Program +","Tył gryfu","Przód gryfu, przy klawiszach","Przód gryfu, przy końcu","Wypukła listwa na gryfie. Naciśnij ją w dół.","Płaski pasek obok listwy modulacji.","Na krawędzi gryfu, obok Master Volume.","Pedał podłączony do gniazda PEDAL.","Mocniejszy nacisk na trzymane klawisze.","Przełącznik: każde naciśnięcie włącza lub wyłącza. Chwilowy: włączony tylko, gdy trzymasz.","Przód gryfu","Gdzie są kontrolery","Stuknij element, aby przejść do jego ustawienia.","Używa wartości z Ustawień globalnych. Wybierz Ten program, aby ustawić to tylko tutaj.","Źródła sterowania 1–4","Używane, gdy Ustawienia globalne › MIDI › Źródło sterowania to Program.","Ribbon, przesuwanie","Ribbon, nacisk","Które warstwy reagują","Podświetlone: warstwa reaguje na ten kontroler. Aftertouch to mocniejszy nacisk na trzymane klawisze.","Zmiana prog.","Wybór banku","Aftertouch poly","Aftertouch kanałowy","Modulacja","Ekspresja","Skala","Tonacja","Wyjście MIDI (klawiatura sterująca)","Przydział głosów","Rezerwa głosów","Strefa klawiszy i dynamiki","Klawisze","Zanikanie dół","Zanikanie góra","Dynamika min.","Dynamika maks.","Zanik. dyn. dół","Zanik. dyn. góra","Odbiera","Rzadziej używane ustawienia każdej warstwy. Wszystko zapisuje się z programem.","Nazwa","Ustawienie","Pad","{0} · {1}","{0} → {1}","{0} ({1})","i jeszcze zmian: {0}","Cofnięto: {0}","Ponowiono: {0}","Źródło: {0}","Tryb: {0}","Sterowanie {0}: czułość","Sterowanie {0}: cel","{0}: próg","{0}: ratio","{0}: atak","{0}: release","{0}: kolano","{0}: wzmocnienie wyjścia","{0}: wzmocnienie","{0}: częstotliwość","{0}: szerokość","Strojenie skali {0}","Odbiór: {0}","Rezerwa głosów warstwy {0}","EQ warstwy {0}","Przesuwanie ribbon","Polaryzacja pedału","Użyj efektu barwy","Tonacja skali","Szybkość vibrato","Głębokość vibrato","Opóźnienie vibrato","Najniższy klawisz","Najwyższy klawisz","Zanikanie dynamiki dół","Zanikanie dynamiki góra","Pokrętło głośności","Wyjście MIDI","Wyjście MIDI: {0}","Wł./wył.","Shuffle na każdą","Redukcja szumu","Przesunięcie krzywej dynamiki","Globalny chorus/delay","Globalny reverb","Efekt insertowy","Chorus/delay","Pokrętło","Przyciski","Gra tylko warstwa {0}. Stuknij Solo ponownie, aby słyszeć wszystkie.","Słuchaj tylko tej warstwy. Nie jest zapisywane.","Głos na wszystkich warstwach","Kopiuj warstwę {0} do warstwy {1}","Skopiowano warstwę {0} do warstwy {1}","Skopiowano","Trwa odczyt nazw programów. Spróbuj za chwilę.","Anulowano tworzenie kopii","Zapisano kopię","Zapisano kopię, ale liczba elementów bez odpowiedzi: {0}","To nadpisze na keytarze: {0}. Dane pochodzą z kopii z {1}. Bez innej kopii nie da się tego cofnąć. Kontynuować?","1 program","programy ({0})","ustawienia globalne","Przywracanie przerwane w połowie","Przywracanie zakończone","Wczytaj „{0}”","Wczytano „{0}”. Naciśnij Zapisz, aby zachować w programie {1}.","Przywrócić program {0} do stanu sprzed ostatniego zapisu ({1})?","Przywrócono program {0}","Używany jest symulowany keytar (tryb demo).","Ta przeglądarka nie ma Web MIDI.","Otwórz edytor w Google Chrome lub Microsoft Edge.","Dostęp do MIDI dozwolony (z SysEx).","Dostęp do MIDI został zablokowany.","Kliknij ikonę po prawej stronie paska adresu, zezwól na urządzenia MIDI i odśwież stronę.","Brak jakichkolwiek urządzeń MIDI.","Sprawdź kabel USB i czy keytar jest włączony. Wypróbuj inny port USB lub kabel (niektóre tylko ładują). W przypadku Bluetooth najpierw sparuj go w Ustawienia audio MIDI › Studio MIDI › Bluetooth.","Porty MIDI: {0} / {1}.","brak wejść","brak wyjść","Żaden port nie nazywa się AX-Edge. Jeśli keytar widnieje pod inną nazwą, wybierz ją powyżej w ustawieniach połączenia.","Nie wybrano portu wejścia/wyjścia dla keytara.","Wybierz porty AX-Edge powyżej w ustawieniach połączenia.","Używane wejście „{0}” i wyjście „{1}”.","To wygląda na połączenie Bluetooth.","MIDI przez Bluetooth działa, ale wolniej: tworzenie kopii trwa dłużej. Do dużych zadań lepszy jest USB.","Keytar odpowiedział na pytanie o tożsamość (Roland, ID urządzenia {0}).","Brak odpowiedzi na pytanie MIDI o tożsamość.","To nie problem, jeśli następny test się powiedzie.","Keytar nie odpowiada na zapytania edytora (SysEx).","Sprawdź ID urządzenia w ustawieniach połączenia (domyślnie 17). Upewnij się, że inna aplikacja (edytor Roland, DAW) nie zajmuje portu. Wyłącz i włącz keytar.","Keytar odpowiada na zapytania edytora (ID modelu {0}, ID urządzenia {1}).","Czas odpowiedzi: około {0} ms na zapytanie.","Trochę wolno. Przyczyną może być Bluetooth lub hub USB; edycja nadal działa.","Połączenie działa, ale edytor nie skończył się łączyć.","Naciśnij Połącz ponownie.","Kanał zmiany programu na keytarze: {0}.","Gdy jest wyłączony, Bank Select + Program Change i MIDI Link nie mogą zmieniać programów.","Keytar przyjmuje zmianę programu i wybór banku.","Keytar ignoruje: {0}.","zmiana programu i wybór banku","zmiana programu","Edytor nadal zmienia programy przez SysEx, ale MIDI Link i tryb „Bank Select + Program Change” wymagają ich włączenia.","Włącz je","Edytor wysyła zmiany programu na kanale {0}, a keytar słucha na kanale {1}.","Użyj kanału {0}","Testy zakończone.","Połączenie","Porady","Kopia","Opcje","Dziennik MIDI","Kopiuj wyniki","Sprawdzanie…","Ustala, dlaczego keytar nie komunikuje się z edytorem i jak to naprawić.","Porada","Brak wyników. Spróbuj innego słowa, np. „echo” lub „strojenie”.","Najpierw połącz keytar lub uruchom demo","Ta przeglądarka nie może tu utrzymać włączonego ekranu","Motyw","Ciemny","Wysoki kontrast","Jak urządzenie","Język","Język aplikacji","Nazwy nadrukowane na keytarze lub widoczne na jego ekranie pozostają po angielsku.","Wygląd","Jak urządzenie stosuje jasny lub ciemny tryb telefonu albo komputera.","Ogranicz ruch","Wyłącza przesuwanie, przenikanie i drgania.","Granie i edycja","Nie wyłączaj ekranu","Zapobiega wygaszaniu ekranu, gdy edytor jest otwarty. Zużywa więcej baterii.","Zaczynaj od","Ekran, który otwiera się po połączeniu.","Przełączanie z niezapisanymi zmianami","Co się dzieje, gdy wybierzesz inny program przed zapisaniem.","Zapytaj","Odrzuć je","Strzałki przechodzą po","Przyciski ‹ › obok nazwy programu.","Wszystkie programy","Ulubione","Środkowe C to","Marki różnie numerują oktawy. Roland używa C4.","Wibracja","Krótka wibracja przy ostrzeżeniach.","Zresetowano opcje","Zresetuj opcje","Opcje zostają na tym urządzeniu. Nigdy nie zmieniają keytara.","EZ Edge Editor to niezależna aplikacja. Nie jest tworzona, zatwierdzona ani wspierana przez Roland Corporation. Roland i AX-Edge są znakami towarowymi Roland Corporation.","Odczyt… {0}","Przywracanie… {0}","Anuluj","Utwórz kopię całego keytara","Utwórz kopię","Odczytuje wszystkie 320 programów, barwy użytkownika i ustawienia globalne do jednego pliku, razem z ulubionymi i setlistami. Zrób to, zanim zapiszesz cokolwiek na prawdziwym keytarze. Przez USB trwa to kilka minut.","Ostatnia kopia: {0}","nieudane: {0}","Brak kopii.","Ten plik nie jest kopią z Edge Editor","Otwórz plik kopii…","W tej przeglądarce nie ma kopii","Użyj ostatniej kopii","Przywracanie","Kopia z {0}: {1}.","Plik programu z {0}: {1}.","{0} + ustawienia globalne","Wczytaj do edytora","Jeden program","Wczytuje go w edytorze do programu {0}, aby można było najpierw posłuchać. Nic nie zostanie zapisane, dopóki nie naciśniesz Zapisz.","Przywróć wszystko","Tylko programy","Tylko ustawienia globalne","Eksportuj ten program","Cofnij ostatni zapis (program {0}, {1})","Cofnij ostatni zapis","Eksport zapisuje edytowany program do pliku, który można udostępnić lub wczytać później. Cofnij ostatni zapis przywraca to, co było w programie przed ostatnim zapisem.","Wszystko","Zmiany","Z keytara","Nuty i CC","Wznów","Pauza","Wyczyść","Jeszcze nic. Tu pojawią się wiadomości między edytorem a keytarem.","Program {0} ma niezapisane zmiany. Zapisać je przed przejściem do {1}?","Szybkość vibrato","Wysokość (półtony)","Filtr","Przestrzeń","Kształt","Vibrato","Wysokość","Miks","Niedostępne","Połącz keytar (lub uruchom demo), aby grać jego brzmieniami.","Włączone","Lista programów","Efekt warstwy {0}: {1}","{0}: dokładna wartość","Niedostępne na tej warstwie","od {0} do {1}","X (lewo–prawo)","Y (dół–góra)","Cofnięto zmiany z pada","Resetuj brzmienie","Zachowano jako zmianę. Naciśnij Zapisz, aby ją zapisać.","Zachowaj","Wracaj po puszczeniu","Wskazówka: aby sterować efektem z pada, ustaw efekt tej warstwy na Własny w Brzmienie › Efekty.","Przeciągaj po padzie podczas gry lub stuknij liczbę, aby wpisać dokładną wartość. Zmiany działają od razu i znikają po zmianie programu, chyba że naciśniesz Zachowaj.","Odrzucono zmiany","Dokładna regulacja","Wpisz wartość","O krok w dół","O krok w górę","Resetuj","Szukaj ponownie","Pokrętło Assignable Control","Pokrętło Master Volume","Kanał {0}","Cel {0}","Równomierny","Czysty dur","Czysty moll","Pitagorejski","Średniotonowy","Arabski","Podłącz keytar do tego komputera kablem USB, włącz go i kliknij \u003cb>Połącz keytar\u003c/b>.\u003cbr>Gdy przeglądarka zapyta o urządzenia MIDI, wybierz Zezwól.","Nie znaleziono portu MIDI AX-Edge. Sprawdź kabel USB i czy keytar jest włączony albo wybierz porty w \u003cb>Narzędzia › Połączenie\u003c/b>.\u003cbr>(Używasz Bluetooth? Najpierw wykonaj kroki z części \u003cb>Połączenie przez Bluetooth na Macu\u003c/b>.)","Połączenie przez Bluetooth na Macu","W systemie Windows użyj kabla USB.","Pomoc i prywatność","Niezależny edytor, nie jest tworzony ani zatwierdzony przez Roland Corporation.","Wybierz symulowany keytar, aby się rozejrzeć.","Zamknij EZ Edge Editor na iPhonie lub iPadzie, aby nie zajmował Bluetooth keytara.","Na keytarze naciśnij MENU/WRITE, wybierz SYSTEM i ustaw Bluetooth na ON.","Na Macu otwórz \u003cb>Ustawienia audio MIDI\u003c/b> i wybierz \u003cb>Okno › Pokaż studio MIDI\u003c/b>.","Kliknij \u003cb>Konfiguruj Bluetooth\u003c/b> na pasku narzędzi, a potem \u003cb>Połącz\u003c/b> obok keytara.","Wróć na tę stronę w Chrome lub Edge i kliknij \u003cb>Połącz keytar\u003c/b>.","Na iPhonie lub iPadzie użyj \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">darmowej aplikacji\u003c/a>.","Przeglądarki na iPhonie i iPadzie nie mają dostępu do urządzeń MIDI. Aby edytować tu prawdziwy keytar, pobierz \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">darmową aplikację\u003c/a>. Symulowany keytar działa w tej przeglądarce.","Ta przeglądarka nie ma dostępu do urządzeń MIDI. Otwórz tę stronę w \u003cb>Google Chrome\u003c/b> lub \u003cb>Microsoft Edge\u003c/b>, aby połączyć keytar. Symulowany keytar działa w każdej przeglądarce.","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Użyj portu USB COMPUTER. Sterownik nie jest potrzebny. To szybszy wybór do tworzenia kopii.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>Na keytarze naciśnij MENU/WRITE, wybierz SYSTEM i ustaw Bluetooth na ON. Na Macu sparuj go w Ustawienia audio MIDI › Studio MIDI › Bluetooth. Na iPhonie lub iPadzie sparuj go w aplikacji EZ Edge Editor.\u003c/dd>\u003c/dl> \u003cp>Oba przesyłają tylko MIDI, nie dźwięk. Aby słyszeć keytar, nadal potrzebujesz słuchawek, wzmacniacza lub miksera.\u003c/p>","Korzystanie z aplikacji","Przydatne skróty","\u003cdl>\u003cdt>Małe kroki\u003c/dt>\u003cdd>Stuknij liczbę obok suwaka, aby pokazać przyciski − i +. Przytrzymaj jeden, aby zmieniać dalej. Na ekranie Graj można tam też wpisać wartość.\u003c/dd> \u003cdt>Solo\u003c/dt>\u003cdd>Gra tylko jedną warstwą, gdy nad nią pracujesz. Nigdy nie jest zapisywane.\u003c/dd> \u003cdt>A/B\u003c/dt>\u003cdd>Przełącza między twoimi zmianami a zapisaną wersją, aby je porównać.\u003c/dd> \u003cdt>Ulubione\u003c/dt>\u003cdd>Stuknij gwiazdkę obok nazwy programu. Na liście programów otwórz Ulubione, aby strzałki ‹ › przechodziły tylko po nich.\u003c/dd> \u003cdt>Zawieszona nuta\u003c/dt>\u003cdd>Zatrzymaj wszystkie nuty jest na ekranie Graj i w Narzędzia › Połączenie.\u003c/dd>\u003c/dl>","Otwórz warstwy","Kontrolery na gryfie","Przyciski S1–S7","\u003cp>Siedem przycisków na gryfie ma numery od S1 do S7. Oto co robią, jeśli ich nie zmienisz:\u003c/p> \u003cdl>\u003cdt>S1\u003c/dt>\u003cdd>\u003cb>Portamento.\u003c/b> Nuty płynnie przechodzą jedna w drugą. Naciśnij, aby włączyć, i ponownie, aby wyłączyć.\u003c/dd> \u003cdt>S2\u003c/dt>\u003cdd>\u003cb>Hold.\u003c/b> Nuty brzmią, dopóki trzymasz przycisk, jak pedał sustain w pianinie.\u003c/dd> \u003cdt>S3\u003c/dt>\u003cdd>\u003cb>Unison.\u003c/b> Pogrubia warstwę 1, nakładając lekko rozstrojone kopie.\u003c/dd> \u003cdt>S4, S5\u003c/dt>\u003cdd>\u003cb>Octave − i +.\u003c/b> Do 3 oktaw w każdą stronę. Naciśnij oba naraz, aby wrócić do normy.\u003c/dd> \u003cdt>S6, S7\u003c/dt>\u003cdd>\u003cb>Program − i +.\u003c/b> Poprzedni lub następny program. Przy włączonym Favorite przechodzą po ulubionych.\u003c/dd>\u003c/dl> \u003cp>S1–S3 są z tyłu gryfu, pod palcami. S4–S7 są z przodu.\u003c/p>","Zobacz ustawienia przycisków","Listwa modulacji i ribbon","\u003cdl>\u003cdt>Listwa\u003c/dt>\u003cdd>Wypukła listwa. Naciśnij ją, mocniej dla większego efektu. Zwykle dodaje vibrato.\u003c/dd> \u003cdt>Ribbon\u003c/dt>\u003cdd>Płaski pasek obok listwy. Wyczuwa dwie rzeczy: \u003cb>przesuwanie\u003c/b> w lewo lub prawo, które zwykle zmienia wysokość dźwięku, i mocniejszy \u003cb>nacisk\u003c/b>, który zwykle dodaje vibrato.\u003c/dd>\u003c/dl> \u003cp>Oba ruchy mają osobne ustawienia. Jeśli przypadkiem zmieniasz wysokość, gdy chcesz tylko nacisnąć, ustaw \u003cb>Przesuwanie w bok\u003c/b> na Wył.\u003c/p>","Zobacz ustawienia listwy i ribbon","Pokrętło i pedał","\u003cp>Pokrętło \u003cb>Assignable Control\u003c/b> jest na krawędzi gryfu, obok Master Volume. Możesz wybrać, co robi. Częsty wybór to Cutoff (CC74), który przyciemnia brzmienie.\u003c/p> \u003cp>Pokrętło nie wraca samo. Jeśli program brzmi głucho lub dziwnie, sprawdź, czy nie zostało odkręcone, i ustaw je na 0.\u003c/p> \u003cp>\u003cb>Pedał\u003c/b> w gnieździe PEDAL może robić to samo. Jeśli działa odwrotnie, zmień jego polaryzację.\u003c/p>","Zobacz ustawienie pokrętła","Zobacz ustawienie pedału","Zmiana działania kontrolera","\u003col>\u003cli>Otwórz \u003cb>Globalne › Sterowanie\u003c/b> i stuknij kontroler na rysunku.\u003c/li>\u003cli>Wybierz funkcję z jego menu.\u003c/li>\u003cli>W przypadku przycisku wybierz też sposób działania. \u003cb>Przełącznik\u003c/b> włącza jednym naciśnięciem, a wyłącza następnym. \u003cb>Chwilowy\u003c/b> działa tylko, gdy trzymasz.\u003c/li>\u003cli>Zagraj i sprawdź. Jeśli coś nie pasuje, Cofnij jest u góry ekranu.\u003c/li>\u003c/ol> \u003cp>Nazwy z numerem CC, jak Cutoff (CC74), to standardowe kontrolery MIDI. Inne, jak Tap tempo czy Chorus wł./wył., są wbudowane w keytar.\u003c/p>","Otwórz sterowanie globalne","Jeden program czy wszystkie","\u003cp>Każdy kontroler może brać swoją funkcję z jednego z dwóch miejsc:\u003c/p> \u003cdl>\u003cdt>System\u003c/dt>\u003cdd>Ustawienie w \u003cb>Globalne › Sterowanie\u003c/b>, wspólne dla wszystkich programów, które z niego korzystają.\u003c/dd>\u003cdt>Ten program\u003c/dt>\u003cdd>Ustawienie zapisane w programie, używane tylko, gdy jest on wybrany.\u003c/dd>\u003c/dl> \u003cp>Wybierasz przełącznikiem na każdej karcie w \u003cb>{P} › Sterowanie\u003c/b>. Jeśli zmiana w Globalne nic nie daje, bieżący program pewnie używa własnego ustawienia.\u003c/p>","Otwórz sterowanie tego programu","Gdy kontroler nic nie robi","\u003cp>Sprawdź po kolei:\u003c/p> \u003col>\u003cli>\u003cb>Jego funkcję.\u003c/b> Może być ustawiona na Wył.\u003c/li>\u003cli>\u003cb>Skąd pochodzi funkcja.\u003c/b> Program może używać własnego ustawienia zamiast globalnego.\u003c/li>\u003cli>\u003cb>Które warstwy reagują.\u003c/b> Każda warstwa może ignorować każdy kontroler. Podświetlone pola oznaczają, że warstwa reaguje.\u003c/li>\u003cli>\u003cb>Samo brzmienie.\u003c/b> Niektóre barwy słabo reagują na dany kontroler lub wcale. Porównaj z innym programem.\u003c/li>\u003c/ol>","Zobacz, które warstwy reagują","Jak działa keytar","Programy, warstwy i barwy","\u003cdl>\u003cdt>Barwa\u003c/dt>\u003cdd>Pojedyncze brzmienie, np. saw lead.\u003c/dd>\u003cdt>Warstwa\u003c/dt>\u003cdd>Miejsce, które gra jedną barwą, z własnym poziomem, panoramą i zakresem klawiszy. Instrukcja Roland nazywa to partią.\u003c/dd>\u003cdt>Program\u003c/dt>\u003cdd>Wszystkie warstwy razem oraz efekty, arpeggio i sterowanie. To właśnie wybierasz na keytarze.\u003c/dd>\u003c/dl> \u003cp>Jest 320 programów: dziesięć kategorii po 32.\u003c/p>","Co się zapisuje i gdzie","\u003cp>\u003cb>Zmiany programu\u003c/b> słychać od razu, ale przepadają po zmianie programu lub wyłączeniu keytara, jeśli nie naciśniesz \u003cb>Zapisz\u003c/b>. Zapis zastępuje to, co było w programie.\u003c/p> \u003cp>\u003cb>Zmiany globalne\u003c/b> też działają od razu, ale Zapisz ich nie obejmuje. Aby zachować je po restarcie, użyj przycisków keytara:\u003c/p> \u003col>\u003cli>Naciśnij MENU/WRITE, wybierz SYSTEM i naciśnij ENTER.\u003c/li>\u003cli>Przytrzymaj SHIFT i naciśnij MENU/WRITE.\u003c/li>\u003cli>Naciśnij ENTER, aby potwierdzić.\u003c/li>\u003c/ol> \u003cp>W przypadku chorus, reverb, EQ master i kompresora wybierz w kroku 1 SYSTEM EFFECT.\u003c/p>","Otwórz Kopię","Połączenie przez USB lub Bluetooth","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Użyj portu USB COMPUTER. Sterownik nie jest potrzebny. To szybszy wybór do tworzenia kopii.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>Na keytarze naciśnij MENU/WRITE, wybierz SYSTEM i ustaw Bluetooth na ON. Potem sparuj go w aplikacji, a nie w ustawieniach Bluetooth telefonu.\u003c/dd>\u003c/dl> \u003cp>Oba przesyłają tylko MIDI, nie dźwięk. Aby słyszeć keytar, nadal potrzebujesz słuchawek, wzmacniacza lub miksera.\u003c/p>","Otwórz Połączenie","Używanie z innym sprzętem MIDI","\u003cul>\u003cli>\u003cb>Kanały warstw.\u003c/b> Warstwy 1–4 używają czterech kolejnych kanałów, od Kanału podstawowego. Jeśli jest to 1, warstwa 1 jest na kanale 1, warstwa 2 na kanale 2 i tak dalej.\u003c/li> \u003cli>\u003cb>Zmiana programów z innego urządzenia.\u003c/b> Keytar słucha na swoim kanale zmiany programu. Ustaw go na Wył., aby je ignorować.\u003c/li> \u003cli>\u003cb>Granie na innym syntezatorze.\u003c/b> W {P} › Konfig. warstw otwórz wyjście MIDI warstwy i ustaw Wyślij na MKB (klawiatura sterująca). Ta warstwa steruje wtedy drugim urządzeniem, z własnym kanałem, bankiem i programem.\u003c/li>\u003c/ul>","Otwórz ustawienia MIDI","Otwórz Konfig. warstw","Wokoder i mikrofon","\u003col>\u003cli>Podłącz mikrofon \u003cb>dynamiczny\u003c/b> do MIC INPUT na keytarze. Mikrofony pojemnościowe nie są obsługiwane.\u003c/li>\u003cli>Ustaw pokrętło głośności MIC INPUT mniej więcej w połowie.\u003c/li>\u003cli>Wybierz program z kategorii Vocoder/Voice. Te o nazwach zaczynających się od „Voc:” są gotowe do użycia.\u003c/li>\u003cli>Trzymaj klawisze i mów lub śpiewaj. Klawisze ustalają wysokość.\u003c/li>\u003c/ol> \u003cp>Jeśli zbiera dźwięki z otoczenia, włącz redukcję szumu mikrofonu w Globalne › Ogólne.\u003c/p>","Otwórz Wokoder","Otwórz redukcję szumu","Przydatne przyciski na keytarze","\u003cdl>\u003cdt>Blokada\u003c/dt>\u003cdd>Przytrzymaj LOCK, aż się zaświeci. Przyciski panelu przestają działać, aby nie zmienić brzmienia przypadkiem. Gryf nadal działa. Przytrzymaj ponownie, aby odblokować.\u003c/dd> \u003cdt>Ulubione\u003c/dt>\u003cdd>Przytrzymaj FAVORITE ON i naciśnij 0–9, aby zapisać bieżący program. Potem włącz FAVORITE i naciśnij cyfrę.\u003c/dd> \u003cdt>Bateria\u003c/dt>\u003cdd>Przytrzymaj SHIFT i naciśnij FAVORITE BANK, aby zobaczyć stan naładowania.\u003c/dd> \u003cdt>Automatyczne wyłączanie\u003c/dt>\u003cdd>Keytar może sam się wyłączyć, gdy przestaniesz grać. Zmienisz to w MENU › SYSTEM › Auto Off.\u003c/dd>\u003c/dl>","Wszystkie 320 programów według kategorii. Wybierz jeden, a keytar się na niego przełączy. Oznacz gwiazdką te najczęściej używane.","Kształtuj wybrany program: pięć warstw, każda z własną barwą, oraz efekty, EQ, arpeggio i wokoder.","Każdą zmianę słychać od razu, ale zostaje na keytarze dopiero po naciśnięciu Zapisz. Cofnij i Ponów są u góry ekranu.","Przeciągaj po padzie, aby podczas gry zmieniać dwa ustawienia naraz, albo stuknij liczbę poniżej, aby wpisać dokładną wartość. Strzałki u góry zmieniają program.","Ustawienia całego keytara: strojenie, EQ master, wspólny reverb, sterowanie i MIDI.","Zrób tu kopię keytara, zanim coś nadpiszesz. Porady wyjaśniają, do czego służą pokrętła i przyciski, i znajdują każde ustawienie. Test połączenia pomaga, gdy nie można się połączyć.","Sprawdź kabel USB i czy keytar jest włączony. Wypróbuj inny port USB lub kabel (niektóre tylko ładują). W przypadku Bluetooth na Macu najpierw sparuj go w Ustawienia audio MIDI › Studio MIDI › Bluetooth.","1/16","1/8","Sterowanie {0}: źródło","Symulowany AX-Edge","Jasny","Układaj programy","Zamień","Wstaw","Wybrano „{0}”. Dotknij miejsca docelowego.","Dotknij dwóch programów, aby zamienić je miejscami. Albo przeciągnij jeden za uchwyt.","Dotknij programu, a potem miejsca, do którego ma być skopiowany.","Dotknij programu, a potem nowego miejsca. Te pomiędzy się przesuną.","Zmienione miejsca: {0}. Nic jeszcze nie zapisano.","Zapisz na keytarze","Cofnij ostatnie układanie","Zapisywanie na keytarze. Nie wyłączaj go.","Wyjść bez zapisywania?","Nowa kolejność nie została jeszcze wysłana do keytara.","Wyjdź","Układaj dalej","Najpierw zapisz lub odrzuć zmiany w tym programie","Zapisać nową kolejność?","Liczba programów do nadpisania na keytarze: {0}. Ulubione i setlisty podążą za swoimi programami. Potem możesz to cofnąć.","Keytar przestał odpowiadać. Nic nie zmieniono.","Nowa kolejność zapisana i sprawdzona","Nie wszystko potwierdzono","Keytar nie potwierdził tych programów: {0}. Sprawdź je albo otwórz układanie ponownie i naciśnij Cofnij ostatnie układanie.","Liczba programów, które wrócą do zawartości z {1}: {0}. Zmiany zapisane w nich od tego czasu przepadną.","Keytar nie potwierdził wszystkiego. Spróbuj ponownie Cofnij ostatnie układanie.","Programy wróciły na swoje miejsca","Lista","Nowa setlista…","Nowa setlista","Dodaj programy","Opcje setlisty","Zmień nazwę","Usuń setlistę","Strzałki ‹ › przechodzą po tej liście","Strzałki przechodzą po tej liście","Usuń","Ta setlista jest pusta. Naciśnij Dodaj programy, a potem dotykaj ich w kolejności grania.","To jedyny program na tej setliście","Dodano do „{0}”","Barwy użytkownika","Edytuj barwę…","Edytuj barwę","Odczyt barw użytkownika…","Importuj z ZENOLOGY…","Odczytaj ponownie","Cofnij ostatni zapis barwy","Zajęte miejsca: {0} z 256","Brak barw użytkownika. Zaimportuj je albo utwórz własną przez Edytuj barwę w menu Więcej warstwy.","Keytar nie wysłał barw użytkownika","Barwa użytkownika {0} wróci do poprzedniej zawartości.","Przywrócono barwę użytkownika {0}","Keytar nie potwierdził barwy. Sprawdź dziennik MIDI.","Keytar nie wysłał tej barwy. Spróbuj ponownie.","Odczyt barwy…","Nazwa barwy","Zachować zmiany w tej barwie?","Przepadną po wybraniu innego programu, chyba że zapiszesz je jako barwę użytkownika.","Zapisz jako barwę użytkownika…","Edytuj dalej","Zapisz barwę","Keytar ma 256 miejsc na własne barwy. Może ich używać każdy program.","Puste","Zapisz jako barwę użytkownika {0}","Zastąp barwę użytkownika {0}","Zastąpić tę barwę?","Zastąp","Barwa użytkownika {0} zawiera „{1}”. Programy, które jej używają, zagrają nowym brzmieniem.","Zapisywanie…","Zapisano jako barwę użytkownika {0}. Zapisz też program, aby ta warstwa nadal jej używała.","Importuj barwy","Z pliku:","Szukaj barw…","Zaznacz wszystko","Odznacz wszystko","Posłuchaj","Zatrzymaj","Posłuchaj gra barwę tymczasowo na warstwie {0}, bez zapisywania.","Importuj 1 barwę","Importuj barwy ({0})","Importowanie… {0}","Wolne miejsca użytkownika: tylko {0}.","Wolne miejsca użytkownika: {0}. Importowane barwy trafią do pierwszych z nich.","Nie działa na AX-Edge","Używa fali z rozszerzenia, może brzmieć inaczej","To nie jest plik barw ZENOLOGY (.svz lub .bin)","W tym pliku nie ma barw","Liczba niepotwierdzonych barw: {0}. Sprawdź je, zanim zagrasz.","Zaimportowano do barw użytkownika: {0}","Zaimportowano barwę do barw użytkownika","1 barwa użytkownika","barwy użytkownika ({0})","programy ({0}) + barwy użytkownika ({1})","Tylko barwy użytkownika","Przywracanie zakończone, ale liczba niepotwierdzonych elementów: {0}","Mapy danych barw i ZENOLOGY: ax-edge-editor, autor Kryštof Andráš, © 2026, na licencji MIT.","Szukaj fal…","Bank fal","Odczyt listy fal…","Keytar nie wysłał nazw fal. Wybierz falę po numerze.","Numer fali","Partial","Partial {0}","Partiale {0}","Partial {0} wł./wył.","Poziom partiala {0}","Ten partial kształtuje partial {0}, więc część jego ustawień nie działa. Zmień to w Cała barwa.","Kopiuj, zamień lub zresetuj ten partial","Kopiuj do","Więcej ustawień","Fala","Sterowanie","Cała barwa","Obwiednia wysokości","Obwiednia filtra","Obwiednia poziomu","klawisz puszczony","LFO samo porusza ustawieniem w górę i w dół: vibrato, wah lub tremolo.","Krzywe kroków","Krok {0}","Kroki","Przeciągaj rogi. Od lewej do prawej są klawisze, od dołu do góry siła uderzenia.","Wszystkie partiale","Pozwól kontrolerowi poruszać tym partialem podczas gry. Każde źródło może zmieniać do czterech ustawień.","Łączenie partiali","Drugi partial z pary może kształtować pierwszy, dając metaliczne lub ostrzejsze brzmienia.","Ta warstwa gra własnym efektem, a nie efektem barwy, więc zmian tutaj nie słychać.","Użyj efektu barwy","Partiale z wyjściem MFX przechodzą przez ten efekt.","Piła","Prostokąt","Trójkąt","Sinus","Rampa","Trójkąt {0}","Sinus {0}","Dolnoprzepustowy","Dolnoprzepustowy {0}","Pasmowoprzepustowy","Górnoprzepustowy","Szczytowy","Piła w górę","Piła w dół","Trapez","Sample & hold","Chaos","Sinus vintage","Sync","Ring","Cross mod","Cross mod {0}","Poniżej","Powyżej","Obie strony","Wszystkie klawisze","Kategoria","Priorytet nut","Strój rozciągnięty","Analogowy charakter","Głosy unisono","Rozstrojenie unisono","Interwał ponowienia legato","Tryb glide","Typ glide","Glide zaczyna od","Krzywa glide","Bend w górę, dokładnie","Bend w dół, dokładnie","Poziom pedału soft","Barwa pedału soft","Prosta obwiednia (ADSR)","Poziom ring","Głębokość cross mod","Zablokuj fazę oscylatorów","Przełączaj partiale dynamiką","Krzywa zanikania","Źródło","Grupa fal","Fala (lewa)","Fala (prawa)","Kształt fali","Odwróć falę","Fala sync","Wzmocnienie fali","Szerokość impulsu","Szerokość impulsu z LFO","Rozstrojenie","Klik klawisza","Pełnia","Poziom oscylatora","FXM (modulacja częstotliwości)","Kolor FXM","Głębokość FXM","Tryb opóźnienia nuty","Opóźnienie nuty zgodne z tempem","Opóźnienie nuty","Fala zgodna z tempem","Losowa wysokość","Podążaj za klawiszami","Ilość vibrato","Rozstrojenie stereo","Ilość obwiedni","Ilość obwiedni, dokładnie","Obwiednia z dynamiki","Attack z dynamiki","Release z dynamiki","Czas obwiedni podąża za klawiszami","Krzywa dynamiki obwiedni","Tryb obwiedni","LFO uruchamia obwiednię ponownie","Czas {0}","Poziom {0}","Poziom początkowy","Poziom końcowy","Sustain","Model filtra","Typ filtra","Typ VCF","Stromość","Odcięcie dołu","Odcięcie","Odcięcie z dynamiki","Podążaj za klawiszami od","Rezonans z dynamiki","Poziom z dynamiki","Poziom wzdłuż klawiatury","Od klawisza","Kierunek","Panorama podąża za klawiszami","Losowa panorama","Naprzemienna panorama","Szerokość stereo","Zgodnie z tempem","Szybkość","Zmienność szybkości","Przesunięcie","Opóźnienie","Opóźnienie podąża za klawiszami","Tryb narastania","Czas narastania","Restart przy każdym klawiszu","Na wysokość","Na filtr","Na poziom","Na panoramę","Faza początkowa","Wzmocnienie niskich","Wzmocnienie średnich","Wzmocnienie wysokich","Częstotliwość niskich","Częstotliwość średnich","Częstotliwość wysokich","Szerokość średnich","Swobodne wybrzmiewanie od klawisza","Zanik swobodny","Redamper","Cel","Połącz LFO","Dryf wysokości","Cykl dryfu","Stan (starzenie)","Spadek wysokości","Korekta wzmocnienia filtra","Twórz własne barwy","\u003col>\u003cli>Otwórz \u003cb>Więcej\u003c/b> na warstwie i naciśnij \u003cb>Edytuj barwę…\u003c/b>\u003c/li>\u003cli>Barwa miesza do czterech \u003cb>partiali\u003c/b>. Wybierz jeden, dobierz mu falę, a potem kształtuj go przez Filtr i Poziom. Każdą zmianę słychać od razu.\u003c/li>\u003cli>Naciśnij \u003cb>Zapisz\u003c/b> i wybierz miejsce. Keytar ma ich 256 na własne barwy.\u003c/li>\u003cli>Zapisz też program, aby warstwa nadal używała nowej barwy.\u003c/li>\u003c/ol> \u003cp>Twoje barwy są w \u003cb>Barwy użytkownika\u003c/b> na liście barw. Możesz tam też importować barwy z programu ZENOLOGY firmy Roland (pliki .svz i .bin).\u003c/p>","Układanie programów i setlisty","\u003cdl>\u003cdt>Układanie\u003c/dt>\u003cdd>Przycisk z dwiema strzałkami nad listą programów pozwala zamieniać, kopiować i przenosić programy. Nic nie zostanie zapisane, dopóki nie naciśniesz Zapisz na keytarze, a potem możesz to cofnąć.\u003c/dd> \u003cdt>Setlisty\u003c/dt>\u003cdd>Na liście programów otwórz Ulubione i wybierz z menu Nowa setlista…. Dodaj programy w kolejności grania, a strzałki ‹ › będą po nich przechodzić.\u003c/dd>\u003c/dl>","Otwórz listę programów","EZ Edge Editor to otwarte oprogramowanie na licencji MIT. Kod źródłowy: github.com/jetpackjuggler/ez-edge-editor","Dodaj barwy z programu ZENOLOGY firmy Roland (pliki .svz lub .bin). Wybierasz, które zaimportować, i możesz ich najpierw posłuchać.","Aby utworzyć plik, użyj w ZENOLOGY funkcji Export for Hardware. Brzmień utworzonych z Model Expansion nie da się wyeksportować.","Wybierz plik…","Wypróbuj przykładowe barwy","Przykładowe barwy","Aby zagrać barwą, otwórz listę barw na warstwie i wybierz Barwy użytkownika.","Tryb prosty","Graj, Brzmienie i Globalne pokazują tylko kilka dużych suwaków i przycisków. Nic nie ginie: wyłącz go, aby znów zobaczyć wszystko.","Tryb prosty jest wyłączony. Znajdziesz go w Narzędzia › Opcje.","Pokaż wszystkie ustawienia","Od nowa","Zaskocz mnie","CZUŁOŚĆ KLAWISZY","Lekka gra głośno nawet przy delikatnym uderzeniu. Ciężka wymaga mocniejszego.","Strojenie","To zastępuje inny efekt w programie. Cofnij go przywraca.","Kilka dużych suwaków dla wybranego programu. Zaskocz mnie przechodzi do losowego programu i miesza jego brzmienie. Cofnij wraca do poprzedniego.","Przeciągaj po padzie, aby zmieniać brzmienie podczas gry.","Transpozycja, strojenie i czułość klawiszy całego keytara.","Szybkość","Oktawy","Gra dalej po puszczeniu klawiszy.","Jedna z barw tego programu gra też opóźnione nuty. Jest to wyłączone do zmiany programu.","Zainstaluj aplikację","Otwiera się na pełnym ekranie z własnej ikony i działa bez internetu.","Otwórz menu przeglądarki i wybierz \u003cb>Dodaj do ekranu głównego\u003c/b> lub \u003cb>Zainstaluj aplikację\u003c/b>.","Podłącz keytar do tego telefonu lub tabletu kablem USB, włącz go i dotknij \u003cb>Połącz keytar\u003c/b>.\u003cbr>Może być potrzebna przejściówka USB-C. Gdy przeglądarka zapyta o urządzenia MIDI, wybierz Zezwól.","Zainstalowano. Otwórz aplikację z jej ikony.","Nie znaleziono portu MIDI AX-Edge. Sprawdź kabel USB i czy keytar jest włączony albo wybierz porty w \u003cb>Narzędzia › Połączenie\u003c/b>."]</script>
<script type="application/json" id="lang-pt">["Programas","Desfazer","Desfazer (⌘Z)","Refazer","Refazer (⇧⌘Z)","Seguir as trocas de preset de outro dispositivo MIDI","Conexão, backup, registro MIDI","Emparelhamento Bluetooth","Salvar","▶ Demo","Conectar","Não conectado","Buscar programas…","Todos","★ Favoritos","Ir para uma categoria","Conecte seu AX-Edge","Ligue-o a este Mac com um cabo USB e clique em \u003cb>Conectar\u003c/b>.\u003cbr>O Chrome vai pedir acesso MIDI: permita.","Ligue o keytar, toque em \u003cb>Emparelhar por Bluetooth\u003c/b> e escolha AX-Edge na lista.\u003cbr>Depois disso ele se conecta sozinho.","Emparelhar por Bluetooth","Conectar keytar","▶ Testar com um keytar simulado","Tocar","Programa","Ajustes globais","Programa anterior","Próximo programa","Programa {0}","Adicionar aos favoritos","Remover dos favoritos","Carregando programa","Compare a versão salva com a editada: clique para ouvir a salva e clique de novo para voltar às suas edições","Descartar as mudanças e recarregar este programa do keytar","Reverter","Salvar no programa","Volume","Tempo","Dica: clique no nome de um timbre para explorar sons; as mudanças soam na hora no keytar.","Escolher timbre","Buscar em 1.296 timbres… (ex.: saw lead, piano, pad)","Pronto","Fechar","Quando outro dispositivo MIDI (pedaleira, simulador de amp, DAW…) troca de preset, o keytar troca de programa junto.","Ativado","Dispositivo a escutar","Canal","Modo","Mesmo número (+ ajuste)","Mapa próprio","Preset recebido N →","programa do keytar N +","Preset recebido (1–128)","Programa do keytar","+ Adicionar linha","Teste (demo)","Simular um pedal enviando o preset","Enviar","Último recebido","Ferramentas","Entrada AX-Edge","Saída AX-Edge","Teste de conexão","Abre a lista de dispositivos MIDI Bluetooth próximos.","Configurar MIDI Link","Permite que outro dispositivo MIDI troque os programas do keytar.","Agora:","ativado","Nota presa?","Parar todas as notas","Silencia qualquer nota que continue soando.","Avançado","ID do dispositivo","Padrão 17 (10H). Detectado ao conectar.","ID do modelo","00 00 00 52 (padrão)","00 00 77 (alternativo)","Troca de programa por","SysEx (bloco Setup)","Canal PC","Reler os nomes dos programas do keytar","Redefinir o keytar simulado","O que você salva na demo fica neste navegador.","Buscar um ajuste ou dica…","Buscar um ajuste ou dica","Ver o tour de novo","Mostrar bytes brutos","\u003cb style=\"color:var(--accent)\">DEMO\u003c/b> · prévia aproximada do som, não o AX-Edge real · toque com o mouse ou as teclas A–L (Z/X = oitava)","‹ oit","oit ›","Pular","Próximo","Mudanças não salvas","Salvar e trocar","Descartar mudanças","Ficar aqui","Som","Global","Este navegador não tem Web MIDI. Abra este arquivo no \u003cb>Google Chrome\u003c/b> ou no Edge.","O acesso MIDI foi bloqueado ({0}). Clique no ícone da barra de endereço para permitir MIDI e tente de novo.","Keytar desconectado","Nenhum AX-Edge encontrado","Nenhum keytar ainda. Toque em \u003cb>Emparelhar por Bluetooth\u003c/b>, escolha AX-Edge e volte aqui.","Nenhuma porta MIDI AX-Edge encontrada. Confira o cabo USB e se o keytar está ligado, ou escolha as portas em \u003cb>Ferramentas › Conexão\u003c/b>.\u003cbr>(Bluetooth: emparelhe antes em \u003ci>Configuração de Áudio e MIDI → Estúdio MIDI → Bluetooth\u003c/i>.)","Falando com o keytar…","O keytar não responde","O keytar está conectado, mas não respondeu ao editor.","Fazer teste de conexão","DEMO · {0}","keytar simulado","Conectado: {0}","Mudanças não salvas foram perdidas: programa trocado no keytar","Conecte o keytar primeiro","Todas as notas paradas","O keytar não respondeu. Confira a conexão e escolha o programa de novo.","Lendo nomes dos programas… {0}/320","Você ainda não fez backup deste keytar. Salvar substitui o programa {0}.\n\nOK salva mesmo assim. Cancelar abre Ferramentas › Backup.","Salvo no programa {0}","Enviado, mas o keytar não confirmou. Veja o registro MIDI.","Clique duas vezes para redefinir","Ligar/desligar vocoder","Mix da voz","Nível do synth","Sens. do mic","Saída","Clareza","Envelope","Para palavras mais claras: aumente Mix da voz para somar sua voz direta, ponha Clareza (passa-altas do microfone) em cerca de 2,5–5 kHz para recuperar os sons de S e T, use o envelope Seco e baixe um pouco Nível do synth se ele encobrir a voz. Deixe Sens. do mic logo abaixo do ponto em que surge ruído.","Vocoder","Ajustes","Timbre do usuário {0}","Timbre desconhecido","Poly","Mono","{0} em todas as camadas. Salve para manter.","Voz","As camadas estão diferentes (ou seguem seu timbre). Veja o cartão de cada camada.","misto","Carregando…","Ligar/desligar camada","Camada {0}","Clique para escolher um timbre","‹ ant.","próx. ›","Pan","Oitava","Brilho","Ressonância","Ataque","Decay","Release","Glide","Tempo do glide","Efeitos","Chorus","Reverb","Faixa de teclas","a","Mais","Legato","Uníssono","Alcance do bend","Transposição","Afinação fina","Velocity","Vel. vibrato","Prof. vibrato","Atraso vibrato","Responde a","Ribbon","Pressão do ribbon","Barra de modulação","Knob atribuível","Pedal","Aftertouch","Arpejo","Off","Copia timbre, som, faixa de teclas, EQ e efeito para a outra camada. Desfaça com ⌘Z.","Copiar","Copiar camada para","Ouvindo a versão salva","● Mudanças não salvas","Este é seu único favorito","Favorito","As setas percorrem só os favoritos","‹ › percorrem só os favoritos","Nenhum favorito ainda. Use a ★ ao lado de um programa para adicionar.","Nenhum programa encontrado.","Timbre da camada {0}","Todos os timbres","Nenhum timbre encontrado.","— escolher —","Preset {0} no canal {1} → programa do keytar {2}","Preset {0} no canal {1} (sem mapeamento)","MIDI Link: programa {0}","Qualquer canal","Voltar o keytar simulado aos programas de fábrica?","Mono/Poly","Programa anterior","Próximo programa","Oitava abaixo","Oitava acima","Transpor para baixo","Transpor para cima","Liga/desl. chorus","Liga/desl. reverb","Liga/desl. EQ","Liga/desl. compressor","Liga/desl. IFX","Liga/desl. arpejo","Hold do arpejo","Liga/desl. uníssono","Modo do bend","Iniciar/Parar","Tap tempo","Bend para baixo","Bend para cima","Fade de partes 1","Fade de partes 2","Pitch bend","Timbre","On","Seco","Suave","Longo","Sistema","Leve","Média","Pesada","Travado","Momentâneo","Padrão","Invertida","Único","Limite","Total","Normal","Próprio","Sobe","Desce","Sobe e desce","Aleatório","Ordem das notas","Compartilhado por todos os programas que usam o chorus/delay do sistema, incluindo o programa {0}.","Compartilhado por todos os programas que usam o reverb do sistema, incluindo o programa {0}.","Compartilhado por todos os programas que usam o chorus/delay do sistema.","Compartilhado por todos os programas que usam o reverb do sistema.","O programa {0} não usa este: ele tem seu próprio chorus/delay (estado: {1}). Desligar este não muda o que você ouve naquele programa.","O programa {0} não usa este: ele tem seu próprio reverb (estado: {1}). Desligar este não muda o que você ouve naquele programa.","Desligar o do programa {0}","Programa {0}: chorus/delay desligado. Salve o programa para manter.","Programa {0}: reverb desligado. Salve o programa para manter.","Fazer o programa {0} usar este","Salve o programa para manter","Este programa","Sistema (todos os programas)","Efeito usado","Editando o efeito do sistema, compartilhado por todos os programas definidos como Sistema.","Editando o chorus/delay próprio do programa {0}. Toque em Salvar para manter.","Editando o reverb próprio do programa {0}. Toque em Salvar para manter.","Tipo","Nível","Envio para o reverb","Só os que têm nome","Mostrar os 20 slots","Parâmetros do tipo (valores brutos)","Valores brutos como o keytar os guarda. A Roland não publica o que cada slot significa no AX-Edge, então os nomes podem não bater exatamente. Para confirmar, mude um no keytar e veja qual número se mexe.","Conecte o keytar (ou inicie a demo) para ver os ajustes globais.","Chorus / Delay","Geral","Afinação geral","Transposição geral","Tempo do sistema","Tempo vem de","Afinação da escala","Supressor de ruído do mic","Limiar","Teclado","Curva de velocity","Ajuste da curva","Botões do braço S1–S7","Barra, ribbon, knob e pedal","Apertar","Deslizar para os lados","Apertar mais forte","Girar","Polaridade","Se o pedal funcionar ao contrário, inverta a polaridade.","Estes são os padrões do sistema. Um programa pode usar os seus em {0} › Controles.","Canais","Canal básico","A camada 1 usa este canal. As camadas 2 a 4 usam os três seguintes.","Canal troca de prog.","Outro dispositivo pode trocar de programa por este canal.","Troca de programas","Receber troca de prog.","Receber banco","Enviar troca de prog.","Enviar banco","Teclado externo","Teclado remoto","Ative para tocar os sons do keytar a partir de outro teclado MIDI.","Fontes de controle","Quatro controles MIDI aos quais sons e efeitos podem reagir.","Fonte de controle","Controle {0}","EQ master","Arraste um ponto numerado para os lados para a frequência, para cima ou para baixo para o ganho. Os gráficos mostram os ajustes, não o som ao vivo. As curvas são aproximadas.","Os gráficos mostram os ajustes, não o som ao vivo. As curvas são aproximadas.","Ganho de entrada","Graves","Médios","Agudos","Médios {0}","Ganho","Frequência","Compressor master","Divisão graves / médios","Divisão médios / agudos","Valem para todos os programas.","Como manter depois de reiniciar","Envio de chorus","Envio de reverb","Efeito","Ligar/desligar efeito","Ajustes: {0}","Thru: sem efeito. Escolha um tipo de efeito acima.","Deixe um controlador mexer neste efeito ao vivo. A fonte é o controlador (número CC, bend, aftertouch ou os controles do sistema); Sens. é o quanto ele move o destino.","Sens.","Controle em tempo real","Camadas","EQ","Controles","Config. de camadas","EQ e comp.","Chorus e reverb","EQ desligado","Nível de saída","Nível de entrada (dB)","Redução (dB)","forte","Banda grave","Banda média","Banda aguda","Todas as bandas","Razão","Knee","Ganho de saída","Misto","As bandas têm ajustes diferentes em: {0}. Cada uma fica como está até você mexer no controle, que então ajusta as três.","Aqui cada controle ajusta as três bandas.","Ajustar graves, médios e agudos juntos","Ajustes de","Efeito da camada {0}","Efeito próprio do timbre (embutido em {0})","Thru (sem efeito)","A chave do programa é ignorada enquanto uma camada usa o efeito do seu timbre. Desligar aqui muda a camada para Próprio com o efeito desligado.","Escolha abaixo um tipo de efeito para a camada {0}","Efeito de insert (IFX)","{0} · camadas {1}","{0} · nenhuma camada enviada","{0} · dos ajustes globais","{0} · próprio deste programa","Este programa usa o chorus/delay do sistema, então esta chave é a mesma dos Ajustes globais e afeta todos os programas definidos como Sistema.","Este programa usa o reverb do sistema, então esta chave é a mesma dos Ajustes globais e afeta todos os programas definidos como Sistema.","Este programa usa seu próprio chorus/delay, então o dos Ajustes globais não o afeta.","Este programa usa seu próprio reverb, então o dos Ajustes globais não o afeta.","Efeitos neste programa","1 efeito está ligado. Qualquer um deles pode criar eco; desligue os que não quiser.","{0} efeitos estão ligados. Qualquer um deles pode criar eco; desligue os que não quiser.","Todos os efeitos deste programa estão desligados.","Liga/desl.: {0}","{0} · camada desligada","Mais {0} sem uso","{0}. Apertar esse botão no keytar inverte o efeito, então ele pode voltar sozinho (mude em {1} › Controles).","Desligar todos os efeitos","…e o reverb também","Desligar todos os efeitos e o reverb","Delay, chorus e efeitos de camada desligados. O reverb continua ligado.","Todos os efeitos desligados","Reler o keytar","Os efeitos conferem com o keytar","Atualizado do keytar","Efeito do timbre","Efeito da camada (MFX)","Origem do efeito","Efeito da camada {0} desligado","Esta camada usa o efeito embutido no timbre (muitas vezes um delay). Os ajustes dele não podem ser editados, e o keytar ignora a chave de efeito do programa enquanto ele é usado. Desligue aqui, ou escolha Próprio para usar um efeito seu.","Um efeito extra compartilhado pelas camadas que você enviar, aplicado depois do efeito de cada camada.","Camadas enviadas ao IFX","Os nomes dos parâmetros vêm do Parameter Guide da Roland. O visor do keytar pode arredondar alguns valores de forma um pouco diferente.","Largura (Q)","Cada camada tem seu EQ de 3 bandas, antes dos efeitos. Arraste um ponto numerado para os lados para a frequência, para cima ou para baixo para o ganho. O gráfico mostra os ajustes, não o som ao vivo, e o formato é aproximado.","Hold","Padrão do arpejo","Duração da nota","Tempo de gate","Alcance em oitavas","Shuffle","Quantidade","A cada","A velocidade segue o tempo ({0} BPM, ajustado no topo).","Camadas com arpejo","Só as camadas ligadas aqui tocam o arpejo; as outras tocam normalmente.","Portamento","Botão Portamento","Botão Hold","Botão Unison","Botão Octave −","Botão Octave +","Botão Program −","Botão Program +","Octave −","Octave +","Program −","Program +","Atrás do braço","Na frente do braço, perto das teclas","Na frente do braço, perto da ponta","A barra em relevo no braço. Aperte para baixo.","A faixa plana ao lado da barra de modulação.","Na borda do braço, ao lado de Master Volume.","Um pedal ligado à entrada PEDAL.","Apertar mais forte as teclas que você já segura.","Travado: cada toque liga ou desliga. Momentâneo: ligado só enquanto você segura.","Frente do braço","Onde ficam os controles","Toque em uma parte para ir ao seu ajuste.","Usando o valor dos Ajustes globais. Mude para Este programa para ajustar só aqui.","Fontes de controle 1–4","Usadas quando Ajustes globais › MIDI › Fonte de controle está em Programa.","Ribbon, deslizar","Ribbon, apertar","Quais camadas respondem","Aceso: a camada reage a esse controle. Aftertouch é apertar mais forte as teclas que você já segura.","Troca de prog.","Seleção de banco","Aftertouch poly","Aftertouch de canal","Modulação","Expressão","Escala","Tom","Saída MIDI (teclado mestre)","Atribuição de vozes","Reserva de vozes","Zona de teclas e velocity","Teclas","Fade grave","Fade agudo","Velocity mín.","Velocity máx.","Fade vel. mín.","Fade vel. máx.","Recebe","Ajustes menos comuns de cada camada. Tudo aqui é salvo com o programa.","Nome","Ajuste","Pad","{0} · {1}","{0} → {1}","{0} ({1})","e mais {0} mudanças","Desfeito: {0}","Refeito: {0}","Origem: {0}","Modo: {0}","Controle {0}: sensibilidade","Controle {0}: destino","{0}: limiar","{0}: razão","{0}: ataque","{0}: release","{0}: knee","{0}: ganho de saída","{0}: ganho","{0}: frequência","{0}: largura","Afinação da escala {0}","Receber: {0}","Reserva de vozes da camada {0}","EQ da camada {0}","Deslizar no ribbon","Polaridade do pedal","Usar o efeito do timbre","Tom da escala","Velocidade do vibrato","Profundidade do vibrato","Atraso do vibrato","Tecla mais grave","Tecla mais aguda","Fade de velocity mín.","Fade de velocity máx.","Knob de volume","Saída MIDI","Saída MIDI: {0}","Ligado/desligado","Shuffle a cada","Supressor de ruído","Ajuste da curva de velocity","Chorus/delay global","Reverb global","Efeito de insert","Chorus/delay","Knob","Botões","Só a camada {0} está tocando. Toque em Solo de novo para ouvir todas.","Ouvir só esta camada. Não é salvo.","Voz em todas as camadas","Copiar a camada {0} para a camada {1}","Camada {0} copiada para a camada {1}","Copiado","Ainda lendo os nomes dos programas. Tente de novo em instantes.","Backup cancelado","Backup salvo","Backup salvo, mas {0} itens não responderam","Isto substitui {0} no keytar pelo backup de {1}. Não dá para desfazer sem outro backup. Continuar?","1 programa","{0} programas","os ajustes globais","Restauração interrompida no meio","Restauração concluída","Carregar \"{0}\"","\"{0}\" carregado. Toque em Salvar para manter no programa {1}.","Voltar o programa {0} ao que era antes do último salvamento ({1})?","Programa {0} restaurado","Usando o keytar simulado (modo demo).","Este navegador não tem Web MIDI.","Abra o editor no Google Chrome ou no Microsoft Edge.","Acesso MIDI permitido (com SysEx).","O acesso MIDI foi bloqueado.","Clique no ícone à direita da barra de endereço, permita dispositivos MIDI e recarregue a página.","Nenhum dispositivo MIDI.","Confira o cabo USB e se o keytar está ligado. Tente outra porta USB ou outro cabo (alguns só carregam). Para Bluetooth, emparelhe antes em Configuração de Áudio e MIDI › Estúdio MIDI › Bluetooth.","Portas MIDI: {0} / {1}.","nenhuma entrada","nenhuma saída","Nenhuma porta se chama AX-Edge. Se o keytar aparecer com outro nome, escolha-o acima, nos ajustes de Conexão.","Nenhuma porta de entrada/saída escolhida para o keytar.","Escolha as portas AX-Edge acima, nos ajustes de Conexão.","Usando a entrada \"{0}\" e a saída \"{1}\".","Isto parece uma conexão Bluetooth.","MIDI por Bluetooth funciona, mas é mais lento: backups demoram mais. USB é melhor para tarefas grandes.","O keytar respondeu ao pedido de identidade (Roland, ID do dispositivo {0}).","Sem resposta ao pedido de identidade MIDI.","Não é problema se o próximo teste passar.","O keytar não responde aos pedidos do editor (SysEx).","Confira o ID do dispositivo nos ajustes de Conexão (padrão 17). Veja se nenhum outro app (o editor da Roland, uma DAW) está usando a porta. Desligue e ligue o keytar.","O keytar responde aos pedidos do editor (ID do modelo {0}, ID do dispositivo {1}).","Ida e volta: cerca de {0} ms por pedido.","Um pouco lento. Pode ser o Bluetooth ou um hub USB; a edição funciona mesmo assim.","A conexão funciona, mas o editor ainda não terminou de conectar.","Toque em Conectar de novo.","Canal de troca de programa no keytar: {0}.","Com ele em Off, Bank Select + Program Change e MIDI Link não conseguem trocar de programa.","O keytar aceita troca de programa e seleção de banco.","O keytar ignora: {0}.","troca de programa e seleção de banco","troca de programa","O editor continua trocando programas por SysEx, mas o MIDI Link e o modo \"Bank Select + Program Change\" precisam disso ligado.","Ligar","O editor envia trocas de programa no canal {0}, mas o keytar escuta no canal {1}.","Usar o canal {0}","Testes concluídos.","Conexão","Dicas","Backup","Opções","Registro MIDI","Copiar resultados","Testando…","Descobre por que o keytar não fala com o editor e como resolver.","Dica","Nada encontrado. Tente outra palavra, como “eco” ou “afinação”.","Conecte o keytar ou inicie a demo primeiro","Este navegador não consegue manter a tela ligada aqui","Tema","Escuro","Alto contraste","Igual ao dispositivo","Idioma","Idioma do app","Nomes impressos no keytar ou mostrados no visor dele ficam em inglês.","Aparência","Igual ao dispositivo segue o modo claro ou escuro do seu celular ou computador.","Reduzir movimento","Desativa deslizes, fades e tremores.","Tocar e editar","Manter a tela ligada","Impede que a tela apague com o editor aberto. Gasta mais bateria.","Começar em","A tela que abre depois de conectar.","Trocar com mudanças não salvas","O que acontece ao escolher outro programa antes de salvar.","Perguntar","Descartar","As setas percorrem","Os botões ‹ › ao lado do nome do programa.","Todos os programas","Favoritos","O dó central se chama","As marcas numeram as oitavas de formas diferentes. A Roland usa C4.","Vibração","Uma vibração curta com os avisos.","Opções redefinidas","Redefinir opções","As opções ficam neste dispositivo. Elas nunca mudam o keytar.","EZ Edge Editor é um app independente. Não é feito, endossado nem mantido pela Roland Corporation. Roland e AX-Edge são marcas da Roland Corporation.","Lendo… {0}","Restaurando… {0}","Cancelar","Fazer backup de todo o keytar","Fazer backup","Lê os 320 programas, seus timbres do usuário e os ajustes globais em um só arquivo, junto com seus favoritos e setlists. Faça isso antes de salvar algo no keytar real. Leva alguns minutos por USB.","Último backup: {0}","{0} com falha","Nenhum backup ainda.","Esse arquivo não é um backup do Edge Editor","Abrir arquivo de backup…","Não há backup neste navegador","Usar o último backup","Restaurar","Backup de {0}: {1}.","Arquivo de programa de {0}: {1}.","{0} + ajustes globais","Carregar no editor","Um programa","Carrega no programa {0} do editor para você ouvir antes. Nada é gravado até você tocar em Salvar.","Restaurar tudo","Só programas","Só ajustes globais","Exportar este programa","Desfazer último salvamento (programa {0}, {1})","Desfazer último salvamento","Exportar salva o programa que você está editando em um arquivo para compartilhar ou carregar depois. Desfazer último salvamento devolve o que o programa tinha antes do último salvamento.","Tudo","Edições","Do keytar","Notas e CC","Retomar","Pausar","Limpar","Nada ainda. As mensagens entre o editor e o keytar aparecem aqui.","O programa {0} tem mudanças não salvas. Salvar antes de ir para {1}?","Velocidade do vibrato","Afinação (semitons)","Filtro","Espaço","Forma","Vibrato","Afinação","Mix","Indisponível","Conecte o keytar (ou inicie a demo) para tocar com os sons dele.","Ligadas","Lista de programas","Efeito da camada {0}: {1}","{0}: valor exato","Indisponível nesta camada","{0} a {1}","X (esq.–dir.)","Y (baixo–cima)","Mudanças do pad desfeitas","Redefinir som","Mantido como edição. Toque em Salvar para gravar.","Manter","Voltar ao soltar","Dica: para pôr ajustes de efeito no pad, defina o efeito desta camada como Próprio em Som › Efeitos.","Arraste no pad enquanto toca, ou toque em um número para valores exatos. As mudanças são na hora e somem ao trocar de programa, a menos que você toque em Manter.","Mudanças descartadas","Ajuste fino","Digite um valor","Um passo abaixo","Um passo acima","Redefinir","Procurar de novo","Knob Assignable Control","Knob Master Volume","Canal {0}","Destino {0}","Temperada","Justa maior","Justa menor","Pitagórica","Mesotônica","Árabe","Ligue o keytar a este computador com um cabo USB, ligue-o e clique em \u003cb>Conectar keytar\u003c/b>.\u003cbr>Quando o navegador pedir para permitir dispositivos MIDI, escolha Permitir.","Nenhuma porta MIDI AX-Edge encontrada. Confira o cabo USB e se o keytar está ligado, ou escolha as portas em \u003cb>Ferramentas › Conexão\u003c/b>.\u003cbr>(Usando Bluetooth? Siga antes os passos em \u003cb>Conectar por Bluetooth no Mac\u003c/b>.)","Conectar por Bluetooth no Mac","No Windows, use um cabo USB.","Ajuda e privacidade","Um editor independente, não feito nem endossado pela Roland Corporation.","Escolha o keytar simulado para dar uma olhada.","Feche o EZ Edge Editor no iPhone ou iPad, para que ele não ocupe o Bluetooth do keytar.","No keytar, aperte MENU/WRITE, escolha SYSTEM e ponha Bluetooth em ON.","No Mac, abra \u003cb>Configuração de Áudio e MIDI\u003c/b> e escolha \u003cb>Janela › Mostrar Estúdio MIDI\u003c/b>.","Clique em \u003cb>Configurar Bluetooth\u003c/b> na barra de ferramentas e depois em \u003cb>Conectar\u003c/b> ao lado do keytar.","Volte a esta página no Chrome ou no Edge e clique em \u003cb>Conectar keytar\u003c/b>.","No iPhone ou iPad, use o \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">app gratuito\u003c/a>.","Os navegadores do iPhone e do iPad não acessam dispositivos MIDI. Para editar um keytar real aqui, baixe o \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">app gratuito\u003c/a>. O keytar simulado funciona neste navegador.","Este navegador não acessa dispositivos MIDI. Abra esta página no \u003cb>Google Chrome\u003c/b> ou no \u003cb>Microsoft Edge\u003c/b> para conectar seu keytar. O keytar simulado funciona em qualquer navegador.","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Use a porta USB COMPUTER. Não precisa de driver. É a opção mais rápida para backups.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>No keytar, aperte MENU/WRITE, escolha SYSTEM e ponha Bluetooth em ON. No Mac, emparelhe em Configuração de Áudio e MIDI › Estúdio MIDI › Bluetooth. No iPhone ou iPad, emparelhe dentro do app EZ Edge Editor.\u003c/dd>\u003c/dl> \u003cp>Os dois levam só MIDI, não som. Para ouvir o keytar você ainda precisa de fones, um amp ou um mixer.\u003c/p>","Usando este app","Atalhos úteis","\u003cdl>\u003cdt>Passos finos\u003c/dt>\u003cdd>Toque no número ao lado de um controle deslizante para abrir os botões − e +. Segure um deles para continuar. Em Tocar você também pode digitar um valor.\u003c/dd> \u003cdt>Solo\u003c/dt>\u003cdd>Toca só uma camada enquanto você trabalha nela. Nunca é salvo.\u003c/dd> \u003cdt>A/B\u003c/dt>\u003cdd>Alterna entre suas edições e a versão salva, para comparar.\u003c/dd> \u003cdt>Favoritos\u003c/dt>\u003cdd>Toque na estrela ao lado do nome de um programa. Na lista de programas, abra Favoritos para as setas ‹ › percorrerem só eles.\u003c/dd> \u003cdt>Nota presa\u003c/dt>\u003cdd>Parar todas as notas fica na tela Tocar e em Ferramentas › Conexão.\u003c/dd>\u003c/dl>","Abrir as camadas","Controles do braço","Botões S1 a S7","\u003cp>Os sete botões do braço são numerados de S1 a S7. É isto que eles fazem se você não mudar nada:\u003c/p> \u003cdl>\u003cdt>S1\u003c/dt>\u003cdd>\u003cb>Portamento.\u003c/b> As notas deslizam de uma para a outra. Aperte para ligar e de novo para desligar.\u003c/dd> \u003cdt>S2\u003c/dt>\u003cdd>\u003cb>Hold.\u003c/b> As notas continuam soando enquanto você segura, como o pedal de sustain de um piano.\u003c/dd> \u003cdt>S3\u003c/dt>\u003cdd>\u003cb>Unison.\u003c/b> Engrossa a camada 1 empilhando cópias levemente desafinadas.\u003c/dd> \u003cdt>S4, S5\u003c/dt>\u003cdd>\u003cb>Octave − e +.\u003c/b> Até 3 oitavas para cada lado. Aperte os dois juntos para voltar ao normal.\u003c/dd> \u003cdt>S6, S7\u003c/dt>\u003cdd>\u003cb>Program − e +.\u003c/b> Programa anterior ou próximo. Com Favorite ligado, percorrem seus favoritos.\u003c/dd>\u003c/dl> \u003cp>S1 a S3 ficam atrás do braço, sob seus dedos. S4 a S7 ficam na frente.\u003c/p>","Ver os ajustes dos botões","Barra de modulação e ribbon","\u003cdl>\u003cdt>Barra\u003c/dt>\u003cdd>A barra em relevo. Aperte, mais forte para mais efeito. Normalmente ela adiciona vibrato.\u003c/dd> \u003cdt>Ribbon\u003c/dt>\u003cdd>A faixa plana ao lado da barra. Ela sente duas coisas: \u003cb>deslizar\u003c/b> para a esquerda ou direita, que normalmente faz bend, e \u003cb>apertar\u003c/b> mais forte, que normalmente adiciona vibrato.\u003c/dd>\u003c/dl> \u003cp>Os dois movimentos do ribbon têm ajustes separados. Se você faz bend sem querer quando só quer apertar, ponha \u003cb>Deslizar para os lados\u003c/b> em Off.\u003c/p>","Ver os ajustes da barra e do ribbon","Knob e pedal","\u003cp>O knob \u003cb>Assignable Control\u003c/b> fica na borda do braço, ao lado de Master Volume. Você escolhe o que ele faz. Uma escolha comum é Cutoff (CC74), que deixa o som mais escuro.\u003c/p> \u003cp>O knob não volta sozinho. Se um programa soar abafado ou estranho, veja se o knob ficou aberto e volte-o para 0.\u003c/p> \u003cp>Um \u003cb>pedal\u003c/b> ligado à entrada PEDAL pode fazer o mesmo. Se funcionar ao contrário, inverta a polaridade.\u003c/p>","Ver o ajuste do knob","Ver o ajuste do pedal","Mudar o que um controle faz","\u003col>\u003cli>Abra \u003cb>Global › Controles\u003c/b> e toque no controle no desenho.\u003c/li>\u003cli>Escolha uma função no menu dele.\u003c/li>\u003cli>Se for um botão, escolha também como ele age. \u003cb>Travado\u003c/b> liga com um toque e desliga com o próximo. \u003cb>Momentâneo\u003c/b> só fica ligado enquanto você segura.\u003c/li>\u003cli>Toque e experimente. Se não ficar bom, Desfazer está no topo da tela.\u003c/li>\u003c/ol> \u003cp>Nomes com número CC, como Cutoff (CC74), são controles MIDI padrão. Os outros, como Tap tempo ou Liga/desl. chorus, são do próprio keytar.\u003c/p>","Abrir os controles globais","Um programa, ou todos","\u003cp>Cada controle pode pegar sua função de um de dois lugares:\u003c/p> \u003cdl>\u003cdt>Sistema\u003c/dt>\u003cdd>O ajuste em \u003cb>Global › Controles\u003c/b>, compartilhado por todos os programas que o usam.\u003c/dd>\u003cdt>Este programa\u003c/dt>\u003cdd>Um ajuste guardado no programa, usado só enquanto ele está selecionado.\u003c/dd>\u003c/dl> \u003cp>Você escolhe com a chave de cada cartão em \u003cb>{P} › Controles\u003c/b>. Se mudar um controle em Global e nada acontecer, o programa atual provavelmente usa o dele.\u003c/p>","Abrir os controles deste programa","Quando um controle não faz nada","\u003cp>Confira nesta ordem:\u003c/p> \u003col>\u003cli>\u003cb>A função dele.\u003c/b> Pode estar em Off.\u003c/li>\u003cli>\u003cb>De onde vem a função.\u003c/b> O programa pode usar seu próprio ajuste em vez do global.\u003c/li>\u003cli>\u003cb>Quais camadas respondem.\u003c/b> Cada camada pode ignorar cada controle. Quadrados acesos mostram que a camada reage.\u003c/li>\u003cli>\u003cb>O próprio som.\u003c/b> Alguns timbres respondem pouco ou nada a um controle. Compare com outro programa.\u003c/li>\u003c/ol>","Ver quais camadas respondem","Como o keytar funciona","Programas, camadas e timbres","\u003cdl>\u003cdt>Timbre\u003c/dt>\u003cdd>Um único som, como um saw lead.\u003c/dd>\u003cdt>Camada\u003c/dt>\u003cdd>Um espaço que toca um timbre, com nível, pan e faixa de teclas próprios. O manual da Roland chama de parte.\u003c/dd>\u003cdt>Programa\u003c/dt>\u003cdd>Todas as camadas juntas, mais efeitos, arpejo e controles. É isso que você escolhe no keytar.\u003c/dd>\u003c/dl> \u003cp>São 320 programas: dez categorias de 32.\u003c/p>","O que é salvo, e onde","\u003cp>\u003cb>Mudanças no programa\u003c/b> soam na hora, mas se perdem ao trocar de programa ou desligar o keytar, a menos que você toque em \u003cb>Salvar\u003c/b>. Salvar substitui o que havia naquele programa.\u003c/p> \u003cp>\u003cb>Mudanças globais\u003c/b> também valem na hora, e Salvar não as inclui. Para mantê-las depois de reiniciar, use os botões do keytar:\u003c/p> \u003col>\u003cli>Aperte MENU/WRITE, escolha SYSTEM e aperte ENTER.\u003c/li>\u003cli>Segure SHIFT e aperte MENU/WRITE.\u003c/li>\u003cli>Aperte ENTER para confirmar.\u003c/li>\u003c/ol> \u003cp>Para chorus, reverb, EQ master e compressor, escolha SYSTEM EFFECT no passo 1.\u003c/p>","Abrir Backup","Conectar por USB ou Bluetooth","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Use a porta USB COMPUTER. Não precisa de driver. É a opção mais rápida para backups.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>No keytar, aperte MENU/WRITE, escolha SYSTEM e ponha Bluetooth em ON. Depois emparelhe dentro do app, não nos ajustes de Bluetooth do celular.\u003c/dd>\u003c/dl> \u003cp>Os dois levam só MIDI, não som. Para ouvir o keytar você ainda precisa de fones, um amp ou um mixer.\u003c/p>","Abrir Conexão","Usar com outros equipamentos MIDI","\u003cul>\u003cli>\u003cb>Canais das camadas.\u003c/b> As camadas 1 a 4 usam quatro canais seguidos, a partir do Canal básico. Se ele for 1, a camada 1 está no canal 1, a camada 2 no canal 2, e assim por diante.\u003c/li> \u003cli>\u003cb>Trocar de programa por outro dispositivo.\u003c/b> O keytar escuta no canal de troca de programa. Ponha em Off para ignorar.\u003c/li> \u003cli>\u003cb>Tocar outro synth.\u003c/b> Em {P} › Config. de camadas, abra a saída MIDI de uma camada e ponha Enviar em MKB (teclado mestre). Essa camada passa a controlar o outro aparelho, com canal, banco e programa próprios.\u003c/li>\u003c/ul>","Abrir ajustes MIDI","Abrir Config. de camadas","Vocoder e microfone","\u003col>\u003cli>Ligue um microfone \u003cb>dinâmico\u003c/b> em MIC INPUT no keytar. Microfones condensadores não funcionam.\u003c/li>\u003cli>Ponha o knob de volume MIC INPUT mais ou menos no meio.\u003c/li>\u003cli>Escolha um programa da categoria Vocoder/Voice. Os que começam com “Voc:” estão prontos para usar.\u003c/li>\u003cli>Segure teclas e fale ou cante. As teclas definem a afinação.\u003c/li>\u003c/ol> \u003cp>Se ele captar o som do ambiente, ligue o supressor de ruído do mic em Global › Geral.\u003c/p>","Abrir Vocoder","Abrir supressor de ruído","Botões práticos do keytar","\u003cdl>\u003cdt>Trava\u003c/dt>\u003cdd>Segure LOCK até acender. Os botões do painel param de funcionar para você não trocar de som sem querer. O braço continua funcionando. Segure de novo para destravar.\u003c/dd> \u003cdt>Favoritos\u003c/dt>\u003cdd>Segure FAVORITE ON e aperte de 0 a 9 para guardar o programa atual. Depois, ligue FAVORITE e aperte o número.\u003c/dd> \u003cdt>Bateria\u003c/dt>\u003cdd>Segure SHIFT e aperte FAVORITE BANK para ver a carga.\u003c/dd> \u003cdt>Desligamento automático\u003c/dt>\u003cdd>O keytar pode se desligar sozinho quando você para de tocar. Mude em MENU › SYSTEM › Auto Off.\u003c/dd>\u003c/dl>","Todos os 320 programas, por categoria. Escolha um e o keytar muda para ele. Marque com estrela os que mais usa.","Molde o programa escolhido: cinco camadas, cada uma com seu timbre, mais efeitos, EQ, arpejo e vocoder.","Você ouve cada mudança na hora, mas ela só fica no keytar quando você toca em Salvar. Desfazer e Refazer estão no topo da tela.","Arraste no pad para mover dois ajustes ao mesmo tempo enquanto toca, ou toque em um número abaixo para valores exatos. As setas no topo trocam de programa.","Ajustes do keytar inteiro: afinação, EQ master, reverb compartilhado, controles e MIDI.","Faça aqui o backup do keytar antes de salvar por cima de algo. As dicas explicam o que knobs e botões fazem e encontram qualquer ajuste. O teste de conexão ajuda se não conectar.","Confira o cabo USB e se o keytar está ligado. Tente outra porta USB ou outro cabo (alguns só carregam). Para Bluetooth no Mac, emparelhe antes em Configuração de Áudio e MIDI › Estúdio MIDI › Bluetooth.","1/16","1/8","Controle {0}: fonte","AX-Edge simulado","Claro","Organizar programas","Trocar","Inserir","“{0}” está escolhido. Toque onde ele deve ir.","Toque em dois programas para trocá-los de lugar. Ou arraste um pela alça.","Toque em um programa e depois no slot para onde copiar.","Toque em um programa e depois no slot para onde mover. Os do meio se deslocam.","{0} slots mudam. Nada foi gravado ainda.","Gravar no keytar","Desfazer última organização","Gravando no keytar. Mantenha-o ligado.","Sair sem gravar?","A nova ordem ainda não foi enviada ao keytar.","Sair","Continuar organizando","Primeiro salve ou descarte as mudanças deste programa","Gravar a nova ordem?","{0} programas do keytar serão substituídos. Favoritos e setlists acompanham seus programas. Você pode desfazer depois.","O keytar parou de responder. Nada foi mudado.","Nova ordem gravada e conferida","Nem tudo foi confirmado","O keytar não confirmou estes programas: {0}. Confira-os, ou abra Organizar de novo e toque em Desfazer última organização.","{0} programas voltam ao que tinham em {1}. As mudanças salvas neles desde então se perdem.","O keytar não confirmou tudo. Tente Desfazer última organização de novo.","Os programas voltaram aos seus lugares","Lista","Nova setlist…","Nova setlist","Adicionar programas","Opções da setlist","Renomear","Excluir setlist","As setas ‹ › percorrem esta lista","As setas percorrem esta lista","Remover","Esta setlist está vazia. Toque em Adicionar programas e depois nos que quiser, na ordem em que você os toca.","Esse é o único programa desta setlist","Adicionado a “{0}”","Timbres do usuário","Editar timbre…","Editar timbre","Lendo os timbres do usuário…","Importar do ZENOLOGY…","Ler de novo","Desfazer último timbre salvo","{0} de 256 slots usados","Ainda não há timbres do usuário. Importe alguns ou crie um com Editar timbre no menu Mais de uma camada.","O keytar não enviou seus timbres do usuário","O timbre do usuário {0} volta ao que tinha antes.","Timbre do usuário {0} restaurado","O keytar não confirmou o timbre. Veja o registro MIDI.","O keytar não enviou este timbre. Tente de novo.","Lendo o timbre…","Nome do timbre","Manter as mudanças neste timbre?","Elas se perdem ao escolher outro programa, a menos que você as salve como timbre do usuário.","Salvar como timbre do usuário…","Continuar editando","Salvar timbre","O keytar tem 256 slots para seus próprios timbres. Qualquer programa pode usá-los.","Vazio","Salvar como timbre do usuário {0}","Substituir timbre do usuário {0}","Substituir este timbre?","Substituir","O timbre do usuário {0} contém “{1}”. Os programas que o usam tocarão o novo som.","Salvando…","Salvo como timbre do usuário {0}. Salve também o programa para esta camada continuar usando-o.","Importar timbres","De:","Buscar timbres…","Selecionar todos","Desmarcar todos","Ouvir","Parar","Ouvir toca um timbre na camada {0} por enquanto, sem salvá-lo.","Importar 1 timbre","Importar {0} timbres","Importando… {0}","Só {0} slots do usuário estão livres.","{0} slots do usuário estão livres. Os timbres importados vão para os primeiros.","Não pode ser usado no AX-Edge","Usa uma onda de expansão, pode soar diferente","Isso não é um arquivo de timbres do ZENOLOGY (.svz ou .bin)","Não há timbres nesse arquivo","Não foi possível confirmar {0} timbres. Confira-os antes de tocar.","{0} timbres importados para os timbres do usuário","Timbre importado para os timbres do usuário","1 timbre do usuário","{0} timbres do usuário","{0} programas + {1} timbres do usuário","Só timbres do usuário","Restauração concluída, mas {0} itens não foram confirmados","Mapas de dados de timbres e do ZENOLOGY: ax-edge-editor, de Kryštof Andráš, © 2026, usado sob a licença MIT.","Buscar ondas…","Banco de ondas","Lendo a lista de ondas…","O keytar não enviou os nomes das ondas. Escolha uma pelo número.","Número da onda","Parcial","Parcial {0}","Parciais {0}","Parcial {0} on/off","Nível da parcial {0}","Esta parcial molda a parcial {0}, então alguns ajustes dela não têm efeito. Mude isso em Timbre inteiro.","Copiar, trocar ou redefinir esta parcial","Copiar para","Mais ajustes","Onda","Controle","Timbre inteiro","Envelope de afinação","Envelope do filtro","Envelope de nível","tecla solta","Um LFO move um ajuste para cima e para baixo sozinho: vibrato, wah ou tremolo.","Curvas dos passos","Passo {0}","Passos","Arraste os cantos. Da esquerda para a direita estão as teclas; de baixo para cima, a força com que são tocadas.","Todas as parciais","Deixe um controlador mover esta parcial enquanto você toca. Cada fonte pode mover até quatro ajustes.","Combinar parciais","A segunda parcial de um par pode moldar a primeira para sons metálicos ou mais duros.","Esta camada usa o próprio efeito, não o do timbre, então as mudanças aqui não são ouvidas.","Usar o efeito do timbre","As parciais com saída MFX passam por este efeito.","Dente de serra","Quadrada","Triângulo","Senoide","Rampa","Triângulo {0}","Senoide {0}","Passa-baixa","Passa-baixa {0}","Passa-banda","Passa-alta","Pico","Serra subindo","Serra descendo","Trapézio","Sample & hold","Caos","Senoide vintage","Sync","Ring","Mod. cruzada","Mod. cruzada {0}","Abaixo","Acima","Dois lados","Todas as teclas","Categoria","Prioridade de notas","Afinação esticada","Caráter analógico","Vozes do uníssono","Desafinação do uníssono","Intervalo de redisparo legato","Modo do glide","Tipo de glide","O glide começa em","Curva do glide","Bend acima, fino","Bend abaixo, fino","Nível do pedal soft","Timbre do pedal soft","Envelope simples (ADSR)","Nível do ring","Profundidade da mod. cruzada","Travar fase dos osciladores","Trocar parciais por velocity","Curva do fade","Fonte","Grupo de ondas","Onda (esquerda)","Onda (direita)","Forma de onda","Inverter onda","Onda de sync","Ganho da onda","Largura de pulso","Largura de pulso por LFO","Desafinação","Clique da tecla","Corpo","Nível do oscilador","FXM (modulação de frequência)","Cor do FXM","Profundidade do FXM","Modo do atraso de nota","Atraso de nota segue o tempo","Atraso de nota","Onda segue o tempo","Afinação aleatória","Seguir as teclas","Quantidade de vibrato","Desafinação estéreo","Quantidade de envelope","Quantidade de envelope, fino","Envelope por velocity","Ataque por velocity","Release por velocity","Tempo do envelope segue as teclas","Curva de velocity do envelope","Modo do envelope","LFO reinicia o envelope","Tempo {0}","Nível {0}","Nível inicial","Nível final","Sustain","Modelo do filtro","Tipo de filtro","Tipo de VCF","Inclinação","Corte de graves","Corte","Corte por velocity","Seguir as teclas a partir de","Ressonância por velocity","Nível por velocity","Nível ao longo das teclas","A partir da tecla","Direção","Pan segue as teclas","Pan aleatório","Pan alternado","Largura estéreo","Seguir o tempo","Velocidade","Variação da velocidade","Deslocamento","Atraso","Atraso segue as teclas","Modo do fade","Tempo do fade","Reiniciar a cada tecla","Na afinação","No filtro","No nível","No pan","Fase inicial","Ganho dos graves","Ganho dos médios","Ganho dos agudos","Frequência dos graves","Frequência dos médios","Frequência dos agudos","Largura dos médios","Soar livre acima da tecla","Decaimento livre","Redamper","Destino","Vincular os LFOs","Deriva de afinação","Ciclo da deriva","Condição (envelhecimento)","Queda de afinação","Correção de ganho do filtro","Crie seus próprios timbres","\u003col>\u003cli>Abra \u003cb>Mais\u003c/b> em uma camada e toque em \u003cb>Editar timbre…\u003c/b>\u003c/li>\u003cli>Um timbre mistura até quatro \u003cb>parciais\u003c/b>. Escolha uma, defina a onda e molde-a com Filtro e Nível. Você ouve cada mudança na hora.\u003c/li>\u003cli>Toque em \u003cb>Salvar\u003c/b> e escolha um slot. O keytar tem 256 para seus timbres.\u003c/li>\u003cli>Salve também o programa para a camada continuar usando o novo timbre.\u003c/li>\u003c/ol> \u003cp>Seus timbres ficam em \u003cb>Timbres do usuário\u003c/b> na lista de timbres. Lá você também pode importar timbres feitos no ZENOLOGY da Roland (arquivos .svz e .bin).\u003c/p>","Organizar programas e criar setlists","\u003cdl>\u003cdt>Organizar\u003c/dt>\u003cdd>O botão com duas setas acima da lista de programas permite trocar, copiar ou mover programas. Nada é gravado até você tocar em Gravar no keytar, e depois dá para desfazer.\u003c/dd> \u003cdt>Setlists\u003c/dt>\u003cdd>Na lista de programas, abra Favoritos e escolha Nova setlist… no menu. Adicione programas na ordem em que você os toca, e as setas ‹ › passam por eles.\u003c/dd>\u003c/dl>","Abrir a lista de programas","O EZ Edge Editor é de código aberto sob a licença MIT. Código-fonte: github.com/jetpackjuggler/ez-edge-editor","Adicione timbres feitos no ZENOLOGY da Roland, em arquivos .svz ou .bin. Você escolhe quais importar e pode ouvi-los antes.","Para criar um arquivo, use a função Export for Hardware do ZENOLOGY. Sons feitos com uma Model Expansion não podem ser exportados.","Escolher um arquivo…","Testar timbres de exemplo","Timbres de exemplo","Para tocar um deles, abra a lista de timbres em uma camada e escolha Timbres do usuário.","Modo simples","Tocar, Som e Global mostram só alguns controles e botões grandes. Nada se perde: desative para ver tudo de novo.","O modo simples está desativado. Ele fica em Ferramentas › Opções.","Mostrar todos os controles","Recomeçar","Surpreenda-me","TOQUE DAS TECLAS","Leve soa forte com um toque suave. Pesada pede um toque mais firme.","Afinação","Isto ocupa o lugar de outro efeito do programa. Desfazer traz de volta.","Alguns controles grandes para o programa escolhido. Surpreenda-me pula para um programa aleatório e mistura o som. Desfazer leva você de volta.","Arraste no pad para mudar o som enquanto toca.","Transposição, afinação e toque das teclas de todo o keytar.","Velocidade","Oitavas","Continua tocando depois que você solta.","Um dos timbres deste programa também toca notas atrasadas. Isso fica desligado até você trocar de programa.","Instalar app","Abre em tela cheia pelo próprio ícone e funciona sem internet.","Abra o menu do navegador e escolha \u003cb>Adicionar à tela inicial\u003c/b> ou \u003cb>Instalar app\u003c/b>.","Conecte o keytar a este celular ou tablet com um cabo USB, ligue-o e toque em \u003cb>Conectar keytar\u003c/b>.\u003cbr>Talvez você precise de um adaptador USB-C. Quando o navegador pedir para permitir dispositivos MIDI, escolha Permitir.","Instalado. Abra pelo ícone.","Nenhuma porta MIDI AX-Edge encontrada. Confira o cabo USB e se o keytar está ligado, ou escolha as portas em \u003cb>Ferramentas › Conexão\u003c/b>."]</script>
<script type="application/json" id="lang-sv">["Program","Ångra","Ångra (⌘Z)","Gör om","Gör om (⇧⌘Z)","Följ presetbyten från en annan MIDI-enhet","Anslutning, säkerhetskopia, MIDI-logg","Bluetooth-parkoppling","Spara","▶ Demo","Anslut","Inte ansluten","Sök program…","Alla","★ Favoriter","Hoppa till en kategori","Anslut din AX-Edge","Anslut den till den här Macen med en USB-kabel och klicka på \u003cb>Anslut\u003c/b>.\u003cbr>Chrome frågar om MIDI-åtkomst: tillåt det.","Slå på keytaren, tryck på \u003cb>Parkoppla via Bluetooth\u003c/b> och välj AX-Edge i listan.\u003cbr>Sedan ansluter den av sig själv.","Parkoppla via Bluetooth","Anslut keytar","▶ Prova med en simulerad keytar","Spela","Program","Globala inställningar","Föregående program","Nästa program","Program {0}","Lägg till i favoriter","Ta bort från favoriter","Laddar program","Jämför den sparade och den ändrade versionen: klicka för att höra den sparade, klicka igen för dina ändringar","Kasta ändringarna och ladda om programmet från keytaren","Återställ","Spara i programmet","Volym","Tempo","Tips: klicka på en tones namn för att bläddra bland ljud; ändringar hörs direkt på keytaren.","Välj tone","Sök bland 1 296 toner… (t.ex. saw lead, piano, pad)","Klar","Stäng","När en annan MIDI-enhet (pedalbord, förstärkarmodellerare, DAW…) byter preset byter keytaren program samtidigt.","Aktiverad","Lyssna på enhet","Kanal","Läge","Samma nummer (+ förskjutning)","Egen tabell","Inkommande preset N →","keytarprogram N +","Inkommande preset (1–128)","Keytarprogram","+ Lägg till rad","Test (demo)","Låtsas att en pedal skickade preset","Skicka","Senast mottaget","Verktyg","AX-Edge-ingång","AX-Edge-utgång","Anslutningstest","Öppnar listan över Bluetooth-MIDI-enheter i närheten.","Ställ in MIDI Link","Låter en annan MIDI-enhet byta keytarens program.","Nu:","på","Hängande ton?","Stoppa alla toner","Tystar alla toner som fortsätter klinga.","Avancerat","Enhets-ID","Standard 17 (10H). Känns av vid anslutning.","Modell-ID","00 00 00 52 (standard)","00 00 77 (alternativ)","Programbyte via","SysEx (Setup-block)","PC-kanal","Läs om programnamnen från keytaren","Återställ simulerad keytar","Det du sparar i demon ligger kvar i webbläsaren.","Hitta en inställning eller ett tips…","Hitta en inställning eller ett tips","Visa rundturen igen","Visa råa byte","\u003cb style=\"color:var(--accent)\">DEMO\u003c/b> · grov ljudförhandsvisning, inte den riktiga AX-Edge · spela med musen eller tangenterna A–L (Z/X = oktav)","‹ okt","okt ›","Hoppa över","Nästa","Osparade ändringar","Spara och byt","Kasta ändringar","Stanna här","Ljud","Globalt","Den här webbläsaren saknar Web MIDI. Öppna filen i \u003cb>Google Chrome\u003c/b> eller Edge.","MIDI-åtkomst blockerades ({0}). Klicka på ikonen i adressfältet för att tillåta MIDI och försök igen.","Keytaren kopplades från","Ingen AX-Edge hittades","Ingen keytar ännu. Tryck på \u003cb>Parkoppla via Bluetooth\u003c/b>, välj AX-Edge och kom sedan tillbaka.","Ingen MIDI-port för AX-Edge hittades. Kontrollera USB-kabeln och att keytaren är på, eller välj portarna i \u003cb>Verktyg › Anslutning\u003c/b>.\u003cbr>(Bluetooth: parkoppla först i \u003ci>Ljud-MIDI-inställningar → MIDI-studio → Bluetooth\u003c/i>.)","Pratar med keytaren…","Keytaren svarar inte","Keytaren är ansluten men svarade inte editorn.","Kör anslutningstest","DEMO · {0}","simulerad keytar","Ansluten: {0}","Osparade ändringar gick förlorade: programmet byttes på keytaren","Anslut keytaren först","Alla toner stoppade","Keytaren svarade inte. Kontrollera anslutningen och välj programmet igen.","Läser programnamn… {0}/320","Du har inte säkerhetskopierat keytaren ännu. Att spara skriver över program {0}.\n\nOK sparar ändå. Avbryt öppnar Verktyg › Kopia.","Sparat i program {0}","Skickat, men keytaren bekräftade inte. Titta i MIDI-loggen.","Dubbelklicka för att återställa","Vocoder av/på","Röstmix","Synthnivå","Mickänsl.","Utgång","Tydlighet","Envelope","För tydligare ord: höj Röstmix för att blanda in din torra röst, ställ Tydlighet (mikrofonens högpass) på cirka 2,5–5 kHz för att få tillbaka S och T, använd envelopen Skarp och sänk Synthnivå lite om den dränker rösten. Håll Mickänsl. strax under gränsen där det börjar brusa.","Vocoder","Inställningar","Användartone {0}","Okänd tone","Poly","Mono","{0} på alla lager. Spara för att behålla.","Röst","Lagren är olika inställda (eller följer sin tone). Se varje lagers kort.","blandat","Laddar…","Lager av/på","Lager {0}","Klicka för att välja en tone","‹ förra","nästa ›","Pan","Oktav","Ljusstyrka","Resonans","Attack","Decay","Release","Glide","Glidetid","Effekter","Chorus","Reverb","Tangentomfång","till","Mer","Legato","Unisont","Bendomfång","Transponera","Finstämning","Anslag","Vib.hastighet","Vib.djup","Vib.fördröjning","Reagerar på","Ribbon","Ribbontryck","Modulationslist","Tilldelningsbar ratt","Pedal","Aftertouch","Arpeggio","Av","Kopierar tone, ljudändringar, tangentomfång, EQ och effekt till det andra lagret. Ångra med ⌘Z.","Kopiera","Kopiera lager till","Du hör den sparade versionen","● Osparade ändringar","Det här är din enda favorit","Favorit","Pilarna stegar bara genom favoriter","‹ › stegar bara genom favoriter","Inga favoriter ännu. Använd ★ bredvid ett program för att lägga till.","Inga program hittades.","Tone för lager {0}","Alla toner","Inga toner hittades.","— välj —","Preset {0} på kanal {1} → keytarprogram {2}","Preset {0} på kanal {1} (ej kopplad)","MIDI Link: program {0}","Valfri kanal","Återställa den simulerade keytaren till fabriksprogrammen?","Mono/Poly","Program bakåt","Program framåt","Oktav ner","Oktav upp","Transponera ner","Transponera upp","Chorus av/på","Reverb av/på","EQ av/på","Kompressor av/på","IFX av/på","Arpeggio av/på","Arpeggiohåll","Unisont av/på","Bendläge","Start/Stopp","Taptempo","Bend ner","Bend upp","Parttoning 1","Parttoning 2","Pitchbend","Tone","På","Skarp","Mjuk","Lång","System","Lätt","Medel","Tung","Låst","Tillfällig","Standard","Omvänd","Enkel","Begränsad","Full","Normal","Egen","Upp","Ner","Upp och ner","Slumpvis","Spelordning","Delas av alla program som använder systemets chorus/delay, även program {0}.","Delas av alla program som använder systemets reverb, även program {0}.","Delas av alla program som använder systemets chorus/delay.","Delas av alla program som använder systemets reverb.","Program {0} använder inte den här: det har egen chorus/delay (läge: {1}). Att stänga av den här ändrar inget i det programmet.","Program {0} använder inte den här: det har egen reverb (läge: {1}). Att stänga av den här ändrar inget i det programmet.","Stäng av program {0}:s egen","Program {0}: chorus/delay av. Spara programmet för att behålla.","Program {0}: reverb av. Spara programmet för att behålla.","Låt program {0} använda den här","Spara programmet för att behålla","Detta program","System (alla program)","Använd effekt","Du redigerar systemeffekten, som delas av alla program inställda på System.","Du redigerar program {0}:s egen chorus/delay. Tryck på Spara för att behålla.","Du redigerar program {0}:s egen reverb. Tryck på Spara för att behålla.","Typ","Nivå","Skicka till reverb","Visa bara namngivna","Visa alla 20 platser","Typparametrar (råvärden)","Råvärden så som keytaren lagrar dem. Roland uppger inte vad varje plats är på AX-Edge, så namnen kanske inte stämmer exakt. Kontrollera genom att ändra något på keytaren och se vilket tal som rör sig.","Anslut keytaren (eller starta demon) för att se de globala inställningarna.","Chorus / Delay","Allmänt","Huvudstämning","Tonartsskifte","Systemtempo","Tempo från","Skalstämning","Brusreducering för mikrofon","Tröskel","Klaviatur","Anslagskurva","Kurvförskjutning","Halsknappar S1–S7","List, ribbon, ratt och pedal","Tryck","Dra i sidled","Tryck hårdare","Vrid","Polaritet","Om pedalen fungerar baklänges, byt polaritet.","Det här är systemets standard. Ett program kan ha egna i {0} › Kontroller.","Kanaler","Baskanal","Lager 1 använder den här kanalen. Lager 2 till 4 använder de tre följande.","Kanal programbyte","En annan enhet kan byta program på den här kanalen.","Programbyten","Ta emot programbyte","Ta emot bankval","Skicka programbyte","Skicka bankval","Extern klaviatur","Fjärrklaviatur","Slå på för att spela keytarens ljud från en annan MIDI-klaviatur.","Styrkällor","Fyra MIDI-kontroller som ljud och effekter kan reagera på.","Styrkälla","Kontroll {0}","Master-EQ","Dra en numrerad punkt i sidled för frekvens, upp eller ner för gain. Graferna visar inställningarna, inte ljudet live. Kurvorna är ungefärliga.","Graferna visar inställningarna, inte ljudet live. Kurvorna är ungefärliga.","Ingångsgain","Bas","Mellan","Diskant","Mellan {0}","Gain","Frekvens","Masterkompressor","Delning bas / mellan","Delning mellan / diskant","Gäller alla program.","Så behåller du dem efter omstart","Chorus-send","Reverb-send","Effekt","Effekt av/på","Inställningar: {0}","Thru: ingen effekt. Välj en effekttyp ovan.","Låt en kontroll styra effekten live. Källan är kontrollen (CC-nummer, bend, aftertouch eller systemets kontroller); Känsl. är hur långt den flyttar målet.","Känsl.","Realtidsstyrning","Lager","EQ","Kontroller","Lagersetup","EQ & komp.","Chorus & reverb","EQ är av","Nivå ut","Nivå in (dB)","Dämpning (dB)","starkt","Basband","Mellanband","Diskantband","Alla band","Ratio","Knä","Utgångsgain","Blandat","Banden skiljer sig i: {0}. Varje band behåller sitt värde tills du rör kontrollen, som då ställer alla tre.","Varje kontroll här ställer alla tre banden.","Justera bas, mellan och diskant tillsammans","Inställning från","Effekt för lager {0}","Tonens egen effekt (inbyggd i {0})","Thru (ingen effekt)","Programmets av/på ignoreras så länge ett lager använder tonens effekt. Stänger du av här byter lagret till Egen med effekten av.","Välj en effekttyp för lager {0} nedan","Inserteffekt (IFX)","{0} · lager {1}","{0} · inga lager skickas hit","{0} · från globala inställningar","{0} · programmets egen","Programmet använder systemets chorus/delay, så den här knappen är samma som i Globala inställningar och påverkar alla program inställda på System.","Programmet använder systemets reverb, så den här knappen är samma som i Globala inställningar och påverkar alla program inställda på System.","Programmet använder egen chorus/delay, så den i Globala inställningar påverkar det inte.","Programmet använder egen reverb, så den i Globala inställningar påverkar det inte.","Effekter i programmet","1 effekt är på. Vilken som helst av dem kan ge eko; stäng av dem du inte vill ha.","{0} effekter är på. Vilken som helst av dem kan ge eko; stäng av dem du inte vill ha.","Alla effekter i programmet är av.","{0} av/på","{0} · lager av","{0} till som inte används","{0}. Ett tryck på keytaren växlar effekten, så den kan komma tillbaka av sig själv (ändra i {1} › Kontroller).","Stäng av alla effekter","…och reverben också","Stäng av alla effekter och reverb","Delay, chorus och lagereffekter av. Reverben är kvar på.","Alla effekter av","Läs keytaren igen","Effekterna stämmer med keytaren","Uppdaterat från keytaren","Tonens effekt","Lagereffekt (MFX)","Effektkälla","Effekt för lager {0} av","Lagret spelar effekten som är inbyggd i tonen (ofta ett delay). Dess inställningar går inte att ändra, och keytaren ignorerar programmets effektknapp så länge den används. Stäng av den här, eller välj Egen för att välja en egen effekt.","En extra effekt som delas av lagren du skickar till den, efter varje lagers egen effekt.","Lager till IFX","Parameternamnen kommer från Rolands Parameter Guide. Keytarens display kan avrunda vissa värden lite annorlunda.","Bredd (Q)","Varje lager har en egen 3-bands EQ före effekterna. Dra en numrerad punkt i sidled för frekvens, upp eller ner för gain. Grafen visar inställningarna, inte ljudet live, och formen är ungefärlig.","Hold","Mönster","Notlängd","Gatetid","Oktavomfång","Shuffle","Mängd","På varje","Hastigheten följer tempot ({0} BPM, ställs in högst upp).","Lager med arpeggio","Bara lagren som är på här spelar arpeggiot; de andra spelar som vanligt.","Portamento","Knappen Portamento","Knappen Hold","Knappen Unison","Knappen Octave −","Knappen Octave +","Knappen Program −","Knappen Program +","Octave −","Octave +","Program −","Program +","Halsens baksida","Halsens framsida, nära tangenterna","Halsens framsida, nära spetsen","Den upphöjda listen på halsen. Tryck ner den.","Den platta remsan bredvid modulationslisten.","På halsens kant, bredvid Master Volume.","En pedal i PEDAL-uttaget.","Att trycka hårdare på tangenter du håller nere.","Låst: varje tryck slår av eller på. Tillfällig: på bara medan du håller.","Halsens framsida","Var kontrollerna sitter","Tryck på en del för att gå till dess inställning.","Följer Globala inställningar. Byt till Detta program för att ställa in det bara här.","Styrkällor 1–4","Används när Globala inställningar › MIDI › Styrkälla står på Program.","Ribbon, dra","Ribbon, tryck","Vilka lager som reagerar","Tänd: lagret reagerar på kontrollen. Aftertouch är att trycka hårdare på tangenter du håller nere.","Programbyte","Bankval","Poly-aftertouch","Kanal-aftertouch","Modulation","Expression","Skala","Grundton","MIDI ut (masterklaviatur)","Rösttilldelning","Röstreserv","Tangent- och anslagszon","Tangenter","Toning låg","Toning hög","Anslag min","Anslag max","Ansl.toning låg","Ansl.toning hög","Tar emot","Mindre vanliga inställningar för varje lager. Allt här sparas med programmet.","Namn","Inställning","Platta","{0} · {1}","{0} → {1}","{0} ({1})","och {0} ändringar till","Ångrade: {0}","Gjorde om: {0}","Källa: {0}","Läge: {0}","Kontroll {0}: känslighet","Kontroll {0}: mål","{0}: tröskel","{0}: ratio","{0}: attack","{0}: release","{0}: knä","{0}: utgångsgain","{0}: gain","{0}: frekvens","{0}: bredd","Skalstämning {0}","Mottagning: {0}","Röstreserv lager {0}","EQ för lager {0}","Ribbondrag","Pedalpolaritet","Använd tonens effekt","Skalans grundton","Vibratohastighet","Vibratodjup","Vibratofördröjning","Lägsta tangent","Högsta tangent","Anslagstoning låg","Anslagstoning hög","Volymratt","MIDI ut","MIDI ut: {0}","Av/på","Shuffle på varje","Brusreducering","Anslagskurvans förskjutning","Global chorus/delay","Global reverb","Inserteffekt","Chorus/delay","Ratt","Knappar","Bara lager {0} spelar. Tryck på Solo igen för att höra alla.","Hör bara det här lagret. Sparas inte.","Röst på alla lager","Kopiera lager {0} till lager {1}","Lager {0} kopierat till lager {1}","Kopierat","Läser fortfarande programnamn. Försök igen strax.","Säkerhetskopieringen avbröts","Säkerhetskopian sparad","Säkerhetskopian sparad, men {0} poster svarade inte","Det här skriver över {0} på keytaren med säkerhetskopian från {1}. Det går inte att ångra utan en annan kopia. Fortsätta?","1 program","{0} program","de globala inställningarna","Återställningen stoppades halvvägs","Återställningen klar","Ladda ”{0}”","”{0}” laddat. Tryck på Spara för att behålla det i program {1}.","Återställa program {0} till hur det var före din senaste sparning ({1})?","Program {0} återställt","Använder den simulerade keytaren (demoläge).","Den här webbläsaren saknar Web MIDI.","Öppna editorn i Google Chrome eller Microsoft Edge.","MIDI-åtkomst tillåten (med SysEx).","MIDI-åtkomst blockerades.","Klicka på ikonen till höger i adressfältet, tillåt MIDI-enheter och ladda om sidan.","Inga MIDI-enheter alls.","Kontrollera USB-kabeln och att keytaren är på. Prova en annan USB-port eller kabel (vissa laddar bara). För Bluetooth, parkoppla först i Ljud-MIDI-inställningar › MIDI-studio › Bluetooth.","MIDI-portar: {0} / {1}.","inga ingångar","inga utgångar","Ingen port heter AX-Edge. Om keytaren visas under ett annat namn, välj det ovan i anslutningsinställningarna.","Ingen in- eller utgångsport vald för keytaren.","Välj AX-Edge-portarna ovan i anslutningsinställningarna.","Använder ingången ”{0}” och utgången ”{1}”.","Det här ser ut som en Bluetooth-anslutning.","MIDI via Bluetooth fungerar men är långsammare: säkerhetskopior tar längre tid. USB är bäst för stora jobb.","Keytaren svarade på identitetsfrågan (Roland, enhets-ID {0}).","Inget svar på MIDI-identitetsfrågan.","Inget problem i sig om nästa test går bra.","Keytaren svarar inte på editorns frågor (SysEx).","Kontrollera enhets-ID i anslutningsinställningarna (standard 17). Se till att ingen annan app (Rolands editor, en DAW) håller porten. Stäng av och slå på keytaren.","Keytaren svarar på editorns frågor (modell-ID {0}, enhets-ID {1}).","Tur och retur: cirka {0} ms per fråga.","Lite långsamt. Det kan bero på Bluetooth eller en USB-hubb; det går ändå att redigera.","Anslutningen fungerar, men editorn har inte anslutit klart.","Tryck på Anslut igen.","Kanal för programbyte på keytaren: {0}.","När den är av kan Bank Select + Program Change och MIDI Link inte byta program.","Keytaren tar emot programbyte och bankval.","Keytaren ignorerar: {0}.","programbyte och bankval","programbyte","Editorn byter fortfarande program via SysEx, men MIDI Link och läget ”Bank Select + Program Change” behöver dessa på.","Slå på dem","Editorn skickar programbyten på kanal {0}, men keytaren lyssnar på kanal {1}.","Använd kanal {0}","Alla tester klara.","Anslutning","Tips","Kopia","Val","MIDI-logg","Kopiera resultat","Testar…","Tar reda på varför keytaren inte pratar med editorn och hur du löser det.","Tips","Inga träffar. Prova ett annat ord, som ”eko” eller ”stämning”.","Anslut keytaren eller starta demon först","Den här webbläsaren kan inte hålla skärmen på här","Tema","Mörkt","Hög kontrast","Som enheten","Språk","Appens språk","Namn som är tryckta på keytaren eller visas på dess display är kvar på engelska.","Utseende","Som enheten följer telefonens eller datorns ljusa eller mörka läge.","Minska rörelse","Stänger av glidningar, toningar och skakningar.","Spela och redigera","Håll skärmen på","Hindrar skärmen från att släckas medan editorn är öppen. Drar mer batteri.","Starta på","Skärmen som öppnas efter anslutning.","Byte med osparade ändringar","Vad som händer när du väljer ett annat program innan du sparat.","Fråga mig","Kasta dem","Pilarna stegar genom","Knapparna ‹ › bredvid programnamnet.","Alla program","Favoriter","Mellan-C kallas","Märken numrerar oktaver olika. Roland använder C4.","Vibration","En kort vibration vid varningar.","Valen återställda","Återställ val","Valen stannar på den här enheten. De ändrar aldrig keytaren.","EZ Edge Editor är en fristående app. Den är inte gjord, godkänd eller understödd av Roland Corporation. Roland och AX-Edge är varumärken som tillhör Roland Corporation.","Läser… {0}","Återställer… {0}","Avbryt","Säkerhetskopiera hela keytaren","Säkerhetskopiera","Läser alla 320 program, dina användartoner och de globala inställningarna till en fil, tillsammans med dina favoriter och låtlistor. Gör det innan du sparar något på den riktiga keytaren. Tar några minuter via USB.","Senaste säkerhetskopia: {0}","{0} misslyckades","Ingen säkerhetskopia ännu.","Filen är inte en säkerhetskopia från Edge Editor","Öppna säkerhetskopia…","Det finns ingen säkerhetskopia i webbläsaren","Använd senaste kopian","Återställ från kopia","Säkerhetskopia från {0}: {1}.","Programfil från {0}: {1}.","{0} + globala inställningar","Ladda i editorn","Ett program","Laddar det i program {0} i editorn så att du kan lyssna först. Inget skrivs förrän du trycker på Spara.","Återställ allt","Bara program","Bara globala inställningar","Exportera programmet","Ångra senaste sparning (program {0}, {1})","Ångra senaste sparning","Exportera sparar programmet du redigerar i en fil som du kan dela eller ladda senare. Ångra senaste sparning lägger tillbaka det som fanns i programmet före din senaste sparning.","Allt","Ändringar","Från keytaren","Noter & CC","Fortsätt","Pausa","Rensa","Inget ännu. Meddelanden mellan editorn och keytaren visas här.","Program {0} har osparade ändringar. Spara dem innan du går till {1}?","Vibratohastighet","Tonhöjd (halvtoner)","Filter","Rymd","Form","Vibrato","Tonhöjd","Mix","Inte tillgängligt","Anslut keytaren (eller starta demon) för att spela med dess ljud.","Aktiva","Programlista","Effekt för lager {0}: {1}","{0}: exakt värde","Inte tillgängligt på det här lagret","{0} till {1}","X (vänster–höger)","Y (ner–upp)","Plattans ändringar ångrade","Återställ ljud","Behålls som ändring. Tryck på Spara för att lagra.","Behåll","Fjädra tillbaka när du släpper","Tips: för att lägga effektinställningar på plattan, sätt lagrets effekt på Egen i Ljud › Effekter.","Dra på plattan medan du spelar, eller tryck på ett tal för exakta värden. Ändringarna hörs direkt och försvinner när du byter program, om du inte trycker på Behåll.","Ändringarna kastade","Finjustera","Skriv ett värde","Ett steg ner","Ett steg upp","Återställ","Sök igen","Ratten Assignable Control","Ratten Master Volume","Kanal {0}","Mål {0}","Liksvävande","Ren dur","Ren moll","Pytagoreisk","Medelton","Arabisk","Anslut keytaren till datorn med en USB-kabel, slå på den och klicka på \u003cb>Anslut keytar\u003c/b>.\u003cbr>När webbläsaren frågar om MIDI-enheter, välj Tillåt.","Ingen MIDI-port för AX-Edge hittades. Kontrollera USB-kabeln och att keytaren är på, eller välj portarna i \u003cb>Verktyg › Anslutning\u003c/b>.\u003cbr>(Använder du Bluetooth? Följ först stegen under \u003cb>Anslut via Bluetooth på en Mac\u003c/b>.)","Anslut via Bluetooth på en Mac","Använd en USB-kabel i Windows.","Hjälp och integritet","En fristående editor, inte gjord eller godkänd av Roland Corporation.","Välj den simulerade keytaren för att se dig omkring.","Stäng EZ Edge Editor på din iPhone eller iPad så att den inte upptar keytarens Bluetooth.","Tryck på MENU/WRITE på keytaren, välj SYSTEM och ställ Bluetooth på ON.","Öppna \u003cb>Ljud-MIDI-inställningar\u003c/b> på Macen och välj \u003cb>Fönster › Visa MIDI-studio\u003c/b>.","Klicka på \u003cb>Konfigurera Bluetooth\u003c/b> i verktygsfältet och sedan på \u003cb>Anslut\u003c/b> bredvid keytaren.","Gå tillbaka till den här sidan i Chrome eller Edge och klicka på \u003cb>Anslut keytar\u003c/b>.","På iPhone eller iPad använder du \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">gratisappen\u003c/a>.","Webbläsare på iPhone och iPad kommer inte åt MIDI-enheter. Hämta \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">gratisappen\u003c/a> för att redigera en riktig keytar här. Den simulerade keytaren fungerar i den här webbläsaren.","Den här webbläsaren kommer inte åt MIDI-enheter. Öppna sidan i \u003cb>Google Chrome\u003c/b> eller \u003cb>Microsoft Edge\u003c/b> för att ansluta din keytar. Den simulerade keytaren fungerar i alla webbläsare.","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Använd porten USB COMPUTER. Ingen drivrutin behövs. Det är snabbast för säkerhetskopior.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>Tryck på MENU/WRITE på keytaren, välj SYSTEM och ställ Bluetooth på ON. På en Mac parkopplar du i Ljud-MIDI-inställningar › MIDI-studio › Bluetooth. På iPhone eller iPad parkopplar du i appen EZ Edge Editor.\u003c/dd>\u003c/dl> \u003cp>Båda skickar bara MIDI, inte ljud. För att höra keytaren behöver du fortfarande hörlurar, en förstärkare eller en mixer.\u003c/p>","Använda appen","Genvägar värda att kunna","\u003cdl>\u003cdt>Fina steg\u003c/dt>\u003cdd>Tryck på talet bredvid ett reglage för knapparna − och +. Håll en nere för att fortsätta. Under Spela kan du också skriva ett värde.\u003c/dd> \u003cdt>Solo\u003c/dt>\u003cdd>Spelar bara ett lager medan du jobbar med det. Sparas aldrig.\u003c/dd> \u003cdt>A/B\u003c/dt>\u003cdd>Växlar mellan dina ändringar och den sparade versionen så att du kan jämföra.\u003c/dd> \u003cdt>Favoriter\u003c/dt>\u003cdd>Tryck på stjärnan bredvid ett programnamn. Öppna Favoriter i programlistan för att låta pilarna ‹ › bara stega genom dem.\u003c/dd> \u003cdt>Hängande ton\u003c/dt>\u003cdd>Stoppa alla toner finns på skärmen Spela och i Verktyg › Anslutning.\u003c/dd>\u003c/dl>","Öppna lagren","Kontroller på halsen","Knapparna S1 till S7","\u003cp>De sju knapparna på halsen är numrerade S1 till S7. Så här fungerar de om du inte ändrar dem:\u003c/p> \u003cdl>\u003cdt>S1\u003c/dt>\u003cdd>\u003cb>Portamento.\u003c/b> Tonerna glider in i varandra. Ett tryck slår på, ett till slår av.\u003c/dd> \u003cdt>S2\u003c/dt>\u003cdd>\u003cb>Hold.\u003c/b> Tonerna klingar så länge du håller, som sustainpedalen på ett piano.\u003c/dd> \u003cdt>S3\u003c/dt>\u003cdd>\u003cb>Unison.\u003c/b> Gör lager 1 fetare genom att stapla lätt ostämda kopior.\u003c/dd> \u003cdt>S4, S5\u003c/dt>\u003cdd>\u003cb>Octave − och +.\u003c/b> Upp till 3 oktaver åt varje håll. Tryck på båda samtidigt för att gå tillbaka till normalt.\u003c/dd> \u003cdt>S6, S7\u003c/dt>\u003cdd>\u003cb>Program − och +.\u003c/b> Föregående eller nästa program. Med Favorite på stegar de genom dina favoriter.\u003c/dd>\u003c/dl> \u003cp>S1 till S3 sitter på halsens baksida, under fingrarna. S4 till S7 sitter på framsidan.\u003c/p>","Se knapparnas inställningar","Modulationslist och ribbon","\u003cdl>\u003cdt>List\u003c/dt>\u003cdd>Den upphöjda listen. Tryck ner den, hårdare för mer. Normalt lägger den till vibrato.\u003c/dd> \u003cdt>Ribbon\u003c/dt>\u003cdd>Den platta remsan bredvid listen. Den känner två saker: att du \u003cb>drar\u003c/b> åt vänster eller höger, vilket normalt böjer tonhöjden, och att du \u003cb>trycker\u003c/b> hårdare, vilket normalt lägger till vibrato.\u003c/dd>\u003c/dl> \u003cp>Ribbonens två rörelser har skilda inställningar. Om du böjer tonen av misstag när du bara vill trycka, sätt \u003cb>Dra i sidled\u003c/b> på Av.\u003c/p>","Se inställningar för list och ribbon","Ratt och pedal","\u003cp>Ratten \u003cb>Assignable Control\u003c/b> sitter på halsens kant, bredvid Master Volume. Du väljer vad den gör. Ett vanligt val är Cutoff (CC74), som gör ljudet mörkare.\u003c/p> \u003cp>Ratten fjädrar inte tillbaka. Om ett program låter dovt eller konstigt, kolla om ratten står uppvriden och vrid tillbaka den till 0.\u003c/p> \u003cp>En \u003cb>pedal\u003c/b> i PEDAL-uttaget kan göra samma saker. Om den fungerar baklänges, byt polaritet.\u003c/p>","Se rattens inställning","Se pedalens inställning","Ändra vad en kontroll gör","\u003col>\u003cli>Öppna \u003cb>Globalt › Kontroller\u003c/b> och tryck på kontrollen i ritningen.\u003c/li>\u003cli>Välj en funktion i menyn.\u003c/li>\u003cli>För en knapp väljer du också hur den beter sig. \u003cb>Låst\u003c/b> slås på med ett tryck och av med nästa. \u003cb>Tillfällig\u003c/b> är på bara medan du håller.\u003c/li>\u003cli>Spela och prova. Blir det inte rätt finns ångra högst upp på skärmen.\u003c/li>\u003c/ol> \u003cp>Namn med CC-nummer, som Cutoff (CC74), är MIDI-standard. De andra, som Taptempo eller Chorus av/på, är inbyggda i keytaren.\u003c/p>","Öppna globala kontroller","Ett program, eller alla","\u003cp>Varje kontroll kan hämta sin funktion från ett av två ställen:\u003c/p> \u003cdl>\u003cdt>System\u003c/dt>\u003cdd>Inställningen i \u003cb>Globalt › Kontroller\u003c/b>, som delas av alla program som använder den.\u003c/dd>\u003cdt>Detta program\u003c/dt>\u003cdd>En inställning i programmet som bara gäller medan det är valt.\u003c/dd>\u003c/dl> \u003cp>Du väljer med omkopplaren på varje kort i \u003cb>{P} › Kontroller\u003c/b>. Om du ändrar en kontroll i Globalt och inget händer använder programmet troligen sin egen.\u003c/p>","Öppna programmets kontroller","När en kontroll inte gör något","\u003cp>Kontrollera i den här ordningen:\u003c/p> \u003col>\u003cli>\u003cb>Funktionen.\u003c/b> Den kan stå på Av.\u003c/li>\u003cli>\u003cb>Varifrån funktionen kommer.\u003c/b> Programmet kan använda sin egen inställning i stället för den globala.\u003c/li>\u003cli>\u003cb>Vilka lager som reagerar.\u003c/b> Varje lager kan ignorera varje kontroll. Tända rutor betyder att lagret reagerar.\u003c/li>\u003cli>\u003cb>Själva ljudet.\u003c/b> Vissa toner reagerar lite eller inte alls på en kontroll. Jämför med ett annat program.\u003c/li>\u003c/ol>","Se vilka lager som reagerar","Så fungerar keytaren","Program, lager och toner","\u003cdl>\u003cdt>Tone\u003c/dt>\u003cdd>Ett enskilt ljud, till exempel ett saw lead.\u003c/dd>\u003cdt>Lager\u003c/dt>\u003cdd>En plats som spelar en tone, med egen nivå, pan och tangentomfång. Rolands manual kallar det part.\u003c/dd>\u003cdt>Program\u003c/dt>\u003cdd>Alla lager tillsammans, plus effekter, arpeggio och kontroller. Det är det du väljer på keytaren.\u003c/dd>\u003c/dl> \u003cp>Det finns 320 program: tio kategorier med 32 i varje.\u003c/p>","Vad som sparas, och var","\u003cp>\u003cb>Programändringar\u003c/b> hörs direkt men försvinner när du byter program eller stänger av keytaren, om du inte trycker på \u003cb>Spara\u003c/b>. Att spara ersätter det som fanns i programmet.\u003c/p> \u003cp>\u003cb>Globala ändringar\u003c/b> gäller också direkt, och Spara omfattar dem inte. Använd keytarens egna knappar för att behålla dem efter omstart:\u003c/p> \u003col>\u003cli>Tryck på MENU/WRITE, välj SYSTEM och tryck på ENTER.\u003c/li>\u003cli>Håll SHIFT och tryck på MENU/WRITE.\u003c/li>\u003cli>Tryck på ENTER för att bekräfta.\u003c/li>\u003c/ol> \u003cp>För chorus, reverb, master-EQ och kompressor väljer du SYSTEM EFFECT i steg 1.\u003c/p>","Öppna Kopia","Anslut via USB eller Bluetooth","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>Använd porten USB COMPUTER. Ingen drivrutin behövs. Det är snabbast för säkerhetskopior.\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>Tryck på MENU/WRITE på keytaren, välj SYSTEM och ställ Bluetooth på ON. Parkoppla sedan i appen, inte i telefonens Bluetooth-inställningar.\u003c/dd>\u003c/dl> \u003cp>Båda skickar bara MIDI, inte ljud. För att höra keytaren behöver du fortfarande hörlurar, en förstärkare eller en mixer.\u003c/p>","Öppna Anslutning","Använda med annan MIDI-utrustning","\u003cul>\u003cli>\u003cb>Lagrens kanaler.\u003c/b> Lager 1 till 4 använder fyra kanaler i rad, med början på Baskanalen. Är den 1 ligger lager 1 på kanal 1, lager 2 på kanal 2 och så vidare.\u003c/li> \u003cli>\u003cb>Byta program från en annan enhet.\u003c/b> Keytaren lyssnar på sin kanal för programbyte. Sätt den på Av för att ignorera dem.\u003c/li> \u003cli>\u003cb>Spela en annan synth.\u003c/b> Öppna MIDI ut för ett lager i {P} › Lagersetup och sätt Skicka på MKB (masterklaviatur). Lagret styr då den andra enheten, med egen kanal, bank och program.\u003c/li>\u003c/ul>","Öppna MIDI-inställningar","Öppna Lagersetup","Vocoder och mikrofon","\u003col>\u003cli>Anslut en \u003cb>dynamisk\u003c/b> mikrofon till MIC INPUT på keytaren. Kondensatormikrofoner stöds inte.\u003c/li>\u003cli>Ställ volymratten MIC INPUT ungefär i mitten.\u003c/li>\u003cli>Välj ett program i kategorin Vocoder/Voice. Namn som börjar med ”Voc:” är klara att använda.\u003c/li>\u003cli>Håll ner tangenter och prata eller sjung. Tangenterna bestämmer tonhöjden.\u003c/li>\u003c/ol> \u003cp>Om den tar upp rummet runt dig, slå på brusreduceringen för mikrofon i Globalt › Allmänt.\u003c/p>","Öppna Vocoder","Öppna brusreducering","Praktiska knappar på keytaren","\u003cdl>\u003cdt>Lås\u003c/dt>\u003cdd>Håll LOCK tills den lyser. Panelens knappar slutar fungera så att du inte byter ljud av misstag. Halsen fungerar fortfarande. Håll igen för att låsa upp.\u003c/dd> \u003cdt>Favoriter\u003c/dt>\u003cdd>Håll FAVORITE ON och tryck på 0 till 9 för att lagra det aktuella programmet. Slå sedan på FAVORITE och tryck på siffran.\u003c/dd> \u003cdt>Batteri\u003c/dt>\u003cdd>Håll SHIFT och tryck på FAVORITE BANK för att se laddningen.\u003c/dd> \u003cdt>Automatisk avstängning\u003c/dt>\u003cdd>Keytaren kan stänga av sig själv när du slutar spela. Ändra det i MENU › SYSTEM › Auto Off.\u003c/dd>\u003c/dl>","Alla 320 program, sorterade efter kategori. Välj ett så byter keytaren till det. Stjärnmärk dem du använder mest.","Forma programmet du valt: fem lager med var sin tone, plus effekter, EQ, arpeggio och vocoder.","Du hör varje ändring direkt, men den stannar på keytaren först när du trycker på Spara. Ångra och gör om finns högst upp på skärmen.","Dra på plattan för att ändra två inställningar samtidigt medan du spelar, eller tryck på ett tal under den för exakta värden. Pilarna högst upp byter program.","Inställningar för hela keytaren: stämning, master-EQ, delad reverb, kontroller och MIDI.","Säkerhetskopiera keytaren här innan du sparar över något. Tipsen förklarar vad rattar och knappar gör och hittar alla inställningar. Anslutningstestet hjälper om det inte går att ansluta.","Kontrollera USB-kabeln och att keytaren är på. Prova en annan USB-port eller kabel (vissa laddar bara). För Bluetooth på en Mac, parkoppla först i Ljud-MIDI-inställningar › MIDI-studio › Bluetooth.","1/16","1/8","Kontroll {0}: källa","Simulerad AX-Edge","Ljust","Ordna program","Byt plats","Infoga","”{0}” är valt. Tryck där det ska hamna.","Tryck på två program för att byta plats på dem. Eller dra ett i handtaget.","Tryck på ett program och sedan på platsen det ska kopieras till.","Tryck på ett program och sedan på dess nya plats. De däremellan flyttas.","{0} platser ändras. Inget är skrivet än.","Skriv till keytaren","Ångra senaste ordning","Skriver till keytaren. Låt den vara på.","Lämna utan att skriva?","Den nya ordningen har inte skickats till keytaren än.","Lämna","Fortsätt ordna","Spara eller släng ändringarna i det här programmet först","Skriva den nya ordningen?","{0} program på keytaren skrivs över. Favoriter och låtlistor följer sina program. Du kan ångra efteråt.","Keytaren slutade svara. Inget ändrades.","Ny ordning skriven och kontrollerad","Allt bekräftades inte","Keytaren bekräftade inte dessa program: {0}. Kontrollera dem, eller öppna Ordna igen och tryck på Ångra senaste ordning.","{0} program får tillbaka det de hade {1}. Ändringar som sparats i dem sedan dess försvinner.","Keytaren bekräftade inte allt. Prova Ångra senaste ordning igen.","Programmen är tillbaka där de var","Lista","Ny låtlista…","Ny låtlista","Lägg till program","Alternativ för låtlistan","Byt namn","Ta bort låtlistan","‹ › pilarna stegar genom den här listan","Pilarna stegar genom den här listan","Ta bort","Låtlistan är tom. Tryck på Lägg till program och sedan på de du vill ha, i den ordning du spelar dem.","Det är det enda programmet i låtlistan","Tillagt i ”{0}”","Användartoner","Redigera tone…","Redigera tone","Läser användartoner…","Importera från ZENOLOGY…","Läs igen","Ångra senast sparade tone","{0} av 256 platser används","Inga användartoner än. Importera några, eller gör en med Redigera tone i ett lagers Mer-meny.","Keytaren skickade inte sina användartoner","Användartone {0} får tillbaka det den hade tidigare.","Användartone {0} återställd","Keytaren bekräftade inte tonen. Titta i MIDI-loggen.","Keytaren skickade inte den här tonen. Försök igen.","Läser tonen…","Tonens namn","Behålla ändringarna i den här tonen?","De försvinner när du väljer ett annat program, om du inte sparar dem som en användartone.","Spara som användartone…","Fortsätt redigera","Spara tone","Keytaren har 256 platser för dina egna toner. Alla program kan använda dem.","Tom","Spara som användartone {0}","Ersätt användartone {0}","Ersätta den här tonen?","Ersätt","Användartone {0} innehåller ”{1}”. Program som använder den spelar då det nya ljudet.","Sparar…","Sparad som användartone {0}. Spara även programmet så att lagret fortsätter använda den.","Importera toner","Från:","Sök toner…","Välj alla","Välj inga","Lyssna","Stoppa","Lyssna spelar en tone på lager {0} tillfälligt, utan att spara den.","Importera 1 tone","Importera {0} toner","Importerar… {0}","Bara {0} användarplatser är lediga.","{0} användarplatser är lediga. Importerade toner hamnar i de första.","Kan inte användas på AX-Edge","Använder en expansionsvåg, kan låta annorlunda","Det är inte en ZENOLOGY-tonfil (.svz eller .bin)","Det finns inga toner i filen","{0} toner kunde inte bekräftas. Kontrollera dem innan du spelar.","{0} toner importerade till användartonerna","Tonen importerad till användartonerna","1 användartone","{0} användartoner","{0} program + {1} användartoner","Bara användartoner","Återställningen klar, men {0} poster kunde inte bekräftas","Datatabeller för toner och ZENOLOGY: ax-edge-editor av Kryštof Andráš, © 2026, används under MIT-licensen.","Sök vågor…","Vågbank","Läser listan med vågor…","Keytaren skickade inte sina vågnamn. Välj en våg efter nummer.","Vågnummer","Partial","Partial {0}","Partialer {0}","Partial {0} på/av","Nivå för partial {0}","Den här partialen formar partial {0}, så vissa av dess egna inställningar har ingen effekt. Ändra det i Hela tonen.","Kopiera, byt eller återställ den här partialen","Kopiera till","Fler inställningar","Våg","Styrning","Hela tonen","Tonhöjdsenvelop","Filterenvelop","Nivåenvelop","tangent släppt","En LFO rör en inställning upp och ner av sig själv: vibrato, wah eller tremolo.","Stegkurvor","Steg {0}","Steg","Dra i hörnen. Vänster till höger är tangenterna, nedifrån och upp hur hårt de spelas.","Alla partialer","Låt en kontroll röra den här partialen medan du spelar. Varje källa kan röra upp till fyra inställningar.","Kombinera partialer","Den andra partialen i ett par kan forma den första för metalliska eller hårdare ljud.","Lagret spelar sin egen effekt, inte tonens, så ändringar här hörs inte.","Använd tonens effekt","Partialer med utgång MFX går genom den här effekten.","Sågtand","Fyrkant","Triangel","Sinus","Ramp","Triangel {0}","Sinus {0}","Lågpass","Lågpass {0}","Bandpass","Högpass","Topp","Såg upp","Såg ner","Trapets","Sample & hold","Kaos","Vintagesinus","Sync","Ring","Korsmod","Korsmod {0}","Under","Över","Båda sidor","Alla tangenter","Kategori","Notprioritet","Sträckt stämning","Analog känsla","Unisonröster","Unisonförstämning","Intervall för legatoomstart","Glideläge","Glidetyp","Glide börjar från","Glidekurva","Bend upp, fin","Bend ner, fin","Softpedal, nivå","Softpedal, klang","Enkel envelop (ADSR)","Ringnivå","Korsmoddjup","Lås oscillatorfas","Växla partialer med anslag","Toningskurva","Källa","Våggrupp","Våg (vänster)","Våg (höger)","Vågform","Invertera våg","Syncvåg","Vågförstärkning","Pulsbredd","Pulsbredd via LFO","Förstämning","Tangentklick","Fyllighet","Oscillatornivå","FXM (frekvensmodulering)","FXM-färg","FXM-djup","Notfördröjning, läge","Notfördröjning följer tempot","Notfördröjning","Vågen följer tempot","Slumpad tonhöjd","Följ tangenterna","Mängd vibrato","Stereoförstämning","Mängd envelop","Mängd envelop, fin","Envelop via anslag","Attack via anslag","Release via anslag","Enveloptiden följer tangenterna","Envelopens anslagskurva","Envelopläge","LFO startar om envelopen","Tid {0}","Nivå {0}","Startnivå","Slutnivå","Sustain","Filtermodell","Filtertyp","VCF-typ","Lutning","Lågskärning","Cutoff","Cutoff via anslag","Följ tangenterna från","Resonans via anslag","Nivå via anslag","Nivå över tangenterna","Från tangent","Riktning","Panorering följer tangenterna","Slumpad panorering","Växlande panorering","Stereobredd","Följ tempot","Hastighet","Hastighetsvariation","Förskjutning","Fördröjning","Fördröjningen följer tangenterna","Toningsläge","Toningstid","Starta om vid varje tangent","Till tonhöjd","Till filter","Till nivå","Till panorering","Startfas","Förstärkning bas","Förstärkning mellan","Förstärkning diskant","Frekvens bas","Frekvens mellan","Frekvens diskant","Bredd mellan","Klinga fritt ovanför tangent","Fri utklingning","Redamper","Mål","Koppla ihop LFO:er","Tonhöjdsdrift","Driftcykel","Skick (åldrande)","Tonhöjdsfall","Korrigering av filterförstärkning","Gör egna toner","\u003col>\u003cli>Öppna \u003cb>Mer\u003c/b> på ett lager och tryck på \u003cb>Redigera tone…\u003c/b>\u003c/li>\u003cli>En tone blandar upp till fyra \u003cb>partialer\u003c/b>. Välj en, välj dess våg och forma den med Filter och Nivå. Du hör varje ändring direkt.\u003c/li>\u003cli>Tryck på \u003cb>Spara\u003c/b> och välj en plats. Keytaren har 256 för dina egna toner.\u003c/li>\u003cli>Spara även programmet så att lagret fortsätter använda den nya tonen.\u003c/li>\u003c/ol> \u003cp>Dina toner finns under \u003cb>Användartoner\u003c/b> i tonlistan. Där kan du också importera toner gjorda i Rolands ZENOLOGY (.svz- och .bin-filer).\u003c/p>","Ordna program och gör låtlistor","\u003cdl>\u003cdt>Ordna\u003c/dt>\u003cdd>Med knappen med två pilar ovanför programlistan kan du byta plats på, kopiera eller flytta program. Inget skrivs förrän du trycker på Skriv till keytaren, och du kan ångra efteråt.\u003c/dd> \u003cdt>Låtlistor\u003c/dt>\u003cdd>Öppna Favoriter i programlistan och välj Ny låtlista… i menyn. Lägg till program i den ordning du spelar dem, så stegar pilarna ‹ › genom dem.\u003c/dd>\u003c/dl>","Öppna programlistan","EZ Edge Editor är öppen källkod under MIT-licensen. Källkod: github.com/jetpackjuggler/ez-edge-editor","Lägg till toner gjorda i Rolands ZENOLOGY (.svz- eller .bin-filer). Du väljer vilka som ska importeras och kan lyssna på dem först.","Skapa en fil med funktionen Export for Hardware i ZENOLOGY. Ljud gjorda med en Model Expansion kan inte exporteras.","Välj en fil…","Prova exempeltoner","Exempeltoner","Öppna tonlistan på ett lager och välj Användartoner för att spela en.","Enkelt läge","Spela, Ljud och Globalt visar bara några stora reglage och knappar. Inget försvinner: stäng av det för att se allt igen.","Enkelt läge är av. Det finns i Verktyg › Val.","Visa alla reglage","Börja om","Överraska mig","TANGENTKÄNSLA","Lätt låter starkt vid mjukt anslag. Tung kräver ett fastare.","Stämning","Det här ersätter en annan effekt i programmet. Ångra tar tillbaka den.","Några stora reglage för programmet du valt. Överraska mig hoppar till ett slumpat program och blandar om ljudet. Ångra tar dig tillbaka.","Dra på plattan för att ändra ljudet medan du spelar.","Transponering, stämning och tangentkänsla för hela keytaren.","Hastighet","Oktaver","Fortsätter spela när du släpper.","En av programmets Tones spelar också fördröjda toner. Det är av tills du byter program.","Installera appen","Öppnas i helskärm från en egen ikon och fungerar utan internet.","Öppna webbläsarens meny och välj \u003cb>Lägg till på startskärmen\u003c/b> eller \u003cb>Installera appen\u003c/b>.","Anslut keytaren till telefonen eller surfplattan med en USB-kabel, slå på den och tryck på \u003cb>Anslut keytar\u003c/b>.\u003cbr>Du kan behöva en USB-C-adapter. När webbläsaren frågar om MIDI-enheter, välj Tillåt.","Installerad. Öppna den från ikonen.","Ingen MIDI-port för AX-Edge hittades. Kontrollera USB-kabeln och att keytaren är på, eller välj portarna i \u003cb>Verktyg › Anslutning\u003c/b>."]</script>
<script type="application/json" id="lang-ja">["プログラム","取り消す","取り消す (⌘Z)","やり直す","やり直す (⇧⌘Z)","ほかのMIDI機器のプリセット切り替えに追従","接続、バックアップ、MIDIログ","Bluetoothペアリング","保存","▶ デモ","接続","未接続","プログラムを検索…","すべて","★ お気に入り","カテゴリーへ移動","AX-Edgeを接続","USBケーブルでこのMacにつなぎ、\u003cb>接続\u003c/b>をクリックしてください。\u003cbr>ChromeがMIDIへのアクセスを確認するので、許可してください。","本体の電源を入れ、\u003cb>Bluetoothでペアリング\u003c/b>をタップして、一覧からAX-Edgeを選んでください。\u003cbr>その後は自動で接続します。","Bluetoothでペアリング","本体を接続","▶ 仮想の本体で試す","演奏","プログラム","グローバル設定","前のプログラム","次のプログラム","プログラム {0}","お気に入りに追加","お気に入りから削除","プログラムを読み込み中","保存版と編集版を比較:クリックすると保存版、もう一度クリックすると編集版に戻ります","変更を破棄して、本体からこのプログラムを読み込み直す","元に戻す","プログラムに保存","音量","テンポ","ヒント:トーン名をクリックすると音色を選べます。変更はすぐ本体の音に反映されます。","トーンを選択","1,296トーンを検索…(例:saw lead、piano、pad)","完了","閉じる","ほかのMIDI機器(ペダルボード、アンプモデラー、DAWなど)がプリセットを切り替えると、本体のプログラムも一緒に切り替わります。","有効","受信する機器","チャンネル","モード","同じ番号(+オフセット)","個別に割り当て","受信プリセット N →","本体のプログラム N +","受信プリセット(1–128)","本体のプログラム","+ 行を追加","テスト(デモ)","ペダルから送ったことにするプリセット","送信","最後に受信","ツール","AX-Edge入力","AX-Edge出力","接続テスト","近くのBluetooth MIDI機器の一覧を開きます。","MIDI Linkの設定","ほかのMIDI機器から本体のプログラムを切り替えられます。","現在:","オン","音が鳴りやまないとき","すべての音を止める","鳴り続けている音を止めます。","詳細","デバイスID","初期値は17(10H)。接続時に自動検出します。","モデルID","00 00 00 52(初期値)","00 00 77(代替)","プログラムの切り替え方法","SysEx(Setupブロック)","PCチャンネル","本体からプログラム名を読み直す","仮想の本体をリセット","デモでの保存内容はこのブラウザに残ります。","設定やヒントを検索…","設定やヒントを検索","ツアーをもう一度見る","生データを表示","\u003cb style=\"color:var(--accent)\">デモ\u003c/b> · 音はおおよその再現で、実際のAX-Edgeとは異なります · マウスまたはA–Lキーで演奏(Z/X=オクターブ)","‹ oct","oct ›","スキップ","次へ","未保存の変更","保存して切り替え","変更を破棄","このまま続ける","サウンド","グローバル","このブラウザはWeb MIDIに対応していません。\u003cb>Google Chrome\u003c/b>またはEdgeでこのファイルを開いてください。","MIDIへのアクセスがブロックされました({0})。アドレスバーのアイコンをクリックしてMIDIを許可し、もう一度お試しください。","本体との接続が切れました","AX-Edgeが見つかりません","まだ接続されていません。\u003cb>Bluetoothでペアリング\u003c/b>をタップしてAX-Edgeを選び、ここに戻ってください。","AX-EdgeのMIDIポートが見つかりません。USBケーブルと本体の電源を確認するか、\u003cb>ツール › 接続\u003c/b>でポートを選んでください。\u003cbr>(Bluetoothの場合は、先に\u003ci>Audio MIDI設定 → MIDIスタジオ → Bluetooth\u003c/i>でペアリングしてください。)","本体と通信中…","本体が応答しません","本体は接続されていますが、エディターに応答しませんでした。","接続テストを実行","デモ · {0}","仮想の本体","接続済み:{0}","未保存の変更は失われました:本体側でプログラムが切り替わりました","先に本体を接続してください","すべての音を止めました","本体が応答しませんでした。接続を確認して、もう一度プログラムを選んでください。","プログラム名を読み込み中… {0}/320","まだ本体をバックアップしていません。保存するとプログラム {0} を上書きします。\n\nOKでそのまま保存します。キャンセルでツール › バックアップを開きます。","プログラム {0} に保存しました","送信しましたが、本体から保存の確認がありませんでした。MIDIログを確認してください。","ダブルクリックで初期値に戻す","ボコーダー オン/オフ","声のミックス","シンセ音量","マイク感度","出力","明瞭さ","エンベロープ","言葉をはっきりさせるには:声のミックスを上げて生の声を混ぜ、明瞭さ(マイクのハイパス)を2.5~5 kHzほどにしてサ行やタ行の音を戻し、エンベロープをシャープにします。声が埋もれる場合はシンセ音量を少し下げます。マイク感度はノイズが出始める手前に合わせてください。","ボコーダー","設定","ユーザートーン {0}","不明なトーン","ポリ","モノ","全レイヤーを{0}にしました。残すには保存してください。","発音","レイヤーごとに設定が違います(またはトーンに従っています)。各レイヤーのカードを見てください。","混在","読み込み中…","レイヤー オン/オフ","レイヤー {0}","クリックしてトーンを選択","‹ 前へ","次へ ›","パン","オクターブ","明るさ","レゾナンス","アタック","ディケイ","リリース","グライド","グライド時間","エフェクト","コーラス","リバーブ","鍵域","~","その他","レガート","ユニゾン","ベンド幅","移調","微調整","ベロシティ","ビブラート速さ","ビブラート深さ","ビブラート遅れ","反応する操作","リボン","リボン押し","モジュレーションバー","割り当てノブ","ペダル","アフタータッチ","アルペジオ","オフ","トーン、音の調整、鍵域、EQ、エフェクトをほかのレイヤーへコピーします。⌘Zで取り消せます。","コピー","レイヤーのコピー先","保存版を再生中","● 未保存の変更","お気に入りはこれだけです","お気に入り","矢印はお気に入りだけを移動します","‹ › はお気に入りだけを移動します","お気に入りはまだありません。プログラムの横の★で追加できます。","プログラムが見つかりません。","レイヤー {0} のトーン","すべてのトーン","トーンが見つかりません。","— 選択 —","チャンネル{1}のプリセット{0} → 本体のプログラム {2}","チャンネル{1}のプリセット{0}(割り当てなし)","MIDI Link:プログラム {0}","すべてのチャンネル","仮想の本体を工場出荷時のプログラムに戻しますか?","モノ/ポリ","プログラム 前へ","プログラム 次へ","オクターブ下","オクターブ上","移調 下","移調 上","コーラス オン/オフ","リバーブ オン/オフ","EQ オン/オフ","コンプ オン/オフ","IFX オン/オフ","アルペジオ オン/オフ","アルペジオホールド","ユニゾン オン/オフ","ベンドモード","スタート/ストップ","タップテンポ","ベンドダウン","ベンドアップ","パートフェード 1","パートフェード 2","ピッチベンド","トーン","オン","シャープ","ソフト","ロング","システム","軽い","標準","重い","ラッチ","モーメンタリー","標準","反転","シングル","リミット","フル","ノーマル","独自","上昇","下降","上昇と下降","ランダム","音の順番","システムのコーラス/ディレイを使うすべてのプログラム(プログラム {0} を含む)で共通です。","システムのリバーブを使うすべてのプログラム(プログラム {0} を含む)で共通です。","システムのコーラス/ディレイを使うすべてのプログラムで共通です。","システムのリバーブを使うすべてのプログラムで共通です。","プログラム {0} はこれを使っていません。独自のコーラス/ディレイがあります(状態:{1})。ここでオフにしても、そのプログラムの音は変わりません。","プログラム {0} はこれを使っていません。独自のリバーブがあります(状態:{1})。ここでオフにしても、そのプログラムの音は変わりません。","プログラム {0} 側をオフにする","プログラム {0}:コーラス/ディレイをオフにしました。残すにはプログラムを保存してください。","プログラム {0}:リバーブをオフにしました。残すにはプログラムを保存してください。","プログラム {0} でこれを使う","残すにはプログラムを保存してください","このプログラム","システム(全プログラム)","使うエフェクト","システムのエフェクトを編集中です。「システム」に設定したすべてのプログラムで共通です。","プログラム {0} 独自のコーラス/ディレイを編集中です。残すには「保存」を押してください。","プログラム {0} 独自のリバーブを編集中です。残すには「保存」を押してください。","タイプ","レベル","リバーブへ送る量","名前のあるものだけ表示","20項目すべて表示","タイプ別パラメーター(生の値)","本体が記憶している生の値です。AX-Edgeでの各項目の意味をローランドは公開していないため、名前が正確でない場合があります。確かめるには、本体側で1つ変更して、どの数値が動くか見てください。","グローバル設定を見るには、本体を接続するかデモを開始してください。","コーラス / ディレイ","基本","マスターチューン","キーシフト","システムテンポ","テンポの基準","音律","マイクのノイズサプレッサー","しきい値","鍵盤","ベロシティカーブ","カーブの補正","ネックのボタン S1–S7","バー、リボン、ノブ、ペダル","押す","左右にスライド","強く押す","回す","極性","ペダルの動作が逆のときは、極性を切り替えてください。","システムの初期設定です。{0} › 操作子 で、プログラムごとに独自の設定も使えます。","チャンネル","基本チャンネル","レイヤー1がこのチャンネルを使い、レイヤー2~4は続く3つを使います。","プログラム切替CH","このチャンネルで、ほかの機器からプログラムを切り替えられます。","プログラム切り替え","プログラム切替を受信","バンク選択を受信","プログラム切替を送信","バンク選択を送信","外部鍵盤","リモート鍵盤","オンにすると、別のMIDIキーボードから本体の音を演奏できます。","コントロールソース","音やエフェクトを動かせる4つのMIDIコントローラーです。","コントロールソース","コントロール {0}","マスターEQ","番号の点を左右に動かすと周波数、上下に動かすとゲインが変わります。グラフは設定を示すもので、実際の音ではありません。曲線はおおよその形です。","グラフは設定を示すもので、実際の音ではありません。曲線はおおよその形です。","入力ゲイン","低域","中域","高域","中域 {0}","ゲイン","周波数","マスターコンプレッサー","低域/中域の境界","中域/高域の境界","すべてのプログラムに適用されます。","再起動後も残すには","コーラスセンド","リバーブセンド","エフェクト","エフェクト オン/オフ","{0} の設定","Thru:エフェクトなし。上でエフェクトの種類を選んでください。","操作子でこのエフェクトをリアルタイムに動かせます。ソースは操作子(CC番号、ベンド、アフタータッチ、システムのコントロール)、感度は対象を動かす量です。","感度","リアルタイム操作","レイヤー","EQ","操作子","レイヤー設定","EQとコンプ","コーラスとリバーブ","EQはオフです","出力レベル","入力レベル(dB)","圧縮量(dB)","大","低域バンド","中域バンド","高域バンド","全バンド","レシオ","ニー","出力ゲイン","混在","バンドごとに違う項目:{0}。操作するまで各バンドの値は変わりません。操作すると3つとも同じ値になります。","ここでの操作は3バンドすべてに適用されます。","低域・中域・高域をまとめて調整","設定の基準","レイヤー {0} のエフェクト","トーン内蔵のエフェクト({0} に内蔵)","Thru(エフェクトなし)","レイヤーがトーン内蔵のエフェクトを使っている間、プログラム側のスイッチは無視されます。ここでオフにすると、レイヤーは「独自」に切り替わり、エフェクトはオフになります。","下でレイヤー {0} のエフェクトの種類を選んでください","インサートエフェクト(IFX)","{0} · レイヤー {1}","{0} · 送っているレイヤーなし","{0} · グローバル設定","{0} · このプログラム独自","このプログラムはシステムのコーラス/ディレイを使っています。このスイッチはグローバル設定と共通で、「システム」に設定したすべてのプログラムに影響します。","このプログラムはシステムのリバーブを使っています。このスイッチはグローバル設定と共通で、「システム」に設定したすべてのプログラムに影響します。","このプログラムは独自のコーラス/ディレイを使っているため、グローバル設定の影響を受けません。","このプログラムは独自のリバーブを使っているため、グローバル設定の影響を受けません。","このプログラムのエフェクト","1個のエフェクトがオンです。どれもエコーの原因になりえます。不要なものはオフにしてください。","{0}個のエフェクトがオンです。どれもエコーの原因になりえます。不要なものはオフにしてください。","このプログラムのエフェクトはすべてオフです。","{0} オン/オフ","{0} · レイヤーオフ","未使用があと{0}個","{0}。本体で押すとエフェクトが切り替わるため、自然にオンに戻ったように見えることがあります({1} › 操作子 で変更できます)。","すべてのエフェクトをオフ","…リバーブもオフ","すべてのエフェクトとリバーブをオフ","ディレイ、コーラス、レイヤーのエフェクトをオフにしました。リバーブはオンのままです。","すべてのエフェクトをオフにしました","本体から読み直す","エフェクトは本体と一致しています","本体の内容に更新しました","トーンのエフェクト","レイヤーエフェクト(MFX)","エフェクトの選択元","レイヤー {0} のエフェクトをオフにしました","このレイヤーはトーン内蔵のエフェクト(多くはディレイ)を使っています。その設定は編集できず、使っている間、本体はこのプログラムのエフェクトスイッチを無視します。ここでオフにするか、「独自」を選んで好きなエフェクトを設定してください。","送ったレイヤーで共有する追加のエフェクトです。各レイヤーのエフェクトの後にかかります。","IFXへ送るレイヤー","パラメーター名はローランドのParameter Guideによるものです。本体の表示では値の丸め方が少し違うことがあります。","幅(Q)","各レイヤーには、エフェクトの前に3バンドEQがあります。番号の点を左右に動かすと周波数、上下に動かすとゲインが変わります。グラフは設定を示すもので実際の音ではなく、形はおおよそです。","ホールド","パターン","音符の長さ","ゲートタイム","オクターブ幅","シャッフル","量","単位","速さはテンポに従います({0} BPM、画面上部で設定)。","アルペジオを使うレイヤー","ここでオンにしたレイヤーだけがアルペジオを演奏し、ほかは通常どおり鳴ります。","ポルタメント","Portamentoボタン","Holdボタン","Unisonボタン","Octave −ボタン","Octave +ボタン","Program −ボタン","Program +ボタン","Octave −","Octave +","Program −","Program +","ネックの裏側","ネックの表側、鍵盤の近く","ネックの表側、先端の近く","ネックにある盛り上がったバー。押し込んで使います。","モジュレーションバーの隣の平らな帯。","ネックの縁、Master Volumeの隣。","PEDAL端子につないだペダル。","押さえている鍵盤をさらに強く押すこと。","ラッチ:押すたびにオン/オフ。モーメンタリー:押している間だけオン。","ネックの表側","操作子の場所","部分をタップすると、その設定へ移動します。","グローバル設定に従っています。ここだけで設定するには「このプログラム」に切り替えてください。","コントロールソース 1–4","グローバル設定 › MIDI › コントロールソース が「プログラム」のときに使われます。","リボンをスライド","リボンを押す","反応するレイヤー","点灯しているレイヤーがその操作に反応します。アフタータッチは、押さえている鍵盤をさらに強く押すことです。","プログラム切替","バンク選択","ポリアフタータッチ","チャンネルアフタータッチ","モジュレーション","エクスプレッション","音律","キー","MIDI出力(マスターキーボード)","ボイスの割り当て","ボイスリザーブ","鍵域とベロシティの範囲","鍵盤","下側フェード","上側フェード","ベロシティ下限","ベロシティ上限","下限フェード","上限フェード","受信","レイヤーごとの、あまり使わない設定です。ここの内容はすべてプログラムと一緒に保存されます。","名前","設定","パッド","{0} · {1}","{0} → {1}","{0}({1})","ほか{0}件の変更","取り消しました:{0}","やり直しました:{0}","{0} の選択元","{0} のモード","コントロール {0} の感度","コントロール {0} の対象","{0} しきい値","{0} レシオ","{0} アタック","{0} リリース","{0} ニー","{0} 出力ゲイン","{0} ゲイン","{0} 周波数","{0} 幅","音律 {0}","受信:{0}","レイヤー {0} のボイスリザーブ","レイヤー {0} のEQ","リボンのスライド","ペダルの極性","トーンのエフェクトを使う","音律のキー","ビブラートの速さ","ビブラートの深さ","ビブラートの遅れ","最低音","最高音","ベロシティ下限フェード","ベロシティ上限フェード","ボリュームノブ","MIDI出力","MIDI出力:{0}","オン/オフ","シャッフルの単位","ノイズサプレッサー","ベロシティカーブの補正","グローバルのコーラス/ディレイ","グローバルのリバーブ","インサートエフェクト","コーラス/ディレイ","ノブ","ボタン","レイヤー {0} だけを再生中です。もう一度Soloをタップするとすべて鳴ります。","このレイヤーだけを聴きます。保存はされません。","全レイヤーの発音","レイヤー {0} をレイヤー {1} へコピー","レイヤー {0} をレイヤー {1} へコピーしました","コピーしました","プログラム名を読み込み中です。少し待ってからお試しください。","バックアップを中止しました","バックアップを保存しました","バックアップを保存しましたが、{0}個の項目が応答しませんでした","{1}のバックアップで、本体の{0}を上書きします。別のバックアップがないと元に戻せません。続けますか?","1個のプログラム","{0}個のプログラム","グローバル設定","復元は途中で止まりました","復元が完了しました","「{0}」を読み込み","「{0}」を読み込みました。プログラム {1} に残すには「保存」を押してください。","プログラム {0} を、前回の保存({1})の前の状態に戻しますか?","プログラム {0} を元に戻しました","仮想の本体を使用中です(デモモード)。","このブラウザはWeb MIDIに対応していません。","Google ChromeまたはMicrosoft Edgeでエディターを開いてください。","MIDIへのアクセスが許可されています(SysExを含む)。","MIDIへのアクセスがブロックされました。","アドレスバー右側のアイコンをクリックし、MIDI機器を許可してからページを再読み込みしてください。","MIDI機器が1つもありません。","USBケーブルと本体の電源を確認してください。別のUSBポートやケーブルも試してください(充電専用のものもあります)。Bluetoothの場合は、先にAudio MIDI設定 › MIDIスタジオ › Bluetoothでペアリングしてください。","MIDIポート:{0} / {1}","入力なし","出力なし","AX-Edgeという名前のポートがありません。本体が別の名前で表示されている場合は、上の接続設定で選んでください。","本体の入出力ポートが選ばれていません。","上の接続設定でAX-Edgeのポートを選んでください。","入力「{0}」と出力「{1}」を使用中です。","Bluetooth接続のようです。","BluetoothのMIDIも使えますが、USBより遅く、バックアップに時間がかかります。大きな作業にはUSBが向いています。","本体が識別要求に応答しました(Roland、デバイスID {0})。","MIDI識別要求への応答がありません。","次のテストに合格すれば問題ありません。","本体がエディターの要求(SysEx)に応答しません。","接続設定のデバイスIDを確認してください(初期値17)。ほかのアプリ(ローランドのエディターやDAW)がポートを使っていないか確認し、本体の電源を入れ直してください。","本体がエディターの要求に応答しています(モデルID {0}、デバイスID {1})。","往復時間:1回あたり約{0} ms。","少し遅めです。BluetoothやUSBハブが原因かもしれませんが、編集はできます。","通信はできていますが、エディターの接続が完了していません。","もう一度「接続」を押してください。","本体のプログラム切替チャンネル:{0}。","オフの間は、Bank Select + Program ChangeとMIDI Linkでプログラムを切り替えられません。","本体はプログラム切替とバンク選択を受け付けます。","本体が無視しているもの:{0}。","プログラム切替とバンク選択","プログラム切替","エディターはSysExで切り替えられますが、MIDI Linkと「Bank Select + Program Change」モードにはこれらをオンにする必要があります。","オンにする","エディターはチャンネル{0}でプログラム切替を送信していますが、本体はチャンネル{1}で受信しています。","チャンネル{0}を使う","すべてのテストが完了しました。","接続","ヒント","バックアップ","オプション","MIDIログ","結果をコピー","テスト中…","本体とエディターが通信できない原因と対処方法を調べます。","ヒント","見つかりません。「エコー」や「チューニング」など、別の言葉でお試しください。","先に本体を接続するか、デモを開始してください","このブラウザでは画面を点灯したままにできません","テーマ","ダーク","ハイコントラスト","端末に合わせる","言語","アプリの言語","本体に印刷されている名前や、本体の画面に表示される名前は英語のままです。","外観","「端末に合わせる」は、スマートフォンやパソコンのライト/ダーク設定に従います。","動きを減らす","スライド、フェード、揺れの動きをオフにします。","演奏と編集","画面を点灯したままにする","エディターを開いている間、画面が消えないようにします。バッテリーの消費が増えます。","最初に開く画面","接続後に開く画面です。","未保存の変更があるときの切り替え","保存する前に別のプログラムを選んだときの動作です。","確認する","破棄する","矢印の移動先","プログラム名の横にある ‹ › ボタンです。","すべてのプログラム","お気に入り","中央ドの呼び方","オクターブ番号はメーカーによって違います。ローランドはC4です。","振動","警告のときに短く振動します。","オプションをリセットしました","オプションをリセット","オプションはこの端末に保存されます。本体の内容は変わりません。","EZ Edge Editorは独立したアプリです。ローランド株式会社が制作、承認、サポートするものではありません。RolandおよびAX-Edgeはローランド株式会社の商標です。","読み込み中… {0}","復元中… {0}","キャンセル","本体全体をバックアップ","今すぐバックアップ","320個のプログラム、ユーザートーン、グローバル設定を、お気に入りとセットリストも含めて1つのファイルに読み込みます。実際の本体に何か保存する前に行ってください。USBで数分かかります。","前回のバックアップ:{0}","{0}個が失敗","まだバックアップがありません。","このファイルはEdge Editorのバックアップではありません","バックアップファイルを開く…","このブラウザにはまだバックアップがありません","前回のバックアップを使う","復元","{0}のバックアップ:{1}。","{0}のプログラムファイル:{1}。","{0} + グローバル設定","エディターに読み込む","1つのプログラム","エディターのプログラム {0} に読み込み、先に試聴できます。「保存」を押すまで何も書き込まれません。","すべて復元","プログラムのみ","グローバル設定のみ","このプログラムを書き出す","前回の保存を取り消す(プログラム {0}、{1})","前回の保存を取り消す","書き出すと、編集中のプログラムがファイルになり、共有したり後で読み込んだりできます。「前回の保存を取り消す」は、最後に保存する前の内容に戻します。","すべて","編集","本体から","ノートとCC","再開","一時停止","消去","まだ何もありません。エディターと本体のやり取りがここに表示されます。","プログラム {0} に未保存の変更があります。{1} へ移る前に保存しますか?","ビブラートの速さ","ピッチ(半音)","フィルター","空間","形","ビブラート","ピッチ","ミックス","使用不可","本体の音で演奏するには、本体を接続するかデモを開始してください。","オンのもの","プログラム一覧","レイヤー {0} のエフェクト:{1}","{0} の数値を入力","このレイヤーでは使えません","{0}~{1}","X(左–右)","Y(下–上)","パッドの変更を取り消しました","音をリセット","編集として残しました。本体に残すには「保存」を押してください。","残す","離すと元に戻る","ヒント:パッドでエフェクトを動かすには、サウンド › エフェクト でこのレイヤーのエフェクトを「独自」にしてください。","演奏しながらパッドをドラッグするか、数値をタップして正確に入力します。変更はすぐ反映され、「残す」を押さない限りプログラムを切り替えると消えます。","変更を破棄しました","微調整","数値を入力","1つ下げる","1つ上げる","リセット","もう一度探す","Assignable Controlノブ","Master Volumeノブ","チャンネル {0}","対象 {0}","平均律","純正律 長調","純正律 短調","ピタゴラス音律","中全音律","アラビア音律","USBケーブルで本体をこのパソコンにつなぎ、電源を入れて、\u003cb>本体を接続\u003c/b>をクリックしてください。\u003cbr>ブラウザがMIDI機器の使用を確認したら、「許可」を選んでください。","AX-EdgeのMIDIポートが見つかりません。USBケーブルと本体の電源を確認するか、\u003cb>ツール › 接続\u003c/b>でポートを選んでください。\u003cbr>(Bluetoothの場合は、先に\u003cb>MacでBluetooth接続する\u003c/b>の手順を行ってください。)","MacでBluetooth接続する","WindowsではUSBケーブルを使ってください。","ヘルプとプライバシー","独立したエディターです。ローランド株式会社が制作、承認したものではありません。","仮想の本体を選ぶと、中を見て回れます。","iPhoneやiPadのEZ Edge Editorを閉じて、本体のBluetoothを空けてください。","本体でMENU/WRITEを押し、SYSTEMを選んで、BluetoothをONにします。","Macで\u003cb>Audio MIDI設定\u003c/b>を開き、\u003cb>ウインドウ › MIDIスタジオを表示\u003c/b>を選びます。","ツールバーの\u003cb>Bluetoothを設定\u003c/b>をクリックし、本体の横の\u003cb>接続\u003c/b>をクリックします。","ChromeまたはEdgeでこのページに戻り、\u003cb>本体を接続\u003c/b>をクリックします。","iPhoneやiPadでは\u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">無料アプリ\u003c/a>を使ってください。","iPhoneとiPadのブラウザはMIDI機器を使えません。実際の本体を編集するには\u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">無料アプリ\u003c/a>を入手してください。仮想の本体はこのブラウザで使えます。","このブラウザはMIDI機器を使えません。本体を接続するには\u003cb>Google Chrome\u003c/b>または\u003cb>Microsoft Edge\u003c/b>でこのページを開いてください。仮想の本体はどのブラウザでも使えます。","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>USB COMPUTER端子を使います。ドライバーは不要です。バックアップにはこちらが速くて便利です。\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>本体でMENU/WRITEを押し、SYSTEMを選んで、BluetoothをONにします。Macでは、Audio MIDI設定 › MIDIスタジオ › Bluetoothでペアリングします。iPhoneやiPadでは、EZ Edge Editorアプリの中でペアリングします。\u003c/dd>\u003c/dl> \u003cp>どちらも送るのはMIDIだけで、音声は送りません。本体の音を聴くには、ヘッドホン、アンプ、ミキサーのいずれかが必要です。\u003c/p>","このアプリの使い方","覚えておくと便利な操作","\u003cdl>\u003cdt>細かい調整\u003c/dt>\u003cdd>スライダーの横の数値をタップすると − と + のボタンが出ます。長押しで続けて動きます。「演奏」では数値の入力もできます。\u003c/dd> \u003cdt>Solo\u003c/dt>\u003cdd>作業中のレイヤーだけを鳴らします。保存はされません。\u003c/dd> \u003cdt>A/B\u003c/dt>\u003cdd>編集中の音と保存版を切り替えて比べられます。\u003c/dd> \u003cdt>お気に入り\u003c/dt>\u003cdd>プログラム名の横の星をタップします。プログラム一覧で「お気に入り」を開くと、‹ › がお気に入りだけを移動します。\u003c/dd> \u003cdt>音が鳴りやまない\u003c/dt>\u003cdd>「すべての音を止める」は、演奏画面とツール › 接続にあります。\u003c/dd>\u003c/dl>","レイヤーを開く","ネックの操作子","S1~S7ボタン","\u003cp>ネックの7つのボタンにはS1からS7の番号があります。変更していなければ、次のように動きます。\u003c/p> \u003cdl>\u003cdt>S1\u003c/dt>\u003cdd>\u003cb>Portamento。\u003c/b>音が次の音へなめらかにつながります。押すとオン、もう一度押すとオフです。\u003c/dd> \u003cdt>S2\u003c/dt>\u003cdd>\u003cb>Hold。\u003c/b>ピアノのサステインペダルのように、押している間は音が伸びます。\u003c/dd> \u003cdt>S3\u003c/dt>\u003cdd>\u003cb>Unison。\u003c/b>少しずつ音程をずらした音を重ねて、レイヤー1を太くします。\u003c/dd> \u003cdt>S4、S5\u003c/dt>\u003cdd>\u003cb>Octave − と +。\u003c/b>上下それぞれ3オクターブまで。両方同時に押すと元に戻ります。\u003c/dd> \u003cdt>S6、S7\u003c/dt>\u003cdd>\u003cb>Program − と +。\u003c/b>前または次のプログラム。Favoriteがオンのときは、お気に入りを順に移動します。\u003c/dd>\u003c/dl> \u003cp>S1~S3はネックの裏側、指の下にあります。S4~S7は表側です。\u003c/p>","ボタンの設定を見る","モジュレーションバーとリボン","\u003cdl>\u003cdt>バー\u003c/dt>\u003cdd>盛り上がったバーです。押し込み、強く押すほど効果が大きくなります。通常はビブラートがかかります。\u003c/dd> \u003cdt>リボン\u003c/dt>\u003cdd>バーの隣の平らな帯です。2つの動きを感知します。左右への\u003cb>スライド\u003c/b>は通常ピッチを変え、強く\u003cb>押す\u003c/b>と通常ビブラートがかかります。\u003c/dd>\u003c/dl> \u003cp>リボンの2つの動きは別々に設定できます。押したいだけなのにピッチが変わってしまうときは、\u003cb>左右にスライド\u003c/b>をオフにしてください。\u003c/p>","バーとリボンの設定を見る","ノブとペダル","\u003cp>\u003cb>Assignable Control\u003c/b>ノブは、ネックの縁、Master Volumeの隣にあります。働きは自由に選べます。よく使われるのは、音を暗くするCutoff(CC74)です。\u003c/p> \u003cp>ノブは自動では戻りません。音がこもったり変に聞こえたりしたら、ノブが回ったままになっていないか確認し、0に戻してください。\u003c/p> \u003cp>PEDAL端子につないだ\u003cb>ペダル\u003c/b>でも同じことができます。動作が逆のときは、極性を切り替えてください。\u003c/p>","ノブの設定を見る","ペダルの設定を見る","操作子の働きを変える","\u003col>\u003cli>\u003cb>グローバル › 操作子\u003c/b>を開き、図の中の操作子をタップします。\u003c/li>\u003cli>メニューから機能を選びます。\u003c/li>\u003cli>ボタンの場合は動作も選びます。\u003cb>ラッチ\u003c/b>は押すとオン、次に押すとオフです。\u003cb>モーメンタリー\u003c/b>は押している間だけオンです。\u003c/li>\u003cli>弾いて試してみてください。うまくいかないときは、画面上部の「取り消す」で戻せます。\u003c/li>\u003c/ol> \u003cp>Cutoff(CC74)のようにCC番号が付いた名前は、標準のMIDIコントローラーです。タップテンポやコーラス オン/オフなどは、本体に内蔵の機能です。\u003c/p>","グローバルの操作子を開く","1つのプログラムだけか、全部か","\u003cp>各操作子の機能は、次のどちらかで決まります。\u003c/p> \u003cdl>\u003cdt>システム\u003c/dt>\u003cdd>\u003cb>グローバル › 操作子\u003c/b>の設定です。これを使うすべてのプログラムで共通です。\u003c/dd>\u003cdt>このプログラム\u003c/dt>\u003cdd>プログラムの中に保存された設定です。そのプログラムを選んでいる間だけ使われます。\u003c/dd>\u003c/dl> \u003cp>\u003cb>{P} › 操作子\u003c/b>の各カードのスイッチで選びます。グローバルで変えても何も起きないときは、今のプログラムが独自の設定を使っている可能性があります。\u003c/p>","このプログラムの操作子を開く","操作しても何も起きないとき","\u003cp>次の順に確認してください。\u003c/p> \u003col>\u003cli>\u003cb>機能。\u003c/b>オフになっているかもしれません。\u003c/li>\u003cli>\u003cb>設定の選択元。\u003c/b>プログラムがグローバルではなく独自の設定を使っているかもしれません。\u003c/li>\u003cli>\u003cb>反応するレイヤー。\u003c/b>レイヤーごとに各操作を無視できます。点灯しているレイヤーが反応します。\u003c/li>\u003cli>\u003cb>音そのもの。\u003c/b>操作にほとんど、またはまったく反応しないトーンもあります。別のプログラムと比べてみてください。\u003c/li>\u003c/ol>","反応するレイヤーを見る","本体のしくみ","プログラム、レイヤー、トーン","\u003cdl>\u003cdt>トーン\u003c/dt>\u003cdd>saw leadのような1つの音色です。\u003c/dd>\u003cdt>レイヤー\u003c/dt>\u003cdd>1つのトーンを鳴らす場所です。レベル、パン、鍵域を個別に持ちます。ローランドの説明書ではパートと呼ばれています。\u003c/dd>\u003cdt>プログラム\u003c/dt>\u003cdd>すべてのレイヤーに、エフェクト、アルペジオ、操作子を合わせたものです。本体で選ぶのはこれです。\u003c/dd>\u003c/dl> \u003cp>プログラムは320個あり、32個ずつ10のカテゴリーに分かれています。\u003c/p>","何がどこに保存されるか","\u003cp>\u003cb>プログラムの変更\u003c/b>はすぐ音に反映されますが、\u003cb>保存\u003c/b>を押さずにプログラムを切り替えたり電源を切ったりすると消えます。保存すると、そのプログラムの前の内容は置き換わります。\u003c/p> \u003cp>\u003cb>グローバルの変更\u003c/b>もすぐ反映されますが、「保存」の対象ではありません。再起動後も残すには、本体のボタンを使います。\u003c/p> \u003col>\u003cli>MENU/WRITEを押し、SYSTEMを選んで、ENTERを押します。\u003c/li>\u003cli>SHIFTを押しながらMENU/WRITEを押します。\u003c/li>\u003cli>ENTERを押して確定します。\u003c/li>\u003c/ol> \u003cp>コーラス、リバーブ、マスターEQ、コンプレッサーの場合は、手順1でSYSTEM EFFECTを選びます。\u003c/p>","バックアップを開く","USBまたはBluetoothで接続する","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>USB COMPUTER端子を使います。ドライバーは不要です。バックアップにはこちらが速くて便利です。\u003c/dd> \u003cdt>Bluetooth\u003c/dt>\u003cdd>本体でMENU/WRITEを押し、SYSTEMを選んで、BluetoothをONにします。その後、スマートフォンのBluetooth設定ではなく、アプリの中でペアリングしてください。\u003c/dd>\u003c/dl> \u003cp>どちらも送るのはMIDIだけで、音声は送りません。本体の音を聴くには、ヘッドホン、アンプ、ミキサーのいずれかが必要です。\u003c/p>","接続を開く","ほかのMIDI機器と使う","\u003cul>\u003cli>\u003cb>レイヤーのチャンネル。\u003c/b>レイヤー1~4は、基本チャンネルから続く4つのチャンネルを使います。基本チャンネルが1なら、レイヤー1はチャンネル1、レイヤー2はチャンネル2、という順です。\u003c/li> \u003cli>\u003cb>ほかの機器からプログラムを切り替える。\u003c/b>本体はプログラム切替チャンネルで受信します。無視するにはオフにしてください。\u003c/li> \u003cli>\u003cb>別のシンセを鳴らす。\u003c/b>{P} › レイヤー設定 でレイヤーのMIDI出力を開き、「送信」をMKB(マスターキーボード)にします。そのレイヤーは独自のチャンネル、バンク、プログラムで相手の機器を操作します。\u003c/li>\u003c/ul>","MIDI設定を開く","レイヤー設定を開く","ボコーダーとマイク","\u003col>\u003cli>本体のMIC INPUTに\u003cb>ダイナミック\u003c/b>マイクをつなぎます。コンデンサーマイクは使えません。\u003c/li>\u003cli>MIC INPUTの音量ノブを中央あたりに合わせます。\u003c/li>\u003cli>Vocoder/Voiceカテゴリーのプログラムを選びます。名前が「Voc:」で始まるものはすぐ使えます。\u003c/li>\u003cli>鍵盤を押さえながら話すか歌います。音の高さは鍵盤で決まります。\u003c/li>\u003c/ol> \u003cp>周りの音を拾ってしまうときは、グローバル › 基本 でマイクのノイズサプレッサーをオンにしてください。\u003c/p>","ボコーダーを開く","ノイズサプレッサーを開く","本体の便利なボタン","\u003cdl>\u003cdt>ロック\u003c/dt>\u003cdd>LOCKを点灯するまで長押しします。パネルのボタンが効かなくなり、誤って音が変わるのを防げます。ネックは使えます。もう一度長押しすると解除されます。\u003c/dd> \u003cdt>お気に入り\u003c/dt>\u003cdd>FAVORITE ONを押しながら0~9を押すと、今のプログラムが登録されます。後でFAVORITEをオンにして番号を押すと呼び出せます。\u003c/dd> \u003cdt>バッテリー\u003c/dt>\u003cdd>SHIFTを押しながらFAVORITE BANKを押すと、残量が表示されます。\u003c/dd> \u003cdt>自動電源オフ\u003c/dt>\u003cdd>演奏しないでいると、本体の電源が自動で切れることがあります。MENU › SYSTEM › Auto Off で変更できます。\u003c/dd>\u003c/dl>","320個すべてのプログラムがカテゴリー順に並んでいます。選ぶと本体も切り替わります。よく使うものには星を付けてください。","選んだプログラムの音を作ります。5つのレイヤーそれぞれにトーンがあり、エフェクト、EQ、アルペジオ、ボコーダーも使えます。","変更はすぐ聞こえますが、本体に残るのは「保存」を押したときだけです。「取り消す」と「やり直す」は画面の上部にあります。","演奏しながらパッドをドラッグすると、2つの設定を同時に動かせます。下の数値をタップすれば正確に入力できます。上部の矢印でプログラムを切り替えます。","本体全体の設定です:チューニング、マスターEQ、共通のリバーブ、操作子、MIDI。","上書き保存する前に、ここで本体をバックアップしてください。ヒントではノブやボタンの働きを説明し、設定も検索できます。接続できないときは接続テストが役立ちます。","USBケーブルと本体の電源を確認してください。別のUSBポートやケーブルも試してください(充電専用のものもあります)。MacのBluetoothの場合は、先にAudio MIDI設定 › MIDIスタジオ › Bluetoothでペアリングしてください。","1/16","1/8","コントロール {0} のソース","仮想のAX-Edge","ライト","プログラムを並べ替え","入れ替え","挿入","「{0}」を選択中です。移動先をタップしてください。","2つのプログラムをタップすると入れ替わります。ハンドルをドラッグしても動かせます。","プログラムをタップし、次にコピー先をタップします。","プログラムをタップし、次に移動先をタップします。間にあるものは順にずれます。","{0}か所が変わります。まだ何も書き込んでいません。","本体に書き込む","前回の並べ替えを取り消す","本体に書き込んでいます。電源を切らないでください。","書き込まずに終了しますか?","新しい並び順はまだ本体に送られていません。","終了","並べ替えを続ける","先にこのプログラムの変更を保存するか破棄してください","新しい並び順を書き込みますか?","本体の{0}個のプログラムが上書きされます。お気に入りとセットリストもプログラムに合わせて変わります。あとで取り消せます。","本体が応答しなくなりました。何も変更されていません。","新しい並び順を書き込み、確認しました","一部を確認できませんでした","本体から確認できなかったプログラム:{0}。内容を確かめるか、並べ替えをもう一度開いて「前回の並べ替えを取り消す」を押してください。","{0}個のプログラムを{1}の内容に戻します。それ以降に保存した変更は失われます。","本体からすべての確認が取れませんでした。「前回の並べ替えを取り消す」をもう一度お試しください。","プログラムを元の位置に戻しました","リスト","新しいセットリスト…","新しいセットリスト","プログラムを追加","セットリストの設定","名前を変更","セットリストを削除","‹ › 矢印でこのリスト内を移動","矢印でこのリスト内を移動","削除","このセットリストは空です。「プログラムを追加」を押し、演奏する順にタップしてください。","このセットリストにはこのプログラムしかありません","「{0}」に追加しました","ユーザートーン","トーンを編集…","トーンを編集","ユーザートーンを読み込み中…","ZENOLOGYから読み込む…","読み直す","前回のトーン保存を取り消す","256個中{0}個を使用中","ユーザートーンはまだありません。読み込むか、レイヤーの「その他」にある「トーンを編集」で作成してください。","本体からユーザートーンが送られてきませんでした","ユーザートーン {0} を以前の内容に戻します。","ユーザートーン {0} を元に戻しました","本体からトーンの確認がありませんでした。MIDIログを確認してください。","本体からこのトーンが送られてきませんでした。もう一度お試しください。","トーンを読み込み中…","トーン名","このトーンの変更を残しますか?","ユーザートーンとして保存しないと、別のプログラムを選んだときに失われます。","ユーザートーンとして保存…","編集を続ける","トーンを保存","本体には自作トーン用の場所が256個あります。どのプログラムからも使えます。","空き","ユーザートーン {0} として保存","ユーザートーン {0} を置き換える","このトーンを置き換えますか?","置き換える","ユーザートーン {0} には「{1}」が入っています。これを使うプログラムは新しい音で鳴るようになります。","保存中…","ユーザートーン {0} として保存しました。このレイヤーで使い続けるには、プログラムも保存してください。","トーンを読み込む","ファイル:","トーンを検索…","すべて選択","選択を解除","試聴","停止","試聴ではレイヤー {0} でトーンを一時的に鳴らします。保存はされません。","1個のトーンを読み込む","{0}個のトーンを読み込む","読み込み中… {0}","ユーザー用の空きは{0}個だけです。","ユーザー用の空きは{0}個です。読み込んだトーンは先頭の空きから入ります。","AX-Edgeでは使えません","拡張波形を使うため、音が変わることがあります","ZENOLOGYのトーンファイル(.svzまたは.bin)ではありません","このファイルにはトーンがありません","{0}個のトーンを確認できませんでした。演奏前に確かめてください。","{0}個のトーンをユーザートーンに読み込みました","トーンをユーザートーンに読み込みました","1個のユーザートーン","{0}個のユーザートーン","{0}個のプログラム + {1}個のユーザートーン","ユーザートーンのみ","復元は完了しましたが、{0}個の項目を確認できませんでした","トーンとZENOLOGYのデータ表:ax-edge-editor(Kryštof Andráš作、© 2026)、MITライセンスに基づき使用。","波形を検索…","波形バンク","波形の一覧を読み込み中…","本体から波形名が送られてきませんでした。番号で選んでください。","波形番号","パーシャル","パーシャル {0}","パーシャル {0}","パーシャル {0} オン/オフ","パーシャル {0} のレベル","このパーシャルはパーシャル {0} の音作りに使われているため、一部の設定は効きません。「トーン全体」で変更できます。","このパーシャルをコピー、入れ替え、リセット","コピー先へ","詳細設定","波形","コントロール","トーン全体","ピッチエンベロープ","フィルターエンベロープ","レベルエンベロープ","鍵盤を離す","LFOは設定を自動で上下に動かします。ビブラート、ワウ、トレモロに使います。","ステップのカーブ","ステップ {0}","ステップ","角をドラッグします。左右が鍵盤、上下が弾く強さです。","すべてのパーシャル","演奏中にコントローラーでこのパーシャルを動かします。1つのソースで最大4つの設定を動かせます。","パーシャルを組み合わせる","ペアの2番目のパーシャルで1番目を変化させ、金属的な音や硬い音を作れます。","このレイヤーはトーンのエフェクトではなく独自のエフェクトを使っているため、ここでの変更は聞こえません。","トーンのエフェクトを使う","出力をMFXにしたパーシャルがこのエフェクトを通ります。","ノコギリ波","矩形波","三角波","サイン波","ランプ波","三角波 {0}","サイン波 {0}","ローパス","ローパス {0}","バンドパス","ハイパス","ピーク","ノコギリ波 上昇","ノコギリ波 下降","台形波","サンプル&ホールド","カオス","ビンテージサイン波","シンク","リング","クロスモジュレーション","クロスモジュレーション {0}","下側","上側","両側","全鍵盤","カテゴリー","ノートの優先順位","ストレッチチューニング","アナログ感","ユニゾンのボイス数","ユニゾンのデチューン","レガート再トリガー間隔","グライドモード","グライドタイプ","グライドの開始位置","グライドカーブ","ベンドアップ(微調整)","ベンドダウン(微調整)","ソフトペダルの音量","ソフトペダルの音色","シンプルなエンベロープ(ADSR)","リングのレベル","クロスモジュレーションの深さ","オシレーターの位相を固定","ベロシティでパーシャルを切替","フェードカーブ","ソース","波形グループ","波形(左)","波形(右)","波形の種類","波形を反転","シンク波形","波形ゲイン","パルス幅","LFOによるパルス幅","デチューン","キークリック","太さ","オシレーターのレベル","FXM(周波数変調)","FXMカラー","FXMの深さ","ノートディレイのモード","ノートディレイをテンポに同期","ノートディレイ","波形をテンポに同期","ランダムピッチ","鍵盤に追従","ビブラートの量","ステレオデチューン","エンベロープの量","エンベロープの量(微調整)","ベロシティによるエンベロープ","ベロシティによるアタック","ベロシティによるリリース","エンベロープの時間を鍵盤に追従","エンベロープのベロシティカーブ","エンベロープモード","LFOでエンベロープを再始動","タイム {0}","レベル {0}","開始レベル","終了レベル","サステイン","フィルターモデル","フィルタータイプ","VCFタイプ","スロープ","ローカット","カットオフ","ベロシティによるカットオフ","追従の基準鍵盤","ベロシティによるレゾナンス","ベロシティによるレベル","鍵盤によるレベル変化","開始する鍵盤","方向","パンを鍵盤に追従","ランダムパン","交互パン","ステレオの広がり","テンポに同期","レート","レートのばらつき","オフセット","ディレイ","ディレイを鍵盤に追従","フェードモード","フェードタイム","鍵盤を弾くたびに再始動","ピッチへ","フィルターへ","レベルへ","パンへ","開始位相","低域ゲイン","中域ゲイン","高域ゲイン","低域の周波数","中域の周波数","高域の周波数","中域の幅","この鍵盤より上は余韻を残す","余韻の長さ","リダンパー","ターゲット","LFOを連動","ピッチドリフト","ピッチドリフトの周期","コンディション(経年変化)","ピッチドロップ","フィルターのゲイン補正","自分のトーンを作る","\u003col>\u003cli>レイヤーの\u003cb>その他\u003c/b>を開き、\u003cb>トーンを編集…\u003c/b>を押します。\u003c/li>\u003cli>トーンは最大4つの\u003cb>パーシャル\u003c/b>を重ねたものです。1つ選んで波形を決め、「フィルター」と「レベル」で音を作ります。変更はすぐ音に反映されます。\u003c/li>\u003cli>\u003cb>保存\u003c/b>を押して保存先を選びます。本体には自作トーン用の場所が256個あります。\u003c/li>\u003cli>レイヤーで新しいトーンを使い続けるには、プログラムも保存します。\u003c/li>\u003c/ol> \u003cp>作ったトーンはトーン一覧の\u003cb>ユーザートーン\u003c/b>にあります。RolandのZENOLOGYで作ったトーン(.svzと.binファイル)もそこで読み込めます。\u003c/p>","プログラムの並べ替えとセットリスト","\u003cdl>\u003cdt>並べ替え\u003c/dt>\u003cdd>プログラム一覧の上にある2本の矢印のボタンで、プログラムの入れ替え、コピー、移動ができます。「本体に書き込む」を押すまで何も書き込まれず、あとで取り消すこともできます。\u003c/dd> \u003cdt>セットリスト\u003c/dt>\u003cdd>プログラム一覧で「お気に入り」を開き、メニューから「新しいセットリスト…」を選びます。演奏する順にプログラムを追加すると、‹ › 矢印で順に移動できます。\u003c/dd>\u003c/dl>","プログラム一覧を開く","EZ Edge EditorはMITライセンスのオープンソースです。ソースコード:github.com/jetpackjuggler/ez-edge-editor","RolandのZENOLOGYで作ったトーンを.svzまたは.binファイルで追加できます。読み込むトーンは選べ、先に試聴もできます。","ファイルはZENOLOGYのExport for Hardware機能で作成します。Model Expansionで作った音は書き出せません。","ファイルを選ぶ…","サンプルのトーンを試す","サンプルのトーン","演奏するには、レイヤーでトーン一覧を開き、ユーザートーンを選びます。","シンプルモード","演奏、サウンド、グローバルに、大きなスライダーとボタンだけを表示します。何も失われません。オフにするとすべての設定が戻ります。","シンプルモードはオフです。ツール › オプションにあります。","すべての設定を表示","最初に戻す","おまかせ","鍵盤のタッチ","「軽い」は弱く弾いても大きく鳴ります。「重い」は強めのタッチが必要です。","チューニング","プログラム内の別のエフェクトと入れ替わります。取り消すと元に戻ります。","選んだプログラム用の大きなスライダーです。「おまかせ」でランダムなプログラムに切り替わり、音も変わります。取り消すと元に戻ります。","演奏しながらパッドをドラッグすると音が変わります。","キーター全体の移調、チューニング、鍵盤のタッチです。","速さ","オクターブ数","鍵盤を離しても鳴り続けます。","このプログラムのトーンの1つは、遅れて鳴る音も含んでいます。プログラムを切り替えるまでオフになります。","アプリをインストール","専用アイコンから全画面で開き、インターネットなしでも使えます。","ブラウザのメニューを開き、\u003cb>ホーム画面に追加\u003c/b>または\u003cb>アプリをインストール\u003c/b>を選んでください。","USBケーブルで本体をこのスマートフォンやタブレットにつなぎ、電源を入れて、\u003cb>本体を接続\u003c/b>をタップしてください。\u003cbr>USB-Cアダプターが必要な場合があります。ブラウザがMIDI機器の使用を確認したら、「許可」を選んでください。","インストールしました。アイコンから開いてください。","AX-EdgeのMIDIポートが見つかりません。USBケーブルと本体の電源を確認するか、\u003cb>ツール › 接続\u003c/b>でポートを選んでください。"]</script>
<script type="application/json" id="lang-ko">["프로그램","실행 취소","실행 취소 (⌘Z)","다시 실행","다시 실행 (⇧⌘Z)","다른 MIDI 기기의 프리셋 변경 따라가기","연결, 백업, MIDI 로그","블루투스 페어링","저장","▶ 데모","연결","연결 안 됨","프로그램 검색…","전체","★ 즐겨찾기","카테고리로 이동","AX-Edge 연결하기","USB 케이블로 이 Mac에 연결한 다음 \u003cb>연결\u003c/b>을 클릭하세요.\u003cbr>Chrome이 MIDI 접근을 요청하면 허용하세요.","키타를 켜고 \u003cb>블루투스로 페어링\u003c/b>을 탭한 다음 목록에서 AX-Edge를 선택하세요.\u003cbr>그다음부터는 자동으로 연결됩니다.","블루투스로 페어링","키타 연결","▶ 가상 키타로 체험하기","연주","프로그램","전체 설정","이전 프로그램","다음 프로그램","프로그램 {0}","즐겨찾기에 추가","즐겨찾기에서 제거","프로그램 불러오는 중","저장본과 편집본 비교: 클릭하면 저장본을 듣고, 다시 클릭하면 편집본으로 돌아갑니다","변경 사항을 버리고 키타에서 이 프로그램을 다시 불러오기","되돌리기","프로그램에 저장","볼륨","템포","팁: 톤 이름을 클릭하면 소리를 둘러볼 수 있습니다. 변경 사항은 키타에서 바로 들립니다.","톤 선택","톤 1,296개 검색… (예: saw lead, piano, pad)","완료","닫기","다른 MIDI 기기(페달보드, 앰프 모델러, DAW 등)가 프리셋을 바꾸면 키타의 프로그램도 함께 바뀝니다.","사용","수신할 기기","채널","모드","같은 번호 (+ 오프셋)","직접 지정","수신 프리셋 N →","키타 프로그램 N +","수신 프리셋 (1–128)","키타 프로그램","+ 행 추가","테스트 (데모)","페달이 보낸 것처럼 할 프리셋","보내기","마지막 수신","도구","AX-Edge 입력","AX-Edge 출력","연결 테스트","주변의 블루투스 MIDI 기기 목록을 엽니다.","MIDI Link 설정","다른 MIDI 기기로 키타의 프로그램을 바꿀 수 있습니다.","현재:","켜짐","소리가 멈추지 않나요?","모든 음 멈추기","계속 울리는 음을 멈춥니다.","고급","기기 ID","기본값 17(10H). 연결할 때 자동으로 감지합니다.","모델 ID","00 00 00 52 (기본값)","00 00 77 (대체)","프로그램 변경 방식","SysEx (Setup 블록)","PC 채널","키타에서 프로그램 이름 다시 읽기","가상 키타 초기화","데모에서 저장한 내용은 이 브라우저에 남습니다.","설정이나 팁 찾기…","설정이나 팁 찾기","둘러보기 다시 보기","원시 바이트 표시","\u003cb style=\"color:var(--accent)\">데모\u003c/b> · 대략적인 미리 듣기이며 실제 AX-Edge 소리가 아닙니다 · 마우스나 A–L 키로 연주 (Z/X = 옥타브)","‹ oct","oct ›","건너뛰기","다음","저장하지 않은 변경 사항","저장하고 전환","변경 사항 버리기","여기 있기","사운드","전체","이 브라우저는 Web MIDI를 지원하지 않습니다. \u003cb>Google Chrome\u003c/b> 또는 Edge에서 이 파일을 여세요.","MIDI 접근이 차단되었습니다({0}). 주소창의 아이콘을 클릭해 MIDI를 허용한 다음 다시 시도하세요.","키타 연결이 끊겼습니다","AX-Edge를 찾을 수 없음","아직 키타가 없습니다. \u003cb>블루투스로 페어링\u003c/b>을 탭하고 AX-Edge를 선택한 다음 돌아오세요.","AX-Edge MIDI 포트를 찾을 수 없습니다. USB 케이블과 키타 전원을 확인하거나 \u003cb>도구 › 연결\u003c/b>에서 포트를 선택하세요.\u003cbr>(블루투스: 먼저 \u003ci>오디오 MIDI 설정 → MIDI 스튜디오 → 블루투스\u003c/i>에서 페어링하세요.)","키타와 통신 중…","키타가 응답하지 않음","키타가 연결되었지만 에디터에 응답하지 않았습니다.","연결 테스트 실행","데모 · {0}","가상 키타","연결됨: {0}","저장하지 않은 변경 사항이 사라졌습니다: 키타에서 프로그램이 바뀌었습니다","먼저 키타를 연결하세요","모든 음을 멈췄습니다","키타가 응답하지 않았습니다. 연결을 확인하고 프로그램을 다시 선택하세요.","프로그램 이름 읽는 중… {0}/320","아직 이 키타를 백업하지 않았습니다. 저장하면 프로그램 {0}을(를) 덮어씁니다.\n\nOK(확인)를 누르면 그대로 저장합니다. 취소를 누르면 도구 › 백업이 열립니다.","프로그램 {0}에 저장했습니다","보냈지만 키타가 저장을 확인하지 않았습니다. MIDI 로그를 확인하세요.","두 번 클릭하면 초기화","보코더 켜기/끄기","목소리 믹스","신스 레벨","마이크 감도","출력","명료도","엔벨로프","단어를 더 또렷하게 하려면: 목소리 믹스를 올려 원래 목소리를 섞고, 명료도(마이크 하이패스)를 약 2.5~5 kHz로 맞춰 ㅅ, ㅌ 같은 소리를 살리고, 엔벨로프는 샤프로 설정하세요. 목소리가 묻히면 신스 레벨을 조금 낮추세요. 마이크 감도는 잡음이 나기 직전으로 유지하세요.","보코더","설정","사용자 톤 {0}","알 수 없는 톤","폴리","모노","모든 레이어를 {0}(으)로 설정했습니다. 유지하려면 저장하세요.","보이스","레이어마다 설정이 다르거나 각 톤을 따르고 있습니다. 각 레이어의 카드를 확인하세요.","혼합","불러오는 중…","레이어 켜기/끄기","레이어 {0}","클릭해서 톤 선택","‹ 이전","다음 ›","팬","옥타브","밝기","레조넌스","어택","디케이","릴리스","글라이드","글라이드 시간","이펙트","코러스","리버브","건반 범위","~","더 보기","레가토","유니즌","벤드 범위","조옮김","미세 조율","벨로시티","비브라토 속도","비브라토 깊이","비브라토 지연","반응 대상","리본","리본 누르기","모듈레이션 바","할당 노브","페달","애프터터치","아르페지오","꺼짐","톤, 소리 조정, 건반 범위, EQ, 이펙트를 다른 레이어로 복사합니다. ⌘Z로 취소할 수 있습니다.","복사","레이어 복사 대상","저장본을 듣는 중","● 저장하지 않은 변경 사항","유일한 즐겨찾기입니다","즐겨찾기","화살표가 즐겨찾기만 이동합니다","‹ › 는 즐겨찾기만 이동합니다","아직 즐겨찾기가 없습니다. 프로그램 옆의 ★로 추가하세요.","프로그램을 찾을 수 없습니다.","레이어 {0} 톤","모든 톤","톤을 찾을 수 없습니다.","— 선택 —","채널 {1}의 프리셋 {0} → 키타 프로그램 {2}","채널 {1}의 프리셋 {0} (지정 안 됨)","MIDI Link: 프로그램 {0}","모든 채널","가상 키타를 공장 프로그램으로 초기화할까요?","모노/폴리","이전 프로그램","다음 프로그램","옥타브 내림","옥타브 올림","조옮김 내림","조옮김 올림","코러스 켜기/끄기","리버브 켜기/끄기","EQ 켜기/끄기","컴프레서 켜기/끄기","IFX 켜기/끄기","아르페지오 켜기/끄기","아르페지오 홀드","유니즌 켜기/끄기","벤드 모드","시작/정지","탭 템포","벤드 다운","벤드 업","파트 페이드 1","파트 페이드 2","피치 벤드","톤","켜짐","샤프","소프트","롱","시스템","가볍게","중간","무겁게","래치","누를 때만","표준","반전","싱글","제한","전체","일반","자체","올라가기","내려가기","올라갔다 내려가기","무작위","음 순서","시스템 코러스/딜레이를 쓰는 모든 프로그램이 공유합니다. 프로그램 {0}도 포함됩니다.","시스템 리버브를 쓰는 모든 프로그램이 공유합니다. 프로그램 {0}도 포함됩니다.","시스템 코러스/딜레이를 쓰는 모든 프로그램이 공유합니다.","시스템 리버브를 쓰는 모든 프로그램이 공유합니다.","프로그램 {0}은(는) 이것을 쓰지 않습니다. 자체 코러스/딜레이가 있습니다(상태: {1}). 이것을 꺼도 그 프로그램의 소리는 바뀌지 않습니다.","프로그램 {0}은(는) 이것을 쓰지 않습니다. 자체 리버브가 있습니다(상태: {1}). 이것을 꺼도 그 프로그램의 소리는 바뀌지 않습니다.","프로그램 {0}의 것 끄기","프로그램 {0}: 코러스/딜레이를 껐습니다. 유지하려면 프로그램을 저장하세요.","프로그램 {0}: 리버브를 껐습니다. 유지하려면 프로그램을 저장하세요.","프로그램 {0}에서 이것 사용","유지하려면 프로그램을 저장하세요","이 프로그램","시스템 (모든 프로그램)","사용할 이펙트","시스템 이펙트를 편집 중입니다. 시스템으로 설정된 모든 프로그램이 공유합니다.","프로그램 {0}의 자체 코러스/딜레이를 편집 중입니다. 유지하려면 저장을 누르세요.","프로그램 {0}의 자체 리버브를 편집 중입니다. 유지하려면 저장을 누르세요.","종류","레벨","리버브로 보내기","이름 있는 것만 표시","20개 슬롯 모두 표시","종류별 파라미터 (원시 값)","키타에 저장된 원시 값입니다. Roland가 AX-Edge의 각 슬롯이 무엇인지 공개하지 않아 이름이 정확히 맞지 않을 수 있습니다. 확인하려면 키타에서 하나를 바꾸고 어떤 숫자가 움직이는지 보세요.","전체 설정을 보려면 키타를 연결하거나 데모를 시작하세요.","코러스 / 딜레이","일반","마스터 튠","키 시프트","시스템 템포","템포 기준","음률","마이크 노이즈 억제","임계값","건반","벨로시티 커브","커브 오프셋","넥 버튼 S1–S7","바, 리본, 노브, 페달","누르기","옆으로 밀기","더 세게 누르기","돌리기","극성","페달이 반대로 동작하면 극성을 바꾸세요.","시스템 기본값입니다. 프로그램은 {0} › 컨트롤에서 자체 설정을 쓸 수 있습니다.","채널","기본 채널","레이어 1이 이 채널을 씁니다. 레이어 2~4는 다음 세 채널을 씁니다.","프로그램 변경 채널","다른 기기가 이 채널로 프로그램을 바꿀 수 있습니다.","프로그램 전환","프로그램 변경 수신","뱅크 선택 수신","프로그램 변경 송신","뱅크 선택 송신","외부 건반","리모트 건반","켜면 다른 MIDI 건반으로 키타 소리를 연주할 수 있습니다.","컨트롤 소스","소리와 이펙트가 반응할 수 있는 MIDI 컨트롤러 네 개입니다.","컨트롤 소스","컨트롤 {0}","마스터 EQ","번호가 있는 점을 옆으로 끌면 주파수, 위아래로 끌면 게인이 바뀝니다. 그래프는 설정을 보여 주며 실제 소리가 아닙니다. 곡선은 대략적인 모양입니다.","그래프는 설정을 보여 주며 실제 소리가 아닙니다. 곡선은 대략적인 모양입니다.","입력 게인","저음","중음","고음","중음 {0}","게인","주파수","마스터 컴프레서","저음/중음 분할","중음/고음 분할","모든 프로그램에 적용됩니다.","재시작 후에도 유지하는 방법","코러스 센드","리버브 센드","이펙트","이펙트 켜기/끄기","{0} 설정","Thru: 이펙트 없음. 위에서 이펙트 종류를 선택하세요.","컨트롤러로 이 이펙트를 실시간으로 움직일 수 있습니다. 소스는 컨트롤러(CC 번호, 벤드, 애프터터치, 시스템 컨트롤), 감도는 대상을 움직이는 정도입니다.","감도","실시간 컨트롤","레이어","EQ","컨트롤","레이어 설정","EQ·컴프","코러스·리버브","EQ가 꺼져 있습니다","출력 레벨","입력 레벨 (dB)","감소량 (dB)","큼","저음 대역","중음 대역","고음 대역","모든 대역","비율","니","출력 게인","혼합","대역마다 다른 항목: {0}. 컨트롤을 움직이기 전까지 각 대역은 그대로이며, 움직이면 세 대역이 모두 같은 값이 됩니다.","여기의 컨트롤은 세 대역을 모두 조정합니다.","저음, 중음, 고음 함께 조정","설정 기준","레이어 {0} 이펙트","톤 자체 이펙트({0}에 내장)","Thru (이펙트 없음)","레이어가 톤의 이펙트를 쓰는 동안에는 프로그램의 스위치가 무시됩니다. 여기서 끄면 레이어가 자체로 바뀌고 이펙트가 꺼집니다.","아래에서 레이어 {0}의 이펙트 종류를 선택하세요","인서트 이펙트 (IFX)","{0} · 레이어 {1}","{0} · 보내는 레이어 없음","{0} · 전체 설정에서","{0} · 이 프로그램 전용","이 프로그램은 시스템 코러스/딜레이를 씁니다. 따라서 이 스위치는 전체 설정의 것과 같으며, 시스템으로 설정된 모든 프로그램에 영향을 줍니다.","이 프로그램은 시스템 리버브를 씁니다. 따라서 이 스위치는 전체 설정의 것과 같으며, 시스템으로 설정된 모든 프로그램에 영향을 줍니다.","이 프로그램은 자체 코러스/딜레이를 쓰므로 전체 설정의 것은 영향을 주지 않습니다.","이 프로그램은 자체 리버브를 쓰므로 전체 설정의 것은 영향을 주지 않습니다.","이 프로그램의 이펙트","이펙트 1개가 켜져 있습니다. 어느 것이든 에코를 만들 수 있으니 원하지 않는 것은 끄세요.","이펙트 {0}개가 켜져 있습니다. 어느 것이든 에코를 만들 수 있으니 원하지 않는 것은 끄세요.","이 프로그램의 모든 이펙트가 꺼져 있습니다.","{0} 켜기/끄기","{0} · 레이어 꺼짐","사용하지 않는 항목 {0}개 더","{0}. 키타에서 이것을 누르면 이펙트가 전환되므로 저절로 다시 켜질 수 있습니다({1} › 컨트롤에서 변경).","모든 이펙트 끄기","…리버브도 끄기","모든 이펙트와 리버브 끄기","딜레이, 코러스, 레이어 이펙트를 껐습니다. 리버브는 켜져 있습니다.","모든 이펙트를 껐습니다","키타에서 다시 읽기","이펙트가 키타와 일치합니다","키타 내용으로 업데이트했습니다","톤의 이펙트","레이어 이펙트 (MFX)","이펙트 소스","레이어 {0} 이펙트를 껐습니다","이 레이어는 톤에 내장된 이펙트(주로 딜레이)를 씁니다. 그 설정은 편집할 수 없으며, 사용하는 동안 키타는 이 프로그램의 이펙트 스위치를 무시합니다. 여기서 끄거나, 자체를 선택해 원하는 이펙트를 고르세요.","보낸 레이어가 함께 쓰는 추가 이펙트로, 각 레이어의 이펙트 다음에 적용됩니다.","IFX로 보낼 레이어","파라미터 이름은 Roland의 Parameter Guide에서 가져왔습니다. 키타 화면에서는 일부 값의 반올림이 조금 다를 수 있습니다.","너비 (Q)","각 레이어에는 이펙트 앞에 자체 3밴드 EQ가 있습니다. 번호가 있는 점을 옆으로 끌면 주파수, 위아래로 끌면 게인이 바뀝니다. 그래프는 실제 소리가 아닌 설정을 보여 주며 모양은 대략적입니다.","홀드","패턴","음 길이","게이트 타임","옥타브 범위","셔플","양","단위","속도는 템포를 따릅니다({0} BPM, 화면 위에서 설정).","아르페지오 레이어","여기서 켠 레이어만 아르페지오를 연주하고, 나머지는 평소대로 연주합니다.","포르타멘토","Portamento 버튼","Hold 버튼","Unison 버튼","Octave − 버튼","Octave + 버튼","Program − 버튼","Program + 버튼","Octave −","Octave +","Program −","Program +","넥 뒷면","넥 앞면, 건반 가까이","넥 앞면, 끝부분 가까이","넥 위의 솟은 바입니다. 아래로 누르세요.","모듈레이션 바 옆의 평평한 띠입니다.","넥 가장자리, Master Volume 옆에 있습니다.","PEDAL 단자에 연결한 페달입니다.","누르고 있는 건반을 더 세게 누르는 것입니다.","래치: 누를 때마다 켜지거나 꺼집니다. 누를 때만: 누르고 있는 동안에만 켜집니다.","넥 앞면","컨트롤 위치","부분을 탭하면 해당 설정으로 이동합니다.","전체 설정을 따르고 있습니다. 여기에서만 설정하려면 이 프로그램으로 바꾸세요.","컨트롤 소스 1–4","전체 설정 › MIDI › 컨트롤 소스가 프로그램일 때 사용됩니다.","리본 밀기","리본 누르기","반응하는 레이어","불이 켜진 레이어가 그 컨트롤에 반응합니다. 애프터터치는 누르고 있는 건반을 더 세게 누르는 것입니다.","프로그램 변경","뱅크 선택","폴리 애프터터치","채널 애프터터치","모듈레이션","익스프레션","음률","키","MIDI 출력 (마스터 건반)","보이스 할당","보이스 예약","건반·벨로시티 범위","건반","아래 페이드","위 페이드","벨로시티 최소","벨로시티 최대","최소 페이드","최대 페이드","수신","레이어별로 덜 쓰는 설정입니다. 여기의 모든 내용은 프로그램과 함께 저장됩니다.","이름","설정","패드","{0} · {1}","{0} → {1}","{0} ({1})","외 변경 {0}건","실행 취소함: {0}","다시 실행함: {0}","{0} 소스","{0} 모드","컨트롤 {0} 감도","컨트롤 {0} 대상","{0} 임계값","{0} 비율","{0} 어택","{0} 릴리스","{0} 니","{0} 출력 게인","{0} 게인","{0} 주파수","{0} 너비","음률 {0}","수신: {0}","레이어 {0} 보이스 예약","레이어 {0} EQ","리본 밀기","페달 극성","톤의 이펙트 사용","음률의 키","비브라토 속도","비브라토 깊이","비브라토 지연","가장 낮은 건반","가장 높은 건반","벨로시티 최소 페이드","벨로시티 최대 페이드","볼륨 노브","MIDI 출력","MIDI 출력: {0}","켜기/끄기","셔플 단위","노이즈 억제","벨로시티 커브 오프셋","전체 코러스/딜레이","전체 리버브","인서트 이펙트","코러스/딜레이","노브","버튼","레이어 {0}만 재생 중입니다. Solo를 다시 탭하면 모두 들립니다.","이 레이어만 듣습니다. 저장되지 않습니다.","모든 레이어의 보이스","레이어 {0}을(를) 레이어 {1}(으)로 복사","레이어 {0}을(를) 레이어 {1}(으)로 복사했습니다","복사함","아직 프로그램 이름을 읽는 중입니다. 잠시 후 다시 시도하세요.","백업을 취소했습니다","백업을 저장했습니다","백업을 저장했지만 항목 {0}개가 응답하지 않았습니다","{1} 백업으로 키타의 {0}을(를) 덮어씁니다. 다른 백업이 없으면 되돌릴 수 없습니다. 계속할까요?","프로그램 1개","프로그램 {0}개","전체 설정","복원이 도중에 멈췄습니다","복원을 마쳤습니다","\"{0}\" 불러오기","\"{0}\"을(를) 불러왔습니다. 프로그램 {1}에 유지하려면 저장을 누르세요.","프로그램 {0}을(를) 마지막 저장({1}) 전 상태로 되돌릴까요?","프로그램 {0}을(를) 복원했습니다","가상 키타를 사용 중입니다(데모 모드).","이 브라우저는 Web MIDI를 지원하지 않습니다.","Google Chrome 또는 Microsoft Edge에서 에디터를 여세요.","MIDI 접근이 허용되었습니다(SysEx 포함).","MIDI 접근이 차단되었습니다.","주소창 오른쪽의 아이콘을 클릭하고 MIDI 기기를 허용한 다음 페이지를 새로 고치세요.","MIDI 기기가 하나도 없습니다.","USB 케이블과 키타 전원을 확인하세요. 다른 USB 포트나 케이블을 써 보세요(충전만 되는 케이블도 있습니다). 블루투스는 먼저 오디오 MIDI 설정 › MIDI 스튜디오 › 블루투스에서 페어링하세요.","MIDI 포트: {0} / {1}","입력 없음","출력 없음","AX-Edge라는 포트가 없습니다. 키타가 다른 이름으로 보이면 위의 연결 설정에서 선택하세요.","키타의 입력/출력 포트가 선택되지 않았습니다.","위의 연결 설정에서 AX-Edge 포트를 선택하세요.","입력 \"{0}\", 출력 \"{1}\" 사용 중.","블루투스 연결로 보입니다.","블루투스 MIDI도 되지만 더 느려서 백업이 오래 걸립니다. 큰 작업에는 USB가 좋습니다.","키타가 식별 요청에 응답했습니다(Roland, 기기 ID {0}).","MIDI 식별 요청에 응답이 없습니다.","다음 테스트를 통과하면 문제없습니다.","키타가 에디터 요청(SysEx)에 응답하지 않습니다.","연결 설정에서 기기 ID를 확인하세요(기본값 17). 다른 앱(Roland 에디터, DAW)이 포트를 쓰고 있지 않은지 확인하세요. 키타를 껐다가 다시 켜세요.","키타가 에디터 요청에 응답합니다(모델 ID {0}, 기기 ID {1}).","왕복 시간: 요청당 약 {0} ms.","조금 느립니다. 블루투스나 USB 허브 때문일 수 있지만 편집은 됩니다.","통신은 되지만 에디터가 연결을 마치지 못했습니다.","연결을 다시 누르세요.","키타의 프로그램 변경 채널: {0}.","꺼져 있으면 Bank Select + Program Change와 MIDI Link로 프로그램을 바꿀 수 없습니다.","키타가 프로그램 변경과 뱅크 선택을 받습니다.","키타가 무시하는 항목: {0}.","프로그램 변경과 뱅크 선택","프로그램 변경","에디터는 SysEx로 프로그램을 바꿀 수 있지만, MIDI Link와 \"Bank Select + Program Change\" 모드에는 이 항목이 켜져 있어야 합니다.","켜기","에디터는 채널 {0}(으)로 프로그램 변경을 보내지만 키타는 채널 {1}에서 받습니다.","채널 {0} 사용","모든 테스트를 마쳤습니다.","연결","팁","백업","옵션","MIDI 로그","결과 복사","테스트 중…","키타가 에디터와 통신하지 않는 이유와 해결 방법을 찾습니다.","팁","결과가 없습니다. '에코'나 '튜닝' 같은 다른 단어로 찾아보세요.","먼저 키타를 연결하거나 데모를 시작하세요","이 브라우저에서는 화면을 켜 둘 수 없습니다","테마","어둡게","고대비","기기 설정 따름","언어","앱 언어","키타에 인쇄되어 있거나 키타 화면에 나오는 이름은 영어 그대로 표시됩니다.","모양","기기 설정 따름은 휴대폰이나 컴퓨터의 밝은/어두운 모드를 따릅니다.","동작 줄이기","밀기, 페이드, 흔들림 효과를 끕니다.","연주와 편집","화면 켜 두기","에디터가 열려 있는 동안 화면이 꺼지지 않게 합니다. 배터리를 더 씁니다.","시작 화면","연결한 뒤 열리는 화면입니다.","저장하지 않고 전환할 때","저장하기 전에 다른 프로그램을 선택하면 어떻게 할지 정합니다.","물어보기","버리기","화살표 이동 범위","프로그램 이름 옆의 ‹ › 버튼입니다.","모든 프로그램","즐겨찾기","가운데 도 표기","옥타브 번호는 제조사마다 다릅니다. Roland는 C4를 씁니다.","진동","경고할 때 짧게 진동합니다.","옵션을 초기화했습니다","옵션 초기화","옵션은 이 기기에만 저장되며 키타를 바꾸지 않습니다.","EZ Edge Editor는 독립적인 앱입니다. Roland Corporation이 제작, 승인 또는 지원하지 않습니다. Roland와 AX-Edge는 Roland Corporation의 상표입니다.","읽는 중… {0}","복원 중… {0}","취소","키타 전체 백업","지금 백업","프로그램 320개, 사용자 톤, 전체 설정을 즐겨찾기와 세트리스트까지 함께 파일 하나로 읽어 옵니다. 실제 키타에 무엇이든 저장하기 전에 하세요. USB로 몇 분 걸립니다.","마지막 백업: {0}","{0}개 실패","아직 백업이 없습니다.","이 파일은 Edge Editor 백업이 아닙니다","백업 파일 열기…","이 브라우저에는 아직 백업이 없습니다","마지막 백업 사용","복원","{0} 백업: {1}.","{0} 프로그램 파일: {1}.","{0} + 전체 설정","에디터로 불러오기","프로그램 하나","에디터의 프로그램 {0}에 불러와 먼저 들어 볼 수 있습니다. 저장을 누르기 전에는 아무것도 기록되지 않습니다.","모두 복원","프로그램만","전체 설정만","이 프로그램 내보내기","마지막 저장 취소 (프로그램 {0}, {1})","마지막 저장 취소","내보내기는 편집 중인 프로그램을 파일로 저장해 공유하거나 나중에 불러올 수 있게 합니다. 마지막 저장 취소는 저장하기 전 프로그램에 있던 내용을 되돌립니다.","전체","편집","키타에서","노트·CC","계속","일시정지","지우기","아직 없습니다. 에디터와 키타가 주고받은 메시지가 여기에 표시됩니다.","프로그램 {0}에 저장하지 않은 변경 사항이 있습니다. {1}(으)로 가기 전에 저장할까요?","비브라토 속도","피치 (반음)","필터","공간","모양","비브라토","피치","믹스","사용할 수 없음","키타 소리로 연주하려면 키타를 연결하거나 데모를 시작하세요.","켜진 항목","프로그램 목록","레이어 {0} 이펙트: {1}","{0} 정확한 값","이 레이어에서는 사용할 수 없음","{0} ~ {1}","X (왼쪽–오른쪽)","Y (아래–위)","패드 변경을 취소했습니다","소리 초기화","편집으로 유지했습니다. 키타에 남기려면 저장을 누르세요.","유지","놓으면 원래대로","팁: 패드로 이펙트를 움직이려면 사운드 › 이펙트에서 이 레이어의 이펙트를 자체로 설정하세요.","연주하면서 패드를 끌거나, 숫자를 탭해 정확한 값을 넣으세요. 변경은 바로 적용되며 유지를 누르지 않으면 프로그램을 바꿀 때 사라집니다.","변경 사항을 버렸습니다","미세 조정","값 입력","한 단계 내리기","한 단계 올리기","초기화","다시 찾기","Assignable Control 노브","Master Volume 노브","채널 {0}","대상 {0}","평균율","순정률 장조","순정률 단조","피타고라스 음률","중전음률","아랍 음률","USB 케이블로 키타를 이 컴퓨터에 연결하고 전원을 켠 다음 \u003cb>키타 연결\u003c/b>을 클릭하세요.\u003cbr>브라우저가 MIDI 기기 사용을 물으면 허용을 선택하세요.","AX-Edge MIDI 포트를 찾을 수 없습니다. USB 케이블과 키타 전원을 확인하거나 \u003cb>도구 › 연결\u003c/b>에서 포트를 선택하세요.\u003cbr>(블루투스를 쓰나요? 먼저 \u003cb>Mac에서 블루투스로 연결\u003c/b>의 단계를 따르세요.)","Mac에서 블루투스로 연결","Windows에서는 USB 케이블을 사용하세요.","도움말 및 개인정보","독립적인 에디터이며 Roland Corporation이 제작하거나 승인하지 않았습니다.","가상 키타를 선택하면 둘러볼 수 있습니다.","iPhone이나 iPad에서 EZ Edge Editor를 닫아 키타의 블루투스를 비워 두세요.","키타에서 MENU/WRITE를 누르고 SYSTEM을 선택한 다음 Bluetooth를 ON으로 설정하세요.","Mac에서 \u003cb>오디오 MIDI 설정\u003c/b>을 열고 \u003cb>윈도우 › MIDI 스튜디오 보기\u003c/b>를 선택하세요.","도구 막대에서 \u003cb>블루투스 구성\u003c/b>을 클릭한 다음 키타 옆의 \u003cb>연결\u003c/b>을 클릭하세요.","Chrome이나 Edge의 이 페이지로 돌아와 \u003cb>키타 연결\u003c/b>을 클릭하세요.","iPhone이나 iPad에서는 \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">무료 앱\u003c/a>을 사용하세요.","iPhone과 iPad의 브라우저는 MIDI 기기에 접근할 수 없습니다. 실제 키타를 편집하려면 \u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">무료 앱\u003c/a>을 받으세요. 가상 키타는 이 브라우저에서 작동합니다.","이 브라우저는 MIDI 기기에 접근할 수 없습니다. 키타를 연결하려면 \u003cb>Google Chrome\u003c/b> 또는 \u003cb>Microsoft Edge\u003c/b>에서 이 페이지를 여세요. 가상 키타는 모든 브라우저에서 작동합니다.","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>USB COMPUTER 단자를 사용하세요. 드라이버가 필요 없습니다. 백업에는 이쪽이 더 빠릅니다.\u003c/dd> \u003cdt>블루투스\u003c/dt>\u003cdd>키타에서 MENU/WRITE를 누르고 SYSTEM을 선택한 다음 Bluetooth를 ON으로 설정하세요. Mac에서는 오디오 MIDI 설정 › MIDI 스튜디오 › 블루투스에서 페어링하세요. iPhone이나 iPad에서는 EZ Edge Editor 앱 안에서 페어링하세요.\u003c/dd>\u003c/dl> \u003cp>둘 다 소리가 아닌 MIDI만 전송합니다. 키타 소리를 들으려면 헤드폰, 앰프 또는 믹서가 필요합니다.\u003c/p>","앱 사용법","알아 두면 좋은 기능","\u003cdl>\u003cdt>세밀한 조정\u003c/dt>\u003cdd>슬라이더 옆의 숫자를 탭하면 − 와 + 버튼이 나옵니다. 길게 누르면 계속 움직입니다. 연주 화면에서는 값을 직접 입력할 수도 있습니다.\u003c/dd> \u003cdt>Solo\u003c/dt>\u003cdd>작업 중인 레이어 하나만 들려줍니다. 저장되지 않습니다.\u003c/dd> \u003cdt>A/B\u003c/dt>\u003cdd>편집본과 저장본을 오가며 비교합니다.\u003c/dd> \u003cdt>즐겨찾기\u003c/dt>\u003cdd>프로그램 이름 옆의 별을 탭하세요. 프로그램 목록에서 즐겨찾기를 열면 ‹ › 화살표가 즐겨찾기만 이동합니다.\u003c/dd> \u003cdt>멈추지 않는 음\u003c/dt>\u003cdd>모든 음 멈추기는 연주 화면과 도구 › 연결에 있습니다.\u003c/dd>\u003c/dl>","레이어 열기","넥의 컨트롤","S1~S7 버튼","\u003cp>넥의 버튼 일곱 개에는 S1부터 S7까지 번호가 있습니다. 바꾸지 않았다면 이렇게 동작합니다.\u003c/p> \u003cdl>\u003cdt>S1\u003c/dt>\u003cdd>\u003cb>Portamento.\u003c/b> 음이 다음 음으로 미끄러지듯 이어집니다. 누르면 켜지고 다시 누르면 꺼집니다.\u003c/dd> \u003cdt>S2\u003c/dt>\u003cdd>\u003cb>Hold.\u003c/b> 피아노의 서스테인 페달처럼 누르고 있는 동안 음이 계속 울립니다.\u003c/dd> \u003cdt>S3\u003c/dt>\u003cdd>\u003cb>Unison.\u003c/b> 음정을 조금씩 어긋나게 한 소리를 겹쳐 레이어 1을 두껍게 합니다.\u003c/dd> \u003cdt>S4, S5\u003c/dt>\u003cdd>\u003cb>Octave − 와 +.\u003c/b> 위아래로 최대 3옥타브입니다. 둘을 함께 누르면 원래대로 돌아갑니다.\u003c/dd> \u003cdt>S6, S7\u003c/dt>\u003cdd>\u003cb>Program − 와 +.\u003c/b> 이전 또는 다음 프로그램입니다. Favorite가 켜져 있으면 즐겨찾기를 차례로 이동합니다.\u003c/dd>\u003c/dl> \u003cp>S1~S3은 넥 뒷면, 손가락 아래에 있습니다. S4~S7은 앞면에 있습니다.\u003c/p>","버튼 설정 보기","모듈레이션 바와 리본","\u003cdl>\u003cdt>바\u003c/dt>\u003cdd>솟아 있는 바입니다. 아래로 누르며, 세게 누를수록 효과가 커집니다. 보통 비브라토를 더합니다.\u003c/dd> \u003cdt>리본\u003c/dt>\u003cdd>바 옆의 평평한 띠입니다. 두 가지를 감지합니다. 좌우로 \u003cb>밀기\u003c/b>는 보통 피치를 바꾸고, 더 세게 \u003cb>누르기\u003c/b>는 보통 비브라토를 더합니다.\u003c/dd>\u003c/dl> \u003cp>리본의 두 동작은 따로 설정합니다. 누르기만 하려는데 피치가 바뀐다면 \u003cb>옆으로 밀기\u003c/b>를 꺼짐으로 설정하세요.\u003c/p>","바와 리본 설정 보기","노브와 페달","\u003cp>\u003cb>Assignable Control\u003c/b> 노브는 넥 가장자리, Master Volume 옆에 있습니다. 기능은 직접 고를 수 있습니다. 소리를 어둡게 하는 Cutoff (CC74)를 흔히 씁니다.\u003c/p> \u003cp>노브는 저절로 돌아오지 않습니다. 소리가 먹먹하거나 이상하면 노브가 돌아가 있지 않은지 확인하고 0으로 되돌리세요.\u003c/p> \u003cp>PEDAL 단자에 연결한 \u003cb>페달\u003c/b>도 같은 일을 할 수 있습니다. 반대로 동작하면 극성을 바꾸세요.\u003c/p>","노브 설정 보기","페달 설정 보기","컨트롤의 기능 바꾸기","\u003col>\u003cli>\u003cb>전체 › 컨트롤\u003c/b>을 열고 그림에서 컨트롤을 탭하세요.\u003c/li>\u003cli>메뉴에서 기능을 고르세요.\u003c/li>\u003cli>버튼이라면 동작 방식도 고르세요. \u003cb>래치\u003c/b>는 한 번 누르면 켜지고 다시 누르면 꺼집니다. \u003cb>누를 때만\u003c/b>은 누르고 있는 동안에만 켜집니다.\u003c/li>\u003cli>연주하며 확인하세요. 마음에 들지 않으면 화면 위의 실행 취소를 쓰세요.\u003c/li>\u003c/ol> \u003cp>Cutoff (CC74)처럼 CC 번호가 있는 이름은 표준 MIDI 컨트롤입니다. 탭 템포나 코러스 켜기/끄기 같은 것은 키타 자체 기능입니다.\u003c/p>","전체 컨트롤 열기","프로그램 하나, 또는 전부","\u003cp>각 컨트롤의 기능은 두 곳 중 하나에서 가져옵니다.\u003c/p> \u003cdl>\u003cdt>시스템\u003c/dt>\u003cdd>\u003cb>전체 › 컨트롤\u003c/b>의 설정으로, 이를 쓰는 모든 프로그램이 공유합니다.\u003c/dd>\u003cdt>이 프로그램\u003c/dt>\u003cdd>프로그램 안에 저장된 설정으로, 그 프로그램을 선택한 동안에만 쓰입니다.\u003c/dd>\u003c/dl> \u003cp>\u003cb>{P} › 컨트롤\u003c/b>의 각 카드에 있는 스위치로 고릅니다. 전체에서 바꿨는데 아무 일도 없다면 현재 프로그램이 자체 설정을 쓰고 있을 가능성이 큽니다.\u003c/p>","이 프로그램의 컨트롤 열기","컨트롤이 아무 반응이 없을 때","\u003cp>다음 순서로 확인하세요.\u003c/p> \u003col>\u003cli>\u003cb>기능.\u003c/b> 꺼짐으로 되어 있을 수 있습니다.\u003c/li>\u003cli>\u003cb>설정을 가져오는 곳.\u003c/b> 프로그램이 전체 설정 대신 자체 설정을 쓸 수 있습니다.\u003c/li>\u003cli>\u003cb>반응하는 레이어.\u003c/b> 레이어마다 각 컨트롤을 무시할 수 있습니다. 불이 켜진 칸은 그 레이어가 반응한다는 뜻입니다.\u003c/li>\u003cli>\u003cb>소리 자체.\u003c/b> 어떤 톤은 컨트롤에 거의 또는 전혀 반응하지 않습니다. 다른 프로그램과 비교해 보세요.\u003c/li>\u003c/ol>","반응하는 레이어 보기","키타의 구조","프로그램, 레이어, 톤","\u003cdl>\u003cdt>톤\u003c/dt>\u003cdd>saw lead 같은 하나의 소리입니다.\u003c/dd>\u003cdt>레이어\u003c/dt>\u003cdd>톤 하나를 연주하는 자리로, 레벨, 팬, 건반 범위가 따로 있습니다. Roland 설명서에서는 파트라고 부릅니다.\u003c/dd>\u003cdt>프로그램\u003c/dt>\u003cdd>모든 레이어에 이펙트, 아르페지오, 컨트롤을 합친 것입니다. 키타에서 고르는 것이 바로 이것입니다.\u003c/dd>\u003c/dl> \u003cp>프로그램은 모두 320개이며, 10개 카테고리에 32개씩 있습니다.\u003c/p>","무엇이 어디에 저장되나","\u003cp>\u003cb>프로그램 변경\u003c/b>은 바로 들리지만, \u003cb>저장\u003c/b>을 누르지 않고 프로그램을 바꾸거나 키타를 끄면 사라집니다. 저장하면 그 프로그램에 있던 내용이 바뀝니다.\u003c/p> \u003cp>\u003cb>전체 설정 변경\u003c/b>도 바로 적용되지만 저장 버튼에는 포함되지 않습니다. 재시작 후에도 유지하려면 키타의 버튼을 쓰세요.\u003c/p> \u003col>\u003cli>MENU/WRITE를 누르고 SYSTEM을 선택한 다음 ENTER를 누르세요.\u003c/li>\u003cli>SHIFT를 누른 채 MENU/WRITE를 누르세요.\u003c/li>\u003cli>ENTER를 눌러 확인하세요.\u003c/li>\u003c/ol> \u003cp>코러스, 리버브, 마스터 EQ, 컴프레서는 1단계에서 SYSTEM EFFECT를 선택하세요.\u003c/p>","백업 열기","USB 또는 블루투스로 연결","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>USB COMPUTER 단자를 사용하세요. 드라이버가 필요 없습니다. 백업에는 이쪽이 더 빠릅니다.\u003c/dd> \u003cdt>블루투스\u003c/dt>\u003cdd>키타에서 MENU/WRITE를 누르고 SYSTEM을 선택한 다음 Bluetooth를 ON으로 설정하세요. 그런 다음 휴대폰의 블루투스 설정이 아니라 앱 안에서 페어링하세요.\u003c/dd>\u003c/dl> \u003cp>둘 다 소리가 아닌 MIDI만 전송합니다. 키타 소리를 들으려면 헤드폰, 앰프 또는 믹서가 필요합니다.\u003c/p>","연결 열기","다른 MIDI 장비와 함께 쓰기","\u003cul>\u003cli>\u003cb>레이어 채널.\u003c/b> 레이어 1~4는 기본 채널부터 연속된 네 채널을 씁니다. 기본 채널이 1이면 레이어 1은 채널 1, 레이어 2는 채널 2를 쓰는 식입니다.\u003c/li> \u003cli>\u003cb>다른 기기로 프로그램 바꾸기.\u003c/b> 키타는 프로그램 변경 채널로 신호를 받습니다. 무시하려면 꺼짐으로 설정하세요.\u003c/li> \u003cli>\u003cb>다른 신스 연주하기.\u003c/b> {P} › 레이어 설정에서 레이어의 MIDI 출력을 열고 보내기를 MKB(마스터 건반)로 설정하세요. 그러면 그 레이어가 자체 채널, 뱅크, 프로그램으로 다른 장비를 조종합니다.\u003c/li>\u003c/ul>","MIDI 설정 열기","레이어 설정 열기","보코더와 마이크","\u003col>\u003cli>키타의 MIC INPUT에 \u003cb>다이내믹\u003c/b> 마이크를 연결하세요. 콘덴서 마이크는 지원하지 않습니다.\u003c/li>\u003cli>MIC INPUT 볼륨 노브를 중간쯤에 맞추세요.\u003c/li>\u003cli>Vocoder/Voice 카테고리에서 프로그램을 고르세요. 이름이 'Voc:'로 시작하는 것은 바로 쓸 수 있습니다.\u003c/li>\u003cli>건반을 누른 채 말하거나 노래하세요. 음정은 건반이 정합니다.\u003c/li>\u003c/ol> \u003cp>주변 소리가 들어오면 전체 › 일반에서 마이크 노이즈 억제를 켜세요.\u003c/p>","보코더 열기","노이즈 억제 열기","키타의 편리한 버튼","\u003cdl>\u003cdt>잠금\u003c/dt>\u003cdd>LOCK에 불이 들어올 때까지 길게 누르세요. 패널 버튼이 동작하지 않아 실수로 소리를 바꾸지 않습니다. 넥은 계속 쓸 수 있습니다. 다시 길게 누르면 풀립니다.\u003c/dd> \u003cdt>즐겨찾기\u003c/dt>\u003cdd>FAVORITE ON을 누른 채 0~9를 누르면 현재 프로그램이 등록됩니다. 나중에 FAVORITE를 켜고 번호를 누르세요.\u003c/dd> \u003cdt>배터리\u003c/dt>\u003cdd>SHIFT를 누른 채 FAVORITE BANK를 누르면 잔량이 표시됩니다.\u003c/dd> \u003cdt>자동 꺼짐\u003c/dt>\u003cdd>연주를 멈추면 키타가 저절로 꺼질 수 있습니다. MENU › SYSTEM › Auto Off에서 바꾸세요.\u003c/dd>\u003c/dl>","프로그램 320개가 카테고리별로 있습니다. 하나를 고르면 키타도 바뀝니다. 자주 쓰는 것에는 별표를 하세요.","선택한 프로그램의 소리를 다듬습니다. 톤이 각각 있는 레이어 다섯 개와 이펙트, EQ, 아르페지오, 보코더가 있습니다.","변경은 바로 들리지만, 저장을 눌러야 키타에 남습니다. 실행 취소와 다시 실행은 화면 위에 있습니다.","연주하면서 패드를 끌면 두 설정이 함께 움직입니다. 아래 숫자를 탭하면 정확한 값을 넣을 수 있습니다. 위의 화살표로 프로그램을 바꿉니다.","키타 전체에 적용되는 설정입니다: 튜닝, 마스터 EQ, 공유 리버브, 컨트롤, MIDI.","덮어쓰기 전에 여기서 키타를 백업하세요. 팁은 노브와 버튼의 기능을 설명하고 어떤 설정이든 찾아 줍니다. 연결이 안 되면 연결 테스트가 도움이 됩니다.","USB 케이블과 키타 전원을 확인하세요. 다른 USB 포트나 케이블을 써 보세요(충전만 되는 케이블도 있습니다). Mac의 블루투스는 먼저 오디오 MIDI 설정 › MIDI 스튜디오 › 블루투스에서 페어링하세요.","1/16","1/8","컨트롤 {0} 소스","가상 AX-Edge","밝게","프로그램 정렬","맞바꾸기","끼워 넣기","“{0}”을(를) 골랐습니다. 옮길 자리를 탭하세요.","프로그램 두 개를 탭하면 자리가 바뀝니다. 손잡이를 끌어도 됩니다.","프로그램을 탭한 다음 복사할 슬롯을 탭하세요.","프로그램을 탭한 다음 옮길 슬롯을 탭하세요. 사이에 있는 것들은 밀려납니다.","슬롯 {0}개가 바뀝니다. 아직 아무것도 쓰지 않았습니다.","키타에 쓰기","마지막 정렬 취소","키타에 쓰는 중입니다. 전원을 끄지 마세요.","쓰지 않고 나갈까요?","새 순서를 아직 키타에 보내지 않았습니다.","나가기","계속 정렬","먼저 이 프로그램의 변경 사항을 저장하거나 버리세요","새 순서를 쓸까요?","키타의 프로그램 {0}개를 덮어씁니다. 즐겨찾기와 세트리스트는 프로그램을 따라갑니다. 나중에 취소할 수 있습니다.","키타가 응답을 멈췄습니다. 바뀐 것은 없습니다.","새 순서를 쓰고 확인했습니다","일부는 확인되지 않았습니다","키타가 확인하지 않은 프로그램: {0}. 직접 확인하거나, 정렬을 다시 열고 ‘마지막 정렬 취소’를 누르세요.","프로그램 {0}개를 {1}의 내용으로 되돌립니다. 그 뒤에 저장한 변경 사항은 사라집니다.","키타가 전부 확인하지는 않았습니다. ‘마지막 정렬 취소’를 다시 시도하세요.","프로그램이 원래 자리로 돌아갔습니다","목록","새 세트리스트…","새 세트리스트","프로그램 추가","세트리스트 옵션","이름 바꾸기","세트리스트 삭제","‹ › 화살표로 이 목록 안에서 이동","화살표로 이 목록 안에서 이동","제거","이 세트리스트는 비어 있습니다. ‘프로그램 추가’를 누른 다음 연주할 순서대로 탭하세요.","이 세트리스트에는 이 프로그램뿐입니다","“{0}”에 추가했습니다","사용자 톤","톤 편집…","톤 편집","사용자 톤을 읽는 중…","ZENOLOGY에서 가져오기…","다시 읽기","마지막 톤 저장 취소","슬롯 256개 중 {0}개 사용","아직 사용자 톤이 없습니다. 가져오거나, 레이어의 ‘더 보기’ 메뉴에 있는 ‘톤 편집’으로 만드세요.","키타가 사용자 톤을 보내지 않았습니다","사용자 톤 {0}이(가) 이전 내용으로 돌아갑니다.","사용자 톤 {0} 복원됨","키타가 톤을 확인하지 않았습니다. MIDI 로그를 확인하세요.","키타가 이 톤을 보내지 않았습니다. 다시 시도하세요.","톤을 읽는 중…","톤 이름","이 톤의 변경 사항을 유지할까요?","사용자 톤으로 저장하지 않으면 다른 프로그램을 고를 때 사라집니다.","사용자 톤으로 저장…","계속 편집","톤 저장","키타에는 직접 만든 톤을 위한 슬롯이 256개 있습니다. 모든 프로그램에서 쓸 수 있습니다.","비어 있음","사용자 톤 {0}(으)로 저장","사용자 톤 {0} 바꾸기","이 톤을 바꿀까요?","바꾸기","사용자 톤 {0}에는 “{1}”이(가) 있습니다. 이 톤을 쓰는 프로그램은 새 소리로 연주됩니다.","저장 중…","사용자 톤 {0}(으)로 저장했습니다. 이 레이어에서 계속 쓰려면 프로그램도 저장하세요.","톤 가져오기","파일:","톤 검색…","모두 선택","선택 해제","듣기","정지","듣기는 레이어 {0}에서 톤을 잠시 들려주며, 저장하지 않습니다.","톤 1개 가져오기","톤 {0}개 가져오기","가져오는 중… {0}","빈 사용자 슬롯이 {0}개뿐입니다.","빈 사용자 슬롯이 {0}개 있습니다. 가져온 톤은 앞쪽 빈 슬롯부터 들어갑니다.","AX-Edge에서 쓸 수 없음","확장 웨이브를 써서 소리가 다를 수 있음","ZENOLOGY 톤 파일(.svz 또는 .bin)이 아닙니다","이 파일에는 톤이 없습니다","톤 {0}개를 확인하지 못했습니다. 연주하기 전에 확인하세요.","톤 {0}개를 사용자 톤으로 가져왔습니다","톤을 사용자 톤으로 가져왔습니다","사용자 톤 1개","사용자 톤 {0}개","프로그램 {0}개 + 사용자 톤 {1}개","사용자 톤만","복원을 마쳤지만 항목 {0}개를 확인하지 못했습니다","톤 및 ZENOLOGY 데이터 표: Kryštof Andráš의 ax-edge-editor, © 2026, MIT 라이선스에 따라 사용.","웨이브 검색…","웨이브 뱅크","웨이브 목록을 읽는 중…","키타가 웨이브 이름을 보내지 않았습니다. 번호로 고르세요.","웨이브 번호","파셜","파셜 {0}","파셜 {0}","파셜 {0} 켜기/끄기","파셜 {0} 레벨","이 파셜은 파셜 {0}의 소리를 바꾸는 데 쓰여 일부 설정은 효과가 없습니다. ‘톤 전체’에서 바꾸세요.","이 파셜 복사, 맞바꾸기, 초기화","여기로 복사","추가 설정","웨이브","컨트롤","톤 전체","피치 엔벨로프","필터 엔벨로프","레벨 엔벨로프","건반에서 손을 뗌","LFO는 설정을 저절로 위아래로 움직입니다. 비브라토, 와우, 트레몰로에 씁니다.","스텝 커브","스텝 {0}","스텝","모서리를 끄세요. 왼쪽에서 오른쪽은 건반, 아래에서 위는 연주 세기입니다.","모든 파셜","연주하는 동안 컨트롤러로 이 파셜을 움직입니다. 소스마다 설정을 네 개까지 움직일 수 있습니다.","파셜 결합","쌍의 두 번째 파셜로 첫 번째를 변형해 금속성이나 더 거친 소리를 만들 수 있습니다.","이 레이어는 톤의 이펙트가 아니라 자체 이펙트를 쓰므로 여기서 바꿔도 들리지 않습니다.","톤의 이펙트 사용","출력을 MFX로 설정한 파셜이 이 이펙트를 거칩니다.","톱니파","사각파","삼각파","사인파","램프파","삼각파 {0}","사인파 {0}","로우패스","로우패스 {0}","밴드패스","하이패스","피크","톱니파 상승","톱니파 하강","사다리꼴파","샘플 앤 홀드","카오스","빈티지 사인파","싱크","링","크로스 모듈레이션","크로스 모듈레이션 {0}","아래쪽","위쪽","양쪽","모든 건반","카테고리","노트 우선순위","스트레치 튜닝","아날로그 느낌","유니즌 보이스 수","유니즌 디튠","레가토 재트리거 간격","글라이드 모드","글라이드 유형","글라이드 시작점","글라이드 커브","벤드 업, 미세","벤드 다운, 미세","소프트 페달 레벨","소프트 페달 음색","간단한 엔벨로프 (ADSR)","링 레벨","크로스 모듈레이션 깊이","오실레이터 위상 고정","벨로시티로 파셜 전환","페이드 커브","소스","웨이브 그룹","웨이브 (왼쪽)","웨이브 (오른쪽)","파형","파형 반전","싱크 파형","웨이브 게인","펄스 폭","LFO로 펄스 폭 조절","디튠","키 클릭","두께","오실레이터 레벨","FXM (주파수 변조)","FXM 컬러","FXM 깊이","노트 딜레이 모드","노트 딜레이 템포 동기화","노트 딜레이","웨이브 템포 동기화","무작위 피치","건반 따라가기","비브라토 양","스테레오 디튠","엔벨로프 양","엔벨로프 양, 미세","벨로시티별 엔벨로프","벨로시티별 어택","벨로시티별 릴리스","엔벨로프 시간이 건반을 따라감","엔벨로프 벨로시티 커브","엔벨로프 모드","LFO가 엔벨로프를 다시 시작","타임 {0}","레벨 {0}","시작 레벨","끝 레벨","서스테인","필터 모델","필터 유형","VCF 유형","기울기","로우 컷","컷오프","벨로시티별 컷오프","따라가기 기준 건반","벨로시티별 레조넌스","벨로시티별 레벨","건반에 따른 레벨","시작 건반","방향","팬이 건반을 따라감","무작위 팬","교대 팬","스테레오 폭","템포 따라가기","속도","속도 변화","오프셋","딜레이","딜레이가 건반을 따라감","페이드 모드","페이드 시간","건반마다 다시 시작","피치에","필터에","레벨에","팬에","시작 위상","저음 게인","중음 게인","고음 게인","저음 주파수","중음 주파수","고음 주파수","중음 폭","이 건반 위는 울림 유지","울림 감쇠","리댐퍼","대상","LFO 함께 묶기","피치 드리프트","피치 드리프트 주기","상태 (노화)","피치 하강","필터 게인 보정","나만의 톤 만들기","\u003col>\u003cli>레이어의 \u003cb>더 보기\u003c/b>를 열고 \u003cb>톤 편집…\u003c/b>을 누르세요.\u003c/li>\u003cli>톤은 최대 네 개의 \u003cb>파셜\u003c/b>을 섞은 것입니다. 하나를 골라 웨이브를 정하고 필터와 레벨로 다듬으세요. 바꾸는 대로 바로 들립니다.\u003c/li>\u003cli>\u003cb>저장\u003c/b>을 누르고 슬롯을 고르세요. 키타에는 직접 만든 톤을 위한 슬롯이 256개 있습니다.\u003c/li>\u003cli>레이어에서 새 톤을 계속 쓰려면 프로그램도 저장하세요.\u003c/li>\u003c/ol> \u003cp>만든 톤은 톤 목록의 \u003cb>사용자 톤\u003c/b>에 있습니다. Roland ZENOLOGY로 만든 톤(.svz 및 .bin 파일)도 거기서 가져올 수 있습니다.\u003c/p>","프로그램 정렬과 세트리스트 만들기","\u003cdl>\u003cdt>정렬\u003c/dt>\u003cdd>프로그램 목록 위의 화살표 두 개 버튼으로 프로그램을 맞바꾸거나 복사하거나 옮길 수 있습니다. ‘키타에 쓰기’를 누르기 전에는 아무것도 쓰지 않으며, 나중에 취소할 수 있습니다.\u003c/dd> \u003cdt>세트리스트\u003c/dt>\u003cdd>프로그램 목록에서 즐겨찾기를 열고 메뉴에서 ‘새 세트리스트…’를 고르세요. 연주할 순서대로 프로그램을 추가하면 ‹ › 화살표로 차례대로 이동합니다.\u003c/dd>\u003c/dl>","프로그램 목록 열기","EZ Edge Editor는 MIT 라이선스로 공개된 오픈 소스입니다. 소스 코드: github.com/jetpackjuggler/ez-edge-editor","Roland ZENOLOGY로 만든 톤을 .svz 또는 .bin 파일로 추가합니다. 가져올 톤을 고르고 먼저 들어 볼 수 있습니다.","파일은 ZENOLOGY의 Export for Hardware 기능으로 만듭니다. Model Expansion으로 만든 소리는 내보낼 수 없습니다.","파일 선택…","예시 톤 사용해 보기","예시 톤","연주하려면 레이어에서 톤 목록을 열고 사용자 톤을 선택하세요.","간단 모드","연주, 사운드, 전체 화면에 큰 슬라이더와 버튼 몇 개만 표시합니다. 사라지는 것은 없습니다. 끄면 모든 설정이 다시 보입니다.","간단 모드가 꺼졌습니다. 도구 › 옵션에 있습니다.","모든 설정 보기","처음으로","깜짝 사운드","건반 감도","가볍게는 살짝 쳐도 크게 울립니다. 무겁게는 더 세게 쳐야 합니다.","튜닝","프로그램의 다른 이펙트를 대신합니다. 실행 취소하면 돌아옵니다.","선택한 프로그램을 위한 큰 슬라이더입니다. 깜짝 사운드는 무작위 프로그램으로 바꾸고 소리를 새로 섞습니다. 실행 취소하면 돌아옵니다.","연주하면서 패드를 드래그해 소리를 바꾸세요.","키타 전체의 조옮김, 튜닝, 건반 감도입니다.","속도","옥타브 수","건반에서 손을 떼도 계속 연주합니다.","이 프로그램의 톤 중 하나는 늦게 울리는 음도 연주합니다. 프로그램을 바꿀 때까지 꺼집니다.","앱 설치","전용 아이콘에서 전체 화면으로 열리고 인터넷 없이도 작동합니다.","브라우저 메뉴를 열고 \u003cb>홈 화면에 추가\u003c/b> 또는 \u003cb>앱 설치\u003c/b>를 선택하세요.","USB 케이블로 키타를 이 휴대폰이나 태블릿에 연결하고 전원을 켠 다음 \u003cb>키타 연결\u003c/b>을 탭하세요.\u003cbr>USB-C 어댑터가 필요할 수 있습니다. 브라우저가 MIDI 기기 사용을 물으면 허용을 선택하세요.","설치되었습니다. 아이콘에서 여세요.","AX-Edge MIDI 포트를 찾을 수 없습니다. USB 케이블과 키타 전원을 확인하거나 \u003cb>도구 › 연결\u003c/b>에서 포트를 선택하세요."]</script>
<script type="application/json" id="lang-zh-Hans">["程序","撤销","撤销 (⌘Z)","重做","重做 (⇧⌘Z)","跟随其他 MIDI 设备切换预设","连接、备份、MIDI 日志","蓝牙配对","保存","▶ 演示","连接","未连接","搜索程序…","全部","★ 收藏","跳到某个类别","连接你的 AX-Edge","用 USB 线把它接到这台 Mac，然后点按\u003cb>连接\u003c/b>。\u003cbr>Chrome 会询问 MIDI 访问权限：请允许。","打开 Keytar 电源，轻点\u003cb>通过蓝牙配对\u003c/b>，再从列表中选择 AX-Edge。\u003cbr>之后它会自动连接。","通过蓝牙配对","连接 Keytar","▶ 用模拟 Keytar 试试","演奏","程序","全局设置","上一个程序","下一个程序","程序 {0}","加入收藏","取消收藏","正在载入程序","比较已保存版本和编辑版本：点按听已保存版本，再点按一次回到你的编辑","放弃更改，并从 Keytar 重新载入这个程序","还原","保存到程序","音量","速度","提示：点按音色名称可浏览声音；更改会立即在 Keytar 上听到。","选择音色","搜索 1,296 个音色…（例如 saw lead、piano、pad）","完成","关闭","当其他 MIDI 设备（效果器板、音箱模拟器、DAW 等）切换预设时，Keytar 会跟着切换程序。","启用","监听设备","通道","模式","相同编号（+ 偏移）","自定义对应","传入预设 N →","Keytar 程序 N +","传入预设 (1–128)","Keytar 程序","+ 添加一行","测试（演示）","模拟踏板发送的预设","发送","最近收到","工具","AX-Edge 输入","AX-Edge 输出","连接测试","打开附近的蓝牙 MIDI 设备列表。","设置 MIDI Link","让其他 MIDI 设备切换 Keytar 的程序。","当前：","开","有音停不下来？","停止所有音","让仍在响的音全部停止。","高级","设备 ID","默认 17 (10H)。连接时自动检测。","型号 ID","00 00 00 52（默认）","00 00 77（备用）","程序切换方式","SysEx（Setup 区块）","PC 通道","从 Keytar 重新读取程序名称","重置模拟 Keytar","演示中保存的内容会留在这个浏览器里。","查找设置或提示…","查找设置或提示","再看一次导览","显示原始字节","\u003cb style=\"color:var(--accent)\">演示\u003c/b> · 声音只是大致预览，并非真正的 AX-Edge · 用鼠标或 A–L 键演奏（Z/X = 八度）","‹ oct","oct ›","跳过","下一步","更改尚未保存","保存并切换","放弃更改","留在这里","声音","全局","这个浏览器不支持 Web MIDI。请在 \u003cb>Google Chrome\u003c/b> 或 Edge 中打开此文件。","MIDI 访问被阻止 ({0})。点按地址栏中的图标以允许 MIDI，然后重试。","Keytar 已断开","未找到 AX-Edge","还没有 Keytar。轻点\u003cb>通过蓝牙配对\u003c/b>，选择 AX-Edge，然后回到这里。","未找到 AX-Edge 的 MIDI 端口。请检查 USB 线以及 Keytar 是否已开机，或在\u003cb>工具 › 连接\u003c/b>中选择端口。\u003cbr>（蓝牙：请先在\u003ci>音频 MIDI 设置 → MIDI 工作室 → 蓝牙\u003c/i>中配对。）","正在与 Keytar 通信…","Keytar 没有响应","Keytar 已连接，但没有回应编辑器。","运行连接测试","演示 · {0}","模拟 Keytar","已连接：{0}","未保存的更改已丢失：Keytar 上切换了程序","请先连接 Keytar","所有音已停止","Keytar 没有响应。请检查连接，然后重新选择程序。","正在读取程序名称… {0}/320","你还没有备份这台 Keytar。保存会覆盖程序 {0}。\n\n按“OK”（确定）仍然保存。按“取消”打开“工具 › 备份”。","已保存到程序 {0}","已发送，但 Keytar 没有确认保存。请查看 MIDI 日志。","双击可重置","声码器 开/关","人声混合","合成器电平","话筒灵敏度","输出","清晰度","包络","想让字词更清楚：调高“人声混合”加入原声，把“清晰度”（话筒高通）设在约 2.5–5 kHz 以找回齿音，使用“锐利”包络；如果合成器盖过人声，就稍微降低“合成器电平”。“话筒灵敏度”请保持在刚好不出现噪声的位置。","声码器","设置","用户音色 {0}","未知音色","复音","单音","所有音层已设为{0}。保存后才会保留。","发声","各音层的设置不同（或跟随各自的音色）。请查看每个音层的卡片。","混合","正在载入…","音层 开/关","音层 {0}","点按选择音色","‹ 上一个","下一个 ›","声像","八度","明亮度","共振","起音","衰减","释音","滑音","滑音时间","效果","合唱","混响","键域","至","更多","连奏","齐奏","弯音范围","移调","微调","力度","颤音速度","颤音深度","颤音延迟","响应控制","触控带","触控带按压","调制条","可指派旋钮","踏板","触后","琶音","关","把音色、声音调整、键域、EQ 和效果复制到另一个音层。可用 ⌘Z 撤销。","复制","音层复制到","正在听已保存版本","● 更改尚未保存","这是你唯一的收藏","收藏","箭头只在收藏中切换","‹ › 只在收藏中切换","还没有收藏。点按程序旁的 ★ 即可添加。","未找到程序。","音层 {0} 音色","所有音色","未找到音色。","— 选择 —","通道 {1} 的预设 {0} → Keytar 程序 {2}","通道 {1} 的预设 {0}（未对应）","MIDI Link：程序 {0}","任意通道","要把模拟 Keytar 重置为出厂程序吗？","单音/复音","上一个程序","下一个程序","降八度","升八度","向下移调","向上移调","合唱 开/关","混响 开/关","EQ 开/关","压缩器 开/关","IFX 开/关","琶音 开/关","琶音保持","齐奏 开/关","弯音模式","开始/停止","敲击速度","向下弯音","向上弯音","声部渐变 1","声部渐变 2","弯音","音色","开","锐利","柔和","长","系统","轻","中","重","锁定","瞬时","标准","反向","单次","限制","完整","正常","独立","上行","下行","上下行","随机","音符顺序","所有使用系统合唱/延迟的程序共用，包括程序 {0}。","所有使用系统混响的程序共用，包括程序 {0}。","所有使用系统合唱/延迟的程序共用。","所有使用系统混响的程序共用。","程序 {0} 不使用这个：它有独立的合唱/延迟（状态：{1}）。关闭这个不会改变那个程序的声音。","程序 {0} 不使用这个：它有独立的混响（状态：{1}）。关闭这个不会改变那个程序的声音。","关闭程序 {0} 自己的","程序 {0}：合唱/延迟已关闭。保存程序才会保留。","程序 {0}：混响已关闭。保存程序才会保留。","让程序 {0} 使用这个","保存程序才会保留","此程序","系统（所有程序）","使用的效果","正在编辑系统效果，所有设为“系统”的程序共用。","正在编辑程序 {0} 的独立合唱/延迟。按“保存”才会保留。","正在编辑程序 {0} 的独立混响。按“保存”才会保留。","类型","电平","发送到混响","只显示有名称的","显示全部 20 个槽位","类型参数（原始值）","这些是 Keytar 存储的原始值。Roland 没有公布 AX-Edge 每个槽位的含义，因此名称可能不完全对应。要确认的话，在 Keytar 上改动一项，看哪个数字会变。","连接 Keytar（或启动演示）以查看全局设置。","合唱 / 延迟","常规","主调音","整体移调","系统速度","速度来源","音律","话筒降噪","阈值","键盘","力度曲线","曲线偏移","琴颈按钮 S1–S7","调制条、触控带、旋钮和踏板","按下","左右滑动","用力按","转动","极性","如果踏板动作相反，请切换极性。","这些是系统默认值。程序可在“{0} › 控制”中使用自己的设置。","通道","基本通道","音层 1 使用这个通道。音层 2 到 4 使用后面三个。","程序变更通道","其他设备可以在这个通道上切换程序。","程序切换","接收程序变更","接收音色库选择","发送程序变更","发送音色库选择","外接键盘","遥控键盘","打开后，可用另一台 MIDI 键盘演奏 Keytar 的声音。","控制源","声音和效果可以响应的四个 MIDI 控制器。","控制源","控制 {0}","主 EQ","左右拖动带编号的圆点调频率，上下拖动调增益。图形显示的是设置，不是实时声音。曲线为近似形状。","图形显示的是设置，不是实时声音。曲线为近似形状。","输入增益","低频","中频","高频","中频 {0}","增益","频率","主压缩器","低频/中频分界","中频/高频分界","这些设置适用于所有程序。","重启后如何保留","合唱发送","混响发送","效果","效果 开/关","{0} 设置","Thru：无效果。请在上方选择效果类型。","让控制器实时改变这个效果。来源是控制器（CC 编号、弯音、触后或系统控制）；灵敏度是它推动目标的幅度。","灵敏度","实时控制","音层","EQ","控制","音层设置","EQ 与压缩","合唱与混响","EQ 已关闭","输出电平","输入电平 (dB)","压缩量 (dB)","响","低频段","中频段","高频段","所有频段","比率","拐点","输出增益","混合","各频段不同的项目：{0}。在你移动控制之前，各频段保持不变；移动后三个频段会一起设定。","这里的每个控制都会同时设定三个频段。","低、中、高频一起调整","设置来自","音层 {0} 效果","音色自带效果（内置于 {0}）","Thru（无效果）","音层使用音色自带效果时，程序的开关会被忽略。在这里关闭会把音层切换为“独立”并关闭效果。","请在下方为音层 {0} 选择效果类型","插入效果 (IFX)","{0} · 音层 {1}","{0} · 没有音层发送到这里","{0} · 来自全局设置","{0} · 此程序独立","这个程序使用系统合唱/延迟，因此这个开关与“全局设置”中的相同，会影响所有设为“系统”的程序。","这个程序使用系统混响，因此这个开关与“全局设置”中的相同，会影响所有设为“系统”的程序。","这个程序使用自己的合唱/延迟，因此“全局设置”中的不会影响它。","这个程序使用自己的混响，因此“全局设置”中的不会影响它。","此程序中的效果","有 1 个效果已打开。其中任何一个都可能产生回声；不需要的请关闭。","有 {0} 个效果已打开。其中任何一个都可能产生回声；不需要的请关闭。","此程序中的效果已全部关闭。","{0} 开/关","{0} · 音层关闭","还有 {0} 个未使用","{0}。在 Keytar 上按它会切换这个效果，所以它可能自己又打开（可在“{1} › 控制”中更改）。","关闭所有效果","…混响也关闭","关闭所有效果和混响","延迟、合唱和音层效果已关闭。混响仍然打开。","所有效果已关闭","重新读取 Keytar","效果与 Keytar 一致","已从 Keytar 更新","音色自带效果","音层效果 (MFX)","效果来源","音层 {0} 效果已关闭","这个音层使用音色内置的效果（通常是延迟）。它的设置无法编辑，而且使用期间 Keytar 会忽略此程序的效果开关。可以在这里关闭，或选择“独立”来自己挑选效果。","由你发送过来的音层共用的一个额外效果，排在每个音层自己的效果之后。","发送到 IFX 的音层","参数名称来自 Roland 的 Parameter Guide。Keytar 屏幕上某些数值的取整可能略有不同。","宽度 (Q)","每个音层在效果之前都有自己的三段 EQ。左右拖动带编号的圆点调频率，上下拖动调增益。图形显示的是设置，不是实时声音，形状为近似。","保持","样式","音符长度","门限时间","八度范围","摇摆","程度","每","快慢跟随速度（{0} BPM，在顶部设置）。","使用琶音的音层","只有在这里打开的音层会演奏琶音，其他音层照常演奏。","滑音 (Portamento)","Portamento 按钮","Hold 按钮","Unison 按钮","Octave − 按钮","Octave + 按钮","Program − 按钮","Program + 按钮","Octave −","Octave +","Program −","Program +","琴颈背面","琴颈正面，靠近琴键","琴颈正面，靠近末端","琴颈上凸起的长条。向下按压。","调制条旁边的平面长带。","在琴颈边缘，Master Volume 旁边。","接在 PEDAL 插孔上的踏板。","更用力地按住已按下的琴键。","锁定：每按一次切换开或关。瞬时：只在按住时打开。","琴颈正面","控制的位置","轻点某个部分可跳到它的设置。","正在跟随全局设置。切换到“此程序”即可只在这里设置。","控制源 1–4","当“全局设置 › MIDI › 控制源”设为“程序”时使用。","触控带滑动","触控带按压","哪些音层会响应","亮起：该音层响应这个控制。触后是指更用力地按住已按下的琴键。","程序变更","音色库选择","复音触后","通道触后","调制","表情","音律","调","MIDI 输出（主控键盘）","发声分配","发声预留","琴键与力度范围","琴键","低端渐变","高端渐变","力度下限","力度上限","力度下限渐变","力度上限渐变","接收","每个音层较少用到的设置。这里的内容都会随程序保存。","名称","设置","触控板","{0} · {1}","{0} → {1}","{0}（{1}）","另有 {0} 项更改","已撤销：{0}","已重做：{0}","{0} 来源","{0} 模式","控制 {0} 灵敏度","控制 {0} 目标","{0} 阈值","{0} 比率","{0} 起音","{0} 释音","{0} 拐点","{0} 输出增益","{0} 增益","{0} 频率","{0} 宽度","音律 {0}","接收：{0}","音层 {0} 发声预留","音层 {0} EQ","触控带滑动","踏板极性","使用音色自带效果","音律的调","颤音速度","颤音深度","颤音延迟","最低键","最高键","力度下限渐变","力度上限渐变","音量旋钮","MIDI 输出","MIDI 输出：{0}","开/关","摇摆单位","降噪","力度曲线偏移","全局合唱/延迟","全局混响","插入效果","合唱/延迟","旋钮","按钮","现在只播放音层 {0}。再次轻点 Solo 可听到全部。","只听这个音层。不会保存。","所有音层的发声","把音层 {0} 复制到音层 {1}","已把音层 {0} 复制到音层 {1}","已复制","仍在读取程序名称。请稍后再试。","备份已取消","备份已保存","备份已保存，但有 {0} 项没有响应","这会用 {1} 的备份覆盖 Keytar 上的{0}。没有另一份备份就无法撤销。要继续吗？","1 个程序","{0} 个程序","全局设置","恢复中途停止","恢复完成","载入“{0}”","已载入“{0}”。按“保存”可把它留在程序 {1} 中。","要把程序 {0} 恢复到上次保存（{1}）之前的样子吗？","程序 {0} 已恢复","正在使用模拟 Keytar（演示模式）。","这个浏览器不支持 Web MIDI。","请在 Google Chrome 或 Microsoft Edge 中打开编辑器。","已允许 MIDI 访问（含 SysEx）。","MIDI 访问被阻止。","点按地址栏右侧的图标，允许 MIDI 设备，然后重新载入页面。","没有任何 MIDI 设备。","请检查 USB 线以及 Keytar 是否已开机。试试另一个 USB 端口或另一条线（有些线只能充电）。使用蓝牙时，请先在“音频 MIDI 设置 › MIDI 工作室 › 蓝牙”中配对。","MIDI 端口：{0} / {1}。","无输入","无输出","没有名为 AX-Edge 的端口。如果 Keytar 以其他名称显示，请在上方的连接设置中选择。","未选择 Keytar 的输入/输出端口。","请在上方的连接设置中选择 AX-Edge 端口。","正在使用输入“{0}”和输出“{1}”。","这看起来是蓝牙连接。","蓝牙 MIDI 可以使用，但比较慢：备份需要更久。大型操作建议用 USB。","Keytar 回应了身份请求（Roland，设备 ID {0}）。","MIDI 身份请求没有回应。","只要下一项测试通过就没有问题。","Keytar 没有回应编辑器请求 (SysEx)。","请检查连接设置中的设备 ID（默认 17）。确认没有其他应用（Roland 编辑器、DAW）占用端口。把 Keytar 关机再开机。","Keytar 回应编辑器请求（型号 ID {0}，设备 ID {1}）。","往返时间：每次请求约 {0} ms。","有点慢。可能是蓝牙或 USB 集线器造成的；编辑仍可使用。","通信正常，但编辑器还没有完成连接。","请再按一次“连接”。","Keytar 的程序变更通道：{0}。","设为关时，Bank Select + Program Change 和 MIDI Link 无法切换程序。","Keytar 接受程序变更和音色库选择。","Keytar 忽略：{0}。","程序变更和音色库选择","程序变更","编辑器仍可通过 SysEx 切换程序，但 MIDI Link 和“Bank Select + Program Change”模式需要打开这些。","打开","编辑器在通道 {0} 上发送程序变更，但 Keytar 监听的是通道 {1}。","使用通道 {0}","所有测试完成。","连接","提示","备份","选项","MIDI 日志","复制结果","正在测试…","找出 Keytar 无法与编辑器通信的原因以及解决办法。","提示","没有结果。换个词试试，例如“回声”或“调音”。","请先连接 Keytar 或启动演示","这个浏览器无法在这里保持屏幕常亮","主题","深色","高对比度","跟随设备","语言","App 语言","印在 Keytar 上或显示在它屏幕上的名称保持英文。","外观","“跟随设备”会使用手机或电脑的浅色或深色模式。","减少动态效果","关闭滑动、淡入淡出和抖动。","演奏与编辑","保持屏幕常亮","编辑器打开时屏幕不会熄灭。会更耗电。","启动画面","连接后打开的画面。","未保存时切换程序","在保存之前选择其他程序时的处理方式。","询问我","直接放弃","箭头切换范围","程序名称旁的 ‹ › 按钮。","所有程序","收藏","中央 C 记为","各品牌的八度编号不同。Roland 使用 C4。","振动","出现警告时短暂振动。","选项已重置","重置选项","选项只保存在这台设备上，绝不会改变 Keytar。","EZ Edge Editor 是一款独立 App，并非由 Roland Corporation 制作、认可或提供支持。Roland 和 AX-Edge 是 Roland Corporation 的商标。","正在读取… {0}","正在恢复… {0}","取消","备份整台 Keytar","立即备份","把全部 320 个程序、用户音色和全局设置，连同收藏和曲目单，读取到一个文件中。在真正的 Keytar 上保存任何内容之前请先备份。通过 USB 需要几分钟。","上次备份：{0}","{0} 项失败","还没有备份。","该文件不是 Edge Editor 的备份","打开备份文件…","这个浏览器中还没有备份","使用上次备份","恢复","{0} 的备份：{1}。","{0} 的程序文件：{1}。","{0} + 全局设置","载入编辑器","单个程序","把它载入编辑器的程序 {0}，方便先试听。按“保存”之前不会写入任何内容。","全部恢复","仅程序","仅全局设置","导出此程序","撤销上次保存（程序 {0}，{1}）","撤销上次保存","“导出”会把正在编辑的程序存成文件，方便分享或以后载入。“撤销上次保存”会恢复上次保存之前程序中的内容。","全部","编辑","来自 Keytar","音符与 CC","继续","暂停","清除","还没有内容。编辑器与 Keytar 之间的消息会显示在这里。","程序 {0} 有未保存的更改。切换到 {1} 之前要保存吗？","颤音速度","音高（半音）","滤波","空间","形状","颤音","音高","混合","不可用","连接 Keytar（或启动演示）即可用它的声音演奏。","已开","程序列表","音层 {0} 效果：{1}","{0} 精确值","此音层不可用","{0} 至 {1}","X（左–右）","Y（下–上）","已撤销触控板的更改","重置声音","已作为编辑保留。按“保存”即可写入。","保留","松开后弹回","提示：想用触控板控制效果，请在“声音 › 效果”中把这个音层的效果设为“独立”。","边演奏边在触控板上拖动，或轻点数字输入精确值。更改立即生效；除非按“保留”，否则切换程序后会消失。","已放弃更改","微调","输入数值","减少一级","增加一级","重置","再次查找","Assignable Control 旋钮","Master Volume 旋钮","通道 {0}","目标 {0}","平均律","纯律大调","纯律小调","毕达哥拉斯律","中庸全音律","阿拉伯音律","用 USB 线把 Keytar 接到这台电脑，打开电源，然后点按\u003cb>连接 Keytar\u003c/b>。\u003cbr>浏览器询问是否允许 MIDI 设备时，请选择“允许”。","未找到 AX-Edge 的 MIDI 端口。请检查 USB 线以及 Keytar 是否已开机，或在\u003cb>工具 › 连接\u003c/b>中选择端口。\u003cbr>（使用蓝牙？请先按照\u003cb>在 Mac 上通过蓝牙连接\u003c/b>中的步骤操作。）","在 Mac 上通过蓝牙连接","在 Windows 上请使用 USB 线。","帮助与隐私","独立编辑器，并非由 Roland Corporation 制作或认可。","选择模拟 Keytar 可以先看看。","关闭 iPhone 或 iPad 上的 EZ Edge Editor，以免它占用 Keytar 的蓝牙。","在 Keytar 上按 MENU/WRITE，选择 SYSTEM，把 Bluetooth 设为 ON。","在 Mac 上打开\u003cb>音频 MIDI 设置\u003c/b>，选择\u003cb>窗口 › 显示 MIDI 工作室\u003c/b>。","点按工具栏中的\u003cb>配置蓝牙\u003c/b>，再点按 Keytar 旁边的\u003cb>连接\u003c/b>。","回到 Chrome 或 Edge 中的这个页面，点按\u003cb>连接 Keytar\u003c/b>。","在 iPhone 或 iPad 上，请使用\u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">免费 App\u003c/a>。","iPhone 和 iPad 上的浏览器无法使用 MIDI 设备。要在这里编辑真正的 Keytar，请下载\u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">免费 App\u003c/a>。模拟 Keytar 可以在这个浏览器中使用。","这个浏览器无法使用 MIDI 设备。请在 \u003cb>Google Chrome\u003c/b> 或 \u003cb>Microsoft Edge\u003c/b> 中打开本页面来连接 Keytar。模拟 Keytar 在任何浏览器中都能使用。","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>使用 USB COMPUTER 端口，无需驱动程序。备份时这种方式更快。\u003c/dd> \u003cdt>蓝牙\u003c/dt>\u003cdd>在 Keytar 上按 MENU/WRITE，选择 SYSTEM，把 Bluetooth 设为 ON。在 Mac 上，请在“音频 MIDI 设置 › MIDI 工作室 › 蓝牙”中配对。在 iPhone 或 iPad 上，请在 EZ Edge Editor App 内配对。\u003c/dd>\u003c/dl> \u003cp>两种方式都只传输 MIDI，不传输声音。要听到 Keytar，仍然需要耳机、音箱或调音台。\u003c/p>","使用本 App","值得了解的快捷操作","\u003cdl>\u003cdt>微调\u003c/dt>\u003cdd>轻点滑块旁的数字会出现 − 和 + 按钮，按住可持续调整。在“演奏”中也可以直接输入数值。\u003c/dd> \u003cdt>Solo\u003c/dt>\u003cdd>编辑某个音层时只播放它。绝不会保存。\u003c/dd> \u003cdt>A/B\u003c/dt>\u003cdd>在你的编辑和已保存版本之间切换，方便比较。\u003c/dd> \u003cdt>收藏\u003c/dt>\u003cdd>轻点程序名称旁的星号。在程序列表中打开“收藏”，‹ › 箭头就只在收藏中切换。\u003c/dd> \u003cdt>停不下来的音\u003c/dt>\u003cdd>“停止所有音”在“演奏”画面和“工具 › 连接”中。\u003c/dd>\u003c/dl>","打开音层","琴颈上的控制","按钮 S1 到 S7","\u003cp>琴颈上的七个按钮编号为 S1 到 S7。如果没有改过，它们的作用如下：\u003c/p> \u003cdl>\u003cdt>S1\u003c/dt>\u003cdd>\u003cb>Portamento。\u003c/b>音与音之间平滑滑动。按一次打开，再按一次关闭。\u003c/dd> \u003cdt>S2\u003c/dt>\u003cdd>\u003cb>Hold。\u003c/b>按住时音会持续，就像钢琴的延音踏板。\u003c/dd> \u003cdt>S3\u003c/dt>\u003cdd>\u003cb>Unison。\u003c/b>叠加多个略微失谐的声音，让音层 1 更厚实。\u003c/dd> \u003cdt>S4、S5\u003c/dt>\u003cdd>\u003cb>Octave − 和 +。\u003c/b>上下各最多 3 个八度。同时按下两个可恢复正常。\u003c/dd> \u003cdt>S6、S7\u003c/dt>\u003cdd>\u003cb>Program − 和 +。\u003c/b>上一个或下一个程序。打开 Favorite 时，会在收藏中依次切换。\u003c/dd>\u003c/dl> \u003cp>S1 到 S3 在琴颈背面，手指下方。S4 到 S7 在正面。\u003c/p>","查看按钮设置","调制条和触控带","\u003cdl>\u003cdt>调制条\u003c/dt>\u003cdd>凸起的长条。向下按，越用力效果越强。通常会加入颤音。\u003c/dd> \u003cdt>触控带\u003c/dt>\u003cdd>调制条旁边的平面长带。它感应两种动作：左右\u003cb>滑动\u003c/b>，通常会弯音；用力\u003cb>按压\u003c/b>，通常会加入颤音。\u003c/dd>\u003c/dl> \u003cp>触控带的两种动作分开设置。如果只想按压却不小心弯音，请把\u003cb>左右滑动\u003c/b>设为关。\u003c/p>","查看调制条和触控带设置","旋钮和踏板","\u003cp>\u003cb>Assignable Control\u003c/b> 旋钮在琴颈边缘，Master Volume 旁边。它的功能由你选择。常见的选择是 Cutoff (CC74)，会让声音变暗。\u003c/p> \u003cp>旋钮不会自动弹回。如果某个程序听起来沉闷或奇怪，请检查旋钮是否还开着，并把它转回 0。\u003c/p> \u003cp>接在 PEDAL 插孔上的\u003cb>踏板\u003c/b>也能做同样的事。如果动作相反，请切换极性。\u003c/p>","查看旋钮设置","查看踏板设置","更改控制的功能","\u003col>\u003cli>打开\u003cb>全局 › 控制\u003c/b>，在图中轻点要改的控制。\u003c/li>\u003cli>从菜单中选择功能。\u003c/li>\u003cli>如果是按钮，还要选择动作方式。\u003cb>锁定\u003c/b>按一次打开，再按一次关闭。\u003cb>瞬时\u003c/b>只在按住时打开。\u003c/li>\u003cli>演奏试试看。如果不合适，屏幕顶部有“撤销”。\u003c/li>\u003c/ol> \u003cp>带 CC 编号的名称，例如 Cutoff (CC74)，是标准 MIDI 控制。其他的，例如“敲击速度”或“合唱 开/关”，是 Keytar 内置的功能。\u003c/p>","打开全局控制","一个程序，还是全部","\u003cp>每个控制的功能来自以下两处之一：\u003c/p> \u003cdl>\u003cdt>系统\u003c/dt>\u003cdd>\u003cb>全局 › 控制\u003c/b>中的设置，所有使用它的程序共用。\u003c/dd>\u003cdt>此程序\u003c/dt>\u003cdd>存储在程序里的设置，只在选中该程序时使用。\u003c/dd>\u003c/dl> \u003cp>在\u003cb>{P} › 控制\u003c/b>中，用每张卡片上的开关来选择。如果在“全局”中更改后没有反应，当前程序很可能使用自己的设置。\u003c/p>","打开此程序的控制","控制没有反应时","\u003cp>请依次检查：\u003c/p> \u003col>\u003cli>\u003cb>它的功能。\u003c/b>可能设为了关。\u003c/li>\u003cli>\u003cb>功能的来源。\u003c/b>程序可能使用自己的设置，而不是全局设置。\u003c/li>\u003cli>\u003cb>哪些音层会响应。\u003c/b>每个音层都可以忽略任意控制。亮起的方块表示该音层会响应。\u003c/li>\u003cli>\u003cb>声音本身。\u003c/b>有些音色对某个控制反应很小或完全没有反应。请与另一个程序比较。\u003c/li>\u003c/ol>","查看哪些音层会响应","Keytar 的工作方式","程序、音层和音色","\u003cdl>\u003cdt>音色\u003c/dt>\u003cdd>单个声音，例如 saw lead。\u003c/dd>\u003cdt>音层\u003c/dt>\u003cdd>演奏一个音色的位置，有自己的电平、声像和键域。Roland 说明书称之为声部。\u003c/dd>\u003cdt>程序\u003c/dt>\u003cdd>所有音层加上效果、琶音和控制。你在 Keytar 上选择的就是它。\u003c/dd>\u003c/dl> \u003cp>共有 320 个程序：十个类别，每类 32 个。\u003c/p>","保存了什么，存在哪里","\u003cp>\u003cb>程序的更改\u003c/b>会立即听到，但如果不按\u003cb>保存\u003c/b>，切换程序或关掉 Keytar 后就会丢失。保存会替换该程序原有的内容。\u003c/p> \u003cp>\u003cb>全局的更改\u003c/b>也会立即生效，但不包含在“保存”之内。要在重启后保留，请使用 Keytar 自己的按钮：\u003c/p> \u003col>\u003cli>按 MENU/WRITE，选择 SYSTEM，再按 ENTER。\u003c/li>\u003cli>按住 SHIFT 并按 MENU/WRITE。\u003c/li>\u003cli>按 ENTER 确认。\u003c/li>\u003c/ol> \u003cp>对于合唱、混响、主 EQ 和压缩器，请在第 1 步选择 SYSTEM EFFECT。\u003c/p>","打开备份","通过 USB 或蓝牙连接","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>使用 USB COMPUTER 端口，无需驱动程序。备份时这种方式更快。\u003c/dd> \u003cdt>蓝牙\u003c/dt>\u003cdd>在 Keytar 上按 MENU/WRITE，选择 SYSTEM，把 Bluetooth 设为 ON。然后在 App 内配对，而不是在手机的蓝牙设置中。\u003c/dd>\u003c/dl> \u003cp>两种方式都只传输 MIDI，不传输声音。要听到 Keytar，仍然需要耳机、音箱或调音台。\u003c/p>","打开连接","与其他 MIDI 设备一起使用","\u003cul>\u003cli>\u003cb>音层通道。\u003c/b>音层 1 到 4 从基本通道开始，使用连续四个通道。如果基本通道是 1，音层 1 就在通道 1，音层 2 在通道 2，以此类推。\u003c/li> \u003cli>\u003cb>从其他设备切换程序。\u003c/b>Keytar 监听它的程序变更通道。设为关即可忽略。\u003c/li> \u003cli>\u003cb>演奏另一台合成器。\u003c/b>在“{P} › 音层设置”中打开某个音层的 MIDI 输出，把“发送”设为 MKB（主控键盘）。这个音层就会用自己的通道、音色库和程序控制另一台设备。\u003c/li>\u003c/ul>","打开 MIDI 设置","打开音层设置","声码器和话筒","\u003col>\u003cli>把\u003cb>动圈\u003c/b>话筒接到 Keytar 的 MIC INPUT。不支持电容话筒。\u003c/li>\u003cli>把 MIC INPUT 音量旋钮转到大约中间。\u003c/li>\u003cli>从 Vocoder/Voice 类别中选择程序。名称以“Voc:”开头的可以直接使用。\u003c/li>\u003cli>按住琴键，说话或唱歌。音高由琴键决定。\u003c/li>\u003c/ol> \u003cp>如果收到周围的声音，请在“全局 › 常规”中打开话筒降噪。\u003c/p>","打开声码器","打开降噪","Keytar 上的实用按钮","\u003cdl>\u003cdt>锁定\u003c/dt>\u003cdd>按住 LOCK 直到亮起。面板按钮会停止响应，避免误触换掉声音。琴颈仍可使用。再次按住即可解锁。\u003c/dd> \u003cdt>收藏\u003c/dt>\u003cdd>按住 FAVORITE ON，再按 0 到 9 存储当前程序。之后打开 FAVORITE 并按数字即可。\u003c/dd> \u003cdt>电池\u003c/dt>\u003cdd>按住 SHIFT 并按 FAVORITE BANK 可查看电量。\u003c/dd> \u003cdt>自动关机\u003c/dt>\u003cdd>停止演奏后，Keytar 可能会自动关机。可在 MENU › SYSTEM › Auto Off 中更改。\u003c/dd>\u003c/dl>","全部 320 个程序，按类别排列。选一个，Keytar 就会切换过去。给常用的加上星号。","塑造所选的程序：五个音层，各有自己的音色，还有效果、EQ、琶音和声码器。","每次更改都会立即听到，但只有按“保存”才会留在 Keytar 里。“撤销”和“重做”在屏幕顶部。","边演奏边在触控板上拖动，可同时改变两项设置；也可以轻点下方的数字输入精确值。顶部的箭头用来切换程序。","整台 Keytar 的设置：调音、主 EQ、共用混响、控制和 MIDI。","在覆盖保存之前，先在这里备份 Keytar。提示会说明旋钮和按钮的作用，并能找到任何设置。连接不上时，连接测试可以帮忙。","请检查 USB 线以及 Keytar 是否已开机。试试另一个 USB 端口或另一条线（有些线只能充电）。在 Mac 上使用蓝牙时，请先在“音频 MIDI 设置 › MIDI 工作室 › 蓝牙”中配对。","1/16","1/8","控制 {0} 来源","模拟 AX-Edge","浅色","排列程序","交换","插入","已选中“{0}”。点按要放的位置。","点按两个程序即可交换位置。也可以拖动手柄。","点按一个程序，再点按要复制到的槽位。","点按一个程序，再点按要移到的槽位。中间的程序会顺移。","{0} 个槽位会改变。尚未写入任何内容。","写入 Keytar","撤销上次排列","正在写入 Keytar。请不要关机。","不写入就离开？","新的顺序还没有发送到 Keytar。","离开","继续排列","请先保存或放弃对此程序的更改","写入新的顺序？","Keytar 上的 {0} 个程序会被覆盖。收藏和曲目单会跟随各自的程序。之后可以撤销。","Keytar 停止响应。没有任何更改。","新的顺序已写入并核对","有些内容没有得到确认","Keytar 没有确认这些程序：{0}。请检查它们，或重新打开排列并按“撤销上次排列”。","{0} 个程序会恢复到 {1} 时的内容。之后保存的更改会丢失。","Keytar 没有全部确认。请再试一次“撤销上次排列”。","程序已回到原来的位置","列表","新建曲目单…","新建曲目单","添加程序","曲目单选项","重命名","删除曲目单","‹ › 箭头在此列表中切换","箭头在此列表中切换","移除","此曲目单是空的。按“添加程序”，然后按演奏顺序点按所需的程序。","这个曲目单里只有这一个程序","已添加到“{0}”","用户音色","编辑音色…","编辑音色","正在读取用户音色…","从 ZENOLOGY 导入…","重新读取","撤销上次音色保存","已用 {0} / 256 个槽位","还没有用户音色。可以导入，或在音层的“更多”菜单中用“编辑音色”制作一个。","Keytar 没有发送用户音色","用户音色 {0} 会恢复到之前的内容。","用户音色 {0} 已恢复","Keytar 没有确认这个音色。请查看 MIDI 日志。","Keytar 没有发送这个音色。请重试。","正在读取音色…","音色名称","保留对此音色的更改？","除非保存为用户音色，否则选择其他程序时更改会丢失。","保存为用户音色…","继续编辑","保存音色","Keytar 有 256 个槽位存放自制音色。任何程序都可以使用。","空","保存为用户音色 {0}","替换用户音色 {0}","替换这个音色？","替换","用户音色 {0} 里是“{1}”。使用它的程序会改用新的声音。","正在保存…","已保存为用户音色 {0}。请同时保存程序，让此音层继续使用它。","导入音色","来自：","搜索音色…","全选","取消全选","试听","停止","试听会暂时在音层 {0} 上播放音色，不会保存。","导入 1 个音色","导入 {0} 个音色","正在导入… {0}","只有 {0} 个空闲的用户槽位。","有 {0} 个空闲的用户槽位。导入的音色会从最前面的空位开始放。","无法在 AX-Edge 上使用","使用扩展波形，声音可能不同","这不是 ZENOLOGY 音色文件（.svz 或 .bin）","该文件中没有音色","有 {0} 个音色无法确认。演奏前请检查。","已将 {0} 个音色导入用户音色","已将音色导入用户音色","1 个用户音色","{0} 个用户音色","{0} 个程序 + {1} 个用户音色","仅用户音色","恢复完成，但有 {0} 项无法确认","音色与 ZENOLOGY 数据表：Kryštof Andráš 的 ax-edge-editor，© 2026，依据 MIT 许可证使用。","搜索波形…","波形库","正在读取波形列表…","Keytar 没有发送波形名称。请按编号选择。","波形编号","Partial","Partial {0}","Partial {0}","Partial {0} 开/关","Partial {0} 电平","这个 Partial 用来塑造 Partial {0}，所以它自己的部分设置不起作用。可在“整个音色”中更改。","复制、交换或重置此 Partial","复制到","更多设置","波形","控制","整个音色","音高包络","滤波器包络","电平包络","松开琴键","LFO 会自动上下移动某个设置：颤音、哇音或震音。","步进曲线","步 {0}","步数","拖动角点。从左到右是琴键，从下到上是弹奏力度。","所有 Partial","让控制器在演奏时改变此 Partial。每个来源最多可以控制四个设置。","组合 Partial","一对中的第二个 Partial 可以塑造第一个，得到金属感或更硬的声音。","此音层使用自己的效果，而不是音色的效果，所以这里的更改听不到。","使用音色的效果","输出设为 MFX 的 Partial 会经过此效果。","锯齿波","方波","三角波","正弦波","斜坡波","三角波 {0}","正弦波 {0}","低通","低通 {0}","带通","高通","峰值","上升锯齿波","下降锯齿波","梯形波","采样保持","混沌","复古正弦波","同步","环形调制","交叉调制","交叉调制 {0}","下方","上方","两侧","所有琴键","类别","音符优先级","拉伸调音","模拟感","齐奏声部数","齐奏失谐","连奏重触发音程","滑音模式","滑音类型","滑音起点","滑音曲线","上弯音，微调","下弯音，微调","弱音踏板电平","弱音踏板音色","简单包络 (ADSR)","环形调制电平","交叉调制深度","锁定振荡器相位","按力度切换 Partial","渐变曲线","来源","波形组","波形（左）","波形（右）","波形类型","反转波形","同步波形","波形增益","脉冲宽度","LFO 控制脉冲宽度","失谐","按键声","厚度","振荡器电平","FXM（频率调制）","FXM 色彩","FXM 深度","音符延迟模式","音符延迟跟随速度","音符延迟","波形跟随速度","随机音高","跟随琴键","颤音量","立体声失谐","包络量","包络量，微调","力度控制包络","力度控制起音","力度控制释音","包络时间跟随琴键","包络力度曲线","包络模式","LFO 重启包络","时间 {0}","电平 {0}","起始电平","结束电平","延音","滤波器型号","滤波器类型","VCF 类型","斜率","低切","截止频率","力度控制截止频率","跟随琴键的基准键","力度控制共振","力度控制电平","随琴键变化的电平","起始琴键","方向","声像跟随琴键","随机声像","交替声像","立体声宽度","跟随速度","速率","速率变化","偏移","延迟","延迟跟随琴键","渐变模式","渐变时间","每次按键重新开始","作用于音高","作用于滤波器","作用于电平","作用于声像","起始相位","低频增益","中频增益","高频增益","低频频率","中频频率","高频频率","中频宽度","此键以上自由延续","自由延续衰减","再制音 (Redamper)","目标","联动 LFO","音高漂移","音高漂移周期","状态（老化）","音高下坠","滤波器增益校正","制作自己的音色","\u003col>\u003cli>在音层上打开\u003cb>更多\u003c/b>，然后按\u003cb>编辑音色…\u003c/b>\u003c/li>\u003cli>一个音色最多由四个 \u003cb>Partial\u003c/b> 混合而成。选一个，选好波形，再用滤波器和电平来塑造。每个更改都会立即听到。\u003c/li>\u003cli>按\u003cb>保存\u003c/b>并选择槽位。Keytar 有 256 个槽位存放自制音色。\u003c/li>\u003cli>请同时保存程序，让音层继续使用新音色。\u003c/li>\u003c/ol> \u003cp>你的音色在音色列表的\u003cb>用户音色\u003c/b>里。也可以在那里导入用 Roland ZENOLOGY 制作的音色（.svz 和 .bin 文件）。\u003c/p>","排列程序，制作曲目单","\u003cdl>\u003cdt>排列\u003c/dt>\u003cdd>程序列表上方的双箭头按钮可以交换、复制或移动程序。按“写入 Keytar”之前不会写入任何内容，之后也可以撤销。\u003c/dd> \u003cdt>曲目单\u003c/dt>\u003cdd>在程序列表中打开收藏，从菜单中选择“新建曲目单…”。按演奏顺序添加程序，然后用 ‹ › 箭头逐个切换。\u003c/dd>\u003c/dl>","打开程序列表","EZ Edge Editor 是采用 MIT 许可证的开源软件。源代码：github.com/jetpackjuggler/ez-edge-editor","添加用 Roland ZENOLOGY 制作的音色（.svz 或 .bin 文件）。你可以选择要导入哪些，并先试听。","要生成文件，请使用 ZENOLOGY 的 Export for Hardware 功能。用 Model Expansion 制作的声音无法导出。","选择文件…","试用示例音色","示例音色","要演奏，请在音层上打开音色列表，然后选择用户音色。","简易模式","演奏、声音和全局只显示几个大滑块和按钮。不会丢失任何内容：关闭后即可重新看到全部控件。","简易模式已关闭。可在工具 › 选项中找到。","显示全部控件","重新开始","给我惊喜","键盘手感","“轻”轻弹也很响。“重”需要更用力。","调音","这会取代程序中的另一个效果。撤销可恢复。","为所选程序准备的几个大滑块。“给我惊喜”会跳到随机程序并改变其声音。撤销可返回。","演奏时在触控板上拖动即可改变声音。","整台键盘吉他的移调、调音和键盘手感。","速度","八度数","松开琴键后继续演奏。","此程序的一个音色还会延迟发声。在切换程序之前，该功能保持关闭。","安装应用","从专属图标全屏打开，没有网络也能使用。","打开浏览器菜单，选择\u003cb>添加到主屏幕\u003c/b>或\u003cb>安装应用\u003c/b>。","用 USB 线把 Keytar 接到这部手机或平板电脑，打开电源，然后点按\u003cb>连接 Keytar\u003c/b>。\u003cbr>可能需要 USB-C 转接头。浏览器询问是否允许 MIDI 设备时，请选择“允许”。","已安装。请从图标打开。","未找到 AX-Edge 的 MIDI 端口。请检查 USB 线以及 Keytar 是否已开机，或在\u003cb>工具 › 连接\u003c/b>中选择端口。"]</script>
<script type="application/json" id="lang-zh-Hant">["程式","復原","復原 (⌘Z)","重做","重做 (⇧⌘Z)","跟隨其他 MIDI 裝置切換預設","連線、備份、MIDI 記錄","藍牙配對","儲存","▶ 示範","連線","未連線","搜尋程式…","全部","★ 收藏","跳到某個類別","連線你的 AX-Edge","用 USB 線把它接到這台 Mac，然後點一下\u003cb>連線\u003c/b>。\u003cbr>Chrome 會詢問 MIDI 存取權限：請允許。","開啟 Keytar 電源，點一下\u003cb>透過藍牙配對\u003c/b>，再從清單中選擇 AX-Edge。\u003cbr>之後它會自動連線。","透過藍牙配對","連線 Keytar","▶ 用模擬 Keytar 試試","演奏","程式","全域設定","上一個程式","下一個程式","程式 {0}","加入收藏","取消收藏","正在載入程式","比較已儲存版本和編輯版本：點一下聽已儲存版本，再點一次回到你的編輯","放棄更改，並從 Keytar 重新載入這個程式","還原","儲存到程式","音量","速度","提示：點一下音色名稱可瀏覽聲音；更改會立即在 Keytar 上聽到。","選擇音色","搜尋 1,296 個音色…（例如 saw lead、piano、pad）","完成","關閉","當其他 MIDI 裝置（效果器板、音箱模擬器、DAW 等）切換預設時，Keytar 會跟著切換程式。","啟用","監聽裝置","通道","模式","相同編號（+ 偏移）","自訂對應","傳入預設 N →","Keytar 程式 N +","傳入預設 (1–128)","Keytar 程式","+ 新增一行","測試（示範）","模擬踏板傳送的預設","傳送","最近收到","工具","AX-Edge 輸入","AX-Edge 輸出","連線測試","開啟附近的藍牙 MIDI 裝置清單。","設定 MIDI Link","讓其他 MIDI 裝置切換 Keytar 的程式。","目前：","開","有音停不下來？","停止所有音","讓仍在響的音全部停止。","進階","裝置 ID","預設 17 (10H)。連線時自動偵測。","型號 ID","00 00 00 52（預設）","00 00 77（備用）","程式切換方式","SysEx（Setup 區塊）","PC 通道","從 Keytar 重新讀取程式名稱","重置模擬 Keytar","示範中儲存的內容會留在這個瀏覽器裡。","尋找設定或提示…","尋找設定或提示","再看一次導覽","顯示原始位元組","\u003cb style=\"color:var(--accent)\">示範\u003c/b> · 聲音只是大致預覽，並非真正的 AX-Edge · 用滑鼠或 A–L 鍵演奏（Z/X = 八度）","‹ oct","oct ›","跳過","下一步","更改尚未儲存","儲存並切換","放棄更改","留在這裡","聲音","全域","這個瀏覽器不支援 Web MIDI。請在 \u003cb>Google Chrome\u003c/b> 或 Edge 中開啟此檔案。","MIDI 存取被阻止 ({0})。點一下位址列中的圖示以允許 MIDI，然後重試。","Keytar 已斷開","未找到 AX-Edge","還沒有 Keytar。點一下\u003cb>透過藍牙配對\u003c/b>，選擇 AX-Edge，然後回到這裡。","未找到 AX-Edge 的 MIDI 連接埠。請檢查 USB 線以及 Keytar 是否已開機，或在\u003cb>工具 › 連線\u003c/b>中選擇連接埠。\u003cbr>（藍牙：請先在\u003ci>音訊 MIDI 設定 → MIDI 錄音室 → 藍牙\u003c/i>中配對。）","正在與 Keytar 通訊…","Keytar 沒有回應","Keytar 已連線，但沒有回應編輯器。","執行連線測試","示範 · {0}","模擬 Keytar","已連線：{0}","未儲存的更改已遺失：Keytar 上切換了程式","請先連線 Keytar","所有音已停止","Keytar 沒有回應。請檢查連線，然後重新選擇程式。","正在讀取程式名稱… {0}/320","你還沒有備份這台 Keytar。儲存會覆蓋程式 {0}。\n\n按「OK」（確定）仍然儲存。按「取消」開啟「工具 › 備份」。","已儲存到程式 {0}","已傳送，但 Keytar 沒有確認儲存。請檢視 MIDI 記錄。","雙擊可重置","聲碼器 開/關","人聲混合","合成器音量","麥克風靈敏度","輸出","清晰度","包絡","想讓字詞更清楚：調高「人聲混合」加入原聲，把「清晰度」（麥克風高通）設在約 2.5–5 kHz 以找回齒音，使用「銳利」包絡；如果合成器蓋過人聲，就稍微降低「合成器音量」。「麥克風靈敏度」請保持在剛好不出現雜訊的位置。","聲碼器","設定","使用者音色 {0}","未知音色","複音","單音","所有音層已設為{0}。儲存後才會保留。","發聲","各音層的設定不同（或跟隨各自的音色）。請檢視每個音層的卡片。","混合","正在載入…","音層 開/關","音層 {0}","點一下選擇音色","‹ 上一個","下一個 ›","聲相","八度","明亮度","共振","起音","衰減","釋音","滑音","滑音時間","效果","合唱","殘響","鍵域","至","更多","連奏","齊奏","彎音範圍","移調","微調","力度","顫音速度","顫音深度","顫音延遲","回應控制","觸控帶","觸控帶按壓","調變條","可指派旋鈕","踏板","觸後","琶音","關","把音色、聲音調整、鍵域、EQ 和效果複製到另一個音層。可用 ⌘Z 復原。","複製","音層複製到","正在聽已儲存版本","● 更改尚未儲存","這是你唯一的收藏","收藏","箭頭只在收藏中切換","‹ › 只在收藏中切換","還沒有收藏。點一下程式旁的 ★ 即可新增。","未找到程式。","音層 {0} 音色","所有音色","未找到音色。","— 選擇 —","通道 {1} 的預設 {0} → Keytar 程式 {2}","通道 {1} 的預設 {0}（未對應）","MIDI Link：程式 {0}","任意通道","要把模擬 Keytar 重置為出廠程式嗎？","單音/複音","上一個程式","下一個程式","降八度","升八度","向下移調","向上移調","合唱 開/關","殘響 開/關","EQ 開/關","壓縮器 開/關","IFX 開/關","琶音 開/關","琶音保持","齊奏 開/關","彎音模式","開始/停止","敲擊速度","向下彎音","向上彎音","聲部漸變 1","聲部漸變 2","彎音","音色","開","銳利","柔和","長","系統","輕","中","重","鎖定","瞬時","標準","反向","單次","限制","完整","正常","獨立","上行","下行","上下行","隨機","音符順序","所有使用系統合唱/延遲的程式共用，包括程式 {0}。","所有使用系統殘響的程式共用，包括程式 {0}。","所有使用系統合唱/延遲的程式共用。","所有使用系統殘響的程式共用。","程式 {0} 不使用這個：它有獨立的合唱/延遲（狀態：{1}）。關閉這個不會改變那個程式的聲音。","程式 {0} 不使用這個：它有獨立的殘響（狀態：{1}）。關閉這個不會改變那個程式的聲音。","關閉程式 {0} 自己的","程式 {0}：合唱/延遲已關閉。儲存程式才會保留。","程式 {0}：殘響已關閉。儲存程式才會保留。","讓程式 {0} 使用這個","儲存程式才會保留","此程式","系統（所有程式）","使用的效果","正在編輯系統效果，所有設為「系統」的程式共用。","正在編輯程式 {0} 的獨立合唱/延遲。按「儲存」才會保留。","正在編輯程式 {0} 的獨立殘響。按「儲存」才會保留。","類型","音量","傳送到殘響","只顯示有名稱的","顯示全部 20 個槽位","類型參數（原始值）","這些是 Keytar 儲存的原始值。Roland 沒有公佈 AX-Edge 每個槽位的含義，因此名稱可能不完全對應。要確認的話，在 Keytar 上改動一項，看哪個數字會變。","連線 Keytar（或啟動示範）以檢視全域設定。","合唱 / 延遲","一般","主調音","整體移調","系統速度","速度來源","音律","麥克風降噪","臨界值","鍵盤","力度曲線","曲線偏移","琴頸按鈕 S1–S7","調變條、觸控帶、旋鈕和踏板","按下","左右滑動","用力按","轉動","極性","如果踏板動作相反，請切換極性。","這些是系統預設值。程式可在「{0} › 控制」中使用自己的設定。","通道","基本通道","音層 1 使用這個通道。音層 2 到 4 使用後面三個。","程式變更通道","其他裝置可以在這個通道上切換程式。","程式切換","接收程式變更","接收音色庫選擇","傳送程式變更","傳送音色庫選擇","外接鍵盤","遙控鍵盤","開啟後，可用另一台 MIDI 鍵盤演奏 Keytar 的聲音。","控制來源","聲音和效果可以回應的四個 MIDI 控制器。","控制來源","控制 {0}","主 EQ","左右拖曳帶編號的圓點調頻率，上下拖曳調增益。圖形顯示的是設定，不是即時聲音。曲線為近似形狀。","圖形顯示的是設定，不是即時聲音。曲線為近似形狀。","輸入增益","低頻","中頻","高頻","中頻 {0}","增益","頻率","主壓縮器","低頻/中頻分界","中頻/高頻分界","這些設定適用於所有程式。","重新啟動後如何保留","合唱傳送","殘響傳送","效果","效果 開/關","{0} 設定","Thru：無效果。請在上方選擇效果類型。","讓控制器即時改變這個效果。來源是控制器（CC 編號、彎音、觸後或系統控制）；靈敏度是它推動目標的幅度。","靈敏度","即時控制","音層","EQ","控制","音層設定","EQ 與壓縮","合唱與殘響","EQ 已關閉","輸出音量","輸入音量 (dB)","壓縮量 (dB)","響","低頻段","中頻段","高頻段","所有頻段","比率","拐點","輸出增益","混合","各頻段不同的項目：{0}。在你移動控制之前，各頻段保持不變；移動後三個頻段會一起設定。","這裡的每個控制都會同時設定三個頻段。","低、中、高頻一起調整","設定來自","音層 {0} 效果","音色內建效果（內建於 {0}）","Thru（無效果）","音層使用音色內建效果時，程式的開關會被忽略。在這裡關閉會把音層切換為「獨立」並關閉效果。","請在下方為音層 {0} 選擇效果類型","插入效果 (IFX)","{0} · 音層 {1}","{0} · 沒有音層傳送到這裡","{0} · 來自全域設定","{0} · 此程式獨立","這個程式使用系統合唱/延遲，因此這個開關與「全域設定」中的相同，會影響所有設為「系統」的程式。","這個程式使用系統殘響，因此這個開關與「全域設定」中的相同，會影響所有設為「系統」的程式。","這個程式使用自己的合唱/延遲，因此「全域設定」中的不會影響它。","這個程式使用自己的殘響，因此「全域設定」中的不會影響它。","此程式中的效果","有 1 個效果已開啟。其中任何一個都可能產生回聲；不需要的請關閉。","有 {0} 個效果已開啟。其中任何一個都可能產生回聲；不需要的請關閉。","此程式中的效果已全部關閉。","{0} 開/關","{0} · 音層關閉","還有 {0} 個未使用","{0}。在 Keytar 上按它會切換這個效果，所以它可能自己又開啟（可在「{1} › 控制」中更改）。","關閉所有效果","…殘響也關閉","關閉所有效果和殘響","延遲、合唱和音層效果已關閉。殘響仍然開啟。","所有效果已關閉","重新讀取 Keytar","效果與 Keytar 一致","已從 Keytar 更新","音色內建效果","音層效果 (MFX)","效果來源","音層 {0} 效果已關閉","這個音層使用音色內建的效果（通常是延遲）。它的設定無法編輯，而且使用期間 Keytar 會忽略此程式的效果開關。可以在這裡關閉，或選擇「獨立」來自己挑選效果。","由你傳送過來的音層共用的一個額外效果，排在每個音層自己的效果之後。","傳送到 IFX 的音層","參數名稱來自 Roland 的 Parameter Guide。Keytar 螢幕上某些數值的取整可能略有不同。","寬度 (Q)","每個音層在效果之前都有自己的三段 EQ。左右拖曳帶編號的圓點調頻率，上下拖曳調增益。圖形顯示的是設定，不是即時聲音，形狀為近似。","保持","樣式","音符長度","門限時間","八度範圍","搖擺","程度","每","快慢跟隨速度（{0} BPM，在頂部設定）。","使用琶音的音層","只有在這裡開啟的音層會演奏琶音，其他音層照常演奏。","滑音 (Portamento)","Portamento 按鈕","Hold 按鈕","Unison 按鈕","Octave − 按鈕","Octave + 按鈕","Program − 按鈕","Program + 按鈕","Octave −","Octave +","Program −","Program +","琴頸背面","琴頸正面，靠近琴鍵","琴頸正面，靠近末端","琴頸上凸起的長條。向下按壓。","調變條旁邊的平面長帶。","在琴頸邊緣，Master Volume 旁邊。","接在 PEDAL 插孔上的踏板。","更用力地按住已按下的琴鍵。","鎖定：每按一次切換開或關。瞬時：只在按住時開啟。","琴頸正面","控制的位置","點一下某個部分可跳到它的設定。","正在跟隨全域設定。切換到「此程式」即可只在這裡設定。","控制來源 1–4","當「全域設定 › MIDI › 控制來源」設為「程式」時使用。","觸控帶滑動","觸控帶按壓","哪些音層會回應","亮起：該音層回應這個控制。觸後是指更用力地按住已按下的琴鍵。","程式變更","音色庫選擇","複音觸後","通道觸後","調變","表情","音律","調","MIDI 輸出（主控鍵盤）","發聲分配","發聲預留","琴鍵與力度範圍","琴鍵","低端漸變","高端漸變","力度下限","力度上限","力度下限漸變","力度上限漸變","接收","每個音層較少用到的設定。這裡的內容都會隨程式儲存。","名稱","設定","觸控板","{0} · {1}","{0} → {1}","{0}（{1}）","另有 {0} 項更改","已復原：{0}","已重做：{0}","{0} 來源","{0} 模式","控制 {0} 靈敏度","控制 {0} 目標","{0} 臨界值","{0} 比率","{0} 起音","{0} 釋音","{0} 拐點","{0} 輸出增益","{0} 增益","{0} 頻率","{0} 寬度","音律 {0}","接收：{0}","音層 {0} 發聲預留","音層 {0} EQ","觸控帶滑動","踏板極性","使用音色內建效果","音律的調","顫音速度","顫音深度","顫音延遲","最低鍵","最高鍵","力度下限漸變","力度上限漸變","音量旋鈕","MIDI 輸出","MIDI 輸出：{0}","開/關","搖擺單位","降噪","力度曲線偏移","全域合唱/延遲","全域殘響","插入效果","合唱/延遲","旋鈕","按鈕","現在只播放音層 {0}。再次點一下 Solo 可聽到全部。","只聽這個音層。不會儲存。","所有音層的發聲","把音層 {0} 複製到音層 {1}","已把音層 {0} 複製到音層 {1}","已複製","仍在讀取程式名稱。請稍後再試。","備份已取消","備份已儲存","備份已儲存，但有 {0} 項沒有回應","這會用 {1} 的備份覆蓋 Keytar 上的{0}。沒有另一份備份就無法復原。要繼續嗎？","1 個程式","{0} 個程式","全域設定","恢復中途停止","恢復完成","載入「{0}」","已載入「{0}」。按「儲存」可把它留在程式 {1} 中。","要把程式 {0} 恢復到上次儲存（{1}）之前的樣子嗎？","程式 {0} 已恢復","正在使用模擬 Keytar（示範模式）。","這個瀏覽器不支援 Web MIDI。","請在 Google Chrome 或 Microsoft Edge 中開啟編輯器。","已允許 MIDI 存取（含 SysEx）。","MIDI 存取被阻止。","點一下位址列右側的圖示，允許 MIDI 裝置，然後重新載入頁面。","沒有任何 MIDI 裝置。","請檢查 USB 線以及 Keytar 是否已開機。試試另一個 USB 連接埠或另一條線（有些線只能充電）。使用藍牙時，請先在「音訊 MIDI 設定 › MIDI 錄音室 › 藍牙」中配對。","MIDI 連接埠：{0} / {1}。","無輸入","無輸出","沒有名為 AX-Edge 的連接埠。如果 Keytar 以其他名稱顯示，請在上方的連線設定中選擇。","未選擇 Keytar 的輸入/輸出連接埠。","請在上方的連線設定中選擇 AX-Edge 連接埠。","正在使用輸入「{0}」和輸出「{1}」。","這看起來是藍牙連線。","藍牙 MIDI 可以使用，但比較慢：備份需要更久。大型操作建議用 USB。","Keytar 回應了識別請求（Roland，裝置 ID {0}）。","MIDI 識別請求沒有回應。","只要下一項測試通過就沒有問題。","Keytar 沒有回應編輯器請求 (SysEx)。","請檢查連線設定中的裝置 ID（預設 17）。確認沒有其他 App（Roland 編輯器、DAW）佔用連接埠。把 Keytar 關機再開機。","Keytar 回應編輯器請求（型號 ID {0}，裝置 ID {1}）。","往返時間：每次請求約 {0} ms。","有點慢。可能是藍牙或 USB 集線器造成的；編輯仍可使用。","通訊正常，但編輯器還沒有完成連線。","請再按一次「連線」。","Keytar 的程式變更通道：{0}。","設為關時，Bank Select + Program Change 和 MIDI Link 無法切換程式。","Keytar 接受程式變更和音色庫選擇。","Keytar 忽略：{0}。","程式變更和音色庫選擇","程式變更","編輯器仍可透過 SysEx 切換程式，但 MIDI Link 和「Bank Select + Program Change」模式需要開啟這些。","開啟","編輯器在通道 {0} 上傳送程式變更，但 Keytar 監聽的是通道 {1}。","使用通道 {0}","所有測試完成。","連線","提示","備份","選項","MIDI 記錄","複製結果","正在測試…","找出 Keytar 無法與編輯器通訊的原因以及解決辦法。","提示","沒有結果。換個詞試試，例如「回聲」或「調音」。","請先連線 Keytar 或啟動示範","這個瀏覽器無法在這裡保持螢幕恆亮","主題","深色","高對比度","跟隨裝置","語言","App 語言","印在 Keytar 上或顯示在它螢幕上的名稱保持英文。","外觀","「跟隨裝置」會使用手機或電腦的淺色或深色模式。","減少動態效果","關閉滑動、淡入淡出和晃動。","演奏與編輯","保持螢幕恆亮","編輯器開啟時螢幕不會熄滅。會更耗電。","啟動畫面","連線後開啟的畫面。","未儲存時切換程式","在儲存之前選擇其他程式時的處理方式。","詢問我","直接放棄","箭頭切換範圍","程式名稱旁的 ‹ › 按鈕。","所有程式","收藏","中央 C 記為","各品牌的八度編號不同。Roland 使用 C4。","振動","出現警告時短暫振動。","選項已重置","重置選項","選項只儲存在這台裝置上，絕不會改變 Keytar。","EZ Edge Editor 是一款獨立 App，並非由 Roland Corporation 製作、認可或提供支援。Roland 和 AX-Edge 是 Roland Corporation 的商標。","正在讀取… {0}","正在恢復… {0}","取消","備份整台 Keytar","立即備份","把全部 320 個程式、使用者音色和全域設定，連同收藏和曲目單，讀取到一個檔案中。在真正的 Keytar 上儲存任何內容之前請先備份。透過 USB 需要幾分鐘。","上次備份：{0}","{0} 項失敗","還沒有備份。","該檔案不是 Edge Editor 的備份","開啟備份檔案…","這個瀏覽器中還沒有備份","使用上次備份","恢復","{0} 的備份：{1}。","{0} 的程式檔案：{1}。","{0} + 全域設定","載入編輯器","單一程式","把它載入編輯器的程式 {0}，方便先試聽。按「儲存」之前不會寫入任何內容。","全部恢復","僅程式","僅全域設定","匯出此程式","復原上次儲存（程式 {0}，{1}）","復原上次儲存","「匯出」會把正在編輯的程式存成檔案，方便分享或以後載入。「復原上次儲存」會恢復上次儲存之前程式中的內容。","全部","編輯","來自 Keytar","音符與 CC","繼續","暫停","清除","還沒有內容。編輯器與 Keytar 之間的訊息會顯示在這裡。","程式 {0} 有未儲存的更改。切換到 {1} 之前要儲存嗎？","顫音速度","音高（半音）","濾波","空間","形狀","顫音","音高","混合","不可用","連線 Keytar（或啟動示範）即可用它的聲音演奏。","已開","程式清單","音層 {0} 效果：{1}","{0} 精確值","此音層不可用","{0} 至 {1}","X（左–右）","Y（下–上）","已復原觸控板的更改","重置聲音","已作為編輯保留。按「儲存」即可寫入。","保留","鬆開後彈回","提示：想用觸控板控制效果，請在「聲音 › 效果」中把這個音層的效果設為「獨立」。","邊演奏邊在觸控板上拖曳，或點一下數字輸入精確值。更改立即生效；除非按「保留」，否則切換程式後會消失。","已放棄更改","微調","輸入數值","減少一級","增加一級","重置","再次尋找","Assignable Control 旋鈕","Master Volume 旋鈕","通道 {0}","目標 {0}","平均律","純律大調","純律小調","畢達哥拉斯律","中庸全音律","阿拉伯音律","用 USB 線把 Keytar 接到這台電腦，開啟電源，然後點一下\u003cb>連線 Keytar\u003c/b>。\u003cbr>瀏覽器詢問是否允許 MIDI 裝置時，請選擇「允許」。","未找到 AX-Edge 的 MIDI 連接埠。請檢查 USB 線以及 Keytar 是否已開機，或在\u003cb>工具 › 連線\u003c/b>中選擇連接埠。\u003cbr>（使用藍牙？請先按照\u003cb>在 Mac 上透過藍牙連線\u003c/b>中的步驟操作。）","在 Mac 上透過藍牙連線","在 Windows 上請使用 USB 線。","幫助與隱私","獨立編輯器，並非由 Roland Corporation 製作或認可。","選擇模擬 Keytar 可以先看看。","關閉 iPhone 或 iPad 上的 EZ Edge Editor，以免它佔用 Keytar 的藍牙。","在 Keytar 上按 MENU/WRITE，選擇 SYSTEM，把 Bluetooth 設為 ON。","在 Mac 上開啟\u003cb>音訊 MIDI 設定\u003c/b>，選擇\u003cb>視窗 › 顯示 MIDI 錄音室\u003c/b>。","點一下工具列中的\u003cb>設定藍牙\u003c/b>，再點一下 Keytar 旁邊的\u003cb>連線\u003c/b>。","回到 Chrome 或 Edge 中的這個頁面，點一下\u003cb>連線 Keytar\u003c/b>。","在 iPhone 或 iPad 上，請使用\u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">免費 App\u003c/a>。","iPhone 和 iPad 上的瀏覽器無法使用 MIDI 裝置。要在這裡編輯真正的 Keytar，請下載\u003ca href=\"https://apps.apple.com/app/id6850044964\" style=\"color:var(--accent)\">免費 App\u003c/a>。模擬 Keytar 可以在這個瀏覽器中使用。","這個瀏覽器無法使用 MIDI 裝置。請在 \u003cb>Google Chrome\u003c/b> 或 \u003cb>Microsoft Edge\u003c/b> 中開啟本頁面來連線 Keytar。模擬 Keytar 在任何瀏覽器中都能使用。","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>使用 USB COMPUTER 連接埠，無需驅動程式。備份時這種方式更快。\u003c/dd> \u003cdt>藍牙\u003c/dt>\u003cdd>在 Keytar 上按 MENU/WRITE，選擇 SYSTEM，把 Bluetooth 設為 ON。在 Mac 上，請在「音訊 MIDI 設定 › MIDI 錄音室 › 藍牙」中配對。在 iPhone 或 iPad 上，請在 EZ Edge Editor App 內配對。\u003c/dd>\u003c/dl> \u003cp>兩種方式都只傳輸 MIDI，不傳輸聲音。要聽到 Keytar，仍然需要耳機、音箱或混音器。\u003c/p>","使用本 App","值得了解的快捷操作","\u003cdl>\u003cdt>微調\u003c/dt>\u003cdd>點一下滑桿旁的數字會出現 − 和 + 按鈕，按住可持續調整。在「演奏」中也可以直接輸入數值。\u003c/dd> \u003cdt>Solo\u003c/dt>\u003cdd>編輯某個音層時只播放它。絕不會儲存。\u003c/dd> \u003cdt>A/B\u003c/dt>\u003cdd>在你的編輯和已儲存版本之間切換，方便比較。\u003c/dd> \u003cdt>收藏\u003c/dt>\u003cdd>點一下程式名稱旁的星號。在程式清單中開啟「收藏」，‹ › 箭頭就只在收藏中切換。\u003c/dd> \u003cdt>停不下來的音\u003c/dt>\u003cdd>「停止所有音」在「演奏」畫面和「工具 › 連線」中。\u003c/dd>\u003c/dl>","開啟音層","琴頸上的控制","按鈕 S1 到 S7","\u003cp>琴頸上的七個按鈕編號為 S1 到 S7。如果沒有改過，它們的作用如下：\u003c/p> \u003cdl>\u003cdt>S1\u003c/dt>\u003cdd>\u003cb>Portamento。\u003c/b>音與音之間平滑滑動。按一次開啟，再按一次關閉。\u003c/dd> \u003cdt>S2\u003c/dt>\u003cdd>\u003cb>Hold。\u003c/b>按住時音會持續，就像鋼琴的延音踏板。\u003c/dd> \u003cdt>S3\u003c/dt>\u003cdd>\u003cb>Unison。\u003c/b>疊加多個略微失諧的聲音，讓音層 1 更厚實。\u003c/dd> \u003cdt>S4、S5\u003c/dt>\u003cdd>\u003cb>Octave − 和 +。\u003c/b>上下各最多 3 個八度。同時按下兩個可恢復正常。\u003c/dd> \u003cdt>S6、S7\u003c/dt>\u003cdd>\u003cb>Program − 和 +。\u003c/b>上一個或下一個程式。開啟 Favorite 時，會在收藏中依次切換。\u003c/dd>\u003c/dl> \u003cp>S1 到 S3 在琴頸背面，手指下方。S4 到 S7 在正面。\u003c/p>","檢視按鈕設定","調變條和觸控帶","\u003cdl>\u003cdt>調變條\u003c/dt>\u003cdd>凸起的長條。向下按，越用力效果越強。通常會加入顫音。\u003c/dd> \u003cdt>觸控帶\u003c/dt>\u003cdd>調變條旁邊的平面長帶。它感應兩種動作：左右\u003cb>滑動\u003c/b>，通常會彎音；用力\u003cb>按壓\u003c/b>，通常會加入顫音。\u003c/dd>\u003c/dl> \u003cp>觸控帶的兩種動作分開設定。如果只想按壓卻不小心彎音，請把\u003cb>左右滑動\u003c/b>設為關。\u003c/p>","檢視調變條和觸控帶設定","旋鈕和踏板","\u003cp>\u003cb>Assignable Control\u003c/b> 旋鈕在琴頸邊緣，Master Volume 旁邊。它的功能由你選擇。常見的選擇是 Cutoff (CC74)，會讓聲音變暗。\u003c/p> \u003cp>旋鈕不會自動彈回。如果某個程式聽起來沉悶或奇怪，請檢查旋鈕是否還開著，並把它轉回 0。\u003c/p> \u003cp>接在 PEDAL 插孔上的\u003cb>踏板\u003c/b>也能做同樣的事。如果動作相反，請切換極性。\u003c/p>","檢視旋鈕設定","檢視踏板設定","更改控制的功能","\u003col>\u003cli>開啟\u003cb>全域 › 控制\u003c/b>，在圖中點一下要改的控制。\u003c/li>\u003cli>從選單中選擇功能。\u003c/li>\u003cli>如果是按鈕，還要選擇動作方式。\u003cb>鎖定\u003c/b>按一次開啟，再按一次關閉。\u003cb>瞬時\u003c/b>只在按住時開啟。\u003c/li>\u003cli>演奏試試看。如果不合適，螢幕頂部有「復原」。\u003c/li>\u003c/ol> \u003cp>帶 CC 編號的名稱，例如 Cutoff (CC74)，是標準 MIDI 控制。其他的，例如「敲擊速度」或「合唱 開/關」，是 Keytar 內建的功能。\u003c/p>","開啟全域控制","一個程式，還是全部","\u003cp>每個控制的功能來自以下兩處之一：\u003c/p> \u003cdl>\u003cdt>系統\u003c/dt>\u003cdd>\u003cb>全域 › 控制\u003c/b>中的設定，所有使用它的程式共用。\u003c/dd>\u003cdt>此程式\u003c/dt>\u003cdd>儲存在程式裡的設定，只在選中該程式時使用。\u003c/dd>\u003c/dl> \u003cp>在\u003cb>{P} › 控制\u003c/b>中，用每張卡片上的開關來選擇。如果在「全域」中更改後沒有反應，目前程式很可能使用自己的設定。\u003c/p>","開啟此程式的控制","控制沒有反應時","\u003cp>請依次檢查：\u003c/p> \u003col>\u003cli>\u003cb>它的功能。\u003c/b>可能設為關。\u003c/li>\u003cli>\u003cb>功能的來源。\u003c/b>程式可能使用自己的設定，而不是全域設定。\u003c/li>\u003cli>\u003cb>哪些音層會回應。\u003c/b>每個音層都可以忽略任意控制。亮起的方塊表示該音層會回應。\u003c/li>\u003cli>\u003cb>聲音本身。\u003c/b>有些音色對某個控制反應很小或完全沒有反應。請與另一個程式比較。\u003c/li>\u003c/ol>","檢視哪些音層會回應","Keytar 的工作方式","程式、音層和音色","\u003cdl>\u003cdt>音色\u003c/dt>\u003cdd>單一聲音，例如 saw lead。\u003c/dd>\u003cdt>音層\u003c/dt>\u003cdd>演奏一個音色的位置，有自己的音量、聲相和鍵域。Roland 說明書稱之為聲部。\u003c/dd>\u003cdt>程式\u003c/dt>\u003cdd>所有音層加上效果、琶音和控制。你在 Keytar 上選擇的就是它。\u003c/dd>\u003c/dl> \u003cp>共有 320 個程式：十個類別，每類 32 個。\u003c/p>","儲存了什麼，存在哪裡","\u003cp>\u003cb>程式的更改\u003c/b>會立即聽到，但如果不按\u003cb>儲存\u003c/b>，切換程式或關掉 Keytar 後就會遺失。儲存會替換該程式原有的內容。\u003c/p> \u003cp>\u003cb>全域的更改\u003c/b>也會立即生效，但不包含在「儲存」之內。要在重新啟動後保留，請使用 Keytar 自己的按鈕：\u003c/p> \u003col>\u003cli>按 MENU/WRITE，選擇 SYSTEM，再按 ENTER。\u003c/li>\u003cli>按住 SHIFT 並按 MENU/WRITE。\u003c/li>\u003cli>按 ENTER 確認。\u003c/li>\u003c/ol> \u003cp>對於合唱、殘響、主 EQ 和壓縮器，請在第 1 步選擇 SYSTEM EFFECT。\u003c/p>","開啟備份","透過 USB 或藍牙連線","\u003cdl>\u003cdt>USB\u003c/dt>\u003cdd>使用 USB COMPUTER 連接埠，無需驅動程式。備份時這種方式更快。\u003c/dd> \u003cdt>藍牙\u003c/dt>\u003cdd>在 Keytar 上按 MENU/WRITE，選擇 SYSTEM，把 Bluetooth 設為 ON。然後在 App 內配對，而不是在手機的藍牙設定中。\u003c/dd>\u003c/dl> \u003cp>兩種方式都只傳輸 MIDI，不傳輸聲音。要聽到 Keytar，仍然需要耳機、音箱或混音器。\u003c/p>","開啟連線","與其他 MIDI 裝置一起使用","\u003cul>\u003cli>\u003cb>音層通道。\u003c/b>音層 1 到 4 從基本通道開始，使用連續四個通道。如果基本通道是 1，音層 1 就在通道 1，音層 2 在通道 2，以此類推。\u003c/li> \u003cli>\u003cb>從其他裝置切換程式。\u003c/b>Keytar 監聽它的程式變更通道。設為關即可忽略。\u003c/li> \u003cli>\u003cb>演奏另一台合成器。\u003c/b>在「{P} › 音層設定」中開啟某個音層的 MIDI 輸出，把「傳送」設為 MKB（主控鍵盤）。這個音層就會用自己的通道、音色庫和程式控制另一台裝置。\u003c/li>\u003c/ul>","開啟 MIDI 設定","開啟音層設定","聲碼器和麥克風","\u003col>\u003cli>把\u003cb>動圈式\u003c/b>麥克風接到 Keytar 的 MIC INPUT。不支援電容麥克風。\u003c/li>\u003cli>把 MIC INPUT 音量旋鈕轉到大約中間。\u003c/li>\u003cli>從 Vocoder/Voice 類別中選擇程式。名稱以「Voc:」開頭的可以直接使用。\u003c/li>\u003cli>按住琴鍵，說話或唱歌。音高由琴鍵決定。\u003c/li>\u003c/ol> \u003cp>如果收到周圍的聲音，請在「全域 › 一般」中開啟麥克風降噪。\u003c/p>","開啟聲碼器","開啟降噪","Keytar 上的實用按鈕","\u003cdl>\u003cdt>鎖定\u003c/dt>\u003cdd>按住 LOCK 直到亮起。面板按鈕會停止作用，避免誤觸換掉聲音。琴頸仍可使用。再次按住即可解鎖。\u003c/dd> \u003cdt>收藏\u003c/dt>\u003cdd>按住 FAVORITE ON，再按 0 到 9 儲存目前程式。之後開啟 FAVORITE 並按數字即可。\u003c/dd> \u003cdt>電池\u003c/dt>\u003cdd>按住 SHIFT 並按 FAVORITE BANK 可檢視電量。\u003c/dd> \u003cdt>自動關機\u003c/dt>\u003cdd>停止演奏後，Keytar 可能會自動關機。可在 MENU › SYSTEM › Auto Off 中更改。\u003c/dd>\u003c/dl>","全部 320 個程式，按類別排列。選一個，Keytar 就會切換過去。給常用的加上星號。","塑造所選的程式：五個音層，各有自己的音色，還有效果、EQ、琶音和聲碼器。","每次更改都會立即聽到，但只有按「儲存」才會留在 Keytar 裡。「復原」和「重做」在螢幕頂部。","邊演奏邊在觸控板上拖曳，可同時改變兩項設定；也可以點一下下方的數字輸入精確值。頂部的箭頭用來切換程式。","整台 Keytar 的設定：調音、主 EQ、共用殘響、控制和 MIDI。","在覆蓋儲存之前，先在這裡備份 Keytar。提示會說明旋鈕和按鈕的作用，並能找到任何設定。連線不上時，連線測試可以幫忙。","請檢查 USB 線以及 Keytar 是否已開機。試試另一個 USB 連接埠或另一條線（有些線只能充電）。在 Mac 上使用藍牙時，請先在「音訊 MIDI 設定 › MIDI 錄音室 › 藍牙」中配對。","1/16","1/8","控制 {0} 來源","模擬 AX-Edge","淺色","排列程式","交換","插入","已選取「{0}」。點按要放的位置。","點按兩個程式即可交換位置。也可以拖曳把手。","點按一個程式，再點按要複製到的槽位。","點按一個程式，再點按要移到的槽位。中間的程式會順移。","{0} 個槽位會改變。尚未寫入任何內容。","寫入 Keytar","復原上次排列","正在寫入 Keytar。請不要關機。","不寫入就離開？","新的順序還沒有傳送到 Keytar。","離開","繼續排列","請先儲存或捨棄對此程式的更改","寫入新的順序？","Keytar 上的 {0} 個程式會被覆寫。收藏和曲目單會跟隨各自的程式。之後可以復原。","Keytar 停止回應。沒有任何更改。","新的順序已寫入並核對","有些內容沒有得到確認","Keytar 沒有確認這些程式：{0}。請檢查它們，或重新開啟排列並按「復原上次排列」。","{0} 個程式會恢復到 {1} 時的內容。之後儲存的更改會遺失。","Keytar 沒有全部確認。請再試一次「復原上次排列」。","程式已回到原來的位置","清單","新增曲目單…","新增曲目單","加入程式","曲目單選項","重新命名","刪除曲目單","‹ › 箭頭在此清單中切換","箭頭在此清單中切換","移除","此曲目單是空的。按「加入程式」，然後依演奏順序點按所需的程式。","這個曲目單裡只有這一個程式","已加入「{0}」","使用者音色","編輯音色…","編輯音色","正在讀取使用者音色…","從 ZENOLOGY 匯入…","重新讀取","復原上次音色儲存","已用 {0} / 256 個槽位","還沒有使用者音色。可以匯入，或在音層的「更多」選單中用「編輯音色」製作一個。","Keytar 沒有傳送使用者音色","使用者音色 {0} 會恢復到之前的內容。","使用者音色 {0} 已恢復","Keytar 沒有確認這個音色。請檢視 MIDI 記錄。","Keytar 沒有傳送這個音色。請重試。","正在讀取音色…","音色名稱","保留對此音色的更改？","除非儲存為使用者音色，否則選擇其他程式時更改會遺失。","儲存為使用者音色…","繼續編輯","儲存音色","Keytar 有 256 個槽位存放自製音色。任何程式都可以使用。","空","儲存為使用者音色 {0}","取代使用者音色 {0}","取代這個音色？","取代","使用者音色 {0} 裡是「{1}」。使用它的程式會改用新的聲音。","正在儲存…","已儲存為使用者音色 {0}。請同時儲存程式，讓此音層繼續使用它。","匯入音色","來自：","搜尋音色…","全選","取消全選","試聽","停止","試聽會暫時在音層 {0} 上播放音色，不會儲存。","匯入 1 個音色","匯入 {0} 個音色","正在匯入… {0}","只有 {0} 個空閒的使用者槽位。","有 {0} 個空閒的使用者槽位。匯入的音色會從最前面的空位開始放。","無法在 AX-Edge 上使用","使用擴充波形，聲音可能不同","這不是 ZENOLOGY 音色檔案（.svz 或 .bin）","該檔案中沒有音色","有 {0} 個音色無法確認。演奏前請檢查。","已將 {0} 個音色匯入使用者音色","已將音色匯入使用者音色","1 個使用者音色","{0} 個使用者音色","{0} 個程式 + {1} 個使用者音色","僅使用者音色","恢復完成，但有 {0} 項無法確認","音色與 ZENOLOGY 資料表：Kryštof Andráš 的 ax-edge-editor，© 2026，依據 MIT 授權條款使用。","搜尋波形…","波形庫","正在讀取波形清單…","Keytar 沒有傳送波形名稱。請按編號選擇。","波形編號","Partial","Partial {0}","Partial {0}","Partial {0} 開/關","Partial {0} 音量","這個 Partial 用來塑造 Partial {0}，所以它自己的部分設定不起作用。可在「整個音色」中更改。","複製、交換或重置此 Partial","複製到","更多設定","波形","控制","整個音色","音高包絡","濾波器包絡","音量包絡","放開琴鍵","LFO 會自動上下移動某個設定：顫音、哇音或震音。","步進曲線","步 {0}","步數","拖曳角點。從左到右是琴鍵，從下到上是彈奏力度。","所有 Partial","讓控制器在演奏時改變此 Partial。每個來源最多可以控制四個設定。","組合 Partial","一對中的第二個 Partial 可以塑造第一個，得到金屬感或更硬的聲音。","此音層使用自己的效果，而不是音色的效果，所以這裡的更改聽不到。","使用音色的效果","輸出設為 MFX 的 Partial 會經過此效果。","鋸齒波","方波","三角波","正弦波","斜坡波","三角波 {0}","正弦波 {0}","低通","低通 {0}","帶通","高通","峰值","上升鋸齒波","下降鋸齒波","梯形波","取樣保持","混沌","復古正弦波","同步","環形調變","交叉調變","交叉調變 {0}","下方","上方","兩側","所有琴鍵","類別","音符優先順序","延展調音","類比感","齊奏聲部數","齊奏失諧","連奏重觸發音程","滑音模式","滑音類型","滑音起點","滑音曲線","上彎音，微調","下彎音，微調","弱音踏板音量","弱音踏板音色","簡單包絡 (ADSR)","環形調變音量","交叉調變深度","鎖定振盪器相位","依力度切換 Partial","漸變曲線","來源","波形組","波形（左）","波形（右）","波形類型","反轉波形","同步波形","波形增益","脈衝寬度","LFO 控制脈衝寬度","失諧","按鍵聲","厚度","振盪器音量","FXM（頻率調變）","FXM 色彩","FXM 深度","音符延遲模式","音符延遲跟隨速度","音符延遲","波形跟隨速度","隨機音高","跟隨琴鍵","顫音量","立體聲失諧","包絡量","包絡量，微調","力度控制包絡","力度控制起音","力度控制釋音","包絡時間跟隨琴鍵","包絡力度曲線","包絡模式","LFO 重啟包絡","時間 {0}","音量 {0}","起始音量","結束音量","延音","濾波器型號","濾波器類型","VCF 類型","斜率","低切","截止頻率","力度控制截止頻率","跟隨琴鍵的基準鍵","力度控制共振","力度控制音量","隨琴鍵變化的音量","起始琴鍵","方向","聲像跟隨琴鍵","隨機聲像","交替聲像","立體聲寬度","跟隨速度","速率","速率變化","偏移","延遲","延遲跟隨琴鍵","漸變模式","漸變時間","每次按鍵重新開始","作用於音高","作用於濾波器","作用於音量","作用於聲像","起始相位","低頻增益","中頻增益","高頻增益","低頻頻率","中頻頻率","高頻頻率","中頻寬度","此鍵以上自由延續","自由延續衰減","再制音 (Redamper)","目標","連動 LFO","音高漂移","音高漂移週期","狀態（老化）","音高下墜","濾波器增益校正","製作自己的音色","\u003col>\u003cli>在音層上開啟\u003cb>更多\u003c/b>，然後按\u003cb>編輯音色…\u003c/b>\u003c/li>\u003cli>一個音色最多由四個 \u003cb>Partial\u003c/b> 混合而成。選一個，選好波形，再用濾波器和音量來塑造。每個更改都會立即聽到。\u003c/li>\u003cli>按\u003cb>儲存\u003c/b>並選擇槽位。Keytar 有 256 個槽位存放自製音色。\u003c/li>\u003cli>請同時儲存程式，讓音層繼續使用新音色。\u003c/li>\u003c/ol> \u003cp>你的音色在音色清單的\u003cb>使用者音色\u003c/b>裡。也可以在那裡匯入用 Roland ZENOLOGY 製作的音色（.svz 和 .bin 檔案）。\u003c/p>","排列程式，製作曲目單","\u003cdl>\u003cdt>排列\u003c/dt>\u003cdd>程式清單上方的雙箭頭按鈕可以交換、複製或移動程式。按「寫入 Keytar」之前不會寫入任何內容，之後也可以復原。\u003c/dd> \u003cdt>曲目單\u003c/dt>\u003cdd>在程式清單中開啟收藏，從選單中選擇「新增曲目單…」。依演奏順序加入程式，然後用 ‹ › 箭頭逐個切換。\u003c/dd>\u003c/dl>","開啟程式清單","EZ Edge Editor 是採用 MIT 授權條款的開源軟體。原始碼：github.com/jetpackjuggler/ez-edge-editor","加入用 Roland ZENOLOGY 製作的音色（.svz 或 .bin 檔案）。你可以選擇要匯入哪些，並先試聽。","要產生檔案，請使用 ZENOLOGY 的 Export for Hardware 功能。用 Model Expansion 製作的聲音無法匯出。","選擇檔案…","試用範例音色","範例音色","要演奏，請在音層上開啟音色清單，然後選擇使用者音色。","簡易模式","演奏、聲音和全域只顯示幾個大滑桿和按鈕。不會遺失任何內容：關閉後即可重新看到全部控制項。","簡易模式已關閉。可在工具 › 選項中找到。","顯示全部控制項","重新開始","給我驚喜","鍵盤手感","「輕」輕彈也很響。「重」需要更用力。","調音","這會取代程式中的另一個效果。復原可還原。","為所選程式準備的幾個大滑桿。「給我驚喜」會跳到隨機程式並改變其聲音。復原可返回。","演奏時在觸控板上拖曳即可改變聲音。","整台鍵盤吉他的移調、調音和鍵盤手感。","速度","八度數","放開琴鍵後繼續演奏。","此程式的一個音色還會延遲發聲。在切換程式之前，此功能會保持關閉。","安裝應用程式","從專屬圖示全螢幕開啟，沒有網路也能使用。","開啟瀏覽器選單，選擇\u003cb>加到主畫面\u003c/b>或\u003cb>安裝應用程式\u003c/b>。","用 USB 線把 Keytar 接到這支手機或平板電腦，開啟電源，然後點一下\u003cb>連線 Keytar\u003c/b>。\u003cbr>可能需要 USB-C 轉接頭。瀏覽器詢問是否允許 MIDI 裝置時，請選擇「允許」。","已安裝。請從圖示開啟。","未找到 AX-Edge 的 MIDI 連接埠。請檢查 USB 線以及 Keytar 是否已開機，或在\u003cb>工具 › 連線\u003c/b>中選擇連接埠。"]</script>
<script>
const IOS = !!window.__edgeIOS;
if(IOS) document.documentElement.classList.add('ios');
/* ===================== DATA ===================== */
const TONE_TXT = `@Synth Lead
AX Classic Lead
AX Jupiter Ld 1
Alpha Split
AX Warm Lead
AX Saw Lead 1
AX Saw Lead 2
Edge Boost
AX Delayed Lead
Follow Me
HPF Mod Lead
Hot Coffee
Phase Lead
Porta Saw Lead
Windy Lead
Pulstar Lead
Dist TB Lead
GR-300 Lead 1
GR-300 Lead 2
AX Saw Lead 3
AX Saw Lead 4
Bright Pulse
AX Waspy Lead
Bright Square
Simple Square
Square Edge
X-Mod Lead
AX 5th Saw Lead
Oct Solid Saw
Oct Saw Lead
AX Fat GR Lead
Oct Juice
AX Juicy Lead
Square Stack
7th Stack Lead
Oct Square
Tri Stack
Digi Lead
Fireball Lead
AX Jupiter Ld 2
AX Saw Lead 5
Pro Fat Lead
Mid Saw Lead
Reso Saw Lead
AX Square Lead
Simple Tri Lead
2 krazy Soft
AX Ramp Lead
Pulse Lead 1
Pulse Lead 2
Digi-Rip Lead
Theramax
On Air Lead
Air Lead
AX Soft Lead
Soft Sqr Lead
Tri Lead 1
Tri Lead 2
Solo Nz Peaker
Whistle Lead
AX Spooky Lead
Sine Lead 1
Sine Lead 2
Simple Sine
Sine Atk Lead
Dist Stack
Buzz Saw
Buzz Nation
OSC Sync 1
OSC Sync 2
OSC Sync 3
OSC Sync 4
AX Sync Lead
Sync Lead
Sync Tank
2 krazy Bright
Dist Sync Lead
Oct Sync
Sync Mod
Metal Sync Lead
Saw Cross
Unison Lead
Unison Fat Mod
Oct Stack
Unison Soft
Growl Lead
Super Saw Lead
Unison Reso
Hoover Lead
Vintage Lead
Hardstyle
Vowel /Mod
@Synth Bass
Saw Boost Bs
Hard House Bs
Rubber Bs 1
Punch MG Bs
Rubber Bs 2
Spike Bass
Fat MG Bass
AX Reso Bass 1
TB Dist Bass
MKS-50 SBs
AX Alpha Bass
AX MG Bass 1
AX Modular Bs 1
Acdg Bass
7th Stack Bass
101 Bass
Compu Bs
Fat Analog Bs
Rubber Bs 3
Long Sweep Bs
MG Deep Bass
Round Bass
AX Reso Bass 2
AX MG Bass 2
Juno Sqr Bs
Reso Sqr Bass
TB Sqr Sweep Bs
AX Reso Bass 3
Detune Tri Bs
Triangle Bass
Sine Bass
AX Garage Bass
Monster Bs
AX Modular Bs 2
Unison Bass 1
Unison Bass 2
Unison Atk Bs 1
Unison Atk Bs 2
Unison Atk Bs 3
Lazor Bass
Nz Sync Bass
Dist Bass
Delta Bass
Sine Bend Dn Bs
A-i-e-i Bs
Dist Atk Bs
@Ac.Bass
Acoustic Bs 1
Acoustic Bs 2
@E.Bass
Finger E Bs 1
Finger E Bs 2
Finger E Bs 3
Finger E Bs 4
Pick Bass 1
Pick Bass 2
AX Fretless Bs
AX Slap Bass
@Synth Pad/Strings
AX JP Strings
OB Strings
106 Strings
AX Syn Strings 1
PW Paradise
AX Syn Strings 2
Soft Saw Pad
Juno P13 Str
5th DLA Pad
Nu Epic Pad
PWM Basic Pad
PWM Hard Pad
Sawtooth Str
PWM Soft Pad 1
Soft Pad 1
PWM Soft Pad 2
PWM Soft Pad 3
Soft Pad 2
Chorus Pad
AX Hollow Pad
AX Heaven Pad
Shimmer Pad
Scape Pad
Str of Breath
Angels Pad
JX Strings
PWM Sweep Pad 1
PWM Sweep Pad 2
Trance Sweep Pad
Phase Pad
Cosmic Rays
Phase Super Saw
Phase PWM Pad
AX Voyager
Bend Pad
Tuned Nz 1
Tuned Nz 2
Tuned Nz 3
@Ensemble Strings
Strings 1
Strings 2
AX Mood Strings
AX 60s Strings
AX Small Strings
Tape Strings
AX Strings Stacc
AX Pizzicato
D-50 Pizz
@Solo Strings
AX Violin
AX Viola
AX Cello
AX Contrabass
@Synth PolyKey
Square Saw
Juno SAW
Filter Env Key
Mini Growl
Round SQR
SQR Atk Pop
Touchy Key
Poly Synth 1
Poly Synth 2
Poly Synth 3
Ox Synth
Trance Synth
Super Saw Key 1
Super Saw Key 2
AX Digitaless
S-Saw Stac Pluck
Syn Vox Key
Freeze Synth
Mallet Pipes
Saw Pluck
PW Pluck
Super Saw Pluck
Echo Pluck
AX Vintage Key
Poly Synth 4
AX Saws Key
Sync staccato
AX Analog Dream
@Synth Bellpad
AX Dreaming Box
D-50 Fantasia
AX Fantasia
AX Stacc Heaven
AX Org Bell
@Bell
FM Sparkles
Snowflakes
X-Mod Bell 1
X-Mod Bell 2
AX Tubular Bells
@Synth Seq/Pop
Short Sqr Pluck
7th Stack Seq
8th Stack Seq
MG Thumper
PW-Echo Seq
Syn Atk Pluck
@Synth Brass
106 Brass
AX Analog Brass
80s Brass 1
Wide Syn Brass
Juno Brass
Poly Brass 1
Poly Brass 2
Syn Brass 1
Juno P18 Brass
Apolis Brass
AX JP Brass
Oct Brass
AX Soft Syn Brs
Bright Syn Brass
Filter Env Brass
80s Brass 2
80s Brass 3
Syn Brass 2
Soft Brass 1
Soft Brass 2
Reso Soft Brass
AX Warm Syn Brs
AX FM Brass
@Ensemble Brass
Brass Sect
Soft Ac Brass
Sax Section 1
Sax Section 2
AX Brass Atk
@Solo Brass
Trumpeter
AX Romantic Tp
AX Mute Trumpet
AX Trombone
@Sax
AX Soprano Sax
AX Alto Sax
AX Tenor Sax
Breathy Sax
AX Baritone Sax
@Ac.Piano
AX Piano
Mono Piano
@Pop Piano
JD-800 Piano
AX Honky-tonk
DNC Piano
Blend Piano
E-Grand
Metal Key
@E.Piano1
Dyno EP
Stage EP
AX Vintage EP
Phase EP 1
Phase EP 2
Phase Stage
AX Tremolo EP
Psycho EP
SA EP
Wurly EP
Dist Wurly
@E.Piano2
FM EP 1
FM EP 2
@Harpsichord
AX Harpsichord
@Clav
AX Clav 1
AX Clav 2
Twah Clav
Phase Clav
AX Pulse Clav 1
AX Pulse Clav 2
Sweepin Clav
@E.Organ
Lord Organ 1
Lord Organ 2
Perc Rotary Org
Rotary Org 1
Rotary Org 2
Rotary Org 3
Old Fashion
Vintage Organ 1
Vintage Organ 2
VK Organ 1
VK Organ 2
D-Bars 1
D-Bars 2
D-Bars 3
D-Bars 4
D-Bars 5
Dist Organ
Juno P14 Organ
D-50 Organ
@Pipe Organ
PositiveOrg /Mod
Grand Pipes
@Accordion
AX Musette
@Harmonica
AX Harmonica
@Flute
Pop Flute
Pan Pipes
Pan Pipes Breath
Bag Shaku Lead
AX Shakuhachi
@Recorder
AX Recorder
@Mallet
AX Vibraphone
AX Marimba
AX Xylophone
AX Steel Drums
AX Ethno Keys
@Ac.Guitar
AX Nylon Gtr 1
AX Nylon Gtr 2
AX Nylon Gtr 3
Folk Gtr 1
Folk Gtr 2
Folk Gtr 3
Steel Gtr Wide
12-str Guitar
@E.Guitar
Jazz Gtr
AX Clean Guitar
Pick Guitar
ST Guitar
Funk Gtr
Wah E.Gtr /Mod
@Dist.Guitar
Dist Gtr 1
Searing Gtr 1
Searing Gtr 2
Searing Gtr 3
Dist Fingerz
Dist Gtr 2
Digi Dist Gtr
Fuzz Lead
Oct Searing Gtr
MS1959 II
MS1959 I
Metal Lead
COSM Searing 1
COSM Searing 2
OD-2 Turbo
Guitar Rip
@Plucked/Stroke
Santur Stack
AX Koto
AX Shamisen
AX Sitar
AX Harp
AX Aerial Harp
Lost Paradise
AX Kalimba
@Pulsating
World X
Xadecimal
Metal Sync
5th Stack
HPF Tap
Auto Pluck
Step Beat
Side Chain Bass
Side Chain Pad
Step Slicer 1
Step Slicer 2
Step Slicer 3
Step Slicer 4
Step Slicer 5
Step Slicer 6
Step Slicer 7
Step Slicer 8
Step Slicer 9
Wobble
Transition 1
Transition 2
Oct Play
Bass Seq
Dist Cutter
Rhythm 1
Rhythm 2
TB Loop
Step Refrain
@Synth FX
Pop up
HPF Down
Riser
Accelerate
Nz Sweep Dn
Nz Sweep Up
Chiptuner
Bit Walker
Ring Mod 1
Ring Mod 2
Ring /Mod
X-Mod Driver
Kick/Snare
@Hit
AX Orchestra Hit
AX Bass Hit
AX 6th Hit
AX Tao Hit
Min7 Hit
AX Major 7
@Vox/Choir
AX Choir 1
AX Choir 2
Angels Choir
Vox Pad 1
U-Ahs /Mod
Vox Pad 2
Oh-Aah /Mod
AX Aerial Choir
AX Jazz Scat
Jazz Doos
Bop Voice
Pop Voice
AX Synth Voice
VP-330 Choir
Syn Vox 1
Syn Vox 2
Org Vox
Oohs Chord
Vox Noise
Sample Opera
A E I O /Mod
U-A /Mod
Analog Vowel
AX Analog Voice
Voc.Ensemble
Voc.Sub Choir 1
Voc.Robot
Voc.5th Stack
Voc.VP-330
Voc.Sub Choir 2
Voc.Saw
Voc.Noise
@Ac.Piano
Piano 1
Piano 1 w
Piano 1 d
Piano 1 Bright
Piano 1 Amp
Piano 1 w 2
Piano + Str 1
Piano + Str 2
Piano + Choir 1
Piano + Choir 2
Piano + Pad 1
Piano + Pad 2
Healing Piano
Piano Vib
Piano Dly
Piano 2
Piano 2 w
JD Piano
JD Piano w
@E.Grand Piano
Piano 3
Piano 3 w
Piano 3 w 2
@Pop Piano
Honky-tonk
Honky-tonk w
Honky-tonk w 2
@E.Piano1
E.Piano 1
E.Piano 1 w
E.Piano 1 Trem
Detuned EP 1
Vintage EP
60s E.Piano
60s E.Piano w
60s E.Piano Trem
Tremolo EP
Tremolo EP w
Curly Wurly
Sinus EP
@E.Piano2
E.Piano 2
E.Piano 2 w
Detuned EP 2
St.FM EP
St.FM EP w
EP Legend
EP Legend w
EP Phaser 1
EP Phaser 2
EP Phaser 3
EP Belle
@Harpsichord
Harpsichord
Coupled Harpsi.
Harpsichord w
Harpsichord w 2
Harpsichord o
@Clav
Clav 1
Clav 1 w
Clav 1 Phaser
Clav 2
Clav 2 w
Pulse Clav 1
Pulse Clav 1 w
Pulse Clav 1 w 2
Pulse Clav 2
Biting Clav
Analog Clav
@Celesta
Celesta
Celesta w
@Mallet
Glockenspiel
Glockenspiel w
@Plucked/Stroke
Music Box
Music Box w
Pops Seq 1
Pops Seq 1 Atk
@Mallet
Vibraphone
Vibraphone w
Vibraphone w 2
Vibraphone Trem
Jazz Vib
Jazz Vib w
Marimba
Marimba w
Marimba w 2
Bs Marimba 1
Bs Marimba 2
Xylophone 1
Xylophone 1 w
Xylophone 1 w 2
Xylophone 2
Kalimbells
Pops Seq 2
Pops Seq 2 w
Pops Seq 2 Atk
Pops Seq 3
Pops Seq 3 Atk
Ethno Keys
Ethno Keys Dly
Toy Box
@Bell
Tubular Bells
Tubular Bells w
Church Bell
Church Bell w
Carillon
Carillon w
@Mallet
Santur
Santur w
@E.Organ
Organ 1
Organ 1 Rtry
Tremolo Organ
Tremolo Organ w
60s Organ
60s Organ Cho
Organ 2
Organ 2 Rtry
Ana Organ 1
Ana Organ 1 Rtry
Ana Organ 2
Ana Organ 3
Ana Organ 4
Perc.Organ 1
Perc.Organ 1Rtry
Chorus Organ
Perc.Organ 2
E.Organ 1
E.Organ 1 w
E.Organ 1 Rtry
E.Organ 2
E.Organ 2 Trem
E.Organ 3
Mad Organ
Rock Organ 1
Rock Organ Amp
Rock Organ 2
Rock Organ w
Full Organ Rtry
Full Organ OD
Rotary Organ
Rotary Organ Cho
@Pipe Organ
Church Organ 1
Church Organ 1 w
Church Organ 2
Church Organ 2 w
Church Organ 3
Church Organ 3 w
@Reed Organ
Reed Organ
Reed Organ w
@Pipe Organ
Puff Organ
Puff Organ w
@Accordion
Accordion 1
Accordion 1 w
Accordion 2
Accordion It
Vodkakordion
@Harmonica
Harmonica
Harmonica w
@Accordion
Bandoneon
Bandoneon w
@Ac.Guitar
Nylon Gtr 1
Ukulele
Nylon Gtr o
Nylon Gtr 2
Nylon Gtr w
Nylon Gtr Amp
Steel-str.Gtr
Steel-str.Gtr w
Steel-str.GtrAmp
Steel-str.GtrDst
Stl Gtr Trem
12-str.Guitar
12-str.Guitar w
Mandolin
Steel+Body
Reso Guitar w
Reso Guitar Amp
@E.Guitar
Jazz Guitar
Jazz Guitar w
Jazz Guitar Atk
Hawaiian Gtr
Clean Guitar
Clean Guitar w
Clean Gtr Chorus
Chorus Gtr 1
Soft Clean Gtr
Soft Clean Gtr w
Soft Clean Atk
Soft Dist Gtr
Mid Tone Gtr
Mid Tone Gtr Dly
Mid Tone GtrTrem
Muted Guitar
Muted Guitar w
Muted Guitar Atk
Muted Guitar Dst
Funk Guitar 1
Funk Guitar 2
Chorus Gtr 2
Chorus Gtr2 Echo
Chorus Gtr2 Step
@Dist.Guitar
Overdrive Gtr 1
Overdrive Gtr 2
Overdrive Chorus
Guitar Pinch
Distortion Gtr 1
Distortion Gtr 2
Distortion Gtr 3
Distortion Gtr 4
Distortion Gtr 5
Gtr Feedback 1
Dist.Rhy Gtr
Dist.Rhy Gtr Amp
Gtr Harmonics
Gtr Harmonics w
Gtr Feedback 2
Gtr Feedback 2 w
@Ac.Bass
Acoustic Bass
Acoustic Bass w
@E.Bass
Fingered Bass
FingeredBass Atk
Finger Slap
Finger Slap Atk
Picked Bass
Picked Bass Atk1
Picked Bass Atk2
Fretless Bass
Fretless Bass w
Slap Bass 1
Slap Bass 1 Atk
Slap Bass 2
Slap Bass 2 Amp
@Synth Bass
Synth Bass 1
Synth Bass 1 w
Warm Syn Bass
Synth Bass 3
Clav.Bass
Clav.Bass w
Hammer Bass
Hammer Bass Atk
Juno Sqr Bass
MKS-50 Bass
R&B Bass 1
R&B Bass 1 w
R&B Bass 1 Atk
MC202 Bass
Compu Bass 1
Compu Bass 1 Atk
Muffled Bass
R&B Bass 2
R&B Bass 2 w
R&B Bass 2 Atk
R&B Bass 3
R&B Bass 3 w
R&B Bass 4
MG Bass 1
MG Bass 1 w
MG Bass 1 Atk
MG Bass 2
MG Bass 2 w
MG Bass 3
MG Bass 4
MG Bass 5
New Reso Bs 1
New Reso Bs 1 w
New Reso Bs 2
Reso Bass 1
Rubber Bass
Reso Bass 2
Reso Bass 3
Reso Bass 4
Acid Bass 1
Acid Bass 2
Acid Bass 3
TB Bass 1
TB Bass 2
Flat Bass
Sub Bass
Sub Bass Atk
Garage Bass
Synth Bass 2
Synth Bass 5
Synth Bass 4
Synth Bass 6
Rubber Syn Bs
Attack Pulse
Seq Bass
106 Bass 1
106 Bass 2
Juno Bass
Filter Env Bs
Unison Syn Bs
Unison Syn Bs w
Alpha Bass
Alpha Bass w
Detune Bs
Detune Bs w
Ramp Bass
Ramp Bass Atk
Pedal Bass 1
Pedal Bass 2
Compu Bass 2
Sqr Bass w
Modular Bs 1
Modular Bs 2
Synth Bass 7
Pedal Bass 3
Monster Bass 1
Monster Bass 2
Growl Bass 1
Growl Bass 2
@Solo Strings
Violin
Slow Violin
Violin w
Violin Amp
Viola
Viola Amp
Cello
Cello Amp
Contrabass
Contrabass Amp
@Ensemble Strings
Tremolo Str
Pizzicato Str
Pizzicato Str w
Pizz
Pops Seq 4
Pops Seq 4 w
@Plucked/Stroke
Harp
Aerial Harp
@Mallet
Yang Qin
Yang Qin w
@Percussion
Timpani
Timpani w
Timpani Low
Timpani Atk
@Ensemble Strings
Strings
Orchestra
60s Strings
Small Strings
Hybrid Strings
Small Str Stacc
Strings Stacc
Strings Stacc w
Strings Amp
Slow Strings
Mood Strings
@Synth Pad/Strings
Syn Strings 1
Syn Strings 1 w
Syn Strings 3
Syn Strings 3 w
Syn Strings 2
Syn Strings 2 w
@Vox/Choir
Choir 1
Choir 2
Choir 3
Voice Doos
Humming
Synth Voice
Analog Voice 1
Analog Voice 2
Jazz Scat
Jazz Scat w
Aerial Choir
Aerial Choir w
DJ Soft Vox
DJ Soft Vox w
Syn Vox
Syn Vox w
VP-330 Choir
VP-330 Choir w
FXM Voice
Cat Voice
Cat Voice Wah
@Hit
Orchestra Hit
Bass Hit
Bass Hit w
6th Hit
6th Hit w
Euro Hit
Euro Hit w
Cheezy Movie
Cheezy Movie w
Tao Hit
Tao Hit w
House Hit
House Hit w
@Solo Brass
Trumpet
Trumpet Echo
Dark Trumpet
Dark Trumpet w
Romantic Tp
Romantic Tp Echo
Trombone 1
Trombone 1 w
Trombone 2
Bright Tb
Bright Tb w
Tuba
Tuba Atk
Mute Trumpet 1
Mute Trumpet 1 w
Mute Trumpet 2
Mute Trumpet 2 w
@Ensemble Brass
French Horn 1
French Horn 1 w
@Solo Brass
French Horn 2
FrenchHorn2 Echo
@Ensemble Brass
Brass 1
Brass 1 w
Brass 2
Brass Atk
Brass Atk w
@Synth Brass
Synth Brass 1
Synth Brass 3
Synth Brass 3 w
Analog Brass 1
Analog Brass 1 w
Analog Brs 1 w 2
Jump Brass
Jump Brass Amp
JP8 Brass 1
JP8 Brass 1 w
Syn Brass
Syn Brass w
JP8 Brass 2
80's Brass 1
80's Brass 2
Synth Brass 2
Synth Brass 4
Analog Brass 2
Analog Brass 3
Analog Brass 3 w
Reso Brass
Poly Brass
Soft Brass
FM Brass
Warm Syn Brass
Dual Saw Brass
Soft Syn Brass
Vintage Brass
Vintage Brass w
Euro Express
Mix Brass
Brite Syn Brass
JP8 Brass 3
Synth Brass 5
80's Brass 3
80's Brass 4
@Sax
Soprano Sax
Soprano Sax Amp
Alto Sax
Alto Sax Amp
Tenor Sax
Tenor Sax Amp
Baritone Sax
Baritone Sax Atk
@Wind
Oboe
Oboe w
English Horn
Bassoon
Clarinet
@Flute
Piccolo
Flute
Flute w
Flute Echo
@Recorder
Recorder
@Flute
Pan Flute
Pan Flute w
Pan Flute Dly
Bottle Blow
Bottle Blow w
Bottle Blow Dly
Shakuhachi
Shakuhachi w
Shakuhachi Amp
@Recorder
Whistle
Whistle Dly
Ocarina
Ocarina Echo
@Synth Lead
Square Lead 1
Square Lead 2
Sine Lead
Porta Sine Lead
Pure Lead Dly
Dist Flt TB 2
Dist Flt TB 1
DistFlt TB 1 Dly
80's Tech Lead
Sqr Buzz Lead
Ana Vox Lead
CS Lead
Classic GR
Therasaw
Bell Lead
Bell Lead w
Simple Tri
Spooky Lead
Soft Lead
Sqr Lead 1
Sqr Lead 2
Sqr Lead 3
Saw Lead 1
Saw Lead 1 w
Saw Lead 2
Doctor Solo
Natural Lead
Sequenced Saw
Sequenced Saw w
Ah Super Saw
Ah SuperSaw Dst1
Ah SuperSaw Dst2
Porta Super Saw
S-Saw Stac Ld
S-Saw Stac Ld w
Tekno Lead 1 Atk
Tekno Lead 1 Bit
OSC-Sync Ld 1
Wave Shape Ld
Wave Shape Ld w
Legato Tkno
Legato Tkno w
Tekno Lead 2
Buzz Lead
Buzz Lead Dist
Saw Buzz Ld
Saw Buzz Ld w
Saw Lead 3
Saw Lead 4
Classic Lead
Ramp Lead
Saw Lead 5
Jupiter Lead 1
JupiterLead1 Atk
Jupiter Lead 2
Saw Lead 6
On Air
Saw Lead 7
Saw Lead 8
Warm Lead
Saw Lead 9
Saw Lead 10
EQ Lead
Saw Lead 11
Saw Lead 12
Waspy Lead
Octa Square
Octa Juice
Fat GR Lead
Octa Saw
Juicy Lead
OSC-Sync Ld 2
OSC-Sync Ld 3
Syn.Calliope
Syn.Calliope w
Syn.Calliope Dly
Chiffer Lead
Chiffer Lead w
Charang
Wire Lead
Wire Lead Cho
Solo Vox
Solo Vox w
Solo Vox Cho
OB Lead
5th Saw Lead
5th Saw Lead Dly
Housechord
Ju-D Fifths
Major 7
Dance Saws 1
Bass+Lead
Bass+Lead w
Delayed Lead
Delayed Lead w
Delayed Lead Cho
@Synth Bellpad
Fantasia
D50 Bell
D50 Bell w
Fantasy 1
D50 Fantasy
D50 Fantasy w
Soft Bell
Dreambell
Dreambell w
Dreaming Box
Dreaming Box w
Fantasy 2
Fantasy 2 w
Stacc Heaven
Stacc Heaven w
@Synth Pad/Strings
Warm Pad
Warm Pad Dly
Sine Pad
JP8 Strings 1
Soft Pad
JP8 Strings 2
JUNO Str
JUNO Str w
Oct Strings
Brite Str
Voyager
Voyager w
JP8 Strings 3
PWM Str 1
PWM Str 2
Fading Str
Vintage Str
Vintage Str Amp
Analog Str
@Synth PolyKey
Polysynth
Polysynth Dly
Digitaless
Analog Saws
Super Saws
Super Saws Atk
Dance Saws 2
S-Saw Pad
S-Saw Pad w
DOC Stack
Trance Saws
Trance Saws w
PWM Pad
@Synth Pad/Strings
Space Voice
Space Voice Dly
Itopia
Itopia Dly
JP8 Hollow 1
JP8 Hollow 2
Hollow Pad
Strobe Pad
Heaven Pad
Itopia w
Bowed Glass
Bowed Glass Dly
Brite Wine
Bell Pad
Wine Pad
Fine Wine Pad
Organ Pad
Brite Wine w
Metallic Pad
Metallic Pad Dly
Chime Pad
Halo Pad
Halo Pad w
Halo Pad Dly
Sweep Pad 1
Sweep Pad 1 Dly
Trns Sweep Pad w
Trns Sweep Pad
Giant Sweep
Sweep Pad 2 w
Sweep Pad 2
Reso Pad
Ice Rain
Ice Rain Dly
Healing Pad
Healing Pad w
Soundtrack
Soundtrack Dly
Random Str
Fairy's Song
@Synth Seq/Pop
Crystal
Crystal w
Synth Mallet
Synth Mallet w
Synth Mallet Dly
Sine Mallet
Seq Saw
Seq 1
Seq 1 w
Seq 2
Seq 3
Seq Sqr 1
Seq Sqr 1 Atk
Seq Sqr 2
Seq Tri
Seq Tri w
Synth Seq 1
Synth Seq 2
Synth Seq 3
Analog Seq
Detune Seq
Uni-G
Seq 4
Analog Poly
Analog Poly Dly
Saws Key
Vintage Key
Analog Key w
Analog Key
Bell 1
Bell 1 Atk
Bell 2
Bell 3
Bell 3 Amp
MusicBox Key w
MusicBox Key
Music Bells
Music Bells w
Dreaming Bell
FingBell Key
FingBell Key w
Org Bell
Pluck Synth
@Synth PolyKey
Atmosphere
Atmosphere Cho
Analog Dream
Analog Dream Atk
Choir Key
Choir Key Echo
Brass Key
Harpsi Key
Harpsi Key w
Brightness
Brightness Cho
Vox Key
Air Key 1
Air Key 2
Digital Key
Dreamheaven 1
Dreamheaven 2
@Synth FX
Goblins
Cosmic Drops
Echo Drops
Echo Drops Cho
Echo Bell
Echo Bell Cho
Echo Bell Dly
Echo Pan
Echo Pan Cho
LFO Saw
Keep Going
Electrostar
Scream at me
Scream at me w
@Synth Pad/Strings
Star Theme
Star Theme Dly
@Plucked/Stroke
Sitar 1
Sitar 1 w
Sitar 2
Sitar 2 w
Banjo
Banjo w
Shamisen
Shamisen w
Koto
Koto w
Taisho Koto
Taisho Koto w
Kalimba
Kalimba w
@Wind
Bagpipe
Bagpipe w
@Solo Strings
Fiddle
Fiddle w
@Wind
Shanai
Shanai w
@Bell
Tinkle Bell
Tinkle Bell w
Agogo
Agogo w
@Percussion
Steel Drums
Steel Drums w
Steel Drums w 2
Woodblock
Castanets
Taiko
Concert BD
Concert BD w
Melodic Tom 1
Melodic Tom 2
Synth Drum
Synth Drum w
TR-808 Tom
Elec.Perc.
Reverse Cym
Reverse Cym Atk
@Sound FX
Gtr Fret Noise
Gtr Cut Noise
Bass String Slap
Breath Noise
Flute Key Click
Seashore
Rain
Thunder
Thunder Dly
Wind
Stream
Stream w
Bubble 1
Bubble 1 w
Bubble 2
FX Scene
Tuned Winds
Tuned Winds w
Sand Noise
Bird 1
Dog
Horse Gallop
Bird 2
Telephone 1
Telephone 2
Door Creaking
Door
Scratch
Wind Chimes
FX Close
Helicopter
Car Engine
Car Stop
Car Pass
Car Crash
Siren
Train
Jetplane
Jetplane Dly
Starship
Starship Dly
Burst Noise
Passing By
FX Pass 1
FX Pass 2
FX Pass 3
FX Pass 4
FX Pass 5
Poly Sweep Nz
Reso Sweep Dn
Applause
Applause w
Laughing
Screaming
Punch
Heart Beat
Footsteps
Gun Shot
Machine Gun
Laser Gun
Explosion
Explosion Dly
Explosion Dist
FX Hit w
`;
const TONES = []; // {n,name,cat,msb,lsb,pc}
(function buildTones(){
  let cat = '', i = 0;
  for (const line of TONE_TXT.split('\n')) {
    const s = line.trim(); if(!s) continue;
    if (s[0]==='@'){ cat = s.slice(1); continue; }
    const n=++i, abs=n<460? n-1 : n-460; TONES.push({n, name:s, cat, msb:87, lsb:64+(abs>>7), pc:abs&127});
  }
})();
// Presets 460 and up sit in bank LSB 85 on firmware 1.01 (LSB 68 in the 1.00 manual). useBank() follows what the keytar's programs use.
const TONE_BY_BANK = new Map(); let hiBank=0;
function useBank(b){ if(b===hiBank) return; hiBank=b; try{ localStorage.hiBank=b; }catch(e){} for(const t of TONES) if(t.n>=460) t.lsb=b+((t.n-460)>>7); }
for(const b of [68,85]){ useBank(b); for(const t of TONES) TONE_BY_BANK.set(`${t.msb}.${t.lsb}.${t.pc}`, t); } 
const CATS = [...new Set(TONES.map(t=>t.cat))];
const FACTORY_PROGRAMS = ["Dist Sync Lead 1", "Buzz Saw Lead 1", "Dist Stack Lead", "AX Sync Lead", "Unison Lead", "OSC Sync Lead 1", "Dist Sync Lead 2", "Saw Cross Lead", "Buzz Nation Lead", "Fat Mod Lead", "Super Saw Lead", "Buzz Saw Lead 2", "Tutu Lead", "Sync Mod Lead", "OSC Sync Lead 2", "OSC Sync Lead 3", "Royal Push Lead", "Vintager", "Hoover Lead", "Lonely Boy Lead", "Metal Sync Lead", "Hot Coffee", "Digi Leader", "Digi Rip Lead", "Oct Stack Lead", "Solid Saw Lead", "Oct Searing Gtr", "Digi Dist Gtr", "Dist Fingerz", "Dist TB Lead", "Cross Mod Lead", "Vowel /Mod", "Jupiter Signs Ld", "JP Fantasy Lead", "Sqr Edge Lead", "AX Jupiter Lead", "Brite Sqr Lead", "Follow Me", "Edye Boost", "AX Spooky Lead", "Tri Lead 1", "HPF Mod Lead", "AX Delayed Lead", "AX Classic Lead", "Phase Lead", "AX Saw Lead", "Bright Pls Lead", "Simple Sqr Lead", "AX 5th Saw Lead", "Sqr Stack Lead", "AX Warm Lead", "Windy Lead", "Sine Atk Lead", "AX Waspy Lead", "AX Juicy Lead", "Reso Saw Lead", "On Air", "Theramax", "Pulse Lead", "AX Square Lead", "Tri Stack Lead", "Tri Lead 2", "Whistle Lead", "Sine Lead", "Unison Atk Bs 1", "MG Deep Bass", "AX MG Bass 1", "Reso Sqr Bass", "Noise Sync Bass", "Rubber Bass 1", "Feel Good Bass", "Deep Bass", "Deep Pockets Bs", "Mod Thumpin Bass", "7th Grid Bass", "Unison Bass", "Unison Atk Bs 2", "Unison Atk Bs 3", "AX Modular Bass", "Fat Analog Bass", "Rubber Bass 2", "Acdg Bass", "Sqr Sweep Bass", "AX Alpha Bass", "Fat MG Bass", "AX MG Bass 2", "Saw Boost Bass", "Sine Bass", "Detune Tri Bass", "Triangle Bass", "TB Dist Bass", "A-i-e-i Bass", "Acoustic Bass", "Finger E.Bass", "Pick Bass", "AX Slap Bass", "E-Scape Pad", "Str of Breath Pd", "Clouds Pad", "Angels Voice Pad", "Harmonious Pad", "Haze Rays Pad", "Sunset Pad", "Scape Pad", "Mr Subtle Pad", "PW Paradise Pd", "Nu Epic Pad", "Soft Saw Pad", "AX JP Strings", "OB Strings", "106 Strings", "JUNO P13 Strings", "Phaser Pad", "Phaser PWM Pad", "Cosmic Rays", "PWM Sweep Pad", "PWM Soft Pad 1", "PWM Soft Pad 2", "AX Heaven Pad", "Bend Pad", "Tuned Noise Pad", "AX Strings", "AX Mood Strings", "AX 60s Strings", "AX Small Strings", "AX Strings Stacc", "Pizzicato Str", "D-50 Pizz", "Polyopolis Synth", "Trance Synth", "El Softy", "Echo Mod", "S-Saw Stack Syn", "FM Sparkles", "Saw Pluck Syn", "Metals in Red", "Snowflakes Bell", "S-Saw Pluck Syn", "Poly Santur", "Sqr Poly Riff", "Poly Organo", "H2O Pno Pipe", "Harpsi Rnd", "Super Saw", "AX Digitaless", "AX Analog Dream", "Poly Synth 1", "Poly Synth 2", "Saw Mod Synth", "Juno SAW", "Round Sqr", "Syn Vox Key", "AX Saws Key", "AX Vintage Key", "D-50 Fantasia", "AX Dreaming Box", "AX Fantasia", "AX Stacc Heaven", "AX Org Bell", "X-Mod Bell", "Poly Brass 1", "Workman's Brs", "JUNO Freeze Brs", "80s Brass 1", "JUNO Echo Brs", "Soft Brass", "Horn Paradise", "Filter Brass", "106 Biggie Brass", "80s Brass 2", "Synth Brass", "Poly Brass 2", "AX JP Brass", "Filter Env Brass", "Bright Syn Brass", "Apolis Brass", "AX Warm Syn Brs", "JUNO P18 Brass", "AX FM Brass", "Brass Gang", "Brass Section", "AX Brass Atk", "Trumpeter", "AX Romantic Tp", "AX Mute Trumpet", "AX Trombone", "Saxes & Tps", "Gil's Saxes", "Soprano Sax", "AX Alto Sax", "Breathy Sax", "AX Tenor Sax", "Bright Piano", "Imaginary Piano", "Lord Organ", "JUNO P14 Organ", "Grand Pipes", "Dyno EP", "Rubber Roads", "Wurly EP", "Wurlie Smooth", "JD-800 Piano", "Dance Piano", "AX Honky-tonk", "The Go-to Pno", "Blend Piano", "E-Grand", "Stage EP", "AX Vintage EP", "AX Tremolo EP", "EP Phaser", "FM E.Piano", "EP Playground", "EP Hipster", "Key Sweeper", "Organ Fantasy", "Rotary Organ 1", "Perc.Org Rotary", "VK Organ", "Rotary Organ 2", "AX Clav", "Twah Clav", "AX Harpsichord", "AX Musette", "Guitar Shine", "World Flutes", "Aerial Harp", "Flute Buzzer", "AX Vibraphone", "AX Violin", "AX Koto", "AX Shamisen", "Pan Pipes", "AX Recorder", "AX Shakuhachi", "AX Harmonica", "AX Nylon Gtr", "Strat E.Gtr", "Funk E.Gtr", "Pick E.Gtr", "Wah E.Gtr /Mod", "Jazz E.Gtr", "Steel-str.Gtr", "12-str.Guitar", "AX Sitar", "AX Harp", "Santur Stack", "AX Marimba", "AX Xylophone", "AX Kalimba", "AX Steel Drums", "AX Tubular Bells", "AX Viola", "AX Cello", "AX Contrabass", "Harmonica / Bs", "Poly Slicer", "Arpeg Shorty 1", "1-Note Jam 1", "Saw Stack", "5th Stack", "Ring Mod 1", "Step Beat", "AX Orchestra Hit", "Arpeg Shorty 2", "Arpeg Shorty 3", "Arpeg Shorty 4", "1-Note Jam 2", "1-Note Jam 3", "2-Note Jam", "PW Echo", "MG Thumper", "Synth Atk Pluck", "Sync Stacc", "Step Slicer P1", "Step Slicer P2", "Step Slicer P3", "Step Slicer P4", "Hearts Pulse", "HPF Down", "Riser", "Nz Sweep Up", "Nz Sweep Down", "Ring Mod 2", "AX Bass Hit", "AX 6th Hit", "AX Tao Hit", "Min7 Hit", "Vox Tundra", "AX Aerial Choir", "Voice Krystal", "U-Ahs /Mod", "Humana Katana", "Vox Pad 1", "Vox Pad 2", "Oh-Aah /Mod", "AX Choir 1", "AX Choir 2", "AX Jazz Scat", "Jazz Dooos", "Bop Voice", "Pop Voice", "Synth Vox 1", "Org Vox", "Synth Vox 2", "AX Synth Voice", "VP-330 Choir", "U-A /Mod", "Oohs Chord", "Vox Noise", "Freezer Burn", "A E I O /Mod", "Analog Voice 1", "Analog Voice 2", "Voc.Ensemble", "Voc.Robot", "Voc.VP-330", "Voc.5th Stack", "Voc.Saw-Sqr /Mod", "Voc.Noise"];
const progLabel = n0 => String(Math.floor(n0/32)*100 + n0%32 + 1).padStart(3,'0');
const NOTE = ['C','C#','D','D#','E','F','F#','G','G#','A','A#','B'];
const OPT_DEF = {simple:false, theme:'dark', calm:false, awake:false, start:'program', unsaved:'ask', midC:4, vibrate:true, step:'all', lang:'auto'};
let opts; /* app options */ try{ opts={...OPT_DEF, ...JSON.parse(localStorage.opts||'{}')}; }catch(e){ opts={...OPT_DEF}; }
const noteName = n => NOTE[n%12] + (Math.floor(n/12)-5+opts.midC);
const LAYER_COLORS = ['--l1','--l2','--l3','--l4','--l5'];

/* ===================== LANGUAGES ===================== */
// The code is written in English. When another language is on, text is translated as it reaches the page:
// an observer looks up every new piece of text in that language's table (src/lang/, added by build.py).
// Table keys are the English text; {0} stands for a part that varies, {0!} for a name that is never translated.
const LANGS = {en:'English', de:'Deutsch', es:'Español', fr:'Français', it:'Italiano', nl:'Nederlands', pl:'Polski', pt:'Português (Brasil)', sv:'Svenska', ja:'日本語', ko:'한국어', 'zh-Hans':'简体中文', 'zh-Hant':'繁體中文'};
// Names of tones, programs, categories, effects and MIDI ports, and the MIDI log, match the keytar and stay as they are.
const KEEP_EN = '.noTr,.pitem,.phdr,.tn,.ltone,.titem,.playname,.typesel,.fxparams,.fxp,#tpCats button:not(:nth-child(-n+2)),#pjump,#log,#keys,#selIn,#selOut,#linkMap,script,style';
let lang='en', TR=null, trCache=new Map();
function pickLang(){
  if(LANGS[opts.lang]) return opts.lang;
  for(const l of window.__edgeLangs || navigator.languages || [navigator.language||'en']){ const [a,...r]=l.toLowerCase().split(/[-_]/);
    if(a==='zh') return r.includes('hant') || (!r.includes('hans') && r.some(x=>/^(tw|hk|mo)$/.test(x)))? 'zh-Hant' : 'zh-Hans';
    if(LANGS[a]) return a; }
  return 'en';
}
function loadLang(l){
  lang=l; trCache=new Map(); TR=null; if(l==='en') return;
  const read=id=>JSON.parse(document.getElementById(id).textContent), keys=read('lang-keys'), vals=read('lang-'+l), low=new Map(), pat=[];
  TR={exact:new Map(keys.map((k,i)=>[k,vals[i]])), low, pat};
  keys.forEach((k,i)=>{ if(!/\{\d/.test(k)){ if(k.length<60 && !low.has(k.toLowerCase())) low.set(k.toLowerCase(),vals[i]); return; }
    const names=[], re=k.split(/(\{\d!?\})/).map(p=>{ const m=/^\{(\d)(!?)\}$/.exec(p); if(!m) return p.replace(/[.*+?^${}()|[\]\\]/g,'\\$&'); names.push([m[1],!!m[2]]); return '([\\s\\S]+?)'; }).join('');
    pat.push({re:new RegExp('^'+re+'$','i'),names,to:vals[i],n:k.replace(/\{\d!?\}/g,'').length}); });
  // whole messages first; then lists such as "Layer 1 · Volume" are split, and their pieces matched against the rest
  const whole=p=>/[·→]|^\^(Un|Re)did/.test(p.re.source) && p.n>4? 1 : 0;
  for(const p of pat) p.whole=whole(p); pat.sort((a,b)=>b.whole-a.whole || b.n-a.n);
}
function t_(s, depth=0){
  if(!TR || !/[A-Za-z]{2}/.test(s)) return s;
  const hit=trCache.get(s); if(hit!=null) return hit;
  const [,a,core,z]=/^(\s*)([\s\S]*?)(\s*)$/.exec(s), caps=core===core.toUpperCase(), up=x=>caps? x.toLocaleUpperCase(lang) : x;
  let out=TR.exact.get(core); if(out==null){ const l=TR.low.get(core.toLowerCase()); if(l!=null) out=up(l); }
  const split=()=>{ for(const sep of [' · ',' → ']) if(core.includes(sep)) return core.split(sep).map(x=>t_(x,depth+1)).join(sep); const m=/^(.+)( [→↑])$/.exec(core); return m? t_(m[1],depth+1)+m[2] : null; };
  if(out==null && depth<5) for(const p of [...TR.pat,null]){ if(!p || !p.whole){ out=split(); if(out!=null || !p) break; } const m=p.re.exec(core); if(!m) continue;
    const v={}; p.names.forEach(([n,keep],i)=>v[n]=keep? m[i+1] : t_(m[i+1],depth+1)); out=p.to.replace(/\{(\d)\}|([^{}]+)/g,(x,n,lit)=>n? v[n] : up(lit)); break; }
  out=out==null? s : a+out+z; if(trCache.size>4000) trCache.clear(); trCache.set(s,out); return out;
}
const tH = h => (TR && TR.exact.get(h.replace(/\s+/g,' ').trim())) || h;  // text with tags in it, looked up whole
const ask_ = s => confirm(t_(s));
const htmlSrc=new WeakMap(), textSrc=new WeakMap(), attrSrc=new WeakMap(), TR_ATTRS=['title','placeholder','aria-label','label'];
const fixed=new WeakSet();  // text already translated as part of a larger block
function fixText(e){ const w=document.createTreeWalker(e,4); while(w.nextNode()) fixed.add(w.currentNode); }
function setH(e,h){ e.setAttribute('data-h',''); htmlSrc.set(e,h); e.innerHTML=tH(h); fixText(e); }
function trText(n){
  const s=textSrc.get(n), src=s && s.out===n.data? s.src : n.data, p=n.parentElement; if(!p || fixed.has(n) || p.closest(KEEP_EN)) return;
  const out=t_(src); textSrc.set(n,{src,out}); if(n.data!==out) n.data=out;
}
function trAttrs(e){
  if(e.closest(KEEP_EN)) return;
  for(const a of TR_ATTRS){ const cur=e.getAttribute(a); if(!cur) continue; const m=attrSrc.get(e)||{}, src=m[a] && m[a].out===cur? m[a].src : cur, out=t_(src);
    m[a]={src,out}; attrSrc.set(e,m); if(out!==cur) e.setAttribute(a,out); }
}
function trTree(n){
  if(n.nodeType===3) return trText(n); if(n.nodeType!==1 || n.matches('script,style')) return;
  trAttrs(n); for(const e of n.querySelectorAll('[title],[placeholder],[aria-label],[label]')) trAttrs(e);
  const w=document.createTreeWalker(n,4); while(w.nextNode()) trText(w.currentNode);
}
const trWatch=new MutationObserver(list=>{ for(const r of list){ if(r.type==='childList') r.addedNodes.forEach(trTree); else if(r.type==='characterData') trText(r.target); else trAttrs(r.target); } });
function applyLang(){
  const l=pickLang(); if(l===lang && document.documentElement.lang===l) return;
  loadLang(l); document.documentElement.lang=l;
  for(const e of document.querySelectorAll('[data-h]')) setH(e, htmlSrc.get(e) ?? e.innerHTML);
  $('learnBox').innerHTML=''; if(toolTab==='learn') renderTools();
  trWatch.disconnect(); trTree(document.body);
  if(l!=='en') trWatch.observe(document.body,{subtree:true,childList:true,characterData:true,attributes:true,attributeFilter:TR_ATTRS});
  native({cmd:'lang',cancel:t_('Cancel')});
}

/* ===================== ADDRESS MAP ===================== */
// 4-byte Roland addresses are 7 bits per byte. Work with them as ints.
const A = (a,b,c,d) => (a<<21)|(b<<14)|(c<<7)|d;
const toBytes = x => [(x>>21)&127,(x>>14)&127,(x>>7)&127,x&127];
const hex = arr => arr.map(b=>b.toString(16).padStart(2,'0').toUpperCase()).join(' ');
const TEMP = A(0x01,0,0,0);
const SETUP = A(0x02,0,0,0);
const SYS = A(0,0,0,0);
const COMMON = TEMP;                         // 0x37 bytes
const PTONE = i => TEMP + A(0,0,0x10+i,0);   // 0x37 bytes
const ZONE  = i => TEMP + A(0,0,0x40+i,0);   // 0x22 bytes
const VOC = TEMP + A(0,0,0x55,0);            // 0x08 bytes: Program Vocoder
const TTONE_NAME = i => A(0x01,0x01+2*i,0,0);
const userProg = n0 => A(0x10+Math.floor(n0/128), n0%128, 0, 0); // n0: 0..319
const toUser = (tempAddr, n0) => userProg(n0) + (tempAddr - TEMP); // program sub-blocks live in bytes 3-4

// Parameter definitions: off = byte offset in its block. nib=2 → value split over two 4-bit bytes.
const P = {
  // program tone (per layer)
  bankMSB:{o:0x00}, bankLSB:{o:0x01}, pc:{o:0x02},
  level:{o:0x03,min:0,max:127,def:100}, pan:{o:0x04,min:0,max:127,def:64,fmt:v=>v==64?'C':v<64?'L'+(64-v):'R'+(v-64)},
  coarse:{o:0x05,min:16,max:112,def:64,fmt:v=>(v-64>0?'+':'')+(v-64)},
  fine:{o:0x06,min:14,max:114,def:64,fmt:v=>(v-64>0?'+':'')+(v-64)},
  mono:{o:0x07,opts:['Mono','Poly','Tone']}, legato:{o:0x08,opts:['Off','On','Tone']},
  bend:{o:0x09,min:0,max:25,def:25,fmt:v=>v==25?'Tone':v},
  porta:{o:0x0A,opts:['Off','On','Tone']},
  portaTime:{o:0x0B,nib:2,min:0,max:128,def:128,fmt:v=>v==128?'Tone':v},
  cutoff:{o:0x0D,bi:1}, reso:{o:0x0E,bi:1}, attack:{o:0x0F,bi:1}, decay:{o:0x10,bi:1}, release:{o:0x11,bi:1},
  vibRate:{o:0x12,bi:1}, vibDepth:{o:0x13,bi:1}, vibDelay:{o:0x14,bi:1},
  octave:{o:0x15,min:61,max:67,def:64,fmt:v=>(v-64>0?'+':'')+(v-64)},
  velSens:{o:0x16,min:1,max:127,def:64,fmt:v=>(v-64>0?'+':'')+(v-64)},
  chorus:{o:0x17,min:0,max:127,def:0}, reverb:{o:0x18,min:0,max:127,def:0},
  unison:{o:0x1C,opts:['Off','On','Tone']},
  // zone (per layer)
  zOn:{o:0x00}, zArp:{o:0x01}, zLo:{o:0x02}, zHi:{o:0x03}, zVLo:{o:0x06}, zVHi:{o:0x07},
  zRibPos:{o:0x0A}, zRibPr:{o:0x0B}, zMod:{o:0x0C}, zPedal:{o:0x0D}, zKnob:{o:0x0E}, zAft:{o:0x0F},
  // program common
  pLevel:{o:0x10}, pTempo:{o:0x11,nib:2},
  // program vocoder (MIDI Implementation: Program Vocoder 00 55 00)
  vSw:{o:0x00}, vLevel:{o:0x01,min:0,max:127,def:100}, vEnv:{o:0x03,opts:['Sharp','Soft','Long']},
  vCarrier:{o:0x04,min:0,max:127,def:100}, vSens:{o:0x05,min:0,max:127,def:64}, vMix:{o:0x06,min:0,max:127,def:0},
  vHpf:{o:0x07,opts:['Bypass','1.0 kHz','1.25 kHz','1.6 kHz','2.0 kHz','2.5 kHz','3.15 kHz','4.0 kHz','5.0 kHz','6.3 kHz','8.0 kHz','10 kHz','12.5 kHz','16 kHz']},
};
for (const k of ['cutoff','reso','attack','decay','release','vibRate','vibDepth','vibDelay'])
  Object.assign(P[k],{min:0,max:127,def:64,fmt:v=>(v-64>0?'+':'')+(v-64)});

/* ===================== STATE ===================== */
const mem = new Map();   // address int -> byte (mirror of temp program)
const dirty = new Set(); // temp addresses edited since load
let midi=null, inPort=null, outPort=null;
let devId = +localStorage.devId || 0x10;
let modelLen = +localStorage.modelLen || 4;
let connected=false, curProg=null /*0..319*/, setupBank=null /*[msb,lsb,pc]*/;
let progNames = JSON.parse(localStorage.progNames||'[]'); let outGap=12;  // ms between messages
let favs = new Set(JSON.parse(localStorage.favs||'[]'));
let showFavs=false;
const MODEL = () => modelLen===4 ? [0,0,0,0x52] : [0,0,0x77];

/* ===================== UTIL ===================== */
const $ = id => document.getElementById(id);
const logLines=[];
function log(s){ logLines.push(s); if(logLines.length>400) logLines.shift(); logInfo(s); }
let toastT; function toast(s){ const t=$('toast'); t.textContent=s; t.classList.add('show'); clearTimeout(toastT); toastT=setTimeout(()=>t.classList.remove('show'),2200); }
const sleep = ms => new Promise(r=>setTimeout(r,ms));
function status(txt, state){ $('statusText').textContent=txt; $('dot').className='dot'+(state?' '+state:''); }

/* ===================== SYSEX ===================== */
const checksum = bytes => (128 - (bytes.reduce((a,b)=>a+b,0) % 128)) % 128;
function dt1Msg(addr, data){ const ab=toBytes(addr); return [0xF0,0x41,devId,...MODEL(),0x12,...ab,...data,checksum([...ab,...data]),0xF7]; }
function rq1Msg(addr, size){ const ab=toBytes(addr), sb=toBytes(size); return [0xF0,0x41,devId,...MODEL(),0x11,...ab,...sb,checksum([...ab,...sb]),0xF7]; }

// Outgoing queue keeps a small gap between SysEx messages so the keytar never chokes.
const outQ=[]; let outBusy=false;
function sendRaw(bytes, quiet, bg){ if(!outPort) return; outQ.push(bytes); if(!bg) logMsg('→', bytes); pump(); }
async function pump(){ if(outBusy) return; outBusy=true; while(outQ.length){ try{ outPort.send(outQ.shift()); }catch(e){ log("send error "+e.message); } await sleep(demo?0:outGap); } outBusy=false; }

// Slider drags: coalesce writes per address.
const pendingWrites=new Map(); let flushT=null;
function write(addr, bytes){ recordWrite(addr, bytes); bytes.forEach((b,i)=>{ mem.set(addr+i,b); }); vizTouch(addr); if((pendingWrites.get(addr)||[]).length>bytes.length) flushWrites(); pendingWrites.delete(addr); pendingWrites.set(addr, bytes); if(!flushT) flushT=setTimeout(flushSoon,25); }
// While earlier messages are still waiting to go out, a drag keeps only its newest values, so the keytar never lags behind the finger.
function flushSoon(){ if(outQ.length>2) flushT=setTimeout(flushSoon,12); else flushWrites(); }
function flushWrites(){ clearTimeout(flushT); flushT=null; for(const [a,b] of pendingWrites) sendRaw(dt1Msg(a,b)); pendingWrites.clear(); }

// Requests resolve when the matching DT1 arrives. request() runs one at a time; readMany() keeps a few in flight.
let reqChain=Promise.resolve(); const waiters=[];
function ask(addr,size,timeout=600,bg=false){
  return new Promise(res=>{
    const w={addr,size,bg,got:0,done:(ok)=>{ clearTimeout(t); waiters.splice(waiters.indexOf(w),1); res(ok); }};
    const t=setTimeout(()=>w.done(null), timeout);
    waiters.push(w); sendRaw(rq1Msg(addr,size), true, bg);
  });
}
function request(addr,size,timeout=600,bg=false){
  const p = reqChain.then(()=>ask(addr,size,timeout,bg));
  reqChain = p.then(()=>sleep(demo?0:8)); return p;
}
// Read many blocks. Over Bluetooth the wait for each reply dominates, so up to `readAhead` requests overlap.
// After the first miss the rest is read one at a time. If a missed block then answers on its own, overlapping
// was the problem; when that happens in two loads, overlapping stays off.
let readAhead=3, strikes=0; const silent=new Map();  // silent: blocks this keytar doesn't answer -> how many loads in a row
function readMany(list, stale){
  const run=async()=>{
    const todo=list.filter(([a])=>(silent.get(a)||0)<2), missed=[];
    const worker=async()=>{ while(todo.length && !missed.length && !stale()){ const b=todo.shift(); if(await ask(b[0],b[1],900)) silent.delete(b[0]); else missed.push(b); } };
    await Promise.all(range(1,readAhead,worker));
    let overlapped=false;
    for(const b of [...missed,...todo]){
      if(stale()) return;
      if(await ask(b[0],b[1])){ silent.delete(b[0]); if(missed.includes(b)) overlapped=true; }
      else if(b===list[0]) return false;
      else { silent.set(b[0],(silent.get(b[0])||0)+1); log('No answer for block '+hex(toBytes(b[0]))); }
    }
    if(overlapped && readAhead>1 && ++strikes>1){ readAhead=1; log('Reading one block at a time from now on'); }
    return true;
  };
  const p=reqChain.then(run); reqChain=p.then(()=>sleep(8)); return p;
}

function onMidi(e){
  const d=[...e.data];
  if (e.target !== inPort) return;
  logMsg('←', d);
  if (d[0]===0xF0) return onSysex(d);
  const st=d[0]&0xF0;
  if (st===0xC0 || (st===0xB0 && (d[1]===0||d[1]===32))) { // keytar changed program from its panel
    clearTimeout(onMidi.t); onMidi.t=setTimeout(checkSetup,150);
  }
}
function onSysex(d){
  // Identity reply
  if (d[1]===0x7E && d[3]===0x06 && d[4]===0x02){ if(d[5]===0x41){ identity={dev:d[2],fam:[d[6],d[7]]}; } return; }
  if (d[1]!==0x41) return;
  let ml = (d[3]===0&&d[4]===0&&d[5]===0&&d[6]===0x52)?4:(d[3]===0&&d[4]===0&&d[5]===0x77)?3:0;
  if(!ml) return;
  const cmd=d[3+ml]; if(cmd!==0x12) return;
  if (ml!==modelLen){ modelLen=ml; localStorage.modelLen=ml; $('selModel').value=ml; }
  devId = d[2];
  const a0=3+ml+1, addr=A(d[a0],d[a0+1],d[a0+2],d[a0+3]); const data=d.slice(a0+4,d.length-2);
  for(let i=0;i<data.length;i++) mem.set(addr+i,data[i]);
  if(waveHook) waveHook(addr,data);
  const w=waiters.find(w=>addr>=w.addr && addr<w.addr+w.size); if(w){ w.got+=data.length; if(w.got>=w.size) w.done(true); }
}

/* ===================== READ / WRITE HELPERS ===================== */
const get = (base,key) => { const p=P[key]; const a=base+p.o; if(p.nib){ let v=0; for(let i=0;i<p.nib;i++) v=(v<<4)|((mem.get(a+i)??0)&15); return v; } return (mem.get(a)??p.def??0); };
const isProgAddr = a => a>=TEMP && a<TEMP+A(0,1,0,0);
function set(base,key,v){
  const p=P[key], a=base+p.o;
  if(key==='mono' && !histGroupBuf) setTimeout(renderVoice,0);
  const bytes = p.nib? range(0,p.nib-1,i=>(v>>(4*(p.nib-1-i)))&15) : [v&127];
  write(a,bytes); if(isProgAddr(a)){ bytes.forEach((_,i)=>dirty.add(a+i)); updateDirty(); }
  if(!isProgAddr(a) || sysTab==='system') lastSysEdit=Date.now();
}
const nameAt = base => { let s=''; for(let i=0;i<16;i++){ const c=mem.get(base+i); if(c==null) return null; s+=String.fromCharCode(c); } return s.trimEnd(); };

/* ===================== CONNECT ===================== */
let identity=null;
async function connect(){
  if(!navigator.requestMIDIAccess){ setH($('emptyHint'),'This browser has no Web MIDI. Open this file in <b>Google Chrome</b> or Edge.'); return; }
  try{ midi = await navigator.requestMIDIAccess({sysex:true}); }
  catch(e){ $('emptyHint').removeAttribute('data-h'); $('emptyHint').textContent='MIDI access was blocked ('+e.message+'). Click the icon in the address bar to allow MIDI, then try again.'; return; }
  midi.onstatechange = () => {
    if(demo) return;
    fillPorts(!connected);
    if(connected && (!inPort||inPort.state!=='connected')) { connected=false; status('Keytar disconnected',''); $('btnConnect').style.display=''; }
    else if(!connected && !handshaking && inPort && outPort) handshake();
  };
  fillPorts(true);
  if(!inPort||!outPort){ status('No AX-Edge found','wait'); if(IOS){ setH($('emptyHint'),'No keytar yet. Tap <b>Pair over Bluetooth</b>, choose AX-Edge, then come back.'); return; } setH($('emptyHint'),'No AX-Edge MIDI port found. Check the USB cable and that the keytar is on, or pick the ports in <b>Tools › Connection</b>.<br>(Bluetooth: pair it in <i>Audio MIDI Setup → MIDI Studio → Bluetooth</i> first.)'); return; }
  await handshake();
}
function portList(map){ return [...map.values()]; }
function fillPorts(auto){
  const ins=portList(midi.inputs), outs=portList(midi.outputs);
  const isAx = p => /ax.?edge/i.test(p.name);
  const fill=(sel,list,cur)=>{ sel.innerHTML=list.map(p=>`<option value="${p.id}">${p.name}</option>`).join(''); if(cur) sel.value=cur.id; };
  if(auto){ inPort = ins.find(p=>p.id===localStorage.inId) || ins.find(isAx) || null; outPort = outs.find(p=>p.id===localStorage.outId) || outs.find(isAx) || null; }
  fill($('selIn'),ins,inPort); fill($('selOut'),outs,outPort);
  for(const p of ins) p.onmidimessage = (e)=>{ onMidi(e); onLinkMidi(e); };
  fillLinkPorts();
}
let handshaking=false;
async function handshake(){ handshaking=true; try{ await _handshake(); } finally{ handshaking=false; } }
async function _handshake(){
  status('Talking to keytar…','wait');
  identity=null; sendRaw([0xF0,0x7E,0x7F,0x06,0x01,0xF7]); await sleep(300);
  if(identity){ devId=identity.dev; log('Identity: device id '+devId); }
  // Try the default model ID, then the alternate one.
  let ok = await request(SETUP,3);
  if(!ok){ modelLen = modelLen===4?3:4; ok = await request(SETUP,3); }
  if(!ok){ status('Keytar not answering','wait'); showBanner('<span>The keytar is connected but didn\'t answer the editor.</span> <button onclick="openTools(\'conn\');runDoctor()">Run connection check</button>'); $('empty').style.display='none'; $('editor').style.display=''; return; }
  localStorage.modelLen=modelLen; localStorage.devId=devId; $('selModel').value=modelLen; $('selDev').value=devId;
  connected=true; $('btnConnect').style.display='none'; $('btnDemo').style.display='none'; status((demo?'DEMO · ':'Connected: ')+(inPort?inPort.name:'AX-Edge'),'on');
  $('empty').style.display='none'; $('editor').style.display=''; hideBanner();
  document.body.classList.add('live');
  await readSetup(); await loadProgram();
  if(opts.start!=='program' && sysTab==='program') setTab(opts.start);
  if(!localStorage.tourDone) setTimeout(startTour,300);
  if(progNames.filter(Boolean).length<320) readAllNames();
  setInterval(()=>{ if(connected && !namesBusy) checkSetup(); }, 2000);
}
function showBanner(h){ $('banner').innerHTML=h; $('banner').style.display=''; }
function hideBanner(){ $('banner').style.display='none'; }

/* ===================== PROGRAMS ===================== */
async function readSetup(bg){
  const seq=selSeq, ok=await request(SETUP,3,600,!!bg); if(!ok || seq!==selSeq) return false;  // a switch made meanwhile wins
  setupBank=[mem.get(SETUP),mem.get(SETUP+1),mem.get(SETUP+2)];
  curProg = setupBank[1]*128 + setupBank[2]; return true;
}
async function checkSetup(){
  if(userBusy) return;
  const before = curProg; if(!(await readSetup(true))) return;
  if(curProg!==before){ if(dirty.size) toast('Unsaved changes were dropped: program changed on the keytar'); await loadProgram(); }
}
let userBusy=0, selSeq=0, loading=false;
// Show the new program right away; its settings stay dimmed and locked until they have been read.
// Release Hold, then All Sounds Off, on every channel.
function stopNotes(){ if(!connected) return toast('Connect the keytar first'); for(let c=0;c<16;c++){ sendRaw([0xB0|c,64,0]); sendRaw([0xB0|c,120,0]); } if(demo){ arpStop(); for(const n of [...voices.keys()]) voiceOff(n); } toast('All notes stopped'); }
function setLoading(on){
  if(on) teProgramGone();
  loading=on; document.body.classList.toggle('loading',on);
  for(const e of document.querySelectorAll('#progView .pactions, #pname, #simpleView, .pglobal, #progView .pane, #playView')) e.inert=on;
  if(!on) return;
  dirty.clear(); dropProgHist(); renderHead(); markCur(); updateDirty();
  const pn=document.querySelector('.playname'); if(pn) pn.textContent=`${progLabel(curProg)}  ${progNames[curProg]||''}`;
}
async function loadProgram(seq=++selSeq){
  userBusy++; try{ if(!loading) setLoading(true); await _loadProgram(()=>seq!==selSeq); }
  finally{ userBusy--; if(seq===selSeq && loading) setLoading(false); }
}
let loadOk=false;  // did the last program arrive complete
async function _loadProgram(stale){
  const list=[[COMMON,0x37]];
  for(let i=0;i<5;i++) list.push([PTONE(i),0x37],[ZONE(i),0x22],[TTONE_NAME(i),12],[PEQ(i),9]);
  list.push([VOC,8],[PRG_CHO,0x54],[PRG_REV,0x53]);
  for(let k=0;k<4;k++) list.push([PMFX(k),MFX_SIZE]);
  list.push([PIFX,MFX_SIZE],[PARP,9],[PMFX5,MFX_SIZE]);
  // system chorus/reverb switches and button functions: a program set to System plays these
  list.push([SYS_CHO,3],[SYS_REV,3],[SYS_CTRL+5,7]);
  const ok=await readMany(list, stale); if(stale()) return; loadOk=!!ok;
  if(!ok) toast('The keytar didn\'t answer. Check the connection, then pick the program again.');
  else { const nm=nameAt(COMMON); if(nm!=null && curProg!=null && progNames[curProg]!==nm){ progNames[curProg]=nm; saveNames(); renderList(); } }
  for(let i=0;i<5;i++) if(get(PTONE(i),'bankMSB')===87){ const l=get(PTONE(i),'bankLSB'); if(l>=68&&l<=74) useBank(68); if(l>=85&&l<=91) useBank(85); }
  solo=null; setLoading(false); snapshotOrig();
  render(); markCur(); updateDirty(); if(sysTab==='system') renderSystem(); if(sysTab==='play') renderPlay();
}
async function selectProgram(n0){
  if(n0<0||n0>319) return;
  if(!connected) return;
  if(dirty.size && n0!==curProg){ const a=opts.unsaved==='discard'? 'discard' : await askUnsaved(n0); if(a==='cancel') return; if(a==='save'){ await save(); if(dirty.size) return; } else { if(comparing) stopCompare(); dirty.clear(); updateDirty(); } }
  flushWrites();  // a slider moved just now belongs to the program we are leaving
  const msb = setupBank? setupBank[0] : 84, lsb=Math.floor(n0/128), pc=n0%128;
  if($('selPcMode').value==='pc'){ const ch=+$('selPcCh').value; sendRaw([0xB0|ch,0,msb]); sendRaw([0xB0|ch,32,lsb]); sendRaw([0xC0|ch,pc]); }
  else sendRaw(dt1Msg(SETUP,[msb,lsb,pc]));
  const seq=++selSeq; curProg=n0; setupBank=[msb,lsb,pc]; userBusy++;
  try{ setLoading(true); await sleep(demo?0:120); if(seq===selSeq) await loadProgram(seq); }  // tapping again before this finishes skips straight to the newest one
  finally{ userBusy--; }
}
let namesBusy=false;
async function readAllNames(){
  namesBusy=true; log('Reading the 320 program names (not shown in the log)');
  for(let n=0;n<320;n++){
    while(userBusy) await sleep(40);
    const a=userProg(n); const got=await request(a,16,400,true); if(got){ progNames[n]=nameAt(a)||''; }
    if(n%16===15){ renderList(); status(`Reading program names… ${n+1}/320`,'wait'); }
  }
  namesBusy=false; saveNames(); renderList(); status((demo?'DEMO · ':'Connected: ')+(inPort?inPort.name:'AX-Edge'),'on');
}
function saveNames(){ localStorage.progNames=JSON.stringify(progNames); }
async function save(){
  if(curProg==null||!dirty.size) return;
  if(comparing) stopCompare();
  if(!demo && !localStorage.realBackup && !save.nudged){ save.nudged=true;
    if(!ask_(`You haven't backed up this keytar yet. Saving overwrites program ${progLabel(curProg)}.\n\nOK saves anyway. Cancel opens Tools › Backup.`)){ openTools('backup'); return; } }
  rememberBeforeSave(); const seq=selSeq, n=curProg;
  const runs=dirtyRuns(a=>mem.get(a)), blocks={};  // what is saved now; edits made meanwhile stay unsaved
  for(const r of runs) blocks[offKey(r.a-TEMP)]=toHex(r.d);
  const ok=await writeBlocks(userProg(n), blocks);
  if(seq!==selSeq){ if(ok) toast(`Saved to program ${progLabel(n)}`); return; }  // the keytar moved on while saving
  if(ok) for(const r of runs) r.d.forEach((v,i)=>{ orig.set(r.a+i,v); if(mem.get(r.a+i)===v) dirty.delete(r.a+i); });
  updateDirty(); renderTools();
  progNames[curProg]=nameAt(COMMON)||progNames[curProg]; saveNames(); renderList();
  toast(ok? `Saved to program ${progLabel(curProg)}` : 'Sent save, but the keytar did not confirm. Check the MIDI log.');
}

/* ===================== RENDER ===================== */
function el(tag, attrs={}, ...kids){ const e=document.createElement(tag); for(const [k,v] of Object.entries(attrs)){ if(k==='style'&&typeof v==='object') for(const [sk,sv] of Object.entries(v)) sk.startsWith('--')?e.style.setProperty(sk,sv):(e.style[sk]=sv); else if(k.startsWith('on')) e[k]=v; else if(k==='class') e.className=v; else if(v!==false && v!=null) e.setAttribute(k,v);} for(const k of kids.flat()) if(k!=null) e.append(k.nodeType?k:document.createTextNode(k)); return e; }

function slider(base,key,label){
  const p=P[key]; const v=get(base,key);
  const out=el('span',{class:'v'},(p.fmt||String)(v));
  const r=el('input',{type:'range',min:p.min,max:p.max,value:v});
  r.oninput=()=>{ const x=+r.value; out.textContent=(p.fmt||String)(x); set(base,key,x); };
  r.ondblclick=()=>{ r.value=p.def; r.oninput(); };
  r.title='Double-click to reset';
  r._sync=()=>{ const x=get(base,key); r.value=x; out.textContent=(p.fmt||String)(x); };
  return el('div',{class:'ctl'},el('span',{},label),r,out);
}
function segment(base,key,label){
  const p=P[key]; const v=get(base,key);
  const s=el('div',{class:'seg'}); p.opts.forEach((o,i)=>{ const b=el('button',{class:i===v?'on':''},o); b.onclick=()=>{ set(base,key,i); [...s.children].forEach((c,j)=>c.classList.toggle('on',j===i)); }; s.append(b); });
  return el('div',{class:'ctl segc'},el('span',{},label),s);
}
function chip(base,key,label){
  const b=el('button',{class:'chip'+(get(base,key)?' on':'')},label);
  b.onclick=()=>{ const v=get(base,key)?0:1; set(base,key,v); b.classList.toggle('on',!!v); }; return b;
}
function optSel(base,key){
  const s=el('select'); P[key].opts.forEach((o,i)=>s.append(el('option',{value:i},o)));
  s.value=get(base,key); s.onchange=()=>set(base,key,+s.value); return s;
}
function renderVocoder(){
  const box=$('vocoder'); box.innerHTML=''; const on=!!get(VOC,'vSw');
  const card=el('div',{class:'voc'+(on?'':' off')});
  const tg=el('button',{class:'toggle'+(on?' on':''),title:'Vocoder on/off'});
  tg.onclick=()=>{ const v=get(VOC,'vSw')?0:1; set(VOC,'vSw',v); tg.classList.toggle('on',!!v); card.classList.toggle('off',!v); };
  const body=el('div',{class:'vgrid'},
    slider(VOC,'vMix','Voice mix'), slider(VOC,'vCarrier','Synth level'),
    slider(VOC,'vSens','Mic sens'), slider(VOC,'vLevel','Output'),
    el('div',{class:'ctl',style:{gridTemplateColumns:'70px 1fr'}},el('span',{},'Clarity'),optSel(VOC,'vHpf')),
    segment(VOC,'vEnv','Envelope'));
  const tip=el('div',{class:'hint vtip'},'Clearer words: turn up Voice mix to blend in your dry voice, set Clarity (mic high-pass) to about 2.5–5 kHz to bring back the S and T sounds, use the Sharp envelope, and pull Synth level down a little if it buries the voice. Keep Mic sens just below where it gets noisy.');
  const head=el('div',{class:'top'},el('span',{class:'tag'},'VOCODER'),el('div',{class:'spacer'}),tg);
  const det=el('details',{},el('summary',{},'Settings'),el('div',{},body,tip));
  if(on || localStorage.vocOpen==='1') det.open=true;
  det.ontoggle=()=>localStorage.vocOpen=det.open?'1':'0';
  card.append(head,det); box.append(card);
}
function noteSel(base,key){
  const s=el('select'); for(let n=0;n<128;n++) s.append(el('option',{value:n},noteName(n)));
  s.value=get(base,key); s.onchange=()=>set(base,key,+s.value); s._sync=()=>{ s.value=get(base,key); }; return s;
}
function toneOf(i){ const b=PTONE(i); const msb=get(b,'bankMSB'),lsb=get(b,'bankLSB'),pc=get(b,'pc');
  const t=TONE_BY_BANK.get(`${msb}.${lsb}.${pc}`);
  if(t) return {name:t.name, sub:`#${t.n} · ${t.cat}`, t};
  const live=(()=>{ let s=''; for(let k=0;k<12;k++){ const c=mem.get(TTONE_NAME(i)+k); if(c==null) return null; s+=String.fromCharCode(c);} return s.trim(); })();
  if(msb===87 && lsb<=1) return {name: live||`User Tone ${lsb*128+pc+1}`, sub:`User tone ${lsb*128+pc+1}`, user:lsb*128+pc};
  return {name: live||'Unknown tone', sub:`Bank ${msb}/${lsb} · ${pc+1}`};
}
function setTone(i,t){ const b=PTONE(i), was=toneOf(i).name; histGroup(()=>{ set(b,'bankMSB',t.msb); set(b,'bankLSB',t.lsb); set(b,'pc',t.pc); }, {what:`Layer ${i+1} · Tone`,old:was,now:t.name});
  setTimeout(async()=>{ const ok=await request(TTONE_NAME(i),12); if(!ok || !t.n || t.n<460 || toneOf(i).t!==t || useBank.done) return;
    // the name the keytar loaded tells whether the bank was right; if not, use the other one
    const nm=range(0,11,k=>String.fromCharCode(mem.get(TTONE_NAME(i)+k)??32)).join('').trim(); useBank.done=true;
    if(nm && nm.toLowerCase()!==t.name.slice(0,12).trim().toLowerCase()){ const other=hiBank===85?68:85; useBank(other); log('Preset banks: using LSB '+other); set(b,'bankLSB',t.lsb); } },250); }

// One switch for the whole program: sets Voice on every layer (the keytar keeps mono/poly per layer).
function voiceState(){ const L=range(0,4,i=>i).filter(i=>get(ZONE(i),'zOn')); const vs=(L.length?L:[0]).map(i=>get(PTONE(i),'mono'));
  return vs.every(v=>v===1)?'poly' : vs.every(v=>v===0)?'mono' : 'mixed'; }
function voiceSeg(after){
  const st=voiceState(), s=el('div',{class:'seg'});
  [['poly','Poly',1],['mono','Mono',0]].forEach(([k,l,v])=>{ const b=el('button',{class:st===k?'on':''},l);
    b.onclick=()=>{ histGroup(()=>{ for(let i=0;i<5;i++) set(PTONE(i),'mono',v); }, {what:'Voice on every layer',old:{poly:'Poly',mono:'Mono',mixed:'Mixed'}[st],now:l}); toast(l+' on every layer. Save to keep it.'); render(); after&&after(); }; s.append(b); });
  return el('div',{class:'pvoice'}, el('span',{},'Voice'), s, st==='mixed'? el('span',{class:'mixed',title:'Layers are set differently (or follow their tone). See each layer card.'},'mixed') : null);
}
function renderVoice(){ const b=$('pvoice'); if(b) b.replaceWith(Object.assign(voiceSeg(),{id:'pvoice'})); }
function renderHead(){
  $('pnum').textContent = curProg!=null? `PROGRAM ${progLabel(curProg)}` : 'PROGRAM';
  drawFav();
  $('pname').value = loading? progNames[curProg]||'Loading…' : nameAt(COMMON) ?? '';
}
function render(){
  renderHead();
  $('plevel').value = mem.get(COMMON+P.pLevel.o) ?? 100; $('plevelV').textContent=$('plevel').value;
  $('ptempo').value = get(COMMON,'pTempo') || 120;
  renderVocoder(); renderVoice();
  const box=$('layers'); box.innerHTML='';
  for(let i=0;i<5;i++){
    const tb=PTONE(i), zb=ZONE(i), on=!!get(zb,'zOn'), tone=toneOf(i);
    const card=el('div',{class:'layer'+(on?'':' off'),style:{'--lc':`var(${LAYER_COLORS[i]})`}});
    const tg=el('button',{class:'toggle'+(on?' on':''),title:'Layer on/off'});
    tg.onclick=()=>{ stopSolo(); const v=get(zb,'zOn')?0:1; set(zb,'zOn',v); tg.classList.toggle('on',!!v); card.classList.toggle('off',!v); renderLayerPick(); };
    card.append(el('div',{class:'top'},el('span',{class:'tag'},'LAYER '+(i+1)),el('div',{class:'spacer'}),soloBtn(i),tg));
    const tbtn=el('button',{class:'tone',title:'Click to choose a tone'},el('div',{class:'tn'},tone.name),el('div',{class:'tc'},tone.sub));
    tbtn.onclick=()=>openTonePicker(i);
    const step=d=>{ const us=tone.user!=null? usedTones() : [], all=us.some(t=>t.user===tone.user)? us : TONES, cur=all===us? us.findIndex(t=>t.user===tone.user) : tone.t? TONES.indexOf(tone.t) : -1; setTone(i,all[(cur+d+all.length)%all.length]); render(); };
    card.append(tbtn, el('div',{class:'tonenav'},el('button',{onclick:()=>step(-1)},'‹ prev'),el('button',{onclick:()=>step(1)},'next ›')));
    card.append(slider(tb,'level','Volume'), slider(tb,'pan','Pan'), slider(tb,'octave','Octave'));
    card.append(el('div',{class:'sec'},'SOUND'), slider(tb,'cutoff','Brightness'), slider(tb,'reso','Resonance'), slider(tb,'attack','Attack'), slider(tb,'decay','Decay'), slider(tb,'release','Release'));
    card.append(el('div',{class:'sec'},'PLAY'), segment(tb,'mono','Voice'), segment(tb,'porta','Glide'), slider(tb,'portaTime','Glide time'));
    card.append(el('div',{class:'sec'},'EFFECTS'), slider(tb,'chorus','Chorus'), slider(tb,'reverb','Reverb'));
    const lo=noteSel(zb,'zLo'), hi=noteSel(zb,'zHi');
    card.append(el('div',{class:'sec'},'KEY RANGE'), el('div',{class:'range2'},lo,'to',hi));
    const more=el('details',{},el('summary',{},'More'),el('div',{},
      el('button',{class:'editTone',onclick:()=>openToneEditor(i)},'Edit tone…'),
      segment(tb,'legato','Legato'),
      segment(tb,'unison','Unison'), slider(tb,'bend','Bend range'), slider(tb,'coarse','Transpose'), slider(tb,'fine','Fine tune'),
      slider(tb,'velSens','Velocity'), slider(tb,'vibRate','Vib rate'), slider(tb,'vibDepth','Vib depth'), slider(tb,'vibDelay','Vib delay'),
      el('div',{class:'sec'},'RESPONDS TO'),
      el('div',{class:'chips'}, chip(zb,'zRibPos','Ribbon'), chip(zb,'zRibPr','Ribbon press'), chip(zb,'zMod','Modulation bar'), chip(zb,'zKnob','Assignable knob'), chip(zb,'zPedal','Pedal'), chip(zb,'zAft','Aftertouch'), chip(zb,'zArp','Arpeggio')),
      copyRow(i)
    ));
    if(uiAdv) card.append(more);
    if(i===curLayer) card.classList.add('sel');
    box.append(card);
  }
  renderLayerPick();
  renderPanes();
  renderSimple();
}
let curLayer = +localStorage.curLayer || 0;
function pickLayer(i){ curLayer=(i+5)%5; localStorage.curLayer=curLayer; if(curLayer<4){ fxLayer=curLayer; localStorage.fxLayer=curLayer; }
  for(const q of ['#layers .layer','#pane-eq .lcard','#pane-setup .lcard']) document.querySelectorAll(q).forEach((c,j)=>c.classList.toggle('sel',j===curLayer)); renderLayerPick(); }
function renderLayerPick(){ document.querySelectorAll('.lpick').forEach(fillLayerPick); }
function fillLayerPick(box){ box.innerHTML='';
  for(let i=0;i<5;i++){ const on=!!get(ZONE(i),'zOn'); const b=el('button',{class:(i===curLayer?'sel ':'')+(on?'':'off'),style:{'--lc':`var(${LAYER_COLORS[i]})`}}, el('b',{},'LAYER '+(i+1)), el('span',{},on? toneOf(i).name : 'Off')); b.onclick=()=>pickLayer(i); box.append(b); } return box; }
function copyRow(i){
  const s=el('select',{}); for(let j=0;j<5;j++) if(j!==i) s.append(el('option',{value:j},'Layer '+(j+1)));
  const b=el('button',{onclick:()=>copyLayer(i,+s.value),title:'Copies tone, sound edits, key range, EQ and effect onto the other layer. Undo with ⌘Z.'},'Copy');
  return el('div',{class:'ctl copyrow'}, el('span',{},'Copy layer to'), s, b);
}
function updateDirty(){ if(opts.simple && !loading) for(const a of dirty) if(orig.has(a) && orig.get(a)===mem.get(a)) dirty.delete(a);  // a slider put back where it was
  const n=dirty.size; $('dirty').textContent = comparing? 'Hearing the saved version' : n? '● Unsaved changes' : ''; $('btnSave').disabled=$('hSave').disabled=!n; for(const b of document.querySelectorAll('.simreset')) b.disabled=!n; if($('playSave')) $('playSave').style.display=n?'':'none'; updateUndo(); }

// The AX-Edge keeps its programs in 10 banks of 32, one bank per category.
const PROG_CATS=['Edge Lead','Lead','Bass','Pad','Poly','Brass','Keys','Other','FX','Vocoder / Voice'];
let shutCats=new Set(JSON.parse(localStorage.shutCats||'[]')), listCur=null;
// Move the highlight in the list without rebuilding all 320 rows.
function markCur(){ const box=$('plist'); for(const e of box.querySelectorAll('.cur')) e.classList.remove('cur'); const e=box.querySelector(`[data-n="${curProg}"]`);
  if(e){ e.classList.add('cur'); if(listCur!==curProg && !$('psearch').value.trim()){ listCur=curProg; e.scrollIntoView({block:'nearest'}); } } }
function toggleFav(n){ favs.has(n)?favs.delete(n):favs.add(n); localStorage.favs=JSON.stringify([...favs]); renderList(); drawFav(); }
function drawFav(){ document.querySelectorAll('.fav').forEach(b=>{ const on=favs.has(curProg); b.classList.toggle('on',on); b.textContent=on?'★':'☆'; b.setAttribute('aria-pressed',String(on)); b.setAttribute('aria-label',on?'Remove from favorites':'Add to favorites'); }); }
// Previous or next program, or favorite when the arrows are set to step through favorites.
function goProgram(d){ if(curProg==null) return; if(stepInSet(d)) return;
  if(opts.step==='fav' && favs.size){ const f=[...favs].sort((a,b)=>a-b), n=d>0? f.find(x=>x>curProg)??f[0] : f.findLast(x=>x<curProg)??f[f.length-1]; if(n===curProg) return toast('This is your only favorite'); return selectProgram(n); }
  selectProgram(curProg+d); }
function jumpCat(c){ if(shutCats.has(c)){ shutCats.delete(c); localStorage.shutCats=JSON.stringify([...shutCats]); renderList(); } const h=$('plist').children[c]; if(h) $('plist').scrollTop=h.offsetTop-$('plist').offsetTop; }
function renderList(){
  const inSet=showFavs && theSet() && !adding, inAdd=showFavs && theSet() && adding;
  $('pjump').style.display = (showFavs&&!inAdd)||$('psearch').value.trim()? 'none':'';
  const q=$('psearch').value.trim().toLowerCase(); const box=$('plist'), top=box.scrollTop; box.innerHTML='';
  $('favTop').replaceChildren(...(showFavs&&!arr? [favTop(q)] : []));
  if(arr){ renderArr(box,q); box.scrollTop=top; return; }
  if(inSet){ renderSet(box,q); box.scrollTop=top; return; }
  for(let c=0;c<10;c++){
    const items=[], shut=!q && (!showFavs||inAdd) && shutCats.has(c);
    for(let n=c*32;n<c*32+32;n++){
      const name=progNames[n]||''; if(showFavs && !inAdd && !favs.has(n)) continue;
      if(q && !(name.toLowerCase().includes(q) || progLabel(n)===q.padStart(3,'0'))) continue;
      if(shut){ items.push(null); continue; }
      const star=el('span',{class:'star'+(favs.has(n)?' on':''),title:'Favorite'},'★');
      star.onclick=(e)=>{ e.stopPropagation(); toggleFav(n); };
      const it=el('div',{class:'pitem'+(n===curProg?' cur':''),'data-n':n},el('b',{},progLabel(n)),el('span',{},name||'…'),star);
      it.onclick=()=>selectProgram(n);
      if(inAdd){ const k=theSet().items.filter(x=>x===n).length; star.replaceWith(el('span',{class:'addn'+(k?' on':'')},k>1?`✓ ${k}`:k?'✓':'＋')); it.onclick=()=>{ theSet().items.push(n); saveSets(); toast(`Added to “${theSet().name}”`); renderList(); }; }
      items.push(it);
    }
    if(!items.length) continue;
    const h=el('button',{class:'phdr'+(shut?' shut':''),'aria-expanded':String(!shut)}, PROG_CATS[c], el('span',{}, q||(showFavs&&!inAdd)? items.length : `${progLabel(c*32)}–${progLabel(c*32+31)}`));
    h.insertAdjacentHTML('afterbegin','<svg viewBox="0 0 24 24"><path d="M5 9l7 7 7-7"/></svg>');
    h.onclick=(e)=>{ e.stopPropagation(); if(q||(showFavs&&!inAdd)) return; shutCats.has(c)?shutCats.delete(c):shutCats.add(c); localStorage.shutCats=JSON.stringify([...shutCats]); renderList(); };
    box.append(el('section',{},h,...items.filter(Boolean)));
  }
  if(!box.firstChild) box.append(el('div',{class:'hint',style:{padding:'10px'}}, showFavs&&!q? 'No favorites yet. Use the ★ next to a program to add one.' : 'No programs match.'));
  box.scrollTop=top;
  const cur=box.querySelector('.cur'); if(cur && !q && listCur!==curProg){ listCur=curProg; cur.scrollIntoView({block:'nearest'}); }
}

/* ===================== TONE PICKER ===================== */
let tpLayer=0, tpCat=null;
function openTonePicker(i){ tpLayer=i; if(toneOf(i).user!=null && UT()){ $('toneModal').style.setProperty('--lc',`var(${LAYER_COLORS[i]})`); $('tpTitle').textContent='Layer '+(i+1)+' tone'; tpCat='user'; $('tpSearch').value=''; renderTP(); $('toneModal').classList.add('show'); return; } $('tpTitle').textContent='Layer '+(i+1)+' tone'; $('toneModal').style.setProperty('--lc',`var(${LAYER_COLORS[i]})`);
  const cur=toneOf(i).t; tpCat=null; $('tpSearch').value=''; renderTP(cur); $('toneModal').classList.add('show'); setTimeout(()=>$('tpSearch').focus(),50); }
function renderTP(scrollTo){
  const cats=$('tpCats'); cats.innerHTML='';
  [null,'user',...CATS].forEach(c=>{ const b=el('button',{class:c===tpCat?'on':''},c==='user'? 'User tones' : c||'All tones'); b.onclick=()=>{ tpCat=c; renderTP(); if(c==='user' && !UT()) readUserTones(); }; cats.append(b); });
  const q=$('tpSearch').value.trim().toLowerCase().split(/\s+/).filter(Boolean);
  const now=toneOf(tpLayer), cur=now.t; const list=$('tpList'); list.innerHTML=''; if(tpCat==='user') list.append(userToneBar());
  const items=(tpCat==='user'? usedTones() : [...TONES,...usedTones()]).filter(t=>(!tpCat||tpCat==='user'||t.cat===tpCat) && q.every(w=>(t.name+' '+t.cat).toLowerCase().includes(w)));
  for(const t of items){ const it=el('div',{class:'titem'+(t===cur||(t.user!=null&&t.user===now.user)?' cur':'')},t.name,el('small',{},`${t.n? '#'+t.n : t_('User tone '+(t.user+1))} · ${t.cat}`));
    it.onclick=()=>{ setTone(tpLayer,t); list.querySelectorAll('.cur').forEach(x=>x.classList.remove('cur')); it.classList.add('cur'); };
    it.ondblclick=()=>closeTP(); list.append(it); if(t===scrollTo) setTimeout(()=>it.scrollIntoView({block:'center'}),0); }
  if(!items.length && !(tpCat==='user' && !q.length)) list.append(el('div',{class:'hint'},'No tones match.'));
}
function closeTP(){ $('toneModal').classList.remove('show'); render(); }

/* ===================== MIDI LINK ===================== */
let link = Object.assign({on:false,inId:'',ch:-1,mode:'offset',offset:0,map:[]}, JSON.parse(localStorage.link||'{}'));
function saveLink(){ localStorage.link=JSON.stringify(link); $('linkState').textContent = link.on? ' · on':''; $('btnLink').classList.toggle('lit',link.on); $('linkOnOff').textContent=link.on?'on':'off'; }
function fillLinkPorts(){ if(!midi) return; const s=$('linkIn'); s.innerHTML='<option value="">— choose —</option>'+portList(midi.inputs).filter(p=>p!==inPort).map(p=>`<option value="${p.id}">${p.name}</option>`).join(''); s.value=link.inId; }
function renderLink(){
  $('linkOn').classList.toggle('on',link.on); $('linkCh').value=link.ch; $('linkOffset').value=link.offset;
  [...$('linkMode').children].forEach(b=>b.classList.toggle('on',b.dataset.v===link.mode));
  $('linkOffsetRow').style.display=link.mode==='offset'?'':'none'; $('linkMapBox').style.display=link.mode==='map'?'':'none';
  const tb=$('linkMap'); tb.innerHTML='';
  link.map.forEach((r,idx)=>{
    const a=el('input',{type:'number',min:1,max:128,value:r.from,style:{width:'80px'}}); a.onchange=()=>{ r.from=+a.value; saveLink(); };
    const s=el('select'); for(let n=0;n<320;n++) s.append(el('option',{value:n},`${progLabel(n)}  ${progNames[n]||''}`)); s.value=r.to; s.onchange=()=>{ r.to=+s.value; saveLink(); };
    const x=el('button',{class:'ghost'},'✕'); x.onclick=()=>{ link.map.splice(idx,1); saveLink(); renderLink(); };
    tb.append(el('tr',{},el('td',{},a),el('td',{},s),el('td',{},x)));
  });
}
function onLinkMidi(e){
  if(!link.on || !link.inId || e.target.id!==link.inId) return;
  const d=e.data, st=d[0]&0xF0, ch=d[0]&0x0F; if(st!==0xC0) return;
  if(link.ch>=0 && ch!==link.ch) return;
  linkPC(d[1]+1,ch);
}
function linkPC(pc,ch){ let target=null;
  if(link.mode==='offset') target = pc-1+(+link.offset||0);
  else { const r=link.map.find(r=>r.from===pc); if(r) target=r.to; }
  $('linkLast').textContent = `Preset ${pc} on ch ${ch+1}` + (target!=null? ` → keytar program ${progLabel(target)}`:' (no mapping)');
  if(target!=null && connected){ dirty.clear(); selectProgram(Math.max(0,Math.min(319,target))); toast(`MIDI Link: program ${progLabel(target)}`); }
}

/* ===================== DEMO: SIMULATED KEYTAR ===================== */
let demo=false;
function makeSim(){
  const M=simM=new Map(), Aq=A, tb=toBytes;
  const ck=b=>(128-(b.reduce((a,c)=>a+c,0)%128))%128;
  const putStr=(a,s,len)=>{ s=s.slice(0,len).padEnd(len,' '); for(let i=0;i<len;i++) M.set(a+i,s.charCodeAt(i)); };
  const toneDefaults=[87,64,0,100,64,64,64,2,2,25,2,8,0,64,64,64,64,64,64,64,64,64,64,0,30,0,0,0,0,1,1,0,...Array(12).fill(64),...Array(10).fill(1),0];
  // Seed 320 programs: walk through the categories so the list feels real.
  const byCat=CATS.map(c=>TONES.filter(t=>t.cat===c));
  const pads=TONES.filter(t=>t.cat==='Synth Pad/Strings');
  const seedFx=(b,type,on)=>{ M.set(b,type); M.set(b+1,on); M.set(b+2,0); M.set(b+3,0); for(let k=4;k<0x0C;k++) M.set(b+k,k%2?64:0); for(let k=0x0C;k<0x10;k++) M.set(b+k,0);
      const ps=MFX_TYPES[type][1]; for(let j=0;j<32;j++){ const sp=ps[j]; let v=0; if(sp){ const inf=specInfo(sp[1]); v = sp[0]==='Level'?127 : inf.opts?0 : inf.def; } v+=32768; [(v>>12)&15,(v>>8)&15,(v>>4)&15,v&15].forEach((x,q)=>M.set(b+0x10+j*4+q,x)); } };
  for(let n=0;n<320;n++){
    const base=userProg(n); const list=byCat[n%byCat.length]; const t=list[Math.floor(n/byCat.length)%list.length];
    const layered = n%5===2;
    putStr(base, FACTORY_PROGRAMS[n], 16);
    M.set(base+0x10,100); M.set(base+0x11,7); M.set(base+0x12,8);
    for(let i=0;i<5;i++){
      const tbs=base+Aq(0,0,0x10+i,0); for(let k=0;k<0x37;k++) M.set(tbs+k, toneDefaults[k]??64);
      const ti = i===0? t : i===1? pads[n%pads.length] : TONES[(n*7+i*131)%TONES.length];
      M.set(tbs,ti.msb); M.set(tbs+1,ti.lsb); M.set(tbs+2,ti.pc);
      if(i===1) M.set(tbs+3,70);
      const z=base+Aq(0,0,0x40+i,0); for(let k=0;k<0x22;k++) M.set(z+k,0);
      M.set(z, (i===0 || (i===1&&layered))?1:0); M.set(z+2,0); M.set(z+3,127); M.set(z+6,1); M.set(z+7,127);
      for(let k=0x0A;k<=0x0F;k++) M.set(z+k,1);
    }
    { const v=base+Aq(0,0,0x55,0); const isVoc=n>=288; [isVoc?1:0,100,0,0,100,64,0,0].forEach((b,k)=>M.set(v+k,b)); }
    // program controllers (follow system), layer EQ, MFX/IFX, arpeggio
    [65,64,112,100,101,98,99, 0,1,0,1,1,1,1, 1, 1,1, 97,96,1, 74,1, 11,0,1, 1,2,3,4, 0,0,0,0,0].forEach((b,k)=>M.set(base+0x15+k,b));
    for(let i=0;i<5;i++){ [64,64,64,64,6,17,26,1,0].forEach((b,k)=>M.set(base+Aq(0,0,0x20+i,0)+k,b));
      const z=base+Aq(0,0,0x40+i,0); for(let k=0x10;k<=0x17;k++) M.set(z+k,1); }
    seedFx(base+Aq(0,0,0x38,0),0,1);
    for(let k=0;k<4;k++) seedFx(base+Aq(0,0,0x30+2*k,0), k===0? [0,37,23,11,29][n%5] : 0, 1);
    seedFx(base+Aq(0,0,0x50,0), 0, 1);
    [0,0,0,80,0,64,0,0,3].forEach((b,k)=>M.set(base+Aq(0,0,0x54,0)+k,b));
    if(n%5 && n!==3) M.set(base+Aq(0,0,0x10,0)+0x1D,0);  // layer 1 uses a custom MFX on most demo programs
  }
  // System block defaults
  const putBytes=(a,arr)=>arr.forEach((b,i)=>M.set(a+i,b));
  const fx4=(a,n,vals)=>{ for(let k=0;k<n;k++){ const v=(vals[k]??0)+32768; putBytes(a+k*4,[(v>>12)&15,(v>>8)&15,(v>>4)&15,v&15]); } };
  putBytes(Aq(0,0,0,0),[0,4,0,0,64,0,0,0,0,0,1,2,3,4,7,8,1,1,1,0,40,64]);
  putBytes(Aq(0,0,1,0),[1,1,0,1,64,65,64,112,100,101,98,99,0,1,0,1,1,1,1,1,97,96,74,11,0]);
  putBytes(Aq(0,0,2,0),[1,4,80,0]); fx4(Aq(0,0,2,4),20,[1,400,10,30,17]);
  putBytes(Aq(0,0,3,0),[1,1,64]); fx4(Aq(0,0,3,3),20,[3,20,30,64,64,50,60,64,64]);
  putBytes(Aq(0,0,4,0),[64,64,64,64,64,64,4,14,17,22,26,1,1,1,0]);
  putBytes(Aq(0,0,5,0),[0,10,20,40,3,6,64,10,20,40,3,6,64,10,20,40,3,6,64,12,22]);
  for(let n=0;n<320;n++){ const b=userProg(n); M.set(b+0x13,1); M.set(b+0x14,1);
    putBytes(b+Aq(0,0,0x52,0),[1,1,60,0]); fx4(b+Aq(0,0,0x52,4),20,[40,60,10]);
    putBytes(b+Aq(0,0,0x53,0),[1,3,50]); fx4(b+Aq(0,0,0x53,3),20,[10,25]);
    if(n===1){ M.set(b+0x14,0); M.set(b+Aq(0,0,0x53,1),0); } }  // program 002: its own reverb, on but with the type Off
  // Re-apply saves from earlier demo sessions
  try{ for(const [a,v] of Object.entries(JSON.parse(localStorage.simDiff||'{}'))) M.set(+a,v); }catch(e){}
  const diff=JSON.parse(localStorage.simDiff||'{}');
  const setTempToneName=i=>{ const tbs=TEMP+Aq(0,0,0x10+i,0), t=TONE_BY_BANK.get(`${M.get(tbs)}.${M.get(tbs+1)}.${M.get(tbs+2)}`), to=TTONE_NAME(i), ut=M.get(tbs)===87&&M.get(tbs+1)<2? userTone(M.get(tbs+1)*128+M.get(tbs+2)) : null; simEdited[i]=ut!=null;
    if(ut!=null) for(const [o,n] of T_BLOCKS) for(let k=0;k<n;k++) M.set(to+o+k, M.get(ut+o+k)??simUserByte(ut+o+k)??0); else for(const r of blocksToRuns(simTone(t?t.name:'Unknown',t?t.cat:''))) r.d.forEach((v,k)=>M.set(to+r.o+k,v)); };
  const loadTemp=n=>{ const base=userProg(n); for(let off=0; off<Aq(0,0,0x60,0); off++){ if(M.has(base+off)) M.set(TEMP+off,M.get(base+off)); }
    M.set(SETUP,84); M.set(SETUP+1,Math.floor(n/128)); M.set(SETUP+2,n%128); for(let i=0;i<5;i++) setTempToneName(i);
    if(n===3){ const t=TTONE_NAME(0); seedFx(t+tOff('mfx'),51,1); M.set(t+tOff('part',0)+20,60); } };  // a delay in the tone's own effect, and a send of its own to the shared unit
  loadTemp(0);
  const input={id:'sim-in',name:'Simulated AX-Edge',state:'connected',onmidimessage:null};
  let saveT=null; const keepDiff=()=>{ clearTimeout(saveT); saveT=setTimeout(()=>{ try{ localStorage.simDiff=JSON.stringify(diff); }catch(e){ log('The demo could not keep this save: '+e.message); } },150); };
  const reply=bytes=>setTimeout(()=>input.onmidimessage&&input.onmidimessage({data:new Uint8Array(bytes),target:input}),2);
  const output={id:'sim-out',name:'Simulated AX-Edge',state:'connected',send(d){ d=[...d];
    if(d[0]===0xF0&&d[1]===0x7E&&d[3]===6&&d[4]===1) return reply([0xF0,0x7E,0x10,0x06,0x02,0x41,0x52,0x03,0,0,0,1,0,0,0xF7]);
    if((d[0]&0xF0)===0xC0) return loadTemp(Math.floor(((M.get(SETUP+1)||0)*128+d[1])%320));
    if((d[0]&0xF0)===0x90||(d[0]&0xF0)===0x80) return;
    if(d[0]!==0xF0||d[1]!==0x41||!(d[3]===0&&d[4]===0&&d[5]===0&&d[6]===0x52)) return;
    const cmd=d[7], body=d.slice(8,d.length-2); if(ck(body)!==d[d.length-2]) { log('SIM: bad checksum'); return; }
    const addr=Aq(...body.slice(0,4));
    if(cmd===0x11){ const size=Aq(...body.slice(4,8)); const data=[]; for(let i=0;i<size;i++) data.push(M.get(addr+i)??(addr>=userTone(0)? simUserByte(addr+i) : 0)??0); const pl=[...tb(addr),...data]; reply([0xF0,0x41,0x10,0,0,0,0x52,0x12,...pl,ck(pl),0xF7]); }
    if(cmd===0x12){ const data=body.slice(4); data.forEach((b,i)=>M.set(addr+i,b));
      if(addr===SETUP) loadTemp(data[1]*128+data[2]);
      if(addr>=TEMP && addr<TEMP+Aq(0,1,0,0)){ const blk=(addr>>7)&127; if(blk>=0x10&&blk<=0x14&&(addr&127)<3) setTempToneName(blk-0x10); }
      if(addr>=userProg(0) || addr<TEMP){ data.forEach((b,i)=>diff[addr+i]=b); keepDiff(); }
      if(addr>=TTONE_NAME(0) && addr<SETUP) simEdited[(addr-TTONE_NAME(0))>>15]=true;
      if(addr===Aq(0x0F,0,1,0)){ const nb=(v,n)=>range(0,n-1,i=>(v>>(4*(n-1-i)))&15), want=data.slice(7).reduce((v,b)=>v*16+b,0), send=(a,d)=>{ const pl=[...tb(a),...d]; reply([0xF0,0x41,0x10,0,0,0,0x52,0x12,...pl,ck(pl),0xF7]); };
        if(data[2]>0||data[0]) return send(Aq(0x0F,0,1,0x20),[0,0,data[2],0,0,0,0]); if(!want) return send(Aq(0x0F,0,1,0x20),[0,0,0,...nb(SIM_WAVES.length,4)]);
        SIM_WAVES.forEach((w,i)=>send(Aq(0x0F,0,1,0x28),[0,0,0,0,...nb(10,4),...nb(i,4),...[...w.padEnd(12)].map(c=>c.charCodeAt(0))])); send(Aq(0x0F,0,1,0x28),Array(24).fill(0)); }
    }
  }};
  return {input,output};
}
async function connectDemo(){
  demo=true; const s=makeSim(); inPort=s.input; outPort=s.output; inPort.onmidimessage=e=>{ onMidi(e); };
  document.body.classList.add('demo'); fitKeys();
  await handshake();
  status('DEMO · simulated keytar','on');
}
function fitKeys(){ const k=$('kbd'); document.documentElement.style.setProperty('--kbh',(k.offsetHeight? Math.ceil(innerHeight-k.getBoundingClientRect().top) : 0)+'px'); }
new ResizeObserver(fitKeys).observe($('kbd')); addEventListener('resize',fitKeys);
function resetDemo(){ if(ask_('Reset the simulated keytar to its factory programs?')){ localStorage.removeItem('simDiff'); localStorage.removeItem('userTonesDemo'); localStorage.removeItem('progNames'); location.reload(); } }

/* ===================== DEMO SOUND (rough preview, not the real AX-Edge sound) ===================== */
let AC=null, master=null, revSend=null, choSend=null, dlySend=null;
function audio(){
  if(AC) return AC;
  AC=new (window.AudioContext||window.webkitAudioContext)();
  const comp=AC.createDynamicsCompressor(); comp.connect(AC.destination);
  master=AC.createGain(); master.gain.value=0.8; master.connect(comp);
  revSend=AC.createGain(); revSend.gain.value=0.6; revTail(2.2);
  // chorus: a copy with a wavering delay. delay: echoes in time with the program
  choSend=AC.createGain(); for(const [t,hz] of [[.012,.7],[.019,.9]]){ const d=AC.createDelay(.1), l=AC.createOscillator(), a=AC.createGain(); d.delayTime.value=t; l.frequency.value=hz; a.gain.value=.004; l.connect(a); a.connect(d.delayTime); l.start(); choSend.connect(d); d.connect(master); }
  dlySend=AC.createDelay(4); const fb=AC.createGain(); fb.gain.value=.42; dlySend.connect(fb); fb.connect(dlySend); dlySend.connect(master);
  return AC;
}
function voiceShape(cat){
  const c=cat||'';
  if(/Bass/.test(c)) return {wave:'sawtooth',cut:900,env:1800,a:.004,d:.25,s:.6,r:.08};
  if(/Pad|Strings|Choir|Vox/.test(c)) return {wave:'sawtooth',cut:2200,env:600,a:.35,d:.8,s:.8,r:.9,det:9};
  if(/Piano|Bell|Mallet|Clav|Harpsi|Celesta|Pluck|Seq/.test(c)) return {wave:'triangle',cut:5000,env:3000,a:.002,d:1.1,s:.0,r:.35};
  if(/Organ|Accordion|Harmonica/.test(c)) return {wave:'square',cut:3000,env:0,a:.005,d:.1,s:1,r:.05};
  if(/Brass|Sax|Wind|Flute|Recorder/.test(c)) return {wave:'sawtooth',cut:1400,env:2600,a:.06,d:.3,s:.75,r:.15};
  if(/Guitar/.test(c)) return {wave:'sawtooth',cut:2500,env:2500,a:.003,d:.7,s:.25,r:.2};
  return {wave:'sawtooth',cut:3200,env:2500,a:.005,d:.3,s:.8,r:.15};
}
const voices=new Map(), lastHz=[];
// The preview's reverb, this many seconds long.
let revConv=null, revSecs=0;
function revTail(secs){
  if(Math.abs(secs-revSecs)<.3) return; revSecs=secs; const len=Math.round(AC.sampleRate*secs), buf=AC.createBuffer(2,len,AC.sampleRate);
  for(let c=0;c<2;c++){ const d=buf.getChannelData(c); for(let i=0;i<len;i++) d[i]=(Math.random()*2-1)*Math.pow(1-i/len,3); }
  const old=revConv; revConv=AC.createConvolver(); revConv.buffer=buf; revSend.connect(revConv); revConv.connect(master); if(old) revSend.disconnect(old);
}
// Reverb, chorus and delay for one layer of the preview, as strong as the program sets them.
function fxSends(node,i){
  const tb=PTONE(i), to=(bus,x)=>{ if(x>0){ const g=AC.createGain(); g.gain.value=x; node.connect(g); g.connect(bus); } };
  const rev=get(COMMON,'pRevSrc')===1?SYS_REV:PRG_REV, cho=get(COMMON,'pChoSrc')===1?SYS_CHO:PRG_CHO; dlySend.delayTime.value=Math.min(3.9,60/(get(COMMON,'pTempo')||120)*.75);
  const cb=choKind(get(cho,'choType'))==='delay'? dlySend : choSend, rOn=get(rev,'revSw') && get(rev,'revType')>0, cOn=get(cho,'choSw') && get(cho,'choType')>0;
  const tail=EZ_TAIL[get(rev,'revType')]; if(rOn) revTail(tail? 1.2+6*Math.min(1,Math.max(0,ezNib(a=>mem.get(a),rev+3+4*(tail[0]-1))-32768)/tail[1]) : 2.2);
  if(get(tb,'outAssign') && get(PIFX,'mfxSw')){ if(rOn) to(revSend,get(PIFX,'mfxRev')/127*Math.min(1,get(rev,'revLevel')/64)); if(cOn) to(cb,get(PIFX,'mfxCho')/127*Math.min(1,get(cho,'choLevel')/80)); }
  if(rOn) to(revSend,get(tb,'reverb')/127*Math.min(1,get(rev,'revLevel')/64));
  if(cOn) to(cb, get(tb,'chorus')/127*Math.min(1,get(cho,'choLevel')/80));
  // the sends inside the tone, and a delay or chorus among the layer's own effect, the tone's effect and the insert effect
  const S=a=>simM.get(a)??0; for(let p=0;p<4;p++) if(S(TTONE_NAME(i)+tOff('pmt')+2+9*p)){ const q=TTONE_NAME(i)+tOff('part',p); if(rOn) to(revSend,S(q+21)/127*get(rev,'revLevel')/127); if(cOn) to(cb,S(q+20)/127*Math.min(1,get(cho,'choLevel')/80)); }
  for(const b of [get(tb,'followMfx')? ezToneFx(i) : i<4? PMFX(i) : null, get(tb,'outAssign')? PIFX : null]) if(b!=null && S(b+1)) for(const [k,bus] of [['delay',dlySend],['chorus',choSend]]){ const T=ezType(k,S(b)); if(!T || T.sw && ezNib(S,mfxParamAddr(b,T.sw))===32768) continue; for(const n of T.wet) to(bus,Math.min(1,(ezNib(S,mfxParamAddr(b,n))-32768)/(/Balance$/.test(MFX_TYPES[S(b)][1][n-1][0])?50:127))); }
}
// Arpeggio of the preview: the held keys one after another, on the layers set to arpeggiate.
const arpKeys=[], keysDown=new Set(); let arpT=0, arpI=0; const arpLayer=i=>!!get(ZONE(i),'zArp');
function arpStep(){
  voiceOff('arp'); if(!get(PARP,'arpHold')) arpKeys.splice(0,99,...arpKeys.filter(n=>keysDown.has(n))); if(!arpKeys.length || !get(PARP,'arpSw')) return arpStop();
  const m=get(PARP,'arpMotif'), up=[...arpKeys].sort((a,b)=>a-b), oct=get(PARP,'arpOct')-64; let L=m===4? [...arpKeys] : up;
  if(oct) L=range(0,Math.abs(oct),o=>L.map(n=>n+12*o*Math.sign(oct))).flat(); if(m===1) L.reverse(); if(m===2 && L.length>2) L=[...L,...L.slice(1,-1).reverse()];
  const n=L[m===3? Math.floor(Math.random()*L.length) : arpI%L.length], t=60/(get(COMMON,'pTempo')||120)*[1,.5,.75,.25,.375,.125][get(PARP,'arpGrid')]*1000; arpI++;
  voiceOn(n,arpLayer,'arp'); setTimeout(()=>voiceOff('arp'),t*Math.max(.1,Math.min(.95,get(PARP,'arpDur')/100))); arpT=setTimeout(arpStep,t);
}
function noteOn(note){
  if(!demo) return; const fresh=!keysDown.size; keysDown.add(note); if(!get(PARP,'arpSw')) return voiceOn(note);
  if(fresh) arpKeys.length=0;  // with Hold on, the next keys replace the ones left playing
  voiceOn(note,i=>!arpLayer(i)); if(!arpKeys.includes(note)) arpKeys.push(note); if(!arpT){ arpI=0; arpStep(); }
}
function arpStop(){ clearTimeout(arpT); arpT=0; arpKeys.length=0; voiceOff('arp'); }
function noteOff(note){ voiceOff(note); keysDown.delete(note); if(get(PARP,'arpHold')) return; const k=arpKeys.indexOf(note); if(k>=0) arpKeys.splice(k,1); if(!arpKeys.length && arpT) arpStop(); }
function voiceOn(note, layers=()=>true, key=note){
  audio(); if(AC.state==='suspended') AC.resume();
  voiceOff(key); const now=AC.currentTime, vs=[];
  for(let i=0;i<5;i++){
    const tb=PTONE(i), zb=ZONE(i); if(solo==null? !get(zb,'zOn') : i!==solo) continue; if(!layers(i)) continue;
    if(note<get(zb,'zLo')||note>get(zb,'zHi')) continue;
    const tone=toneOf(i), edited=simEdited[i], sh=voiceShape(tone.t?tone.t.cat:'');
    const n = note + (get(tb,'octave')-64)*12 + (get(tb,'coarse')-64) + (mem.has(SYS_COMMON+4)? get(SYS_COMMON,'mKey')-64 : 0);
    const f = 440*Math.pow(2,(n-69)/12 + (get(tb,'fine')-64)/1200);
    const k = (key,amt)=>Math.pow(2,(get(tb,key)-64)/amt);
    if(edited){ const lv=AC.createGain(); lv.gain.value=Math.pow(get(tb,'level')/127,2)*Math.pow(get(COMMON,'pLevel')/127||0.8,2)*1.4; lv.connect(master); fxSends(lv,i); vs.push(...toneVoice(i,f,100,now,lv)); continue; }
    const a=sh.a*k('attack',14), d=sh.d*k('decay',14), r=sh.r*k('release',14);
    const lvl=Math.pow(get(tb,'level')/127,2)*0.22*Math.pow(get(COMMON,'pLevel')/127||0.8,2);
    const g=AC.createGain(); g.gain.setValueAtTime(0,now); g.gain.linearRampToValueAtTime(lvl,now+a); g.gain.setTargetAtTime(lvl*sh.s,now+a,d/3+.001);
    const flt=AC.createBiquadFilter(); flt.type='lowpass'; flt.Q.value=0.7+get(tb,'reso')/127*14;
    const cut=Math.min(18000,sh.cut*k('cutoff',14)); flt.frequency.setValueAtTime(Math.min(18000,cut+sh.env),now); flt.frequency.setTargetAtTime(cut,now+a,d/2+.01);
    const pan=AC.createStereoPanner(); pan.pan.value=(get(tb,'pan')-64)/64;
    const oscs=[0,sh.det||0].filter((x,j)=>j===0||x).map(det=>{ const o=AC.createOscillator(); o.type=sh.wave; o.frequency.value=f; o.detune.value=det; o.connect(flt); o.start(now); return o; });
    if(sh.det){ const o=AC.createOscillator(); o.type=sh.wave; o.frequency.value=f; o.detune.value=-sh.det; o.connect(flt); o.start(now); oscs.push(o); }
    const vd=get(tb,'vibDepth')-64; if(vd>0){ const l=AC.createOscillator(), lg=AC.createGain(); l.frequency.value=5*k('vibRate',20); lg.gain.value=vd/64*30; l.connect(lg); oscs.forEach(o=>lg.connect(o.detune)); l.start(now); oscs.push(l); }
    flt.connect(g); g.connect(pan); pan.connect(master);
    fxSends(pan,i); if(get(tb,'porta')===1 && lastHz[i]) for(const o of oscs) if(Math.abs(o.frequency.value-f)<.01){ o.frequency.setValueAtTime(lastHz[i],now); o.frequency.exponentialRampToValueAtTime(f,now+.02+Math.min(127,get(tb,'portaTime'))/127*.5); } lastHz[i]=f;
    vs.push({oscs,g,r});
  }
  voices.set(key,vs);
}
function voiceOff(key){ const vs=voices.get(key); if(!vs) return; voices.delete(key); const now=AC.currentTime;
  for(const v of vs){ v.g.gain.cancelScheduledValues(now); v.g.gain.setValueAtTime(v.g.gain.value,now); v.g.gain.setTargetAtTime(0,now,v.r/3+.005); v.oscs.forEach(o=>o.stop(now+v.r*2+.1)); } }

let kbBase=60;
function buildKeyboard(){
  const k=$('keys'); k.innerHTML=''; const white=[0,2,4,5,7,9,11];
  for(let n=kbBase-12;n<=kbBase+12;n++){
    const isW=white.includes(n%12); const key=el('div',{class:'key '+(isW?'w':'b'),'data-n':n}, n%12===0? noteName(n):'');
    k.append(key);
  }
  $('kbOct').textContent=noteName(kbBase-12)+'–'+noteName(kbBase+12);
}
function initKeyboard(){
  const k=$('keys'); let down=null;
  const press=n=>{ noteOn(n); k.querySelector(`[data-n="${n}"]`)?.classList.add('on'); };
  const rel=n=>{ noteOff(n); k.querySelector(`[data-n="${n}"]`)?.classList.remove('on'); };
  k.addEventListener('pointerdown',e=>{ const t=e.target.closest('.key'); if(!t) return; e.preventDefault(); down=+t.dataset.n; press(down); });
  k.addEventListener('pointerover',e=>{ if(down==null) return; const t=e.target.closest('.key'); if(!t||+t.dataset.n===down) return; rel(down); down=+t.dataset.n; press(down); });
  window.addEventListener('pointerup',()=>{ if(down!=null){ rel(down); down=null; } });
  const map='awsedftgyhujkolp;'; const held=new Set();
  document.addEventListener('keydown',e=>{ if(!demo||e.repeat||e.metaKey||e.ctrlKey||e.target.tagName==='INPUT'||e.target.tagName==='SELECT') return;
    if(e.key==='z'){ kbBase=Math.max(36,kbBase-12); buildKeyboard(); return; } if(e.key==='x'){ kbBase=Math.min(96,kbBase+12); buildKeyboard(); return; }
    const i=map.indexOf(e.key); if(i<0) return; const n=kbBase+i; held.add(e.key); press(n); });
  document.addEventListener('keyup',e=>{ const i=map.indexOf(e.key); if(i<0||!held.has(e.key)) return; held.delete(e.key); rel(kbBase+i); });
  $('kbDown').onclick=()=>{ kbBase=Math.max(36,kbBase-12); buildKeyboard(); };
  $('kbUp').onclick=()=>{ kbBase=Math.min(96,kbBase+12); buildKeyboard(); };
  buildKeyboard();
}

/* ===================== SYSTEM (GLOBAL) TAB ===================== */
const SYS_COMMON = A(0,0,0x00,0), SYS_CTRL = A(0,0,0x01,0), SYS_CHO = A(0,0,0x02,0), SYS_REV = A(0,0,0x03,0), SYS_EQ = A(0,0,0x04,0), SYS_COMP = A(0,0,0x05,0);
const PRG_CHO = TEMP + A(0,0,0x52,0), PRG_REV = TEMP + A(0,0,0x53,0);
const ON_OFF=['Off','On'];
const range=(a,b,f)=>{ const o=[]; for(let i=a;i<=b;i++) o.push(f(i)); return o; };
const CC_NAMES={1:'Modulation',2:'Breath',4:'Foot',5:'Portamento time',6:'Data entry',7:'Volume',8:'Balance',10:'Pan',11:'Expression',16:'General 1',17:'General 2',18:'General 3',19:'General 4',38:'Data entry fine',64:'Hold',65:'Portamento',66:'Sostenuto',67:'Soft',68:'Legato',69:'Hold 2',71:'Resonance',72:'Release',73:'Attack',74:'Brightness',75:'Decay',76:'Vibrato rate',77:'Vibrato depth',78:'Vibrato delay',80:'General 5',81:'General 6',82:'General 7',83:'General 8',84:'Portamento control',91:'Reverb',92:'Tremolo',93:'Chorus',94:'Celeste',95:'Phaser'};
const CC_LIST = range(0,95,i=> i===0?'Off' : CC_NAMES[i]? `${CC_NAMES[i]} (CC${i})` : `CC${i}`);
const BTN_FN = [...CC_LIST,'Aftertouch','Mono/Poly','Program down','Program up','Octave down','Octave up','Transpose down','Transpose up','Chorus on/off','Reverb on/off','EQ on/off','Comp on/off','IFX on/off','Arp on/off','Arp hold','Vocoder on/off','Unison on/off','Bend mode','Start/Stop','Tap tempo'];
const MOD_FN = [...CC_LIST,'Aftertouch','Bend down','Bend up','Part fade 1','Part fade 2'];
const RIB_FN = [...CC_LIST,'Aftertouch','Pitch bend','Part fade 1','Part fade 2'];
const CTRL_SRC = ['Off', ...CC_LIST.slice(1).filter((_,i)=>i+1!==32), 'Bend', 'Aftertouch'];  // 0-96: CC32 is skipped
const EQ_F = ['20','25','31','40','50','63','80','100','125','160','200','250','315','400','500','630','800','1k','1.25k','1.6k','2k','2.5k','3.15k','4k','5k','6.3k','8k','10k','12.5k','16k'].map(x=>x+' Hz');
const SPLIT_F = ['16','20','25','31','40','50','63','80','100','125','160','200','250','315','400','500','630','800','1k','1.25k','1.6k','2k','2.5k','3.15k','4k','5k','6.3k','8k','10k','12.5k','16k'].map(x=>x+' Hz');
const sdB = (v,c)=> { const d=v-c; return (d>0?'+':'')+d+' dB'; };
const sgn = (v,c)=> { const d=v-c; return (d>0?'+':'')+d; };
const SP = {
  // System Common
  mTune:{o:0x00,nib:4,min:24,max:2024,def:1024,fmt:v=>(440*Math.pow(2,(v-1024)/12000)).toFixed(1)+' Hz'},
  mKey:{o:0x04,min:40,max:88,def:64,fmt:v=>sgn(v,64)}, scaleSw:{o:0x05,opts:ON_OFF},
  pcCh:{o:0x06,opts:[...range(1,16,i=>'Ch '+i),'Off']}, basicCh:{o:0x07,opts:range(1,10,i=>'Ch '+i)},
  remoteKb:{o:0x08,opts:ON_OFF}, ctlSrcSel:{o:0x09,opts:['System','Program']},
  ctlSrc1:{o:0x0A,opts:CTRL_SRC}, ctlSrc2:{o:0x0B,opts:CTRL_SRC}, ctlSrc3:{o:0x0C,opts:CTRL_SRC}, ctlSrc4:{o:0x0D,opts:CTRL_SRC},
  sTempo:{o:0x0E,nib:2,min:20,max:250,def:120,fmt:v=>v+' BPM'}, tempoSrc:{o:0x10,opts:['Program','System']},
  rxPC:{o:0x11,opts:ON_OFF}, rxBank:{o:0x12,opts:ON_OFF},
  nsSw:{o:0x13,opts:ON_OFF}, nsThr:{o:0x14,min:0,max:127,def:64}, nsRel:{o:0x15,min:0,max:127,def:64},
  // System Control
  txPC:{o:0x00,opts:ON_OFF}, txBank:{o:0x01,opts:ON_OFF},
  vel:{o:0x02,min:0,max:127,def:0,fmt:v=>v===0?'Real':String(v)}, velCurve:{o:0x03,opts:['Light','Medium','Heavy']},
  velOfs:{o:0x04,min:54,max:73,def:64,fmt:v=>sgn(v,64)},
  ...Object.fromEntries(range(1,7,i=>[`btn${i}`,{o:0x04+i,opts:BTN_FN}])),
  ...Object.fromEntries(range(1,7,i=>[`btnMode${i}`,{o:0x0B+i,opts:['Latch','Momentary']}])),
  modFn:{o:0x13,opts:MOD_FN}, ribPosFn:{o:0x14,opts:RIB_FN}, ribPrFn:{o:0x15,opts:MOD_FN}, knobFn:{o:0x16,opts:MOD_FN}, pedalFn:{o:0x17,opts:MOD_FN},
  pedalPol:{o:0x18,opts:['Standard','Reverse']},
  // Master EQ
  eqSw:{o:0x0E,opts:ON_OFF}, eqIn:{o:0x00,min:40,max:88,def:64,fmt:v=>sdB(v,64)},
  eqLoG:{o:0x01,min:40,max:88,def:64,fmt:v=>sdB(v,64)}, eqM1G:{o:0x02,min:40,max:88,def:64,fmt:v=>sdB(v,64)}, eqM2G:{o:0x03,min:40,max:88,def:64,fmt:v=>sdB(v,64)}, eqM3G:{o:0x04,min:40,max:88,def:64,fmt:v=>sdB(v,64)}, eqHiG:{o:0x05,min:40,max:88,def:64,fmt:v=>sdB(v,64)},
  eqLoF:{o:0x06,opts:EQ_F}, eqM1F:{o:0x07,opts:EQ_F}, eqM2F:{o:0x08,opts:EQ_F}, eqM3F:{o:0x09,opts:EQ_F}, eqHiF:{o:0x0A,opts:EQ_F},
  eqM1Q:{o:0x0B,opts:['0.5','1','2','4','8','16']}, eqM2Q:{o:0x0C,opts:['0.5','1','2','4','8','16']}, eqM3Q:{o:0x0D,opts:['0.5','1','2','4','8','16']},
  // Master Comp
  cSw:{o:0x00,opts:ON_OFF}, cSplitLo:{o:0x13,opts:SPLIT_F}, cSplitHi:{o:0x14,opts:SPLIT_F},
  // Chorus / Reverb heads (same layout for system and program)
  choSw:{o:0x00,opts:ON_OFF}, choType:{o:0x01,opts:['Off','Chorus','CE-1','SDD-320','Delay','T-Ctrl Delay','Delay → Tremolo','2-Tap Pan Delay','3-Tap Pan Delay','JUNO-106 Chorus']},
  choLevel:{o:0x02,min:0,max:127,def:64}, choRevSend:{o:0x03,min:0,max:127,def:0},
  revSw:{o:0x00,opts:ON_OFF}, revType:{o:0x01,opts:['Off','Integra','Warm Hall','Hall','GS','SRV2000','SRV2000 Nonlinear','GM2 Reverb']},
  revLevel:{o:0x02,min:0,max:127,def:64},
  // program common sources
  pChoSrc:{o:0x13,opts:['Program','System']}, pRevSrc:{o:0x14,opts:['Program','System']},
};
['Lo','Mid','Hi'].forEach((b,k)=>{ const o=1+k*6;
  SP['cAtk'+b]={o:o,min:0,max:100,def:10,fmt:v=>v===0?'0.1 ms':v+' ms'};
  SP['cRel'+b]={o:o+1,min:0,max:99,def:20,fmt:v=>((v+1)*10)+' ms'};
  SP['cThr'+b]={o:o+2,min:4,max:64,def:64,fmt:v=>(v-64)+' dB'};
  SP['cRat'+b]={o:o+3,opts:['1:1','2:1','3:1','4:1','8:1','16:1','32:1','∞:1']};
  SP['cKnee'+b]={o:o+4,min:0,max:30,def:0,fmt:v=>v+' dB'};
  SP['cGain'+b]={o:o+5,min:16,max:112,def:64,fmt:v=>{ const d=(v-64)/2; return (d>0?'+':'')+d.toFixed(1)+' dB'; }};
});
Object.assign(P, SP);

// Per-type parameter names, in the Parameter Guide's order. Each maps to Parameter 1, 2, 3...
// (Roland doesn't publish the slot numbers for the AX-Edge; raw values are shown.)
const DLY=['Delay sync','Delay time (ms)','Delay time (note)','Feedback','HF damp'];
// Type 0 is Off. Names and order from the Parameter Guide (eng03), pages 32-35.
const CHO_PARAMS = [[],['Rate','Depth','Feedback'],['Intensity'],['Mode'],DLY,[...DLY.slice(0,3),'Acceleration',...DLY.slice(3)],['Input',...DLY,'Tremolo on','Tremolo wave','Tremolo sync','Tremolo rate (Hz)','Tremolo rate (note)','Tremolo depth'],
  [...DLY,'Delay 1 pan','Delay 2 pan','Delay 1 level','Delay 2 level'],[...DLY,'Delay 1 pan','Delay 2 pan','Delay 3 pan','Delay 1 level','Delay 2 level','Delay 3 level'],['Mode','Noise level']];
const REV_PARAMS = [[],['Type','Pre delay','Time','Density','Diffusion','LF damp','HF damp','Spread','Tone'],['Pre delay','Time','Pre LPF','Pre HPF','Pre-loop LPF','Diffusion','HF damp freq','HF damp ratio'],
  ['Pre delay','Time','Size','High cut','Density','Diffusion','LF damp freq','LF damp gain','HF damp freq','HF damp gain'],['Character','Pre LPF','Level','Feedback'],
  ['Selection','Pre delay','Time','HF damp','Density','Attack gain','Attack time','ER density','ER level','Low freq','Low gain','Mid freq','Mid gain','Mid Q','High freq','High gain','High Q'],
  ['Pre delay','Time','Gate time','Low freq','Low gain','Mid freq','Mid gain','Mid Q','High freq','High gain','High Q'],['Character','Time']];
// Which family a type of the shared chorus/delay unit belongs to.
const choKind = t => t>=4 && t<=8 ? 'delay' : t>0 ? 'chorus' : null;
const fxParamAddr = (base, isCho, n) => base + (isCho?4:3) + (n-1)*4;  // n = 1..20
const getFx = (a) => { let v=0; for(let i=0;i<4;i++) v=(v<<4)|((mem.get(a+i)??0)&15); return v-32768; };
function setFx(a, s){ const v=Math.max(-20000,Math.min(20000,s))+32768; const bytes=[(v>>12)&15,(v>>8)&15,(v>>4)&15,v&15]; write(a,bytes); if(isProgAddr(a)){ bytes.forEach((_,i)=>dirty.add(a+i)); updateDirty(); } lastSysEdit=Date.now(); }

let sysTab='program', lastSysEdit=0, sysPoll=null;
function setTab(t){
  if(t!=='program') stopSolo();
  sysTab=t; document.querySelectorAll('.tabs button').forEach(b=>b.classList.toggle('on',b.dataset.t===t));
  document.querySelectorAll('#bnav button').forEach(b=>b.classList.toggle('on',b.dataset.b===t));
  $('progView').style.display = t==='program'?'':'none'; $('sysView').style.display = t==='system'?'':'none'; $('playView').style.display = t==='play'?'':'none';
  if(t==='play') renderPlay();
  let ready;
  if(t==='system'){ ready=loadSystem(); clearInterval(sysPoll); sysPoll=setInterval(()=>{ if(sysTab==='system' && connected && !namesBusy && Date.now()-lastSysEdit>2500) loadSystem(true); },2500); }
  else clearInterval(sysPoll);
  return ready;
}
async function loadSystem(quiet){
  if(!connected) return;
  const before = quiet? sysSnapshot() : null;
  const q=!!quiet; for(const [b,n] of [[SYS_COMMON,0x16],[SYS_CTRL,0x19],[SYS_CHO,0x54],[SYS_REV,0x53],[SYS_EQ,0x0F],[SYS_COMP,0x15],[COMMON+0x13,2]]) await request(b,n,600,q);
  if(!quiet || sysSnapshot()!==before && Date.now()-lastSysEdit>2500) renderSystem();
}
function sysSnapshot(){ let s=''; for(const [b,n] of [[SYS_COMMON,0x16],[SYS_CTRL,0x19],[SYS_CHO,0x54],[SYS_REV,0x53],[SYS_EQ,0x0F],[SYS_COMP,0x15],[COMMON+0x13,2]]) for(let i=0;i<n;i++) s+=(mem.get(b+i)??'.')+','; return s; }

function card(title, ...kids){ return el('div',{class:'scard'}, el('div',{class:'sh'},title), ...kids); }
function row(label, ctl){ return el('div',{class:'ctl',style:{gridTemplateColumns:'110px 1fr'}}, el('span',{},label), ctl); }
function sl(base,key,label){ const e=slider(base,key,label); e.style.gridTemplateColumns='110px 1fr 62px'; return e; }
function opt(base,key,label){ return row(label, optSel(base,key)); }
// Pick from a fixed list (frequencies, Q) with a slider: each step is one entry in the keytar's list.
function stepSlider(opts, value, onpick, label){
  const out=el('span',{class:'v'},opts[value]??'');
  const r=el('input',{type:'range',min:0,max:opts.length-1,step:1,value,'aria-label':label,'aria-valuetext':opts[value]??''});
  r.oninput=()=>{ const i=+r.value; out.textContent=opts[i]; r.setAttribute('aria-valuetext',opts[i]); onpick(i); };
  return [r,out];
}
function stepSl(base,key,label){ const opts=P[key].opts, [r,out]=stepSlider(opts,get(base,key),v=>set(base,key,v),label);
  r._sync=()=>{ const i=get(base,key); r.value=i; out.textContent=opts[i]??''; r.setAttribute('aria-valuetext',opts[i]??''); };
  const e=el('div',{class:'ctl'},el('span',{},label),r,out); e.style.gridTemplateColumns='110px 1fr 62px'; return e; }
function sw(base,key,label){ const tg=el('button',{class:'toggle'+(get(base,key)?' on':'')}); tg.onclick=()=>{ const v=get(base,key)?0:1; set(base,key,v); tg.classList.toggle('on',!!v); }; return row(label, el('div',{},tg)); }

function fxPanel(kind, mode='prog'){
  const isCho = kind==='cho';
  const srcKey = isCho?'pChoSrc':'pRevSrc';
  const progUsesSys = get(COMMON,srcKey)===1;
  const usesSys = mode==='sys' || progUsesSys;
  const base = isCho ? (usesSys?SYS_CHO:PRG_CHO) : (usesSys?SYS_REV:PRG_REV);
  const box=el('div',{});
  const pl = curProg!=null?progLabel(curProg):'';
  if(mode==='sys'){
    box.append(el('div',{class:'hint',style:{margin:'-2px 0 6px'}}, progUsesSys? `Shared by every program set to use the system ${isCho?'chorus/delay':'reverb'}, including program ${pl}.` : `Shared by every program set to use the system ${isCho?'chorus/delay':'reverb'}.`));
    if(!progUsesSys && curProg!=null){ const own=isCho?PRG_CHO:PRG_REV, ownOn=!!get(own,isCho?'choSw':'revSw');
      const w=el('div',{class:'fxwarn'}, `Program ${pl} doesn't use this one: it has its own ${isCho?'chorus/delay':'reverb'}, which is ${ownOn?'ON':'off'}. Switching this off won't change what you hear on that program.`);
      if(ownOn){ const b=el('button',{},`Turn off program ${pl}'s own`); b.onclick=()=>{ set(own,isCho?'choSw':'revSw',0); toast(`Program ${pl}: ${isCho?'chorus/delay':'reverb'} off. Save the program to keep it.`); renderSystem(); }; w.append(b); }
      const u=el('button',{class:'ghost'},`Make program ${pl} use this one`); u.onclick=()=>{ set(COMMON,srcKey,1); toast('Save the program to keep it'); renderSystem(); }; w.append(u);
      box.append(w); }
  } else {
    const srcSeg=el('div',{class:'seg'}); ['This program','System (all programs)'].forEach((o,i)=>{ const b=el('button',{class:(usesSys?1:0)===i?'on':''},o); b.onclick=()=>{ set(COMMON,srcKey,i); rerender(); }; srcSeg.append(b); });
    box.append(row('Effect used', srcSeg), el('div',{class:'hint',style:{margin:'-2px 0 6px'}}, usesSys? 'Editing the system effect, shared by every program set to System.' : `Editing program ${pl}'s own ${isCho?'chorus/delay':'reverb'}. Press Save to keep it.`));
  }
  box.append(sw(base,isCho?'choSw':'revSw','On'), opt(base,isCho?'choType':'revType','Type'), sl(base,isCho?'choLevel':'revLevel','Level'));
  if(isCho) box.append(sl(base,'choRevSend','Send to reverb'));
  const type=get(base,isCho?'choType':'revType'); const names=(isCho?CHO_PARAMS:REV_PARAMS)[type]||[];
  const list=el('div',{class:'fxp'}); const showAll=box.dataset.all==='1';
  for(let n=1;n<=20;n++){
    const label = names[n-1]; if(!label && !fxShowAll[kind]) continue;
    const a=fxParamAddr(base,isCho,n); const inp=el('input',{type:'number',value:getFx(a),step:1,min:-20000,max:20000});
    inp.onchange=()=>setFx(a,+inp.value||0);
    const dec=el('button',{onclick:()=>{ inp.value=+inp.value-1; inp.onchange(); }},'−'), inc=el('button',{onclick:()=>{ inp.value=+inp.value+1; inp.onchange(); }},'+');
    list.append(el('div',{class:'fxrow'},el('span',{},`${n}. ${label||'Parameter '+n}`),el('div',{class:'stp'},dec,inp,inc)));
  }
  const more=el('button',{class:'ghost',style:{fontSize:'12px'}}, fxShowAll[kind]?'Show named only':'Show all 20 slots'); more.onclick=()=>{ fxShowAll[kind]=!fxShowAll[kind]; rerender(); };
  if(!uiAdv) return box;
  box.append(el('details',{},el('summary',{},'Type parameters (raw values)'),el('div',{},
    el('div',{class:'hint'},'Raw values as the keytar stores them. Roland doesn\'t publish which slot is which on the AX-Edge, so the names may not match exactly. To confirm one, change it on the keytar and watch which number moves.'), list, more)));
  const det=box.querySelector('details'); det.open=!!fxOpen[kind]; det.ontoggle=()=>fxOpen[kind]=det.open;
  return box;
}
const fxShowAll={cho:false,rev:false}, fxOpen={cho:false,rev:false};

function renderSystem(){
  const v=$('sysView'); const keep=v.scrollTop; v.innerHTML='';
  if(!connected){ v.append(el('div',{class:'hint'},'Connect the keytar (or start the demo) to see its global settings.')); return; }
  if(opts.simple){ renderSimpleSystem(v); v.scrollTop=keep; return; }
  const C=SYS_COMMON, K=SYS_CTRL, E=SYS_EQ, M=SYS_COMP;
  const grid=el('div',{class:'sgrid'});
  const cards = {
    effects: [card('Chorus / Delay', fxPanel('cho','sys')), card('Reverb', fxPanel('rev','sys'))],
    general: [card('General', sl(C,'mTune','Master tune'), sl(C,'mKey','Key shift'), sl(C,'sTempo','System tempo'), opt(C,'tempoSrc','Tempo from'), sw(C,'scaleSw','Scale tune'),
      el('div',{class:'sec'},'MIC NOISE SUPPRESSOR'), sw(C,'nsSw','On'), sl(C,'nsThr','Threshold'), sl(C,'nsRel','Release')),
    card('Keyboard', sl(K,'vel','Velocity'), opt(K,'velCurve','Velocity curve'), sl(K,'velOfs','Curve offset'))],
    ctl: [neckMap(),
      card('Neck buttons S1–S7', ...range(1,7,i=>btnRow(K,'btn','btnMode',i)), latchHint()),
      card('Bar, ribbon, knob and pedal', el('div',{class:'hwrow'}, hwHead('mod'), opt(K,'modFn','Press')),
        el('div',{class:'hwrow'}, hwHead('ribbon'), opt(K,'ribPosFn','Slide sideways'), opt(K,'ribPrFn','Press harder')),
        el('div',{class:'hwrow'}, hwHead('knob'), opt(K,'knobFn','Turn')),
        el('div',{class:'hwrow'}, hwHead('pedal'), opt(K,'pedalFn','Press'), opt(K,'pedalPol','Polarity'), el('div',{class:'hint'},'If the pedal works backwards, switch the polarity.')),
        el('div',{class:'hint'},`These are the system defaults. A program can use its own in ${progTab()} › Controllers.`))],
    midi: [card('MIDI',
      el('div',{class:'midg'}, el('div',{class:'sec'},'CHANNELS'), opt(C,'basicCh','Basic channel'), el('div',{class:'hint'},'Layer 1 uses this channel. Layers 2 to 4 use the next three.'),
        opt(C,'pcCh','Program change ch'), el('div',{class:'hint'},'Another device can switch programs on this channel.')),
      el('div',{class:'midg'}, el('div',{class:'sec'},'SWITCHING PROGRAMS'), sw(C,'rxPC','Receive prog change'), sw(C,'rxBank','Receive bank select'), sw(K,'txPC','Send prog change'), sw(K,'txBank','Send bank select')),
      el('div',{class:'midg'}, el('div',{class:'sec'},'EXTERNAL KEYBOARD'), sw(C,'remoteKb','Remote keyboard'), el('div',{class:'hint'},'Turn on to play the keytar\'s sounds from another MIDI keyboard.'))),
      card('Control sources', el('div',{class:'hint'},'Four MIDI controls that sounds and effects can react to.'), opt(C,'ctlSrcSel','Control source'), opt(C,'ctlSrc1','Control 1'), opt(C,'ctlSrc2','Control 2'), opt(C,'ctlSrc3','Control 3'), opt(C,'ctlSrc4','Control 4'))],
    master: [card('Master EQ', vizNote('Drag a numbered dot sideways for frequency, up or down for gain. '), sw(E,'eqSw','On'), eqGraph(E,MASTER_EQ), sl(E,'eqIn','Input gain'),
      ...[['Lo','Low'],['M1','Mid 1'],['M2','Mid 2'],['M3','Mid 3'],['Hi','High']].flatMap(([k,n],i)=>[bandTag(i,n.toUpperCase()), sl(E,'eq'+k+'G','Gain'), stepSl(E,'eq'+k+'F','Frequency'), ...(k.startsWith('M')?[stepSl(E,'eq'+k+'Q','Q')]:[])])),
    card('Master compressor', vizNote(), sw(M,'cSw','On'), splitGraph(M), stepSl(M,'cSplitLo','Low / mid split'), stepSl(M,'cSplitHi','Mid / high split'),
      ...compBands(M))]
  };
  grid.append(...(cards[sysSub]||cards.general));
  v.append(subtabs(SYS_SUBS, sysSub, k=>{ sysSub=k; localStorage.sysSub=k; renderSystem(); }),
    el('div',{class:'hint',style:{margin:'0 0 12px'}},'These apply to every program. ', el('button',{class:'linkbtn',onclick:()=>openTip('What gets saved, and where')},'How to keep them after a restart')), grid);
  v.scrollTop=keep;
}

/* MFX/IFX type parameters, transcribed from the AX-Edge Parameter Guide (MFX/IFX Parameters, p.40-76).
   Each param: [name, spec]. spec: [min,max,unit,step?] numeric (raw value = number/step), or array of labels (raw = index).
   Raw values are signed; the keytar stores them as value+32768 in 4 nibbles. */
const _L = s => s.split(',');
const NOTE_LIST = _L('1/64T,1/64,1/32T,1/32,1/16T,1/32.,1/16,1/8T,1/16.,1/8,1/4T,1/8.,1/4,1/2T,1/4.,1/2,1/1T,1/2.,1/1,2/1T,1/1.,2/1');
const OFFON = ['Off','On'];
const Q5 = _L('0.5,1.0,2.0,4.0,8.0');
const LV = ['Level',[0,127]];
const RATE = n => [[n+' Sync',OFFON],[n+' Hz',[0.05,10,'Hz',0.05]],[n+' Note',NOTE_LIST]];
const AMP14 = _L('JC-120,Clean Twin,Match Drive,BG Lead,MS1959I,MS1959II,MS1959I+II,SLDN Lead,Metal 5150,Metal Lead,OD-1,OD-2 Turbo,Distortion,Fuzz');
const SPK16 = _L('Small 1,Small 2,Middle,JC-120,Built-in 1,Built-in 2,Built-in 3,Built-in 4,Built-in 5,BG Stack 1,BG Stack 2,MS Stack 1,MS Stack 2,Metal Stack,2-Stack,3-Stack');
const GTAMP_HEAD = () => [['Pre Amp',OFFON],['Amp Type',AMP14],['Volume',[0,127]],['Master',[0,127]],['Gain',['Low','Middle','High']],['Bass',[0,127]],['Middle',[0,127]],['Treble',[0,127]],['Speaker',OFFON],['Speaker Type',SPK16]];
const EP_TAIL = () => [['Speaker Type',['Line','Old','New','Wurly','Twin']],['OD Switch',OFFON],['OD Gain',[0,127]],['OD Drive',[0,127]],LV];
const F_LOW = _L('20,25,31,40,50,63,80,100,125,160,200,250,315,400').map(x=>x+' Hz');
const F_MID = _L('200,250,315,400,500,630,800,1000,1250,1600,2000,2500,3150,4000,5000,6300,8000').map(x=>x+' Hz');
const F_HIGH = _L('2000,2500,3150,4000,5000,6300,8000,10000,12500,16000').map(x=>x+' Hz');
const MFX_TYPES = [
 ['Thru',[]],
 ['Equalizer',[['Low Freq',_L('20,25,31,40,50,63,80,100,125,160,200,250,315,400').map(x=>x+' Hz')],['Low Gain',[-15,15,'dB']],
   ['Mid1 Freq',_L('200,250,315,400,500,630,800,1000,1250,1600,2000,2500,3150,4000,5000,6300,8000').map(x=>x+' Hz')],['Mid1 Gain',[-15,15,'dB']],['Mid1 Q',Q5],
   ['Mid2 Freq',_L('200,250,315,400,500,630,800,1000,1250,1600,2000,2500,3150,4000,5000,6300,8000').map(x=>x+' Hz')],['Mid2 Gain',[-15,15,'dB']],['Mid2 Q',Q5],
   ['High Freq',_L('2000,2500,3150,4000,5000,6300,8000,10000,12500,16000').map(x=>x+' Hz')],['High Gain',[-15,15,'dB']],LV]],
 ['Spectrum',[['Band 1 (250 Hz)',[-15,15,'dB']],['Band 2 (500 Hz)',[-15,15,'dB']],['Band 3 (1 kHz)',[-15,15,'dB']],['Band 4 (1.25 kHz)',[-15,15,'dB']],
   ['Band 5 (2 kHz)',[-15,15,'dB']],['Band 6 (3.15 kHz)',[-15,15,'dB']],['Band 7 (4 kHz)',[-15,15,'dB']],['Band 8 (8 kHz)',[-15,15,'dB']],['Q',Q5],LV]],
 ['Isolator',[['Low Level',[-60,4,'dB']],['Mid Level',[-60,4,'dB']],['High Level',[-60,4,'dB']],['Low Anti-phase',OFFON],['Low Anti-phase Level',[0,127]],
   ['Mid Anti-phase',OFFON],['Mid Anti-phase Level',[0,127]],['Low Boost',OFFON],['Low Boost Level',[0,127]],LV]],
 ['Low Boost',[['Boost Freq',_L('50,56,63,71,80,90,100,112,125').map(x=>x+' Hz')],['Boost Gain',[0,12,'dB']],['Boost Width',['Wide','Mid','Narrow']],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Super Filter',[['Filter Type',['LPF','BPF','HPF','Notch']],['Slope',['-12 dB','-24 dB','-36 dB']],['Cutoff',[0,127]],['Resonance',[0,100]],['Filter Gain',[0,12,'dB']],
   ['Mod Switch',OFFON],['Mod Wave',['Tri','Sqr','Sin','Saw1','Saw2']],...RATE('Rate'),['Depth',[0,127]],['Attack',[0,127]],LV]],
 ['Step Filter',[...Array.from({length:16},(_,i)=>['Step '+(i+1),[0,127]]),...RATE('Rate'),['Attack',[0,127]],['Filter Type',['LPF','BPF','HPF','Notch']],['Slope',['-12 dB','-24 dB','-36 dB']],['Resonance',[0,127]],['Filter Gain',[0,12,'dB']],LV]],
 ['Enhancer',[['Sens',[0,127]],['Mix',[0,127]],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Auto Wah',[['Mode',['LPF','BPF']],['Manual',[0,127]],['Peak',[0,127]],['Sens',[0,127]],['Polarity',['Up','Down']],...RATE('Rate'),['Depth',[0,127]],['Phase',[0,180,'°']],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Humanizer',[['Drive Switch',OFFON],['Drive',[0,127]],['Vowel 1',_L('a,e,i,o,u')],['Vowel 2',_L('a,e,i,o,u')],...RATE('Rate'),['Depth',[0,127]],['Input Sync',OFFON],['Input Sync Threshold',[0,127]],['Manual',[0,100]],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Pan','pan'],LV]],
 ['Speaker Simulator',[['Type',_L('Small 1,Small 2,Middle,JC-120,Built-in 1,Built-in 2,Built-in 3,Built-in 4,Built-in 5,BG Stack 1,BG Stack 2,MS Stack 1,MS Stack 2,Metal Stack,2-Stack,3-Stack')],['Mic Setting',['1','2','3']],['Mic Level',[0,127]],['Direct Level',[0,127]],LV]],
 ['Phaser',[['Mode',['4-Stage','8-Stage','12-Stage']],['Manual',[0,127]],...RATE('Rate'),['Depth',[0,127]],['Polarity',['Inverse','Synchro']],['Resonance',[0,127]],['Feedback',[-98,98,'%',2]],['Mix',[0,127]],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Small Phaser',[['Rate',[0,100]],['Color',['1','2']],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Script 90',[['Speed',[0,100]],['Depth',[0,127]],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Step Phaser',[['Mode',['4-Stage','8-Stage','12-Stage']],['Manual',[0,127]],...RATE('Rate'),['Depth',[0,127]],['Polarity',['Inverse','Synchro']],['Resonance',[0,127]],['Feedback',[-98,98,'%',2]],
   ['Step Rate Sync',OFFON],['Step Rate Hz',[0.1,20,'Hz',0.1]],['Step Rate Note',NOTE_LIST],['Mix',[0,127]],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Multi Stage Phaser',[['Mode',['4-Stage','8-Stage','12-Stage','16-Stage','20-Stage','24-Stage']],['Manual',[0,127]],...RATE('Rate'),['Depth',[0,127]],['Resonance',[0,127]],['Mix',[0,127]],['Pan','pan'],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Infinite Phaser',[['Mode',['1','2','3','4']],['Speed',[-100,100]],['Resonance',[0,127]],['Mix',[0,127]],['Pan','pan'],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Ring Modulator',[['Frequency',[0,127]],['Sens',[0,127]],['Polarity',['Up','Down']],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['Tremolo',[['Mod Wave',['Tri','Sqr','Sin','Saw1','Saw2','Trp']],...RATE('Rate'),['Depth',[0,127]],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Auto Pan',[['Mod Wave',['Tri','Sqr','Sin','Saw1','Saw2','Trp']],...RATE('Rate'),['Depth',[0,127]],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Slicer',[...Array.from({length:16},(_,i)=>['Step '+(i+1),[0,127]]),...RATE('Rate'),['Attack',[0,127]],['Input Sync',OFFON],['Input Sync Threshold',[0,127]],['Mode',['Legato','Slash']],['Shuffle',[0,127]],LV]],
 ['Rotary',[['Speed',['Slow','Fast']],['Woofer Slow',[0.05,10,'Hz',0.05]],['Woofer Fast',[0.05,10,'Hz',0.05]],['Woofer Accel',[0,15]],['Woofer Level',[0,127]],
   ['Tweeter Slow',[0.05,10,'Hz',0.05]],['Tweeter Fast',[0.05,10,'Hz',0.05]],['Tweeter Accel',[0,15]],['Tweeter Level',[0,127]],['Separation',[0,127]],LV]],
 ['VK Rotary',[['Speed',['Slow','Fast']],['Brake',OFFON],['Woofer Slow',[0.05,10,'Hz',0.05]],['Woofer Fast',[0.05,10,'Hz',0.05]],['Woofer Trans Up',[0,127]],['Woofer Trans Down',[0,127]],['Woofer Level',[0,127]],
   ['Tweeter Slow',[0.05,10,'Hz',0.05]],['Tweeter Fast',[0.05,10,'Hz',0.05]],['Tweeter Trans Up',[0,127]],['Tweeter Trans Down',[0,127]],['Tweeter Level',[0,127]],['Spread',[0,10]],
   ['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV,['Overdrive',OFFON],['OD Gain',[0,127]],
   ['OD Drive',[0,127]],['OD Level',[0,127]]]],
 ['Chorus',[['Filter Type',['Off','LPF','HPF']],['Cutoff Freq',_L('200,250,315,400,500,630,800,1000,1250,1600,2000,2500,3150,4000,5000,6300,8000').map(x=>x+' Hz')],['Pre Delay','predelay'],...RATE('Rate'),['Depth',[0,127]],['Phase',[0,180,'°']],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['Flanger',[['Filter Type',['Off','LPF','HPF']],['Cutoff Freq',_L('200,250,315,400,500,630,800,1000,1250,1600,2000,2500,3150,4000,5000,6300,8000').map(x=>x+' Hz')],['Pre Delay','predelay'],...RATE('Rate'),['Depth',[0,127]],['Phase',[0,180,'°']],['Feedback',[-98,98,'%',2]],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['Step Flanger',[['Filter Type',['Off','LPF','HPF']],['Cutoff Freq',_L('200,250,315,400,500,630,800,1000,1250,1600,2000,2500,3150,4000,5000,6300,8000').map(x=>x+' Hz')],['Pre Delay','predelay'],...RATE('Rate'),['Depth',[0,127]],['Phase',[0,180,'°']],['Feedback',[-98,98,'%',2]],
   ['Step Rate Sync',OFFON],['Step Rate Hz',[0.1,20,'Hz',0.1]],['Step Rate Note',NOTE_LIST],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['Hexa-Chorus',[['Pre Delay','predelay'],...RATE('Rate'),['Depth',[0,127]],['Pre Delay Deviation',[0,20]],['Depth Deviation',[-20,20]],['Pan Deviation',[0,20]],['Balance','bal'],LV]],
 ['Tremolo Chorus',[['Pre Delay','predelay'],...RATE('Chorus Rate'),['Chorus Depth',[0,127]],...RATE('Tremolo Rate'),['Tremolo Separation',[0,127]],['Tremolo Phase',[0,180,'°']],['Balance','bal'],LV]],
 ['Space-D',[['Pre Delay','predelay'],...RATE('Rate'),['Depth',[0,127]],['Phase',[0,180,'°']],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['Overdrive',[['Drive',[0,127]],['Tone',[0,127]],['Amp Simulator',OFFON],['Amp Type',['Small','Built-in','2-Stack','3-Stack']],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Pan','pan'],LV]],
 ['Distortion',[['Drive',[0,127]],['Tone',[0,127]],['Amp Simulator',OFFON],['Amp Type',['Small','Built-in','2-Stack','3-Stack']],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Pan','pan'],LV]],
 ['T-Scream',[['Distortion',[0,127]],['Tone',[0,127]],LV]],
 ['Guitar Amp Simulator',[['Pre Amp',OFFON],['Amp Type',_L('JC-120,Clean Twin,Match Drive,BG Lead,MS1959I,MS1959II,MS1959I+II,SLDN Lead,Metal 5150,Metal Lead,OD-1,OD-2 Turbo,Distortion,Fuzz')],['Volume',[0,127]],['Master',[0,127]],['Gain',['Low','Middle','High']],
   ['Bass',[0,127]],['Middle',[0,127]],['Treble',[0,127]],['Presence',[0,127]],['Bright',OFFON],
   ['Speaker',OFFON],['Speaker Type',_L('Small 1,Small 2,Middle,JC-120,Built-in 1,Built-in 2,Built-in 3,Built-in 4,Built-in 5,BG Stack 1,BG Stack 2,MS Stack 1,MS Stack 2,Metal Stack,2-Stack,3-Stack')],['Mic Setting',['1','2','3']],['Mic Level',[0,127]],['Direct Level',[0,127]],['Pan','pan'],LV]],
 ['Compressor',[['Attack',[0,124]],['Release',[0,124]],['Threshold',[-60,0,'dB']],['Knee',[0,30,'dB']],['Ratio',_L('1:1,1.5:1,2:1,4:1,16:1,INF:1')],['Post Gain',[0,18,'dB']],LV]],
 ['Limiter',[['Release',[0,127]],['Threshold',[0,127]],['Ratio',_L('1.5:1,2:1,4:1,100:1')],['Post Gain',[0,18,'dB']],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Sustainer',[['Sustain',[0,127]],['Attack',[0,127]],['Release',[0,127]],['Post Gain',[-15,15,'dB']],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Gate',[['Threshold',[0,127]],['Mode',['Gate','Duck']],['Attack',[0,127]],['Hold',[0,127]],['Release',[0,127]],['Balance','bal'],LV]],
 ['Delay',[['Delay L Sync',OFFON],['Delay L',[1,1300,'ms']],['Delay L Note',NOTE_LIST],['Delay R Sync',OFFON],['Delay R',[1,1300,'ms']],['Delay R Note',NOTE_LIST],['Phase L',['Normal','Inverse']],['Phase R',['Normal','Inverse']],
   ['Feedback Mode',['Normal','Cross']],['Feedback',[-98,98,'%',2]],['HF Damp','hfdamp'],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['Modulation Delay',[['Delay L Sync',OFFON],['Delay L',[1,1300,'ms']],['Delay L Note',NOTE_LIST],['Delay R Sync',OFFON],['Delay R',[1,1300,'ms']],['Delay R Note',NOTE_LIST],['Feedback Mode',['Normal','Cross']],['Feedback',[-98,98,'%',2]],['HF Damp','hfdamp'],
   ...RATE('Rate'),['Depth',[0,127]],['Phase',[0,180,'°']],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['3Tap Pan Delay',[['Delay L Sync',OFFON],['Delay L',[1,2600,'ms']],['Delay L Note',NOTE_LIST],['Delay R Sync',OFFON],['Delay R',[1,2600,'ms']],['Delay R Note',NOTE_LIST],['Delay C Sync',OFFON],['Delay C',[1,2600,'ms']],['Delay C Note',NOTE_LIST],
   ['Center Feedback',[-98,98,'%',2]],['HF Damp','hfdamp'],['Left Level',[0,127]],['Right Level',[0,127]],['Center Level',[0,127]],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['4Tap Pan Delay',[...[1,2,3,4].flatMap(i=>[['Delay '+i+' Sync',OFFON],['Delay '+i,[1,2600,'ms']],['Delay '+i+' Note',NOTE_LIST]]),['Delay 1 Feedback',[-98,98,'%',2]],['HF Damp','hfdamp'],...[1,2,3,4].map(i=>['Delay '+i+' Level',[0,127]]),
   ['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['Multi Tap Delay',[...[1,2,3,4].flatMap(i=>[['Delay '+i+' Sync',OFFON],['Delay '+i,[1,2600,'ms']],['Delay '+i+' Note',NOTE_LIST]]),['Delay 1 Feedback',[-98,98,'%',2]],['HF Damp','hfdamp'],...[1,2,3,4].map(i=>['Delay '+i+' Pan','pan']),...[1,2,3,4].map(i=>['Delay '+i+' Level',[0,127]]),
   ['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['Reverse Delay',[['Threshold',[0,127]],['Reverse Sync',OFFON],['Reverse Delay',[1,1300,'ms']],['Reverse Note',NOTE_LIST],['Reverse Feedback',[-98,98,'%',2]],['Reverse HF Damp','hfdamp'],['Reverse Pan','pan'],['Reverse Level',[0,127]],
   ...[1,2,3].flatMap(i=>[['Delay '+i+' Sync',OFFON],['Delay '+i,[1,1300,'ms']],['Delay '+i+' Note',NOTE_LIST]]),['Delay 3 Feedback',[-98,98,'%',2]],['Delay HF Damp','hfdamp'],['Delay 1 Pan','pan'],['Delay 2 Pan','pan'],['Delay 1 Level',[0,127]],['Delay 2 Level',[0,127]],
   ['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['Time Ctrl Delay',[['Delay Sync',OFFON],['Delay',[1,1300,'ms']],['Delay Note',NOTE_LIST],['Acceleration',[0,15]],['Feedback',[-98,98,'%',2]],['HF Damp','hfdamp'],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['Tape Echo',[['Mode',_L('S,M,L,S+M,S+L,M+L,S+M+L')],['Repeat Rate',[0,127]],['Intensity',[0,127]],['Bass',[-15,15,'dB']],['Treble',[-15,15,'dB']],['Head S Pan','pan'],['Head M Pan','pan'],['Head L Pan','pan'],['Tape Distortion',[0,5]],['Wow/Flutter Rate',[0,127]],['Wow/Flutter Depth',[0,127]],['Echo Level',[0,127]],['Direct Level',[0,127]],LV]],
 ['LoFi Compress',[['Pre Filter',_L('1,2,3,4,5,6')],['LoFi Type',_L('1,2,3,4,5,6,7,8,9')],['Post Filter',['Off','LPF','HPF']],['Cutoff',_L('200,250,315,400,500,630,800,1000,1250,1600,2000,2500,3150,4000,5000,6300,8000').map(x=>x+' Hz')],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['Bit Crusher',[['Sample Rate',[0,127]],['Bit Down',[0,20]],['Filter',[0,127]],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['Pitch Shifter',[['Coarse',[-24,12,'semi']],['Fine',[-100,100,'cent',2]],['Delay Sync',OFFON],['Delay',[1,1300,'ms']],['Delay Note',NOTE_LIST],['Feedback',[-98,98,'%',2]],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['2V Pitch Shifter',[...[1,2].flatMap(i=>[['Pitch '+i+' Coarse',[-24,12,'semi']],['Pitch '+i+' Fine',[-100,100,'cent',2]],['Pitch '+i+' Delay Sync',OFFON],['Pitch '+i+' Delay',[1,1300,'ms']],['Pitch '+i+' Delay Note',NOTE_LIST],['Pitch '+i+' Feedback',[-98,98,'%',2]],['Pitch '+i+' Pan','pan'],['Pitch '+i+' Level',[0,127]]]),
   ['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['Overdrive → Chorus',[['OD Drive',[0,127]],['OD Pan','pan'],['Chorus Pre Delay','predelay'],...RATE('Chorus Rate'),['Chorus Depth',[0,127]],['Chorus Balance','bal'],LV]],
 ['Overdrive → Flanger',[['OD Drive',[0,127]],['OD Pan','pan'],['Flanger Pre Delay','predelay'],...RATE('Flanger Rate'),['Flanger Depth',[0,127]],['Flanger Feedback',[-98,98,'%',2]],['Flanger Balance','bal'],LV]],
 ['Overdrive → Delay',[['OD Drive',[0,127]],['OD Pan','pan'],['Delay Sync',OFFON],['Delay',[1,2600,'ms']],['Delay Note',NOTE_LIST],['Delay Feedback',[-98,98,'%',2]],['Delay HF Damp','hfdamp'],['Delay Balance','bal'],LV]],
 ['Distortion → Chorus',[['Dist Drive',[0,127]],['Dist Pan','pan'],['Chorus Pre Delay','predelay'],...RATE('Chorus Rate'),['Chorus Depth',[0,127]],['Chorus Balance','bal'],LV]],
 ['Distortion → Flanger',[['Dist Drive',[0,127]],['Dist Pan','pan'],['Flanger Pre Delay','predelay'],...RATE('Flanger Rate'),['Flanger Depth',[0,127]],['Flanger Feedback',[-98,98,'%',2]],['Flanger Balance','bal'],LV]],
 ['Distortion → Delay',[['Dist Drive',[0,127]],['Dist Pan','pan'],['Delay Sync',OFFON],['Delay',[1,2600,'ms']],['Delay Note',NOTE_LIST],['Delay Feedback',[-98,98,'%',2]],['Delay HF Damp','hfdamp'],['Delay Balance','bal'],LV]],
 ['OD/DS → Touch Wah',[['Drive Switch',OFFON],['Drive Type',['Overdrive','Distortion']],['Drive',[0,127]],['Tone',[0,127]],['Amp Simulator',OFFON],['Amp Type',['Small','Built-in','2-Stack','3-Stack']],
   ['Wah Switch',OFFON],['Wah Mode',['LPF','BPF']],['Wah Polarity',['Down','Up']],['Wah Sens',[0,127]],['Wah Manual',[0,127]],['Wah Peak',[0,127]],['Wah Balance','bal'],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['OD/DS → Auto Wah',[['Drive Switch',OFFON],['Drive Type',['Overdrive','Distortion']],['Drive',[0,127]],['Tone',[0,127]],['Amp Simulator',OFFON],['Amp Type',['Small','Built-in','2-Stack','3-Stack']],
   ['Wah Switch',OFFON],['Wah Mode',['LPF','BPF']],['Wah Manual',[0,127]],['Wah Peak',[0,127]],...RATE('Wah Rate'),['Wah Depth',[0,127]],['Wah Balance','bal'],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['GtAmpSim → Chorus',[...GTAMP_HEAD(),['Chorus Switch',OFFON],['Chorus Pre Delay','predelay'],['Chorus Rate',[0.05,10,'Hz',0.05]],['Chorus Depth',[0,127]],['Chorus Balance','bal'],LV]],
 ['GtAmpSim → Flanger',[...GTAMP_HEAD(),['Flanger Switch',OFFON],['Flanger Pre Delay','predelay'],['Flanger Rate',[0.05,10,'Hz',0.05]],['Flanger Depth',[0,127]],['Flanger Feedback',[-98,98,'%',2]],['Flanger Balance','bal'],LV]],
 ['GtAmpSim → Phaser',[...GTAMP_HEAD(),['Phaser Switch',OFFON],['Phaser Rate',[0.05,10,'Hz',0.05]],['Phaser Manual',[0,127]],['Phaser Depth',[0,127]],['Phaser Resonance',[0,127]],['Phaser Mix',[0,127]],LV]],
 ['GtAmpSim → Delay',[...GTAMP_HEAD(),['Delay Switch',OFFON],['Delay Time',[1,1300,'ms']],['Delay Feedback',[-98,98,'%',2]],['Delay HF Damp','hfdamp'],['Delay Balance','bal'],LV]],
 ['EP → Tremolo',[['Amp Type',['Oldcase','Newcase','Wurly']],['Bass',[-50,50]],['Treble',[-50,50]],['Tremolo Switch',OFFON],...RATE('Tremolo Rate'),['Tremolo Depth',[0,127]],['Tremolo Duty',[-10,10]],...EP_TAIL()]],
 ['EP → Chorus',[['Amp Type',['Oldcase','Newcase']],['Bass',[-50,50]],['Treble',[-50,50]],['Chorus Switch',OFFON],['Chorus Pre Delay','predelay'],...RATE('Chorus Rate'),['Chorus Depth',[0,127]],['Chorus Balance','bal'],...EP_TAIL()]],
 ['EP → Flanger',[['Amp Type',['Oldcase','Newcase']],['Bass',[-50,50]],['Treble',[-50,50]],['Flanger Switch',OFFON],['Flanger Pre Delay','predelay'],...RATE('Flanger Rate'),['Flanger Depth',[0,127]],['Flanger Feedback',[-98,98,'%',2]],['Flanger Balance','bal'],...EP_TAIL()]],
 ['EP → Phaser',[['Amp Type',['Oldcase','Newcase']],['Bass',[-50,50]],['Treble',[-50,50]],['Phaser Switch',OFFON],...RATE('Phaser Rate'),['Phaser Manual',[0,127]],['Phaser Depth',[0,127]],['Phaser Resonance',[0,127]],['Phaser Mix',[0,127]],...EP_TAIL()]],
 ['EP → Delay',[['Amp Type',['Oldcase','Newcase']],['Bass',[-50,50]],['Treble',[-50,50]],['Delay Switch',OFFON],['Delay Sync',OFFON],['Delay Time',[1,1300,'ms']],['Delay Note',NOTE_LIST],['Delay Accel',[0,15]],['Delay Feedback',[-98,98,'%',2]],['Delay HF Damp','hfdamp'],['Delay Balance','bal'],...EP_TAIL()]],
 ['Enhancer → Chorus',[['Enhancer Sens',[0,127]],['Enhancer Mix',[0,127]],['Chorus Pre Delay','predelay'],...RATE('Chorus Rate'),['Chorus Depth',[0,127]],['Chorus Balance','bal'],LV]],
 ['Enhancer → Flanger',[['Enhancer Sens',[0,127]],['Enhancer Mix',[0,127]],['Flanger Pre Delay','predelay'],...RATE('Flanger Rate'),['Flanger Depth',[0,127]],['Flanger Feedback',[-98,98,'%',2]],['Flanger Balance','bal'],LV]],
 ['Enhancer → Delay',[['Enhancer Sens',[0,127]],['Enhancer Mix',[0,127]],['Delay Sync',OFFON],['Delay',[1,2600,'ms']],['Delay Note',NOTE_LIST],['Delay Feedback',[-98,98,'%',2]],['Delay HF Damp','hfdamp'],['Delay Balance','bal'],LV]],
 ['Chorus → Delay',[['Chorus Pre Delay','predelay'],...RATE('Chorus Rate'),['Chorus Depth',[0,127]],['Chorus Balance','bal'],['Delay Sync',OFFON],['Delay',[1,2600,'ms']],['Delay Note',NOTE_LIST],['Delay Feedback',[-98,98,'%',2]],['Delay HF Damp','hfdamp'],['Delay Balance','bal'],LV]],
 ['Flanger → Delay',[['Flanger Pre Delay','predelay'],...RATE('Flanger Rate'),['Flanger Depth',[0,127]],['Flanger Feedback',[-98,98,'%',2]],['Flanger Balance','bal'],['Delay Sync',OFFON],['Delay',[1,2600,'ms']],['Delay Note',NOTE_LIST],['Delay Feedback',[-98,98,'%',2]],['Delay HF Damp','hfdamp'],['Delay Balance','bal'],LV]],
 ['Chorus → Flanger',[['Chorus Pre Delay','predelay'],...RATE('Chorus Rate'),['Chorus Depth',[0,127]],['Chorus Balance','bal'],['Flanger Pre Delay','predelay'],...RATE('Flanger Rate'),['Flanger Depth',[0,127]],['Flanger Feedback',[-98,98,'%',2]],['Flanger Balance','bal'],LV]],
 ['CE-1 (Chorus)',[['Intensity',[0,127]],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['SBF-325 (Flanger)',[['Mode',['FL1','FL2','FL3','CHO']],['Rate Sync',OFFON],['Rate Hz',[0.02,5,'Hz',0.02]],['Rate Note',NOTE_LIST],['Depth',[0,127]],['Manual',[0,127]],['Feedback',[0,127]],['R Mod Phase',['Normal','Inverse']],['L Phase',['Normal','Inverse']],['R Phase',['Normal','Inverse']],LV]],
 ['SDD-320 (Dimension D)',[['Mode',_L('1,2,3,4,1+4,2+4,3+4')],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],LV]],
 ['2Tap Pan Delay',[['Delay Sync',OFFON],['Delay',[1,2600,'ms']],['Delay Note',NOTE_LIST],['Feedback',[-98,98,'%',2]],['HF Damp','hfdamp'],['Delay 1 Pan','pan'],['Delay 2 Pan','pan'],['Delay 1 Level',[0,127]],['Delay 2 Level',[0,127]],['Low Gain',[-15,15,'dB']],['High Gain',[-15,15,'dB']],['Balance','bal'],LV]],
 ['Transient',[['Attack',[-50,50]],['Release',[-50,50]],['Output Gain',[-24,12,'dB']],['Sens',['Low','Mid','High']],LV]],
 ['Mid-Side EQ',[...['Mid','Side'].flatMap(m=>[[m+' EQ Switch',OFFON],[m+' Input Gain',[-12,12,'dB',0.1]],[m+' Low Freq',F_LOW],[m+' Low Gain',[-12,12,'dB',0.1]],
   ...[1,2,3].flatMap(k=>[[m+' Mid'+k+' Freq',F_MID],[m+' Mid'+k+' Gain',[-12,12,'dB',0.1]],[m+' Mid'+k+' Q',Q5]]),[m+' High Freq',F_HIGH],[m+' High Gain',[-12,12,'dB',0.1]]]),LV]],
 ['Mid-Side Comp',[...['Mid','Side'].flatMap(m=>[[m+' Comp Switch',OFFON],[m+' Attack',[0,124]],[m+' Release',[0,124]],[m+' Threshold',[-60,0,'dB']],[m+' Knee',[0,30,'dB']],[m+' Ratio',_L('1:1,1.5:1,2:1,4:1,16:1,INF:1')],[m+' Post Gain',[0,18,'dB']]]),LV]],
 ['Tone Fattener',[['Odd Level',[0,400,'%']],['Even Level',[0,400,'%']],LV]],
 ['M/S Delay',[...[['Mid','MD'],['Side','SD']].flatMap(([m])=>[[m+' Level',[0,127]],[m+' Mode',['2Tap','3Tap','4Tap']],[m+' Time Sync',OFFON],[m+' Time',[1,1300,'ms']],[m+' Time Note',NOTE_LIST],[m+' Feedback',[-98,98,'%',2]],[m+' HF Damp','hfdamp'],...[1,2,3,4].map(i=>[m+' '+i+' Pan','pan'])]),LV,
   ...[1,2,3,4].map(i=>['Assign '+i,['Off','Mid Level','Mid Feedback','Side Level','Side Feedback']])]],
 ['EP Amp Sim',[['Bass',[-50,50]],['Treble',[-50,50]],['Tremolo Switch',OFFON],['Type',['Oldcase Mono','Oldcase Stereo','Newcase','Dyno','Wurly']],...RATE('Speed'),['Depth',[0,127]],['Shape',[0,20]],['Amp',OFFON],['Speaker',['Line','Old','New','Wurly','Twin']],['Drive',[0,127]],LV,
   ...[1,2,3,4].map(i=>['Assign '+i,['Off','Bass','Treble','Tremolo Sw','Speed','Depth']])]],
 ['DJFX Looper',[['Length',[23,230]],['Speed',[-1,1,'',0.01]],['Loop Switch',OFFON],LV,...[1,2,3,4].map(i=>['Assign '+i,['Off','Length','Speed','Loop Sw']])]],
 ['BPM Looper',[['Length',[23,230]],...RATE('Rate'),['Timing',[1,8]],['Loop Length',[1,8]],['Loop Mode',['Off','Auto','On']],LV,...[1,2,3,4].map(i=>['Assign '+i,['Off','Length','Rate (Hz)']])]],
 ['Saturator',[['Pre Filter Type',['Thru','LPF','HPF','LSV','HSV']],['Pre Filter Freq',[20,16000,'Hz']],['Pre Filter Gain',[-24,24,'dB',0.1]],['Drive',[0,48,'dB',0.1]],
   ['Post 1 Type',['Thru','LPF','HPF','LSV','HSV']],['Post 1 Freq',[20,16000,'Hz']],['Post 1 Gain',[-24,24,'dB',0.1]],['Post 2 Type',['Thru','LPF','HPF','LSV','HSV']],['Post 2 Freq',[20,16000,'Hz']],['Post 2 Gain',[-24,24,'dB',0.1]],
   ['Post 3 Type',['Thru','LPF','HPF','BPF','PKG']],['Post 3 Freq',[20,16000,'Hz']],['Post 3 Gain',[-24,24,'dB',0.1]],['Post 3 Q',[0.5,16,'',0.1]],['Sense',[-60,0,'dB',0.1]],['Post Gain',[-48,12,'dB',0.1]],['Balance','bal'],LV,
   ...[1,2,3,4].map(i=>['Assign '+i,['Off','Drive','Drive Balance','Level']])]],
 ['W Saturator',[['Low Freq',[20,16000,'Hz']],['Low Gain',[-24,24,'dB',0.1]],['Hi Slope',['Thru','-12 dB','-24 dB']],['Hi Freq',[20,16000,'Hz']],['Pre Filter Type',['Thru','LPF','HPF','LSV','HSV']],['Pre Filter Freq',[20,16000,'Hz']],['Pre Filter Gain',[-24,24,'dB',0.1]],['Drive',[0,48,'dB',0.1]],
   ['Post 1 Type',['Thru','LPF','HPF','LSV','HSV']],['Post 1 Freq',[20,16000,'Hz']],['Post 1 Gain',[-24,24,'dB',0.1]],['Post 2 Type',['Thru','LPF','HPF','LSV','HSV']],['Post 2 Freq',[20,16000,'Hz']],['Post 2 Gain',[-24,24,'dB',0.1]],
   ['Post 3 Type',['Thru','LPF','HPF','BPF','PKG']],['Post 3 Freq',[20,16000,'Hz']],['Post 3 Gain',[-24,24,'dB',0.1]],['Post 3 Q',[0.5,16,'',0.1]],['Sense',[-60,0,'dB',0.1]],['Post Gain',[-48,12,'dB',0.1]],['Balance','bal'],LV,
   ...[1,2,3,4].map(i=>['Assign '+i,['Off','Low Gain','Hi Freq','Drive','Balance','Level']])]],
 ['Fuzz',[['Drive',[0,127]],['Tone',[0,127]],LV,...[1,2,3,4].map(i=>['Assign '+i,['Off','Drive','Tone']])]],
 ['JUNO-106 Chorus',[['Mode',['I','II','I+II','JX I','JX II']],['Noise Level',[0,127]],['Balance','bal'],LV,...[1,2,3,4].map(i=>['Assign '+i,['Off','Noise Level','Balance']])]],
 ['MM Filter',[['Type',['LPF/HPF','LPF','HPF','BPF']],['Tone',[0,255]],['Color',[0,255]],['Slope',['-12 dB','-24 dB','-36 dB']],['Gain',[0,12,'dB']],LV,...[1,2,3,4].map(i=>['Assign '+i,['Off','Filter Type','Filter Tone','Filter Color','Filter Slope']])]],
 ['HMS Distortion',[['Distortion',[0,127]],LV,...[1,2,3,4].map(i=>['Assign '+i,['Off','Distortion']])]],
 ['Script 100',[...RATE('Rate'),['Duty',[-50,50]],['Min',[0,100]],['Max',[0,100]],['Manual Switch',OFFON],['Manual',[0,100]],['Resonance',[0,66]],['Mix',[0,127]],LV,...[1,2,3,4].map(i=>['Assign '+i,['Off','Rate (Hz)','Min','Max','Manual','Resonance','Mix']])]],
];
// Types 80-90 list their control-assign targets ("Asgn1-4") in the guide. Those are the block's MFX Ctrl Assign 1-4, not numbered parameters.
const MFX_ASSIGN = MFX_TYPES.map(t=>{ const a=t[1].find(p=>/^Assign \d/.test(p[0])); t[1]=t[1].filter(p=>!/^Assign \d/.test(p[0])); return a? a[1] : null; });
const MFX_GROUPS = [['',0,0],['Filter',1,10],['Modulation',11,22],['Chorus',23,28],['Dynamics',29,36],['Delay',37,44],['Lo-fi',45,46],['Pitch',47,48],['Combination',49,71],['Other',72,90]];
const PREDELAY_MS = i => i<50? (i/10).toFixed(1) : i<60? (5+(i-50)*0.5).toFixed(1) : i<100? String(10+(i-60)) : String(50+(i-100)*2);

/* ===================== PROGRAM: EFFECTS, EQ, ARPEGGIO, CONTROLLERS, LAYER SETUP ===================== */
// Addresses (MIDI Implementation, Program blocks)
const PEQ  = i => TEMP + A(0,0,0x20+i,0);       // layer EQ, 9 bytes
const PMFX5 = TEMP + A(0,0,0x38,0);
const PMFX = k => TEMP + A(0,0,0x30+2*k,0);     // MFX 1-4 (layers 1-4), 0x90 bytes
const PIFX = TEMP + A(0,0,0x50,0);              // IFX, same layout as MFX
const PARP = TEMP + A(0,0,0x54,0);              // arpeggio, 9 bytes
const MFX_SIZE = A(0,0,1,0x10);                 // 00 01 10 = 144 bytes
const mfxParamAddr = (base,n) => base + 0x10 + (n-1)*4;   // n = 1..32, 4 nibbles, value+32768

// Control source lists. 0-96: OFF, CC01-31, CC33-95, BEND, AFT (CC32 is skipped). MFX sources add SYS-CTRL1-4.
const MFX_SRC = [...CTRL_SRC, 'Sys Ctrl 1', 'Sys Ctrl 2', 'Sys Ctrl 3', 'Sys Ctrl 4'];
const PRG_SYS = ['This program','System'];
const NOTE12 = ['C','C#','D','D#','E','F','F#','G','G#','A','A#','B'];
const ofs64 = v => sgn(v,64);

Object.assign(P, {
  // Program Common: program-level controller assignments (each group can follow the system instead)
  ...Object.fromEntries(range(1,7,i=>[`pBtn${i}`,{o:0x14+i,opts:BTN_FN}])),
  ...Object.fromEntries(range(1,7,i=>[`pBtnMode${i}`,{o:0x1B+i,opts:['Latch','Momentary']}])),
  pBtnSrc:{o:0x23,opts:PRG_SYS}, pModFn:{o:0x24,opts:MOD_FN}, pModSrc:{o:0x25,opts:PRG_SYS},
  pRibPosFn:{o:0x26,opts:RIB_FN}, pRibPrFn:{o:0x27,opts:MOD_FN}, pRibSrc:{o:0x28,opts:PRG_SYS},
  pKnobFn:{o:0x29,opts:MOD_FN}, pKnobSrc:{o:0x2A,opts:PRG_SYS}, pPedalFn:{o:0x2B,opts:MOD_FN}, pPedalPol:{o:0x2C,opts:['Standard','Reverse']}, pPedalSrc:{o:0x2D,opts:PRG_SYS},
  ...Object.fromEntries(range(1,4,i=>[`pCtl${i}`,{o:0x2D+i,opts:CTRL_SRC}])),
  ...Object.fromEntries(range(1,5,i=>[`pVR${i}`,{o:0x31+i,min:0,max:10,def:0}])),
  // Program Tone extras
  outAssign:{o:0x19,opts:['Dry','IFX']}, voiceMode:{o:0x1A,opts:['Single','Limit','Full']}, bendMode:{o:0x1B,opts:['Normal','C+L','Tone']},
  followMfx:{o:0x1D,opts:ON_OFF},
  scaleType:{o:0x1E,opts:['Custom','Equal','Just major','Just minor','Pythagorean','Kirnberger','Meantone','Werckmeister','Arabic']}, scaleKey:{o:0x1F,opts:NOTE12},
  ...Object.fromEntries(NOTE12.map((n,i)=>[`scale${i}`,{o:0x20+i,min:0,max:127,def:64,fmt:ofs64}])),
  rxPCt:{o:0x2C}, rxBankT:{o:0x2D}, rxBend:{o:0x2E}, rxPolyAft:{o:0x2F}, rxChAft:{o:0x30}, rxMod:{o:0x31}, rxVol:{o:0x32}, rxPan:{o:0x33}, rxExp:{o:0x34}, rxHold:{o:0x35},
  velCurveT:{o:0x36,opts:['Off','1','2','3','4']},
  // Program Zone extras
  zFadeLo:{o:0x04,min:0,max:127,def:0}, zFadeHi:{o:0x05,min:0,max:127,def:0},
  zVLoS:{o:0x06,min:1,max:127,def:1}, zVHiS:{o:0x07,min:1,max:127,def:127},
  zVFadeLo:{o:0x08,min:0,max:127,def:0}, zVFadeHi:{o:0x09,min:0,max:127,def:0},
  zExtVol:{o:0x10}, ...Object.fromEntries(range(1,7,i=>[`zBtn${i}`,{o:0x10+i}])),
  zTx:{o:0x18,opts:['On','Off','MKB']}, zTxCh:{o:0x19,opts:range(1,16,i=>'Ch '+i)},
  zMkMSB:{o:0x1A,nib:2,opts:['Off',...range(0,127,String)]}, zMkLSB:{o:0x1C,nib:2,opts:['Off',...range(0,127,String)]},
  zMkPC:{o:0x1E,nib:2,opts:['Off',...range(1,128,String)]}, zMkVol:{o:0x20,nib:2,opts:['Off',...range(0,127,String)]},
  // Layer EQ
  leqIn:{o:0,min:40,max:88,def:64,fmt:v=>sdB(v,64)}, leqLoG:{o:1,min:40,max:88,def:64,fmt:v=>sdB(v,64)}, leqMidG:{o:2,min:40,max:88,def:64,fmt:v=>sdB(v,64)}, leqHiG:{o:3,min:40,max:88,def:64,fmt:v=>sdB(v,64)},
  leqLoF:{o:4,opts:EQ_F}, leqMidF:{o:5,opts:EQ_F}, leqHiF:{o:6,opts:EQ_F}, leqQ:{o:7,opts:['0.5','1','2','4','8','16']}, leqSw:{o:8,opts:ON_OFF},
  // Arpeggio
  arpSw:{o:0,opts:ON_OFF}, arpHold:{o:1,opts:ON_OFF}, arpMotif:{o:2,opts:['Up','Down','Up & down','Random','Note order']},
  arpDur:{o:3,min:0,max:100,def:80,fmt:v=>v+'%'}, arpVel:{o:4,min:0,max:127,def:0,fmt:v=>v===0?'Real':String(v)},
  arpOct:{o:5,min:61,max:67,def:64,fmt:ofs64}, arpShuf:{o:6,min:0,max:100,def:50,fmt:v=>v+'%'}, arpShufRes:{o:7,opts:['16th','8th']},
  arpGrid:{o:8,opts:['1/4','1/8','1.5/8','1/16','1.5/16','1/32']},
  // MFX / IFX block head
  mfxType:{o:0}, mfxSw:{o:1,opts:ON_OFF}, mfxCho:{o:2,min:0,max:127,def:0}, mfxRev:{o:3,min:0,max:127,def:0},
  ...Object.fromEntries(range(1,4,i=>[`mfxSrc${i}`,{o:2+2*i,opts:MFX_SRC}])),
  ...Object.fromEntries(range(1,4,i=>[`mfxSens${i}`,{o:3+2*i,min:1,max:127,def:64,fmt:ofs64}])),
  ...Object.fromEntries(range(1,4,i=>[`mfxAsgn${i}`,{o:0x0B+i}])),
});

// Turn a parameter spec from MFX_TYPES into a control description: raw range + formatter, or option labels.
function specInfo(spec){
  if(Array.isArray(spec) && typeof spec[0]==='string') return {opts:spec};
  if(spec==='pan') return {min:0,max:127,def:64,fmt:v=>v===64?'C':v<64?'L'+(64-v):'R'+(v-64)};
  if(spec==='bal') return {min:0,max:100,def:50,fmt:v=>`D${100-v}:${v}W`};
  if(spec==='predelay') return {min:0,max:125,def:0,fmt:v=>PREDELAY_MS(v)+' ms'};
  if(spec==='hfdamp') return {opts:[...F_MID,'Bypass']};
  const [lo,hi,unit='',step=1]=spec; const dec=step<1?(String(step).split('.')[1]||'').length:0;
  const min=Math.round(lo/step), max=Math.round(hi/step);
  return {min,max,def:Math.max(min,Math.min(max,0)),fmt:v=>(v*step).toFixed(dec)+(unit?(unit==='°'||unit==='%'?unit:' '+unit):'')};
}
const markDirty = (a,n) => { if(isProgAddr(a)){ for(let i=0;i<n;i++) dirty.add(a+i); updateDirty(); } };
function rawCtl(a, info, label){
  const cur = getFx(a);
  if(info.opts && (/Freq$/.test(label) && info.opts.every(o=>/Hz$/.test(o)) || /\bQ$/.test(label)))
    return el('div',{class:'ctl fxctl'},el('span',{},label),...stepSlider(info.opts,cur,v=>setFx(a,v),label));
  if(info.opts){
    const s=el('select'); info.opts.forEach((o,i)=>s.append(el('option',{value:i},o)));
    s.value = Math.max(0,Math.min(info.opts.length-1,cur)); s.onchange=()=>setFx(a,+s.value);
    return el('div',{class:'ctl fxctl'},el('span',{},label),s);
  }
  const v=Math.max(info.min,Math.min(info.max,cur));
  const out=el('span',{class:'v'},info.fmt(v));
  const r=el('input',{type:'range',min:info.min,max:info.max,value:v,title:'Double-click to reset'});
  r.oninput=()=>{ out.textContent=info.fmt(+r.value); setFx(a,+r.value); };
  r.ondblclick=()=>{ r.value=info.def; r.oninput(); };
  return el('div',{class:'ctl fxctl'},el('span',{},label),r,out);
}
function typeSelect(base, onPick){
  const s=el('select',{class:'typesel'}); const cur=get(base,'mfxType');
  for(const [g,a,b] of MFX_GROUPS){ const parent = g? el('optgroup',{label:g}) : s; for(let t=a;t<=b;t++) parent.append(el('option',{value:t},`${String(t).padStart(2,'0')} ${MFX_TYPES[t][0]}`)); if(g) s.append(parent); }
  s.value=cur; s.onchange=()=>onPick(+s.value); return s;
}
const fxCtlOpen = {};
function fxBlock(base, key, changed){  // changed(old bytes): called instead of the program's undo and redraw
  const type = Math.min(90, get(base,'mfxType')); const [tname, params] = MFX_TYPES[type];
  const box=el('div',{class:'fxblock'});
  const on=!!get(base,'mfxSw');
  const tg=el('button',{class:'toggle'+(on?' on':''),title:'Effect on/off'}); tg.onclick=()=>{ const v=get(base,'mfxSw')?0:1; set(base,'mfxSw',v); tg.classList.toggle('on',!!v); box.classList.toggle('off',!v); };
  box.classList.toggle('off',!on);
  box.append(el('div',{class:'ctl fxctl'},el('span',{},'On'),el('div',{},tg)));
  box.append(el('div',{class:'ctl fxctl'},el('span',{},'Effect'),typeSelect(base, async t=>{
    if(comparing) stopCompare();
    const snap=range(0,MFX_SIZE-1,i=>mem.get(base+i)??0);
    histMute++; try{ set(base,'mfxType',t); } finally{ histMute--; } toast(MFX_TYPES[t][0]);
    await sleep(250); await request(base, MFX_SIZE); markDirty(base, MFX_SIZE);
    if(changed) return changed(snap,base);
    pushHist([{a:base, old:snap, now:range(0,MFX_SIZE-1,i=>mem.get(base+i)??0)}], {what:(base===PIFX?'Insert effect':'Layer '+(range(0,3,PMFX).indexOf(base)+1)+' effect'),old:MFX_TYPES[Math.min(90,snap[0])][0],now:MFX_TYPES[t][0]}); rerender();
  })));
  box.append(sl(base,'mfxCho','Chorus send'), sl(base,'mfxRev','Reverb send'));
  if(params.length){
    const list=el('div',{class:'fxparams'});
    // "… Sync" switches pick between a time/Hz value and a note value: show only the one in use.
    const hide=new Set();
    params.forEach(([name],i)=>{ if(/ Sync$/.test(name) && params[i+2] && /Note$/.test(params[i+2][0])) hide.add(getFx(mfxParamAddr(base,i+1))? i+1 : i+2); });
    params.forEach(([name,spec],i)=>{ if(hide.has(i)) return; const a=mfxParamAddr(base,i+1);
      if(spec===OFFON){ const tg=el('button',{class:'toggle'+(getFx(a)?' on':'')}); tg.onclick=()=>{ const v=getFx(a)?0:1; setFx(a,v); tg.classList.toggle('on',!!v); if(/ Sync$/.test(name)) changed? changed([],base) : rerender(); };
        list.append(el('div',{class:'ctl fxctl'},el('span',{},/ Sync$/.test(name)? name.replace(/ Sync$/,' sync to tempo') : name),el('div',{},tg))); return; }
      list.append(rawCtl(a, specInfo(spec), name)); });
    box.append(el('div',{class:'sec'},tname.toUpperCase()+' SETTINGS'), list);
  } else box.append(el('div',{class:'hint'},'Thru: no effect. Pick an effect type above.'));
  // MFX control: up to 4 real-time sources that move parameters of this effect
  const asg = MFX_ASSIGN[type] || ['Off',...range(1,11,i=>'Target '+i)];
  const ctl=el('div',{}, el('div',{class:'hint'},'Let a controller move this effect live. Source is the controller (CC number, bend, aftertouch, or the system control knobs); Sens is how far it moves the target.'),
    ...range(1,4,i=>{ const a=base+P['mfxAsgn'+i].o; const s=el('select'); asg.forEach((o,j)=>s.append(el('option',{value:j},o))); s.value=Math.min(asg.length-1, mem.get(a)??0); s.onchange=()=>set(base,'mfxAsgn'+i,+s.value);
      return el('div',{class:'mfxctl'}, el('span',{},'Control '+i), optSel(base,'mfxSrc'+i), s, slider(base,'mfxSens'+i,'Sens')); }));
  const det=el('details',{},el('summary',{},'Real-time control'),ctl); det.open=!!fxCtlOpen[key]; det.ontoggle=()=>fxCtlOpen[key]=det.open;
  if(uiAdv) box.append(det);
  return box;
}

let uiAdv = true; document.body.classList.add('adv');
let progSub = localStorage.progSub || 'layers', sysSub = localStorage.sysSub || 'general', fxLayer = +localStorage.fxLayer || 0;
const PROG_SUBS_ALL = [['layers','Layers'],['fx','Effects'],['eq','EQ',1],['arp','Arpeggio'],['ctl','Controllers',1],['voc','Vocoder'],['setup','Layer setup',1]];
let PROG_SUBS = [];
const SYS_SUBS_ALL = [['general','General'],['master','EQ & comp',1],['effects','Chorus & reverb'],['ctl','Controllers',1],['midi','MIDI',1]];
let SYS_SUBS = [];
function applyMode(){
  PROG_SUBS = PROG_SUBS_ALL.filter(t=>uiAdv||!t[2]); SYS_SUBS = SYS_SUBS_ALL.filter(t=>uiAdv||!t[2]);
  if(!PROG_SUBS.some(t=>t[0]===progSub)) progSub='layers';
  if(!SYS_SUBS.some(t=>t[0]===sysSub)) sysSub='general';
  document.body.classList.toggle('adv', uiAdv);
}
function setAdvanced(){ /* the Simple/Advanced switch was removed: everything is always shown */ }
applyMode();
function subtabs(list, cur, pick){ const bar=el('div',{class:'subtabs'}); for(const [k,n] of list){ const b=el('button',{class:k===cur?'on':'', 'data-s':k},n); b.onclick=()=>pick(k); bar.append(b); }
  const more=el('button',{class:'more','aria-hidden':'true',tabindex:'-1',hidden:''},'›'); more.onclick=()=>bar.scrollBy({left:bar.clientWidth*.6,behavior:opts.calm?'auto':'smooth'}); bar.append(more);
  const upd=()=>{ more.hidden = bar.scrollLeft+bar.clientWidth >= bar.scrollWidth-(more.hidden?4:30); }; bar.addEventListener('scroll',upd,{passive:true});
  requestAnimationFrame(()=>{ const on=bar.querySelector('.on'); if(on && bar.scrollWidth>bar.clientWidth+4) bar.scrollLeft=on.offsetLeft-bar.offsetLeft-(bar.clientWidth-on.offsetWidth)/2; upd(); });
  return bar; }
function rerender(){ if(sysTab==='system') renderSystem(); else render(); }
function layerTag(i){ return el('span',{class:'tag',style:{color:`var(${LAYER_COLORS[i]})`}},'LAYER '+(i+1)); }
/* ===================== EQ AND COMPRESSOR GRAPHS ===================== */
// Drawn from the settings (MIDI carries no audio). EQ uses textbook shelf and bell filters, so the exact slopes are an approximation.
const vizs=new Set(); const vizDue=new Set();
function viz(cls, base, size, draw){
  const n=el('div',{class:'viz '+cls,role:'img'}); n._base=base; n._size=size; n._draw=()=>draw(n); n._draw(); vizs.add(n); return n;
}
function vizTouch(addr){
  for(const n of vizs){ if(!n.isConnected){ vizs.delete(n); continue; } if(addr<n._base || addr>=n._base+n._size) continue;
    if(!vizDue.size) requestAnimationFrame(()=>{ for(const d of vizDue) d._draw(); vizDue.clear(); }); vizDue.add(n); }
}
const hzOf = (base,key)=>{ const t=P[key].opts[get(base,key)]||'1k'; return parseFloat(t)*(/k/.test(t)?1000:1); };
const F_LO=16, F_HI=20000, fx01 = f=>Math.log(f/F_LO)/Math.log(F_HI/F_LO);
// Response of one band in dB at frequency f (RBJ biquads at 48 kHz).
function bandCoef(type,f0,gain,q){
  const A=Math.pow(10,gain/40), w=2*Math.PI*f0/48000, c=Math.cos(w), s=Math.sin(w);
  if(type==='bell'){ const a=s/(2*q); return [1+a*A,-2*c,1-a*A,1+a/A,-2*c,1-a/A]; }
  const k=2*Math.sqrt(A)*s/Math.SQRT2, d=type==='low'?1:-1;  // shelves with slope 1
  return [A*((A+1)-d*(A-1)*c+k), d*2*A*((A-1)-d*(A+1)*c), A*((A+1)-d*(A-1)*c-k), (A+1)+d*(A-1)*c+k, -d*2*((A-1)+d*(A+1)*c), (A+1)+d*(A-1)*c-k];
}
function coefDb([b0,b1,b2,a0,a1,a2],f){ const w=2*Math.PI*f/48000, m=(x,y,z)=>x*x+y*y+z*z+2*(x*y+y*z)*Math.cos(w)+2*x*z*Math.cos(2*w); return 10*Math.log10(Math.max(1e-12,m(b0,b1,b2))/Math.max(1e-12,m(a0,a1,a2))); }
const fLabel = f=> f>=1000? f/1000+'k' : String(f);
// keys: {on, input, bands:[[type,gainKey,freqKey,qKey|null,name]]}
// Each band has a numbered, colored dot at its own frequency and gain. Drag it to change both.
const BAND_COLORS=['--l2','--l3','--l4','--l5','--l1'];
const bandTag=(i,name)=>el('div',{class:'sec btag',style:{'--bc':`var(${BAND_COLORS[i]})`}},el('i',{},String(i+1)),name);
function eqGraph(base, keys){
  const W=340,H=150,L=26,Rr=334,T=8,B=130, NS='http://www.w3.org/2000/svg';
  const x=f=>L+(Rr-L)*fx01(f); let M=24, drag=null;
  const y=d=>T+(B-T)*(1-(Math.max(-M,Math.min(M,d))+M)/(2*M));
  const node=(tag,at,par)=>{ const e=document.createElementNS(NS,tag); for(const k in at) e.setAttribute(k,at[k]); par.append(e); return e; };
  const svg=document.createElementNS(NS,'svg'); svg.setAttribute('viewBox',`0 0 ${W} ${H}`);
  const back=node('g',{},svg), front=node('g',{},svg);  // the dots stay the same elements while dragging, so the touch isn't lost
  const dots=keys.bands.map((b,i)=>{ const g=node('g',{class:'pt'},front); g.style.setProperty('--bc',`var(${BAND_COLORS[i]})`);
    node('circle',{class:'hit',r:17},g); node('circle',{class:'dot',r:8.5},g); node('text',{'text-anchor':'middle',y:3.6},g).textContent=i+1; return g; });
  const n=viz('eqviz', base, 16, n=>{
    const on=!!get(base,keys.on), inp=get(base,keys.input)-64;
    const bands=keys.bands.map(([type,g,f,q,name])=>({name,hz:hzOf(base,f),gain:get(base,g)-64,c:bandCoef(type,hzOf(base,f),get(base,g)-64,q?+P[q].opts[get(base,q)]||1:1)}));
    const total=f=>inp+bands.reduce((a,b)=>a+(b.gain?coefDb(b.c,f):0),0);
    const pts=range(0,160,i=>{ const f=F_LO*Math.pow(F_HI/F_LO,i/160); return [L+(Rr-L)*i/160,total(f)]; });
    if(!drag){ const peak=Math.max(...pts.map(p=>Math.abs(p[1])),...bands.map(b=>Math.abs(inp+b.gain))); M=peak>25?(peak>49?96:48):24; }  // the scale holds still during a drag
    const line=pts.map(([px,d],i)=>(i?'L':'M')+px.toFixed(1)+','+y(d).toFixed(1)).join('');
    n.classList.toggle('off',!on);
    n.setAttribute('aria-label',`EQ curve${on?'':' (off)'}: `+bands.map((b,i)=>`${i+1} ${b.name} ${b.gain>0?'+':''}${b.gain} dB at ${fLabel(b.hz)} Hz`).join(', '));
    const say = drag? `${drag.i+1} · ${P[drag.f].opts[get(base,drag.f)]} · ${sdB(get(base,drag.g),64)}` : on?'':'EQ is off';
    back.innerHTML=[M,M/2,0,-M/2,-M].map(d=>`<path class="${d?'gl':'gz'}" d="M${L},${y(d)}H${Rr}"/><text x="${L-5}" y="${y(d)+3}" text-anchor="end">${d>0?'+':''}${d}</text>`).join('')+
      [50,100,200,500,1000,2000,5000,10000].map(f=>`<path class="gl" d="M${x(f).toFixed(1)},${T}V${B}"/><text x="${x(f).toFixed(1)}" y="${B+13}" text-anchor="middle">${fLabel(f)}</text>`).join('')+
      `<path class="fill" d="${line}L${Rr},${y(0)}L${L},${y(0)}Z"/><path class="curve" d="${line}"/>`+
      (say?`<text class="offt" x="${(L+Rr)/2}" y="${drag && y(inp+get(base,drag.g)-64)<T+34? B-8 : T+14}" text-anchor="middle">${say}</text>`:'');
    bands.forEach((b,i)=>dots[i].setAttribute('transform',`translate(${x(b.hz).toFixed(1)},${y(inp+b.gain).toFixed(1)})`));
  });
  n.append(svg);
  dots.forEach((g,i)=>{ const [,gk,fk]=keys.bands[i], opts=P[fk].opts, fx=opts.map((_,j)=>x(parseFloat(opts[j])*(/k/.test(opts[j])?1000:1)));
    g.addEventListener('touchstart',e=>e.preventDefault(),{passive:false});  // touch-action has no effect on shapes inside an SVG
    g.onpointerdown=e=>{ if(e.button || drag) return; e.preventDefault(); if(comparing) stopCompare(); try{ g.setPointerCapture(e.pointerId); }catch(err){}
      g.classList.add('held');
      drag={i,g:gk,f:fk,id:e.pointerId,x:e.clientX,y:e.clientY,g0:get(base,gk),f0:get(base,fk),k:W/svg.getBoundingClientRect().width}; n._draw(); };
    g.onpointermove=e=>{ if(!drag || drag.i!==i || e.pointerId!==drag.id) return;
      const px=fx[drag.f0]+(e.clientX-drag.x)*drag.k, gain=Math.max(P[gk].min,Math.min(P[gk].max,Math.round(drag.g0-(e.clientY-drag.y)*drag.k*2*M/(B-T))));
      let j=0; fx.forEach((v,q)=>{ if(Math.abs(v-px)<Math.abs(fx[j]-px)) j=q; });
      histMute++; try{ if(get(base,gk)!==gain) set(base,gk,gain); if(get(base,fk)!==j) set(base,fk,j); } finally{ histMute--; }
      for(const r of n.parentNode.querySelectorAll('input[type=range]')) if(r._sync) r._sync(); };
    // the whole drag is one undo step
    g.onpointerup=g.onpointercancel=g.onlostpointercapture=()=>{ if(!drag || drag.i!==i) return; const d=drag; drag=null; g.classList.remove('held'); front.append(g); n._draw();  // last moved dot sits on top
      pushHist([[gk,d.g0],[fk,d.f0]].filter(([k,v])=>get(base,k)!==v).map(([k,v])=>({a:base+P[k].o,old:[v],now:[get(base,k)]}))); };
  });
  return n;
}
// Where the compressor splits the sound into low, mid and high.
function splitGraph(base){
  return viz('splitviz', base, 0x15, n=>{
    const lo=hzOf(base,'cSplitLo'), hi=Math.max(lo,hzOf(base,'cSplitHi')), a=fx01(lo)*340, b=fx01(hi)*340;
    const zone=(x0,x1,v,t)=>`<rect x="${x0.toFixed(1)}" y="0" width="${Math.max(0,x1-x0-2).toFixed(1)}" height="24" rx="5" style="fill:var(${v})"/>`+(x1-x0>34?`<text class="zt" x="${((x0+x1)/2-1).toFixed(1)}" y="16" text-anchor="middle">${t}</text>`:'');
    n.classList.toggle('off',!get(base,'cSw'));
    n.setAttribute('aria-label',`Low band up to ${fLabel(lo)} Hz, mid band up to ${fLabel(hi)} Hz, high band above`);
    n.innerHTML=`<svg viewBox="0 0 340 40">${zone(0,a,'--l2','Low')}${zone(a,b,'--l3','Mid')}${zone(b,342,'--l4','High')}<text x="0" y="37">16 Hz</text><text x="340" y="37" text-anchor="end">20k Hz</text></svg>`;
  });
}
// Level in -> level out, and how the gain moves when a loud sound starts and stops. bands: [[suffix, name, color]]
function compGraph(base, bands){
  const g=viz('compviz', base, 0x15, n=>{
    const on=!!get(base,'cSw'); n.classList.toggle('off',!on);
    const same=bandsDiffer(base).length===0, B_=(same?bands.slice(0,1):bands).map(([b,name,color])=>{
      const thr=get(base,'cThr'+b)-64, rt=parseFloat(P['cRat'+b].opts[get(base,'cRat'+b)]), slope=1-(rt?1/rt:0), knee=get(base,'cKnee'+b), gain=(get(base,'cGain'+b)-64)/2;
      const atk=get(base,'cAtk'+b)||0.1, rel=(get(base,'cRel'+b)+1)*10;
      const cut=x=>{ const o=x-thr; if(2*o<=-knee) return 0; if(knee && 2*Math.abs(o)<knee) return -slope*(o+knee/2)**2/(2*knee); return -slope*o; };
      const full=-cut(0), red=t=> t<100?0 : t<500? full*(1-Math.exp(-(t-100)/atk)) : full*(1-Math.exp(-400/atk))*Math.exp(-(t-500)/rel);
      return {name:bands.length>1&&same?'All bands':name,thr,gain,cut,full,red,st:!on?'':`style="--vc:var(${bands.length>1&&same?'--accent':color})"`}; });
    // left: level in / out
    const L=24,Q=152,T=16,B=118, x=d=>L+(Q-L)*(d+60)/60, y=d=>T+(B-T)*(24-Math.max(-60,Math.min(24,d)))/84;
    // right: gain change over 1.2 s, loud from 0.1 to 0.5 s
    const X0=190,X1=334, most=Math.max(...B_.map(b=>b.full)), M=[6,12,24,60].find(m=>most<=m)||60, tx=t=>X0+(X1-X0)*t/1200, gy=r=>T+(B-T)*Math.min(1,r/M);
    n.setAttribute('aria-label',B_.map(b=>`${b.name}${on?'':' (compressor off)'}: a full-level sound is turned down ${b.full.toFixed(1)} dB, then ${b.gain>=0?'raised':'lowered'} ${Math.abs(b.gain)} dB`).join('. '));
    n.innerHTML=`<svg viewBox="0 0 340 134">
      <text x="${L}" y="9">Level out</text><text x="${Q}" y="130" text-anchor="end">Level in (dB)</text>`+
      [0,-20,-40,-60].map(d=>`<path class="gl" d="M${L},${y(d)}H${Q}M${x(d)},${T}V${B}"/><text x="${L-4}" y="${y(d)+3}" text-anchor="end">${d}</text>`).join('')+
      `<path class="unity" d="M${x(-60)},${y(-60)}L${x(0)},${y(0)}"/>
      <rect class="loud" x="${tx(100)}" y="${T}" width="${tx(500)-tx(100)}" height="${B-T}"/><text x="${X0}" y="9">Turned down (dB)</text><text x="${(tx(100)+tx(500))/2}" y="130" text-anchor="middle">loud</text><text x="${X1}" y="130" text-anchor="end">1.2 s</text>`+
      [0,M/2,M].map(r=>`<path class="gl" d="M${X0},${gy(r)}H${X1}"/><text x="${X0-4}" y="${gy(r)+3}" text-anchor="end">${r?'-'+r:0}</text>`).join('')+
      B_.map(b=>{ const line=range(0,60,i=>i-60).map((d,i)=>(i?'L':'M')+x(d).toFixed(1)+','+y(d+b.cut(d)+b.gain).toFixed(1)).join('');
        const env=range(0,240,i=>i*5).map((t,i)=>(i?'L':'M')+tx(t).toFixed(1)+','+gy(b.red(t)).toFixed(1)).join('');
        return `<g ${b.st}><path class="thr" d="M${x(b.thr)},${T}V${B}"/><path class="curve" d="${line}"/><path class="fill" d="${env}L${X1},${gy(0)}L${X0},${gy(0)}Z"/><path class="curve" d="${env}"/></g>`; }).join('')+'</svg>';
  });
  return g;
}
const COMP_BANDS=[['Lo','Low band','--l2'],['Mid','Mid band','--l3'],['Hi','High band','--l4']];
const COMP_CTLS=[['cThr','Threshold'],['cRat','Ratio'],['cAtk','Attack'],['cRel','Release'],['cKnee','Knee'],['cGain','Output gain']];
const allSame=(base,k)=>COMP_BANDS.every(([b])=>get(base,k+b)===get(base,k+'Lo'));
const bandsDiffer=base=>COMP_CTLS.filter(([k])=>!allSame(base,k));
const diffText=base=>{ const d=bandsDiffer(base).map(([,l])=>TR? t_(l) : l.toLowerCase()); return d.length? `The bands have different settings for ${d.join(', ')}. Each stays as it is until you move its control, which sets all three.` : 'Every control here sets all three bands.'; };
// Write one setting to all three bands. A slider drag is one undo step.
function setBands(base,k,label,v){
  if(comparing) stopCompare();
  const p=P[k+'Lo'], say=x=>p.opts?p.opts[x]:p.fmt(x), was=allSame(base,k)?say(get(base,k+'Lo')):'mixed';
  const e=COMP_BANDS.map(([b])=>({a:base+P[k+b].o,old:[get(base,k+b)],now:[v]})).filter(r=>r.old[0]!==v); if(!e.length) return;
  histMute++; try{ for(const [b] of COMP_BANDS) if(get(base,k+b)!==v) set(base,k+b,v); } finally{ histMute--; }
  $('bandsDiff').textContent=diffText(base);
  const last=hist[hist.length-1], t=Date.now();
  if(last && last.bands===k && t-last.t<900){
    for(const r of e){ const l=last.find(x=>x.a===r.a); if(l) l.now=r.now; else last.push(r); }
    last.t=t; last.meta.now=say(v); redoHist.length=0; updateUndo(); return; }
  pushHist(e,{what:'All bands · '+label,old:was,now:say(v)}); e.bands=k; e.t=t;
}
function bandsCtl(base,k,label){
  const p=P[k+'Lo'], v=get(base,k+'Lo'), same=allSame(base,k);
  if(p.opts){ const s=el('select',{'aria-label':label}); if(!same) s.append(el('option',{value:'',disabled:true},'Mixed')); p.opts.forEach((o,i)=>s.append(el('option',{value:i},o))); s.value=same?v:'';
    s.onchange=()=>setBands(base,k,label,+s.value); return row(label,s); }
  const out=el('span',{class:'v'},same?p.fmt(v):'Mixed'), r=el('input',{type:'range',min:p.min,max:p.max,value:v,title:'Double-click to reset','aria-label':label});
  r.oninput=()=>{ out.textContent=p.fmt(+r.value); setBands(base,k,label,+r.value); }; r.ondblclick=()=>{ r.value=p.def; r.oninput(); };
  const e=el('div',{class:'ctl'},el('span',{},label),r,out); e.style.gridTemplateColumns='110px 1fr 62px'; return e;
}
function compBands(base){
  const linked=localStorage.compTogether!=='0', tg=el('button',{class:'toggle'+(linked?' on':''),'aria-pressed':String(linked),'aria-label':'Adjust low, mid and high together'});
  tg.onclick=()=>{ localStorage.compTogether=linked?'0':'1'; const y=$('main').scrollTop; renderSystem(); $('main').scrollTop=y; };
  const head=el('div',{class:'linkrow'},el('span',{},'Adjust low, mid and high together'),tg);
  if(!linked) return [head,...COMP_BANDS.map(b=>el('div',{class:'cband'}, el('div',{class:'sec btag',style:{'--bc':`var(${b[2]})`}},el('i',{}),b[1].toUpperCase()), compGraph(base,[b]),
    ...COMP_CTLS.map(([k,l])=>(P[k+b[0]].opts?opt:sl)(base,k+b[0],l))))];
  return [head, el('div',{class:'cband'}, el('div',{class:'sec'},'ALL BANDS'),
    el('div',{class:'hint',id:'bandsDiff'},diffText(base)),
    compGraph(base,COMP_BANDS), ...COMP_CTLS.map(([k,l])=>bandsCtl(base,k,l)))];
}
const LAYER_EQ={on:'leqSw',input:'leqIn',bands:[['low','leqLoG','leqLoF',null,'low'],['bell','leqMidG','leqMidF','leqQ','mid'],['high','leqHiG','leqHiF',null,'high']]};
const MASTER_EQ={on:'eqSw',input:'eqIn',bands:[['low','eqLoG','eqLoF',null,'low'],...range(1,3,i=>['bell',`eqM${i}G`,`eqM${i}F`,`eqM${i}Q`,'mid '+i]),['high','eqHiG','eqHiF',null,'high']]};
const vizNote=(tip='')=>el('div',{class:'hint'},tip+'Graphs show the settings, not the live sound. Curve shapes are approximate.');

function lcard(i, ...kids){ return el('div',{class:'scard lcard'+(i===curLayer?' sel':''),style:{'--lc':`var(${LAYER_COLORS[i]})`}}, el('div',{class:'lhead'},layerTag(i),el('span',{class:'ltone'},toneOf(i).name), soloBtn(i)), ...kids); }
function srcSwitch(base,key,onChange){ const v=get(base,key); const s=el('div',{class:'seg'}); PRG_SYS.forEach((o,i)=>{ const b=el('button',{class:i===v?'on':''},o); b.onclick=()=>{ set(base,key,i); onChange&&onChange(); rerender(); }; s.append(b); }); return row('Settings from', s); }

// Every effect that can colour this program's sound, in one list with an on/off for each.
// On the AX-Edge an echo can come from 7 places: each layer's MFX (often the tone's own built-in one,
// which ignores the program's MFX switch), the IFX, and the program's or the system's chorus/delay.
const fxBtnFns = ['Chorus on/off','Reverb on/off','IFX on/off'].map(n=>BTN_FN.indexOf(n));
function fxSources(){
  const zOn=i=>!!get(ZONE(i),'zOn'), rows=[];
  for(let k=0;k<4;k++){ const tb=PTONE(k), b=PMFX(k), fol=!!get(tb,'followMfx'), t=Math.min(90,get(b,'mfxType'));
    rows.push({key:'mfx'+k, label:'Layer '+(k+1)+' effect', lc:LAYER_COLORS[k], playing:zOn(k),
      on: fol || (!!get(b,'mfxSw') && t>0),
      what: fol? "Tone's own effect (built into "+toneOf(k).name+")" : (t>0? MFX_TYPES[t][0] : 'Thru (no effect)'),
      note: fol? 'The program\'s own on/off is ignored while a layer uses its tone\'s effect. Turning it off here switches the layer to Custom with the effect off.' : null,
      set(v){ if(!v){ if(get(tb,'followMfx')) set(tb,'followMfx',0); set(b,'mfxSw',0); } else { set(b,'mfxSw',1); if(!get(b,'mfxType')) toast('Pick an effect type for layer '+(k+1)+' below'); } } });
  }
  const routed=range(0,4,i=>i).filter(i=>get(PTONE(i),'outAssign') && zOn(i)), it=Math.min(90,get(PIFX,'mfxType'));
  rows.push({key:'ifx', label:'Insert effect (IFX)', playing:routed.length>0, on:!!get(PIFX,'mfxSw') && it>0,
    what:(it>0? MFX_TYPES[it][0] : 'Thru (no effect)')+(routed.length? ' · layers '+routed.map(i=>i+1).join(', ') : ' · no layers sent to it'),
    set(v){ set(PIFX,'mfxSw',v?1:0); } });
  for(const [kind,label] of [['cho','Chorus / delay'],['rev','Reverb']]){
    const isCho=kind==='cho', sys=get(COMMON,isCho?'pChoSrc':'pRevSrc')===1, base=isCho?(sys?SYS_CHO:PRG_CHO):(sys?SYS_REV:PRG_REV);
    const sw=isCho?'choSw':'revSw', tp=get(base,isCho?'choType':'revType');
    rows.push({key:kind, label, playing:true, on:!!get(base,sw) && tp>0, sys,
      what:(P[isCho?'choType':'revType'].opts[tp]||'Type '+(tp+1))+(sys? ' · from Global settings' : ' · this program\'s own'),
      note: sys? 'This program uses the system '+(isCho?'chorus/delay':'reverb')+', so this switch is the same one as in Global settings and affects every program set to System.' : 'This program uses its own '+(isCho?'chorus/delay':'reverb')+', so the one in Global settings does not affect it.',
      set(v){ set(base,sw,v?1:0); if(v && !tp) set(base,isCho?'choType':'revType',1); } });
  }
  return rows;
}
function fxOverviewCard(){
  const rows=fxSources(), live=rows.filter(r=>r.on && r.playing);
  const card=el('div',{class:'scard fxall'}, el('div',{class:'sh'},'Effects in this program'),
    el('div',{class:'hint'}, live.length? `${live.length} effect${live.length>1?'s are':' is'} on. Any of these can add an echo; turn off the ones you don't want.` : 'Every effect in this program is off.'));
  const idle=el('div',{}), nIdle=rows.filter(r=>!r.playing).length;
  for(const r of rows){
    const tg=el('button',{class:'toggle'+(r.on?' on':''),title:r.label+' on/off'});
    tg.onclick=()=>{ histGroup(()=>r.set(!r.on), {what:r.label,old:r.on?'On':'Off',now:r.on?'Off':'On'}); rerender(); };
    const line=el('div',{class:'fxrowall'+(r.on?'':' off')+(r.playing?'':' idle'),style:r.lc?{'--lc':`var(${r.lc})`}:{}},
      el('div',{}, el('b',{},r.label), el('div',{class:'fxwhat'},r.what+(r.playing?'':' · layer off'))), tg);
    (r.playing? card : idle).append(line); if(r.note && r.on && r.playing) card.append(el('div',{class:'hint fxnote'},r.note));
  }
  if(nIdle){ const d=el('details',{class:'fxmore'}, el('summary',{},`${nIdle} more not in use`), idle); d.open=!!fxOpen.idle; d.ontoggle=()=>fxOpen.idle=d.open; card.append(d); }
  // Keytar buttons that can switch an effect back on
  const useSys=get(COMMON,'pBtnSrc')===1, warn=[];
  for(let i=1;i<=7;i++){ const f=useSys? get(SYS_CTRL,'btn'+i) : get(COMMON,'pBtn'+i); if(fxBtnFns.includes(f)) warn.push(`${btnName(i)} is set to ${BTN_FN[f]}`); }
  if(warn.length) card.append(el('div',{class:'hint fxnote'}, warn.join('; ')+'. Pressing it on the keytar flips that effect, so it can come back on by itself (change it in '+progTab()+' › Controllers).'));
  const allOff=el('button',{class:'primary'},'Turn every effect off');
  allOff.onclick=()=>{ histGroup(()=>{ for(const r of fxSources()) if(r.on && r.key!=='rev') r.set(false); }, {what:'Turn every effect off'}); toast('Delay, chorus and layer effects off. Reverb left on.'); rerender(); };
  const allOff2=el('button',{},'…and reverb too');
  allOff2.onclick=()=>{ histGroup(()=>{ for(const r of fxSources()) if(r.on) r.set(false); }, {what:'Turn every effect and reverb off'}); toast('Every effect off'); rerender(); };
  const recheck=el('button',{class:'ghost'},'Check the keytar again');
  recheck.onclick=()=>refreshFxHeads(true);
  card.append(el('div',{class:'fxbtns'},allOff,allOff2,recheck));
  return card;
}
// Re-read just the effect switches from the keytar, in case they were changed on the unit itself.
let fxRefreshBusy=false;
async function refreshFxHeads(force){
  if(!connected || fxRefreshBusy) return; fxRefreshBusy=true;
  try{
    const snap=()=>fxSources().map(r=>r.on+r.what).join('|');
    const before=snap();
    await request(COMMON+0x13,2,600,true); await request(COMMON+0x15,0x22,600,true);
    for(let i=0;i<5;i++){ await request(PTONE(i)+0x19,5,600,true); if(solo==null) await request(ZONE(i),1,600,true); }
    for(let k=0;k<4;k++) await request(PMFX(k),4,600,true);
    await request(PIFX,4,600,true);
    for(const b of [PRG_CHO,PRG_REV,SYS_CHO,SYS_REV]) await request(b,3,600,true);
    await request(SYS_CTRL+5,7,600,true);
    if(force || snap()!==before){ if(sysTab==='program' && progSub==='fx') render(); if(force) toast(snap()===before?'Effects match the keytar':'Updated from the keytar'); }
  } finally{ fxRefreshBusy=false; }
}
function renderFxPane(){
  const pane=el('div',{});
  // Layer MFX
  const lsel=el('div',{class:'seg lsel'}); for(let i=0;i<4;i++){ const b=el('button',{class:i===fxLayer?'on':'',style:{'--lc':`var(${LAYER_COLORS[i]})`}},'Layer '+(i+1)); b.onclick=()=>{ pickLayer(i); render(); }; lsel.append(b); }
  const tb=PTONE(fxLayer), follow=!!get(tb,'followMfx');
  const followSeg=el('div',{class:'seg'}); ["Tone's own effect",'Custom'].forEach((o,i)=>{ const b=el('button',{class:(follow?0:1)===i?'on':''},o); b.onclick=()=>{ set(tb,'followMfx',i===0?1:0); render(); }; followSeg.append(b); });
  const mfxCard=el('div',{class:'scard',style:{'--lc':`var(${LAYER_COLORS[fxLayer]})`}}, el('div',{class:'sh'},'Layer effect (MFX)'), lsel,
    el('div',{class:'hint'},`${toneOf(fxLayer).name}`), row('Effect source', followSeg));
  if(follow){ const tg=el('button',{class:'toggle on',title:'Effect on/off'}); tg.onclick=()=>{ histGroup(()=>{ set(tb,'followMfx',0); set(PMFX(fxLayer),'mfxSw',0); }, {what:'Layer '+(fxLayer+1)+' effect',old:'On',now:'Off'}); toast('Layer '+(fxLayer+1)+' effect off'); render(); };
    mfxCard.append(el('div',{class:'ctl fxctl'},el('span',{},'On'),el('div',{},tg)),
      el('div',{class:'hint'},"This layer plays the effect built into its tone (often a delay). Its settings can't be edited, and the keytar ignores this program's effect switch while it's used. Turn it off here, or choose Custom to pick your own effect.")); }
  else mfxCard.append(fxBlock(PMFX(fxLayer),'mfx'));
  // IFX
  const routes=el('div',{class:'chips'}); for(let i=0;i<5;i++){ const b=PTONE(i); const c=el('button',{class:'chip'+(get(b,'outAssign')?' on':''),style:{'--lc':`var(${LAYER_COLORS[i]})`}},'Layer '+(i+1)); c.onclick=()=>{ const v=get(b,'outAssign')?0:1; set(b,'outAssign',v); c.classList.toggle('on',!!v); }; routes.append(c); }
  const ifxCard=el('div',{class:'scard'}, el('div',{class:'sh'},'Insert effect (IFX)'),
    el('div',{class:'hint'},'One extra effect shared by the layers you route to it, applied after each layer\'s own effect.'), row('Layers sent to IFX', routes), fxBlock(PIFX,'ifx'));
  pane.append(fxOverviewCard());
  pane.append(el('div',{class:'sgrid wide'}, mfxCard, uiAdv? ifxCard : null, card('Chorus / Delay', fxPanel('cho','prog')), card('Reverb', fxPanel('rev','prog'))));
  pane.append(el('div',{class:'hint',style:{marginTop:'10px'}},'Effect parameter names come from Roland\'s Parameter Guide. The keytar\'s own display may round some values slightly differently.'));
  return pane;
}
function renderEqPane(){
  const g=el('div',{class:'sgrid'});
  for(let i=0;i<5;i++){ const b=PEQ(i);
    g.append(lcard(i, sw(b,'leqSw','On'), eqGraph(b,LAYER_EQ), sl(b,'leqIn','Input gain'),
      bandTag(0,'LOW'), sl(b,'leqLoG','Gain'), stepSl(b,'leqLoF','Frequency'),
      bandTag(1,'MID'), sl(b,'leqMidG','Gain'), stepSl(b,'leqMidF','Frequency'), stepSl(b,'leqQ','Width (Q)'),
      bandTag(2,'HIGH'), sl(b,'leqHiG','Gain'), stepSl(b,'leqHiF','Frequency')));
  }
  return el('div',{class:'onelayer'}, fillLayerPick(el('div',{class:'lpick'})), g, el('div',{class:'hint',style:{marginTop:'10px'}},'Each layer has its own 3-band EQ, before the effects. Drag a numbered dot sideways for frequency, up or down for gain. The graph shows the settings, not the live sound, and its shape is approximate.'));
}
function renderArpPane(){
  const b=PARP; const lay=el('div',{class:'chips'}); for(let i=0;i<5;i++) { const c=chip(ZONE(i),'zArp','Layer '+(i+1)); c.style.setProperty('--lc',`var(${LAYER_COLORS[i]})`); lay.append(c); }
  const seg=(key,label)=>{ const e=segment(b,key,label); e.style.gridTemplateColumns='110px 1fr'; return e; };
  return el('div',{class:'sgrid'},
    card('Arpeggio', sw(b,'arpSw','On'), sw(b,'arpHold','Hold'), seg('arpMotif','Pattern'), seg('arpGrid','Note length'),
      sl(b,'arpDur','Gate time'), sl(b,'arpVel','Velocity'), sl(b,'arpOct','Octave range'),
      el('div',{class:'sec'},'SHUFFLE'), sl(b,'arpShuf','Amount'), seg('arpShufRes','On every'),
      el('div',{class:'hint'},`Speed follows the tempo (${get(COMMON,'pTempo')||120} BPM, set at the top).`)),
    card('Layers that arpeggiate', lay, el('div',{class:'hint'},'Only the layers switched on here play the arpeggio; the others play normally.')));
}
/* ===================== CONTROLLER MAP ===================== */
// Names as printed on the keytar and where to find each one (AX-Edge Owner's Manual, panel descriptions, p. 4-5 and 11-12).
const HW = {
  btn1:['S1','Portamento button','Back of the neck'], btn2:['S2','Hold button','Back of the neck'], btn3:['S3','Unison button','Back of the neck'],
  btn4:['S4','Octave − button','Front of the neck, near the keys'], btn5:['S5','Octave + button','Front of the neck, near the keys'],
  btn6:['S6','Program − button','Front of the neck, near the tip'], btn7:['S7','Program + button','Front of the neck, near the tip'],
  mod:['','Modulation bar','The raised bar on the neck. Press it down.'], ribbon:['','Ribbon','The flat strip beside the modulation bar.'],
  knob:['','Assignable Control knob','On the edge of the neck, beside Master Volume.'], pedal:['','Pedal','A pedal plugged into the PEDAL jack.'],
  volume:['','Master Volume knob','On the edge of the neck, near the tip.'], after:['','Aftertouch','Pressing harder on keys you are holding.'] };
const btnName = i => `${HW['btn'+i][0]} (${HW['btn'+i][1]})`;
function hwHead(id){ const [tag,name,where]=HW[id]; return el('div',{class:'hwhead','data-hw':id}, tag?el('b',{class:'hwtag'},tag):null, el('div',{}, el('b',{},name), el('small',{},where))); }
const btnRow = (base,fn,mode,i) => el('div',{class:'hwrow'}, hwHead('btn'+i), el('div',{class:'hwsel'}, optSel(base,fn+i), optSel(base,mode+i)));
const latchHint = () => el('div',{class:'hint'},'Latch: each press switches it on or off. Momentary: on only while held down.');
function flashRow(r){ for(const f of document.querySelectorAll('.flash')) f.classList.remove('flash'); r.scrollIntoView({block:'center',behavior:'smooth'}); void r.offsetWidth; r.classList.add('flash'); }
// A drawing of the neck, front and back. Tap a part to jump to its setting.
function neckMap(){
  const btn=(id,x,y)=>`<g class="hp" data-go="${id}" role="button" tabindex="0" aria-label="${HW[id][0]} (${HW[id][1]})"><rect class="hit" x="${x-15}" y="${y-14}" width="30" height="28"/><rect class="hb" x="${x-11}" y="${y-8}" width="22" height="16" rx="4"/><text class="ht" x="${x}" y="${y+3.6}">${HW[id][0]}</text></g>`;
  const t=(x,y,s,a='middle')=>`<text x="${x}" y="${y}" text-anchor="${a}">${s}</text>`;
  const c=el('div',{class:'neck'}); c.innerHTML=`<svg viewBox="0 0 340 262">
    ${t(4,10,'FRONT OF THE NECK','start')}
    <path class="nb" d="M8,108 L34,74 L92,60 Q112,68 136,65 L262,50 Q286,42 292,18 H336 V110 H12 Q7,111 8,108 Z"/>
    ${btn('btn6',112,84)}${btn('btn7',140,81)}${t(126,104,'− PROGRAM +')}
    <g class="hp" data-go="mod" role="button" tabindex="0" aria-label="Modulation bar"><path class="hb" d="M164,66 L252,56 V74 L164,84 Z"/><text class="ht" x="208" y="74" transform="rotate(-6.5 208 71)">MOD BAR</text></g>
    <g class="hp" data-go="ribbon" role="button" tabindex="0" aria-label="Ribbon"><path class="hb" d="M164,86 L252,76 V92 L166,102 Z"/><text class="ht" x="208" y="93" transform="rotate(-6.5 208 90)">RIBBON</text></g>
    ${btn('btn4',282,76)}${btn('btn5',312,74)}${t(297,96,'− OCTAVE +')}
    <rect class="hv" x="42" y="111" width="22" height="9" rx="2"/>${t(53,131,'Master Volume')}
    <g class="hp" data-go="knob" role="button" tabindex="0" aria-label="Assignable Control knob"><rect class="hit" x="86" y="106" width="84" height="32"/><rect class="hb" x="98" y="111" width="22" height="9" rx="2"/><text x="109" y="131" text-anchor="start" class="hk">Assignable Control</text></g>
    ${t(4,164,'BACK OF THE NECK','start')}
    <path class="nb" d="M12,174 H336 V250 H296 Q290,232 266,228 L136,214 Q112,212 92,222 L34,208 L8,178 Q7,174 12,174 Z"/>
    ${btn('btn1',138,190)}${t(138,208,'Portamento')}${btn('btn2',188,192)}${t(188,210,'Hold')}${btn('btn3',232,194)}${t(232,212,'Unison')}
  </svg>`;
  const go=e=>{ const g=e.target.closest('.hp'); if(!g) return; const h=c.closest('.sgrid').querySelector(`[data-hw="${g.dataset.go}"]`); if(!h) return;
    flashRow(h.closest('.hwrow')); };
  c.onclick=go; c.onkeydown=e=>{ if(e.key==='Enter'||e.key===' '){ e.preventDefault(); go(e); } };
  return el('div',{class:'scard neckcard'}, el('div',{class:'sh'},'Where the controls are'), el('div',{class:'hint'},'Tap a part to jump to its setting.'), c);
}
function renderCtlPane(){
  const C=COMMON; const g=el('div',{class:'sgrid'});
  const grp=(title,srcKey,...rows)=>{ const usesSys=get(C,srcKey)===1; const c=card(title, srcSwitch(C,srcKey)); const body=el('div',{class:'grpbody'+(usesSys?' dimmed':'')},...rows); c.append(body); if(usesSys) c.append(el('div',{class:'hint'},'Using the Global settings value. Switch to This program to set it just for this program.')); return c; };
  g.append(
    neckMap(),
    grp('Neck buttons S1–S7','pBtnSrc', ...range(1,7,i=>btnRow(C,'pBtn','pBtnMode',i)), latchHint()),
    grp('Modulation bar','pModSrc', el('div',{class:'hwrow'}, hwHead('mod'), opt(C,'pModFn','Press'))),
    grp('Ribbon','pRibSrc', el('div',{class:'hwrow'}, hwHead('ribbon'), opt(C,'pRibPosFn','Slide sideways'), opt(C,'pRibPrFn','Press harder'))),
    grp('Assignable Control knob','pKnobSrc', el('div',{class:'hwrow'}, hwHead('knob'), opt(C,'pKnobFn','Turn'))),
    grp('Pedal','pPedalSrc', el('div',{class:'hwrow'}, hwHead('pedal'), opt(C,'pPedalFn','Press'), opt(C,'pPedalPol','Polarity'), el('div',{class:'hint'},'If the pedal works backwards, switch the polarity.'))),
    card('Control sources 1–4', ...range(1,4,i=>opt(C,'pCtl'+i,'Control '+i)), el('div',{class:'hint'},'Used when Global settings › MIDI › Control source is set to Program.')));
  // Which layers respond to which controller
  const rowsDef=[['Ribbon, slide','zRibPos'],['Ribbon, press','zRibPr'],['Modulation bar','zMod'],['Assignable knob','zKnob'],['Master Volume','zExtVol'],['Pedal','zPedal'],['Aftertouch','zAft'],...range(1,7,i=>[`${HW['btn'+i][0]} · ${HW['btn'+i][1].replace(' button','')}`,'zBtn'+i])];
  const tbl=el('div',{class:'matrix'}, el('span',{}), ...range(0,4,i=>el('span',{class:'mh',style:{color:`var(${LAYER_COLORS[i]})`}},'L'+(i+1))));
  for(const [n,k] of rowsDef){ tbl.append(el('span',{class:'mn'},n)); for(let i=0;i<5;i++){ const z=ZONE(i); const c=el('button',{class:'mcell'+(get(z,k)?' on':''),style:{'--lc':`var(${LAYER_COLORS[i]})`}}); c.onclick=()=>{ const v=get(z,k)?0:1; set(z,k,v); c.classList.toggle('on',!!v); }; tbl.append(c); } }
  g.append(card('Which layers respond', el('div',{class:'hint'},'Lit: the layer reacts to that control. Aftertouch means pressing harder on keys you are holding.'), tbl));
  return g;
}
function renderSetupPane(){
  const g=el('div',{class:'sgrid'});
  for(let i=0;i<5;i++){ const tb=PTONE(i), zb=ZONE(i);
    const rx=el('div',{class:'chips'}, ...[['Prog change','rxPCt'],['Bank select','rxBankT'],['Pitch bend','rxBend'],['Poly aftertouch','rxPolyAft'],['Ch aftertouch','rxChAft'],['Modulation','rxMod'],['Volume','rxVol'],['Pan','rxPan'],['Expression','rxExp'],['Hold','rxHold']].map(([n,k])=>chip(tb,k,n)));
    const scale=el('details',{},el('summary',{},'Scale tune'),el('div',{class:'grpbody'}, opt(tb,'scaleType','Scale'), opt(tb,'scaleKey','Key'), ...range(0,11,k=>sl(tb,'scale'+k,NOTE12[k]))));
    const mk=el('details',{},el('summary',{},'MIDI out (master keyboard)'),el('div',{class:'grpbody'}, opt(zb,'zTx','Send'), opt(zb,'zTxCh','Channel'), opt(zb,'zMkMSB','Bank MSB'), opt(zb,'zMkLSB','Bank LSB'), opt(zb,'zMkPC','Program'), opt(zb,'zMkVol','Volume')));
    g.append(lcard(i, opt(tb,'voiceMode','Voice assign'), opt(tb,'bendMode','Bend mode'), opt(tb,'velCurveT','Velocity curve'), sl(COMMON,'pVR'+(i+1),'Voice reserve'),
      el('div',{class:'sec'},'KEY & VELOCITY ZONE'), layerZone(i), row('Keys', el('div',{class:'range2'},noteSel(zb,'zLo'),'to',noteSel(zb,'zHi'))), sl(zb,'zFadeLo','Fade low'), sl(zb,'zFadeHi','Fade high'),
      sl(zb,'zVLoS','Velocity low'), sl(zb,'zVHiS','Velocity high'), sl(zb,'zVFadeLo','Vel fade low'), sl(zb,'zVFadeHi','Vel fade high'),
      el('div',{class:'sec'},'RECEIVES'), rx, scale, mk));
  }
  return el('div',{class:'onelayer'}, fillLayerPick(el('div',{class:'lpick'})), g, el('div',{class:'hint',style:{marginTop:'10px'}},'Less common settings for each layer. Everything here is saved with the program.'));
}
function renderPanes(){
  const bar=$('progSubs'); bar.replaceWith(Object.assign(subtabs(PROG_SUBS, progSub, k=>{ progSub=k; localStorage.progSub=k; render(); if(k==='fx') refreshFxHeads(); }),{id:'progSubs'}));
  document.querySelectorAll('#progView .pane').forEach(p=>p.style.display = p.dataset.p===progSub?'':'none');
  const box=$('pane-'+progSub); if(!box || box.dataset.static) return;
  box.innerHTML='';
  box.append(({fx:renderFxPane, eq:renderEqPane, arp:renderArpPane, ctl:renderCtlPane, setup:renderSetupPane}[progSub])());
}

/* ===================== TOOLS: undo, compare, copy layer ===================== */
// Undo history: each entry is a list of {a, old, now} byte runs, in the temporary program or the global settings.
// entry.live marks XY pad moves, which don't count as unsaved edits. entry.meta describes grouped changes.
const hist=[], redoHist=[]; let histGroupBuf=null, histMute=0;
const orig=new Map();  // program bytes as stored on the keytar (from the last load or save)
const PROG_BLOCKS = [[A(0,0,0,0),0x37], ...range(0,4,i=>[A(0,0,0x10+i,0),0x37]), ...range(0,4,i=>[A(0,0,0x20+i,0),9]),
  ...range(0,3,k=>[A(0,0,0x30+2*k,0),MFX_SIZE]), ...range(0,4,i=>[A(0,0,0x40+i,0),0x22]), [A(0,0,0x50,0),MFX_SIZE],
  [A(0,0,0x52,0),0x54], [A(0,0,0x53,0),0x53], [A(0,0,0x54,0),9], [A(0,0,0x55,0),8], [A(0,0,0x38,0),MFX_SIZE,1]];  // 1: skipped when the keytar doesn't send it (layer 5 effect)
const SYS_BLOCKS = [[SYS_COMMON,0x16],[SYS_CTRL,0x19],[SYS_CHO,0x54],[SYS_REV,0x53],[SYS_EQ,0x0F],[SYS_COMP,0x15]];
function snapshotOrig(){ ezGen++; orig.clear(); for(const [o,n] of PROG_BLOCKS) for(let i=0;i<n;i++){ const a=TEMP+o+i; if(mem.has(a)) orig.set(a,mem.get(a)); } 
  dropProgHist();
  comparing=false; updateUndo(); }
// A new program: its edits can't be undone any more, but global settings changes still can.
function dropProgHist(){ for(const h of [hist,redoHist]){ const k=h.filter(e=>!e.back && e.every(r=>isSysAddr(r.a))); h.length=0; h.push(...k); } }
const isSysAddr = a => a>=SYS && a<SYS+A(0,0,6,0);
function recordWrite(addr, bytes){
  if(te && inTone(addr)) return teRecord(addr, bytes);
  if(histMute || !(isProgAddr(addr)||isSysAddr(addr))) return;
  if(comparing) stopCompare();
  const old=bytes.map((_,i)=>mem.get(addr+i)??0); const now=[...bytes];
  if(old.every((b,i)=>b===now[i])) return;
  if(histGroupBuf){ histGroupBuf.push({a:addr,old,now}); return; }
  const last=hist[hist.length-1], t=Date.now();
  if(last && !last.live && last.length===1 && last[0].a===addr && last[0].now.length===now.length && t-last.t<900){ last[0].now=now; last.t=t; }
  else { const e=[{a:addr,old,now}]; e.t=t; hist.push(e); if(hist.length>200) hist.shift(); }
  redoHist.length=0; updateUndo();
}
function histGroup(fn, meta){ const outer=!histGroupBuf; if(outer) histGroupBuf=[]; try{ fn(); } finally{ if(outer){ const g=histGroupBuf; histGroupBuf=null; pushHist(g, meta); } } }
function pushHist(entry, meta){ if(entry.length){ entry.t=0; if(meta) entry.meta=meta; hist.push(entry); if(hist.length>200) hist.shift(); redoHist.length=0; updateUndo(); } }
function applyRuns(runs, which){
  histMute++; try{ for(const r of (which==='old'?[...runs].reverse():runs)){ const b=r[which]; write(r.a,b); if(!isProgAddr(r.a)) continue;
    b.forEach((v,i)=>{ const a=r.a+i; if(orig.has(a) && orig.get(a)===v) dirty.delete(a); else if(!runs.live) dirty.add(a); }); } } finally{ histMute--; }
  if(runs.some(r=>isSysAddr(r.a))) lastSysEdit=Date.now();
  updateDirty();
  for(let i=0;i<5;i++){ const tb=PTONE(i); if(runs.some(r=>r.a<=tb+2 && r.a+r.old.length>tb)) setTimeout(()=>request(TTONE_NAME(i),12).then(()=>rerenderAll()),250); }
  rerenderAll();
}
// The change can belong to any tab, so refresh the program view and whichever tab is open.
function rerenderAll(){ render(); if(sysTab==='system') renderSystem(); if(sysTab==='play' && !playActive) renderPlay(); }
function undo(){ if(comparing) stopCompare(); stopSolo(); const e=hist.pop(); if(!e) return; if(e.back) return surpriseBack(e.back); const d=describeEntry(e,'old'); redoHist.push(e); e.t=0; applyRuns(e,'old'); updateUndo(); undoBubble('Undid',d,$('btnUndo')); }
function redo(){ if(comparing) stopCompare(); stopSolo(); const e=redoHist.pop(); if(!e) return; const d=describeEntry(e,'now'); hist.push(e); applyRuns(e,'now'); updateUndo(); undoBubble('Redid',d,$('btnRedo')); }

// Names for every editable setting, so undo and redo can say what they changed.
const nBtn=(k,n)=>Object.fromEntries(range(1,7,i=>[k+i,n(i)]));
const UNDO_NAMES = {
  common:{pLevel:'Volume',pTempo:'Tempo',pChoSrc:'Chorus/delay source',pRevSrc:'Reverb source',pBtnSrc:'Buttons source',pModFn:'Modulation bar',pModSrc:'Modulation bar source',pRibPosFn:'Ribbon slide',pRibPrFn:'Ribbon press',pRibSrc:'Ribbon source',pKnobFn:'Assignable knob',pKnobSrc:'Knob source',pPedalFn:'Pedal',pPedalPol:'Pedal polarity',pPedalSrc:'Pedal source',
    ...nBtn('pBtn',i=>btnName(i)),...nBtn('pBtnMode',i=>`${btnName(i)} mode`),...Object.fromEntries(range(1,4,i=>['pCtl'+i,'Control '+i])),...Object.fromEntries(range(1,5,i=>['pVR'+i,`Layer ${i} voice reserve`]))},
  tone:{level:'Volume',pan:'Pan',coarse:'Transpose',fine:'Fine tune',mono:'Voice',legato:'Legato',bend:'Bend range',porta:'Glide',portaTime:'Glide time',cutoff:'Brightness',reso:'Resonance',attack:'Attack',decay:'Decay',release:'Release',vibRate:'Vibrato rate',vibDepth:'Vibrato depth',vibDelay:'Vibrato delay',octave:'Octave',velSens:'Velocity',chorus:'Chorus',reverb:'Reverb',outAssign:'Output',voiceMode:'Voice assign',bendMode:'Bend mode',unison:'Unison',followMfx:"Use tone's own effect",scaleType:'Scale',scaleKey:'Scale key',...Object.fromEntries(NOTE12.map((n,i)=>['scale'+i,'Scale tune '+n])),rxPCt:'Receive prog change',rxBankT:'Receive bank select',rxBend:'Receive pitch bend',rxPolyAft:'Receive poly aftertouch',rxChAft:'Receive ch aftertouch',rxMod:'Receive modulation',rxVol:'Receive volume',rxPan:'Receive pan',rxExp:'Receive expression',rxHold:'Receive hold',velCurveT:'Velocity curve'},
  zone:{zOn:'Layer on/off',zArp:'Arpeggio',zLo:'Lowest key',zHi:'Highest key',zFadeLo:'Fade low',zFadeHi:'Fade high',zVLoS:'Velocity low',zVHiS:'Velocity high',zVFadeLo:'Velocity fade low',zVFadeHi:'Velocity fade high',zRibPos:'Ribbon slide',zRibPr:'Ribbon press',zMod:'Modulation bar',zPedal:'Pedal',zKnob:'Assignable knob',zAft:'Aftertouch',zExtVol:'Volume knob',...nBtn('zBtn',i=>btnName(i)),zTx:'MIDI out',zTxCh:'MIDI out channel',zMkMSB:'MIDI out bank MSB',zMkLSB:'MIDI out bank LSB',zMkPC:'MIDI out program',zMkVol:'MIDI out volume'},
  eq:{leqIn:'Input gain',leqLoG:'Low gain',leqMidG:'Mid gain',leqHiG:'High gain',leqLoF:'Low frequency',leqMidF:'Mid frequency',leqHiF:'High frequency',leqQ:'Mid width',leqSw:'On/off'},
  fx:{mfxType:'Type',mfxSw:'On/off',mfxCho:'Chorus send',mfxRev:'Reverb send',...Object.fromEntries(range(1,4,i=>i).flatMap(i=>[['mfxSrc'+i,`Control ${i} source`],['mfxSens'+i,`Control ${i} sens`],['mfxAsgn'+i,`Control ${i} target`]]))},
  arp:{arpSw:'On/off',arpHold:'Hold',arpMotif:'Pattern',arpDur:'Gate time',arpVel:'Velocity',arpOct:'Octave range',arpShuf:'Shuffle',arpShufRes:'Shuffle on every',arpGrid:'Note length'},
  voc:{vSw:'On/off',vLevel:'Output',vEnv:'Envelope',vCarrier:'Synth level',vSens:'Mic sens',vMix:'Voice mix',vHpf:'Clarity'},
  cho:{choSw:'On/off',choType:'Type',choLevel:'Level',choRevSend:'Send to reverb'}, rev:{revSw:'On/off',revType:'Type',revLevel:'Level'},
  sys:{mTune:'Master tune',mKey:'Key shift',scaleSw:'Scale tune',pcCh:'Program change ch',basicCh:'Basic channel',remoteKb:'Remote keyboard',ctlSrcSel:'Control source',ctlSrc1:'Control 1',ctlSrc2:'Control 2',ctlSrc3:'Control 3',ctlSrc4:'Control 4',sTempo:'System tempo',tempoSrc:'Tempo from',rxPC:'Receive prog change',rxBank:'Receive bank select',nsSw:'Noise suppressor',nsThr:'Noise suppressor threshold',nsRel:'Noise suppressor release'},
  ctl:{txPC:'Send prog change',txBank:'Send bank select',vel:'Velocity',velCurve:'Velocity curve',velOfs:'Velocity curve offset',...nBtn('btn',i=>btnName(i)),...nBtn('btnMode',i=>`${btnName(i)} mode`),modFn:'Modulation bar',ribPosFn:'Ribbon slide',ribPrFn:'Ribbon press',knobFn:'Assignable knob',pedalFn:'Pedal',pedalPol:'Pedal polarity'},
  meq:{eqSw:'On/off',eqIn:'Input gain',...Object.fromEntries([['Lo','Low'],['M1','Mid 1'],['M2','Mid 2'],['M3','Mid 3'],['Hi','High']].flatMap(([k,n])=>[[`eq${k}G`,n+' gain'],[`eq${k}F`,n+' frequency'],...(k[0]==='M'?[[`eq${k}Q`,n+' Q']]:[])]))},
  comp:{cSw:'On/off',cSplitLo:'Low / mid split',cSplitHi:'Mid / high split',...Object.fromEntries([['Lo','Low'],['Mid','Mid'],['Hi','High']].flatMap(([b,n])=>[['cThr','threshold'],['cRat','ratio'],['cAtk','attack'],['cRel','release'],['cKnee','knee'],['cGain','output gain']].map(([k,l])=>[k+b,`${n} ${l}`])))},
};
// Where an address lives: [kind, place, block start]
function undoPlace(a){
  if(isSysAddr(a)){ const b=(a>>7)&127, base=a&~127; return [['sys','ctl','cho','rev','meq','comp'][b], ['Global','Global','Global chorus/delay','Global reverb','Master EQ','Master compressor'][b], base]; }
  const r=a-TEMP, b=r>>7, base=TEMP+(b<<7);
  if(b===0) return ['common','Program',base];
  if(b>=0x10&&b<=0x14) return ['tone','Layer '+(b-0x0F),base];
  if(b>=0x20&&b<=0x24) return ['eq',`Layer ${b-0x1F} EQ`,base];
  if(b>=0x30&&b<=0x37){ const k=(b-0x30)>>1; return ['fx',`Layer ${k+1} effect`,PMFX(k)]; }
  if(b>=0x40&&b<=0x44) return ['zone','Layer '+(b-0x3F),base];
  if(b===0x50||b===0x51) return ['fx','Insert effect',PIFX];
  return {0x52:['cho','Chorus/delay',base],0x53:['rev','Reverb',base],0x54:['arp','Arpeggio',base],0x55:['voc','Vocoder',base]}[b] || ['','Program',base];
}
function describeRun(r){
  const [kind,place,base]=undoPlace(r.a), off=r.a-base, nib=b=>b.reduce((v,x)=>(v<<4)|(x&15),0);
  const out=(name,f)=>({place,name,old:String(f(r.old)),now:String(f(r.now))});
  if(kind==='common' && off<16) return out('Name',b=>`"${String.fromCharCode(...b).trim()}"`);
  if(kind==='fx' && off>=0x10){ const ps=MFX_TYPES[Math.min(90,get(base,'mfxType'))][1], p=ps[(off-0x10)>>2]; if(!p) return {place,name:'Setting'};
    const inf=specInfo(p[1]); return out(p[0],b=>{ const v=nib(b)-32768; return inf.opts? (inf.opts[v]??v) : inf.fmt(v); }); }
  if((kind==='cho'&&off>=4)||(kind==='rev'&&off>=3)){ const c=kind==='cho', n=((off-(c?4:3))>>2)+1; const nm=((c?CHO_PARAMS:REV_PARAMS)[get(base,c?'choType':'revType')]||[])[n-1]; return out(nm||'Parameter '+n,b=>nib(b)-32768); }
  const names=UNDO_NAMES[kind]||{}, key=Object.keys(names).find(k=>P[k].o===off); if(!key) return {place,name:'Setting'};
  const p=P[key]; return out(names[key], b=>{ const v=p.nib? nib(b) : b[0];
    if(/^z(Lo|Hi)$/.test(key)) return noteName(v); if(/^mfxAsgn/.test(key)) return ((MFX_ASSIGN[Math.min(90,get(base,'mfxType'))]||[])[v]) ?? (v? 'Target '+v : 'Off');
    if(p.opts) return p.opts[v]??v; if(p.fmt) return p.fmt(v); return p.min!=null || key==='pLevel' || key==='pTempo' ? v : v?'On':'Off'; });
}
// What an undo or redo did, as up to two {what, change} lines.
function describeEntry(e, to){
  const line=(what,o,n)=>({what, change: o==null? '' : to==='old'? `${n} → ${o}` : `${o} → ${n}`});
  if(e.meta) return [line(e.meta.what,e.meta.old,e.meta.now)];
  const seen=new Map(); for(const r of e){ const d=describeRun(r); const what=(e.live?'Pad':d.place)+' · '+d.name; if(!seen.has(what)) seen.set(what,line(what,d.old,d.now)); }
  const all=[...seen.values()]; return all.length>2? [all[0],{what:`and ${all.length-1} more changes`,change:''}] : all;
}
let bubbleT; function undoBubble(verb, lines, btn){
  const b=$('undoBubble'); b.innerHTML=''; lines.forEach((l,i)=>b.append(el('b',{},(i?'':verb+': ')+l.what), ...(l.change?[el('span',{class:'ub'},l.change)]:[])));
  const r=btn.getBoundingClientRect(), mid=r.left+r.width/2, w=b.offsetWidth, x=Math.max(12,Math.min(innerWidth-w-12,mid-w/2));
  b.style.left=x+'px'; b.style.top=(r.bottom+10)+'px'; b.style.setProperty('--tip',(mid-x)+'px');
  b.classList.add('show'); clearTimeout(bubbleT); bubbleT=setTimeout(()=>b.classList.remove('show'),2800);
}
function updateUndo(){ if($('btnUndo')){ $('btnUndo').disabled=!hist.length; $('btnRedo').disabled=!redoHist.length; } if($('btnAB')) { $('btnAB').disabled=!dirty.size && !comparing; $('btnAB').classList.toggle('on',comparing); } }

// A/B compare: temporarily send the saved values to the keytar so you can hear the difference.
let comparing=false;
function dirtyRuns(src){ const addrs=[...dirty].sort((a,b)=>a-b); const runs=[]; for(const a of addrs){ const v=src(a); const r=runs[runs.length-1]; if(r && a===r.a+r.d.length) r.d.push(v); else runs.push({a,d:[v]}); } return runs; }
function startCompare(){ if(!dirty.size) return; stopSolo(); comparing=true; for(const r of dirtyRuns(a=>orig.get(a)??mem.get(a))) sendRaw(dt1Msg(r.a,r.d)); $('dirty').textContent='Hearing the saved version'; updateUndo(); }
function stopCompare(){ if(!comparing) return; comparing=false; for(const r of dirtyRuns(a=>mem.get(a))) sendRaw(dt1Msg(r.a,r.d)); updateDirty(); updateUndo(); }

// Solo: play one layer by itself. Only the keytar hears about it, so it is never an edit and never saved.
let solo=null;
const sendLayerOn = f => { for(let i=0;i<5;i++) sendRaw(dt1Msg(ZONE(i)+P.zOn.o,[f(i)?1:0])); };
function startSolo(i){ if(comparing) stopCompare(); solo=i; sendLayerOn(k=>k===i); drawSolo(); toast(`Only layer ${i+1} is playing. Tap Solo again to hear them all.`); }
function stopSolo(){ if(solo==null) return; solo=null; sendLayerOn(k=>get(ZONE(k),'zOn')); drawSolo(); }
function drawSolo(){ document.querySelectorAll('.solo').forEach(b=>{ const on=+b.dataset.l===solo; b.classList.toggle('on',on); b.setAttribute('aria-pressed',String(on)); }); }
function soloBtn(i){ return el('button',{class:'solo'+(solo===i?' on':''),'data-l':i,style:{'--lc':`var(${LAYER_COLORS[i]})`},'aria-pressed':String(solo===i),title:'Hear only this layer. Not saved.',onclick:()=>solo===i? stopSolo() : startSolo(i)},'Solo'); }

// Copy one layer's settings onto another layer of the same program.
function copyLayer(from, to){
  stopSolo();
  histGroup(()=>{
    const cp=(sa,da,n)=>{ const b=[]; for(let i=0;i<n;i++) b.push(mem.get(sa+i)??0); write(da,b); markDirty(da,n); };
    cp(PTONE(from),PTONE(to),0x37); cp(ZONE(from),ZONE(to),0x22); cp(PEQ(from),PEQ(to),9);
    if(from<4 && to<4) cp(PMFX(from),PMFX(to),MFX_SIZE);
    const vr=mem.get(COMMON+P['pVR'+(from+1)].o); if(vr!=null) set(COMMON,'pVR'+(to+1),vr);
  }, {what:`Copy layer ${from+1} to layer ${to+1}`});
  setTimeout(()=>request(TTONE_NAME(to),12).then(()=>render()),250);
  toast(`Layer ${from+1} copied to layer ${to+1}`); render();
}

/* ===================== TOOLS: file helpers ===================== */
const toHex = arr => arr.map(b=>b.toString(16).padStart(2,'0')).join('');
const fromHex = s => (s.match(/../g)||[]).map(h=>parseInt(h,16));
const offKey = o => hex(toBytes(o).slice(1));
const keyOff = k => { const [a,b,c]=k.split(' ').map(h=>parseInt(h,16)); return A(0,a,b,c); };
function saveTextFile(name, text){
  try{ if(IOS && window.webkit && window.webkit.messageHandlers.saveFile){ window.webkit.messageHandlers.saveFile.postMessage({name, text}); return; } }catch(e){}
  const url=URL.createObjectURL(new Blob([text],{type:'application/json'}));
  const a=el('a',{href:url,download:name}); document.body.append(a); a.click(); a.remove(); setTimeout(()=>URL.revokeObjectURL(url),5000);
}
function pickFile(){ return new Promise(res=>{ const i=el('input',{type:'file',accept:'.json,application/json'}); i.onchange=()=>{ const f=i.files[0]; if(!f) return res(null); const r=new FileReader(); r.onload=()=>res(r.result); r.readAsText(f); }; i.click(); }); }
async function copyText(s){ try{ await navigator.clipboard.writeText(s); toast('Copied'); }catch(e){ const t=el('textarea',{style:{position:'fixed',opacity:0}}); t.value=s; document.body.append(t); t.select(); document.execCommand('copy'); t.remove(); toast('Copied'); } }
const stamp = () => { const d=new Date(), p=n=>String(n).padStart(2,'0'); return `${d.getFullYear()}-${p(d.getMonth()+1)}-${p(d.getDate())} ${p(d.getHours())}${p(d.getMinutes())}`; };

/* ===================== TOOLS: backup & restore ===================== */
let backupJob=null;  // {done,total,cancel}
async function readBlocks(base, blocks){
  const out={};
  for(const [o,n,maybe] of blocks){
    while(userBusy) await sleep(40);
    if(maybe && readBlocks.miss>2) continue;
    const a=base+o; let ok=await request(a,n,800); if(!ok && !maybe) ok=await request(a,n,1500);
    if(maybe) readBlocks.miss=ok? 0 : (readBlocks.miss||0)+1;
    if(!ok){ if(maybe) continue; return null; }
    const b=[]; for(let i=0;i<n;i++){ b.push(mem.get(a+i)??0); if(base!==TEMP && base!==SYS) mem.delete(a+i); } out[offKey(o)]=toHex(b);
  }
  return out;
}
async function backupAll(){
  if(!connected || backupJob) return;
  if(namesBusy) return toast('Still reading program names. Try again in a moment.');
  const job=backupJob={done:0,total:577,cancel:false,failed:[]}; namesBusy=true; renderTools();
  const data={format:'edge-editor-backup',version:1,created:new Date().toISOString(),source:demo?'simulated keytar':(inPort?inPort.name:'AX-Edge'),modelId:hex(MODEL()),programs:[],system:null,tones:[],lists:{favs:[...favs],sets}};
  try{
    data.system = await readBlocks(SYS, SYS_BLOCKS); job.done++;
    for(let n=0;n<320 && !job.cancel;n++){
      const blocks=await readBlocks(userProg(n), PROG_BLOCKS);
      if(blocks){ const nm=String.fromCharCode(...fromHex(blocks['00 00 00']).slice(0,16)).trimEnd(); progNames[n]=nm; data.programs.push({n, number:progLabel(n), name:nm, blocks}); }
      else job.failed.push(progLabel(n));
      job.done++; if(n%4===3) renderTools();
    }
    // user tones; empty slots are left out
    UT(); let miss=0; for(let n=0;n<256 && !job.cancel;n++){
      const head=await readBlocks(userTone(n), [T_BLOCKS[0]]), nm=head && blockName(head); if(head) setUT(n,nm,fromHex(head[offKey(0)])[16]);
      const blocks=head && !isInitTone(nm)? await readBlocks(userTone(n), T_BLOCKS) : null;
      if(blocks) data.tones.push({n,name:nm,blocks}); else if(!head || !isInitTone(nm)){ job.failed.push('U'+(n+1)); if(!head && ++miss>2) break; }
      job.done++; if(n%8===7) renderTools();
    }
  } finally { namesBusy=false; backupJob=null; saveNames(); renderList(); }
  if(job.cancel){ toast('Backup cancelled'); renderTools(); return; }
  const text=JSON.stringify(data);
  try{ localStorage.lastBackup=text; }catch(e){ localStorage.removeItem('lastBackup'); log('Could not keep a copy of the backup in the browser: '+e.message); }
  if(!demo) localStorage.realBackup='1';
  localStorage.lastBackupInfo=JSON.stringify({when:Date.now(), programs:data.programs.length, tones:data.tones.length, failed:job.failed.length, demo});
  saveTextFile(`AX-Edge backup ${stamp()}.json`, text);
  toast(job.failed.length? `Backup saved, but ${job.failed.length} items did not answer` : 'Backup saved');
  renderTools();
}
function parseBackup(text){
  let d; try{ d=JSON.parse(text); }catch(e){ return null; }
  if(!d || d.format!=='edge-editor-backup' || !Array.isArray(d.programs)) return null; return d;
}
function blocksToRuns(blocks){ return Object.entries(blocks).map(([k,h])=>({o:keyOff(k), d:fromHex(h)})); }
async function restoreBackup(d, what){
  if(!connected || backupJob) return;
  const progs = what==='all'||what==='programs'? d.programs : [], doSys = (what==='all'||what==='system') && d.system, tones = what==='all'||what==='tones'? d.tones||[] : [];
  const parts=[progs.length? progs.length===1?'1 program':`${progs.length} programs` : '', tones.length? tones.length===1?'1 user tone':`${tones.length} user tones` : '', doSys? 'the global settings' : ''].filter(Boolean).map(x=>t_(x)).join(', ');
  if(!ask_(`This overwrites ${parts} on the keytar with the backup from ${new Date(d.created).toLocaleString()}. It can't be undone unless you have another backup. Continue?`)) return;
  const job=backupJob={done:0,total:progs.length+tones.length+(doSys?1:0),cancel:false,failed:[],restoring:true}; namesBusy=true; renderTools();
  try{
    if(doSys){ for(const r of blocksToRuns(d.system)) sendRaw(dt1Msg(SYS+r.o,r.d),true); await sleep(200); job.done++; }
    for(const p of tones){ if(job.cancel) break; if(!await writeBlocks(userTone(p.n),p.blocks,toneMask)) job.failed.push('U'+(p.n+1)); setUT(p.n,p.name,fromHex(p.blocks[offKey(0)])[16]); job.done++; if(job.done%4===0) renderTools(); }
    for(const p of progs){ if(job.cancel) break;
      if(!await writeBlocks(userProg(p.n),p.blocks)) job.failed.push(progLabel(p.n));
      progNames[p.n]=p.name; job.done++; if(job.done%4===0) renderTools();
    }
    while(outQ.length) await sleep(20);
  } finally { namesBusy=false; backupJob=null; saveNames(); renderList(); }
  if(what==='all' && d.lists && !job.cancel){ favs=new Set([...favs,...d.lists.favs||[]]); localStorage.favs=JSON.stringify([...favs]); for(const s of d.lists.sets||[]) if(!sets.some(x=>x.id===s.id)) sets.push(s); saveSets(); renderList(); }
  log(`Restored ${job.done} item(s) from backup ${d.created}`);
  // the temporary program still holds the old sound: reload the current program from memory
  if(curProg!=null && (tones.length || progs.some(p=>p.n===curProg))){ dirty.clear(); await selectProgram(curProg); }
  if(doSys && sysTab==='system') loadSystem();
  if(doSys){ hist.length=0; redoHist.length=0; updateUndo(); }  // older undo steps would overwrite the restored settings
  if(job.failed.length) log('Not confirmed: '+job.failed.join(', '));
  toast(job.cancel? 'Restore stopped part-way' : job.failed.length? `Restore finished, but ${job.failed.length} items could not be confirmed` : 'Restore finished'); renderTools();
}
// One program, loaded into the editor (not saved yet), so you can listen first.
function loadIntoEditor(p){
  if(curProg==null) return; stopSolo();
  histGroup(()=>{ for(const r of blocksToRuns(p.blocks)){ write(TEMP+r.o, r.d); markDirty(TEMP+r.o, r.d.length); } }, {what:`Load "${p.name}"`});
  setTimeout(async()=>{ for(let i=0;i<5;i++) await request(TTONE_NAME(i),12); render(); },300);
  render(); toast(`"${p.name}" loaded. Press Save to keep it in program ${progLabel(curProg)}.`);
}
async function exportProgram(){
  if(curProg==null) return;
  const blocks={}; for(const [o,n,maybe] of PROG_BLOCKS){ if(maybe && !mem.has(TEMP+o)) continue; const b=[]; for(let i=0;i<n;i++) b.push(mem.get(TEMP+o+i)??0); blocks[offKey(o)]=toHex(b); }
  const name=nameAt(COMMON)||'Program';
  const data={format:'edge-editor-backup',version:1,created:new Date().toISOString(),kind:'program',programs:[{n:curProg,number:progLabel(curProg),name,blocks}],system:null};
  saveTextFile(`${name.replace(/[^\w \-]/g,'').trim()||'Program'}.json`, JSON.stringify(data,null,1));
}
// Keep what a program held before each save, so the last save can be taken back.
function rememberBeforeSave(){
  if(curProg==null) return;
  const runs=dirtyRuns(a=>orig.get(a)??mem.get(a)).map(r=>({o:r.a-TEMP,d:r.d}));
  try{ localStorage.lastSave=JSON.stringify({n:curProg,when:Date.now(),name:progNames[curProg]||'',runs}); }catch(e){}
}
async function undoLastSave(){
  let s; try{ s=JSON.parse(localStorage.lastSave||'null'); }catch(e){} if(!s||!connected) return;
  if(!ask_(`Put program ${progLabel(s.n)} back the way it was before your last save (${new Date(s.when).toLocaleTimeString()})?`)) return;
  for(const r of s.runs) sendRaw(dt1Msg(userProg(s.n)+r.o, r.d));
  await sleep(200); localStorage.removeItem('lastSave');
  if(s.name) { progNames[s.n]=s.name; saveNames(); renderList(); }
  if(curProg===s.n){ dirty.clear(); await selectProgram(s.n); }
  toast(`Program ${progLabel(s.n)} restored`); renderTools();
}

/* ===================== TOOLS: connection doctor ===================== */
let doctorOut=null, doctorBusy=false;
async function runDoctor(){
  if(doctorBusy) return; doctorBusy=true; const R=[]; doctorOut=R; renderTools();
  const add=(st,t,fix,act)=>{ R.push({st,t,fix,act}); renderTools(); };
  try{
    if(demo) add('ok','Using the simulated keytar (demo mode).');
    else {
      if(!navigator.requestMIDIAccess){ add('bad','This browser has no Web MIDI.','Open the editor in Google Chrome or Microsoft Edge.'); return; }
      if(!midi){ try{ midi=await navigator.requestMIDIAccess({sysex:true}); add('ok','MIDI access allowed (with SysEx).'); fillPorts(true); }catch(e){ add('bad','MIDI access was blocked.','Click the icon at the right of the address bar, allow MIDI devices, then reload the page.'); return; } }
      else add('ok','MIDI access allowed (with SysEx).');
      const ins=portList(midi.inputs), outs=portList(midi.outputs), isAx=p=>/ax.?edge/i.test(p.name);
      if(!ins.length && !outs.length) { add('bad','No MIDI devices at all.','Check the USB cable and that the keytar is on. Try another USB port or cable (some are charge-only). For Bluetooth, pair it in Audio MIDI Setup › MIDI Studio › Bluetooth first.'); return; }
      add(ins.some(isAx)&&outs.some(isAx)?'ok':'warn', `MIDI ports: ${ins.map(p=>p.name).join(', ')||'no inputs'} / ${outs.map(p=>p.name).join(', ')||'no outputs'}.`, ins.some(isAx)?null:'No port is named AX-Edge. If the keytar shows up under another name, pick it in the Connection settings above.');
      if(!inPort||!outPort){ add('bad','No input/output port chosen for the keytar.','Pick the AX-Edge ports in the Connection settings above.'); return; }
      add('ok',`Using input "${inPort.name}" and output "${outPort.name}".`);
      if(/blue|ble/i.test(inPort.name)) add('warn','This looks like a Bluetooth connection.','Bluetooth MIDI works but is slower: backups take longer. USB is best for big jobs.');
    }
    identity=null; sendRaw([0xF0,0x7E,0x7F,0x06,0x01,0xF7]); await sleep(500);
    if(identity) add('ok',`The keytar answered the identity request (Roland, device ID ${identity.dev+1}).`);
    else add('warn','No answer to the MIDI identity request.','Not a problem by itself if the next check passes.');
    let t0=performance.now(), ok=await request(SETUP,3,800), ml=modelLen;
    if(!ok){ modelLen=ml===4?3:4; ok=await request(SETUP,3,800); if(ok){ localStorage.modelLen=modelLen; $('selModel').value=modelLen; } else modelLen=ml; }
    if(!ok){ add('bad','The keytar does not answer editor (SysEx) requests.','Check Device ID in the Connection settings (default 17). Make sure no other app (Roland\'s editor, a DAW) is holding the port. Turn the keytar off and on.'); return; }
    add('ok',`The keytar answers editor requests (model ID ${hex(MODEL())}, device ID ${devId+1}).`);
    const times=[]; for(let i=0;i<5;i++){ t0=performance.now(); await request(COMMON,16); times.push(performance.now()-t0); }
    const avg=Math.round(times.reduce((a,b)=>a+b,0)/times.length);
    add(avg<120?'ok':'warn',`Round trip: about ${avg} ms per request.`, avg<120?null:'A bit slow. Bluetooth or a USB hub can cause this; editing still works.');
    if(!connected){ add('warn','Connection works, but the editor has not finished connecting.','Press Connect again.', ['Connect', ()=>{ $('toolsModal').classList.remove('show'); handshake(); }]); }
    await request(SYS_COMMON,0x16);
    const rxPC=get(SYS_COMMON,'rxPC'), rxBank=get(SYS_COMMON,'rxBank'), pcCh=get(SYS_COMMON,'pcCh');
    add(pcCh<16?'ok':'warn', `Program change channel on the keytar: ${pcCh<16?'Ch '+(pcCh+1):'Off'}.`, pcCh<16?null:'With it Off, Bank Select + Program Change and MIDI Link cannot switch programs.');
    if(rxPC && rxBank) add('ok','The keytar accepts program change and bank select.');
    else add('warn',`The keytar ignores ${!rxPC&&!rxBank?'program change and bank select':!rxPC?'program change':'bank select'}.`,'The editor still switches programs over SysEx, but MIDI Link and "Bank Select + Program Change" mode need these on.', ['Turn them on', async()=>{ set(SYS_COMMON,'rxPC',1); set(SYS_COMMON,'rxBank',1); await sleep(200); runDoctor(); }]);
    if($('selPcMode').value==='pc' && pcCh<16 && +$('selPcCh').value!==pcCh) add('warn',`The editor sends program changes on Ch ${+$('selPcCh').value+1}, but the keytar listens on Ch ${pcCh+1}.`,null,[`Use Ch ${pcCh+1}`, ()=>{ $('selPcCh').value=pcCh; localStorage.pcCh=pcCh; runDoctor(); }]);
    add('ok','All checks done.');
  } finally { doctorBusy=false; renderTools(); }
}
const doctorText = () => (doctorOut||[]).map(r=>({ok:'OK  ',warn:'WARN',bad:'FAIL'}[r.st]+'  '+r.t+(r.fix?'\n      '+r.fix:''))).join('\n');

/* ===================== TOOLS: modal ===================== */
let toolTab = 'options', logFilter='all', logPaused=false;
// Options comes first and is what Tools opens with. The tab stays as you left it until the app is closed.
const TOOL_TABS=[['options','Options'],['conn','Connection'],['learn','Tips'],['backup','Backup'],['tones','Import tones'],['log','MIDI log']];
function openTools(tab){ if(tab) toolTab=tab; $('toolsModal').classList.add('show'); renderTools(); }
function renderTools(){
  if(!$('toolsModal').classList.contains('show')) return;
  $('toolTabs').replaceWith(Object.assign(subtabs(TOOL_TABS, toolTab, k=>{ toolTab=k; renderTools(); }),{id:'toolTabs'}));
  document.querySelectorAll('#toolsModal .tpane').forEach(p=>p.style.display = p.dataset.p===toolTab?'':'none');
  if(toolTab==='conn') renderDoctor();
  if(toolTab==='learn') renderLearn();
  if(toolTab==='backup') renderBackup();
  if(toolTab==='tones') renderToneImport(true);
  if(toolTab==='options') renderOptions();
  if(toolTab==='log') renderLog();
}
/* ===================== TOOLS: tutorials ===================== */
// Facts come from Roland's Owner's Manual and Parameter Guide. {P} is the name of the program tab in this layout.
const neckGo = (label,id) => [label, ()=>jumpTo('system','ctl',`#sysView [data-hw=${id}]`)];
const progTab = () => tourPhone()? 'Sound' : 'Program';
const TUTORIALS = [
  ['Using this app'],
  ['Shortcuts worth knowing', `<dl><dt>Fine steps</dt><dd>Tap the number beside a slider for − and + buttons. Hold one down to keep moving. On Play you can also type a value there.</dd>
    <dt>Solo</dt><dd>Plays one layer by itself while you work on it. It is never saved.</dd>
    <dt>A/B</dt><dd>Switches between your edits and the saved version, so you can compare them.</dd>
    <dt>Favorites</dt><dd>Tap the star beside a program's name. In the program list, open Favorites to make the ‹ › arrows step through only those.</dd>
    <dt>Stuck note</dt><dd>Stop all notes is on the Play screen and in Tools › Connection.</dd></dl>`, ['Open the layers', ()=>jumpTo('program','layers')]],
  ['Controls on the neck'],
  ['Buttons S1 to S7', `<p>Seven buttons on the neck are numbered S1 to S7. This is what they do unless you change them:</p>
    <dl><dt>S1</dt><dd><b>Portamento.</b> Notes glide into each other. Press for on, press again for off.</dd>
    <dt>S2</dt><dd><b>Hold.</b> Notes keep ringing while you hold it down, like a piano's sustain pedal.</dd>
    <dt>S3</dt><dd><b>Unison.</b> Thickens layer 1 by stacking slightly detuned copies of it.</dd>
    <dt>S4, S5</dt><dd><b>Octave − and +.</b> Up to 3 octaves each way. Press both together to go back to normal.</dd>
    <dt>S6, S7</dt><dd><b>Program − and +.</b> Previous or next program. With Favorite on, they step through your favorites instead.</dd></dl>
    <p>S1 to S3 are on the back of the neck, under your fingers. S4 to S7 are on the front.</p>`, neckGo('See the button settings','btn1')],
  ['Modulation bar and ribbon', `<dl><dt>Bar</dt><dd>The raised bar. Press it down, harder for more. It normally adds vibrato.</dd>
    <dt>Ribbon</dt><dd>The flat strip beside the bar. It senses two things: <b>sliding</b> left or right, which normally bends the pitch, and <b>pressing</b> harder, which normally adds vibrato.</dd></dl>
    <p>The two ribbon movements have separate settings. If you bend by accident when you only want to press, set <b>Slide sideways</b> to Off.</p>`, neckGo('See the bar and ribbon settings','mod')],
  ['Knob and pedal', `<p>The <b>Assignable Control</b> knob is on the edge of the neck, beside Master Volume. You choose what it does. A common choice is Cutoff (CC74), which makes the sound darker.</p>
    <p>The knob doesn't spring back. If a program sounds dull or odd, check whether the knob was left turned up, and turn it back to 0.</p>
    <p>A <b>pedal</b> plugged into the PEDAL jack can do the same jobs. If it works backwards, switch its polarity.</p>`, neckGo('See the knob setting','knob'), neckGo('See the pedal setting','pedal')],
  ['Change what a control does', `<ol><li>Open <b>Global › Controllers</b> and tap the control in the drawing.</li><li>Pick a function from its menu.</li><li>For a button, also pick how it behaves. <b>Latch</b> switches on with one press and off with the next. <b>Momentary</b> is on only while you hold it.</li><li>Play and try it. If it isn't right, undo is at the top of the screen.</li></ol>
    <p>Names with a CC number, such as Cutoff (CC74), are standard MIDI controls. The others, such as Tap tempo or Chorus on/off, are built into the keytar.</p>`, ['Open Global controllers', ()=>jumpTo('system','ctl')]],
  ['One program, or every program', `<p>Each control can take its function from one of two places:</p>
    <dl><dt>System</dt><dd>The setting in <b>Global › Controllers</b>, shared by every program that uses it.</dd><dt>This program</dt><dd>A setting stored in the program, used only while that program is selected.</dd></dl>
    <p>You pick with the switch on each card in <b>{P} › Controllers</b>. If you change a control in Global and nothing happens, the current program is probably using its own.</p>`, ['Open this program\'s controllers', ()=>jumpTo('program','ctl')]],
  ['When a control does nothing', `<p>Check these in order:</p>
    <ol><li><b>Its function.</b> It may be set to Off.</li><li><b>Where the function comes from.</b> The program may be using its own setting instead of the Global one.</li><li><b>Which layers respond.</b> Each layer can ignore each control. Lit squares mean the layer reacts.</li><li><b>The sound itself.</b> Some tones have little or no response to a given control. Try another program to compare.</li></ol>`, ['See which layers respond', ()=>jumpTo('program','ctl','#pane-ctl .matrix')]],
  ['How the keytar works'],
  ['Programs, layers and tones', `<dl><dt>Tone</dt><dd>A single sound, such as one saw lead.</dd><dt>Layer</dt><dd>A slot that plays one tone, with its own level, pan and key range. Roland's manual calls it a part.</dd><dt>Program</dt><dd>All the layers together, plus effects, arpeggio and controller settings. This is what you pick on the keytar.</dd></dl>
    <p>There are 320 programs: ten categories of 32.</p>`, ['Open the layers', ()=>jumpTo('program','layers')]],
  ['Make your own tones', `<ol><li>Open <b>More</b> on a layer and press <b>Edit tone…</b></li><li>A tone mixes up to four <b>partials</b>. Pick one, choose its wave, then shape it with Filter and Level. You hear every change right away.</li><li>Press <b>Save</b> and choose a slot. The keytar has 256 for your own tones.</li><li>Save the program too, so the layer keeps using the new tone.</li></ol>
    <p>Your tones are under <b>User tones</b> in the tone list. You can also import tones made in Roland's ZENOLOGY there (.svz and .bin files).</p>`, ['Open the layers', ()=>jumpTo('program','layers')]],
  ['Rearrange programs, make set lists', `<dl><dt>Arrange</dt><dd>The button with two arrows above the program list lets you swap, copy or move programs. Nothing is written until you press Write to keytar, and you can undo it afterwards.</dd>
    <dt>Set lists</dt><dd>In the program list, open Favorites and pick New set list… from the menu. Add programs in the order you play them, then let the ‹ › arrows step through them.</dd></dl>`, ['Open the program list', ()=>{ $('toolsModal').classList.remove('show'); document.body.classList.add('drawer'); }]],
  ['What gets saved, and where', `<p><b>Program changes</b> are heard right away but are lost when you switch programs or turn the keytar off, unless you press <b>Save</b>. Saving replaces what was in that program.</p>
    <p><b>Global changes</b> also apply right away, and Save doesn't cover them. To keep them after a restart, use the keytar's own buttons:</p>
    <ol><li>Press MENU/WRITE, choose SYSTEM and press ENTER.</li><li>Hold SHIFT and press MENU/WRITE.</li><li>Press ENTER to confirm.</li></ol>
    <p>For chorus, reverb, master EQ and compressor, choose SYSTEM EFFECT in step 1 instead.</p>`, ['Open Backup', ()=>openTools('backup')]],
  ['Connect by USB or Bluetooth', `<dl><dt>USB</dt><dd>Use the USB COMPUTER port. No driver is needed. It's the faster choice for backups.</dd>
    <dt>Bluetooth</dt><dd>On the keytar, press MENU/WRITE, choose SYSTEM, and set Bluetooth to ON. Then pair from inside the app, not from your phone's Bluetooth settings.</dd></dl>
    <p>Both carry MIDI only, not sound. To hear the keytar you still need headphones, an amp or a mixer.</p>`, ['Open Connection', ()=>openTools('conn')]],
  ['Use it with other MIDI gear', `<ul><li><b>Layer channels.</b> Layers 1 to 4 use four channels in a row, starting at the Basic channel. If that is 1, layer 1 is on channel 1, layer 2 on channel 2, and so on.</li>
    <li><b>Switching programs from another device.</b> The keytar listens on its Program change channel. Set it to Off to ignore them.</li>
    <li><b>Playing another synth.</b> In {P} › Layer setup, open MIDI out for a layer and set Send to MKB (master keyboard). That layer then controls the other device, with its own channel, bank and program.</li></ul>`, ['Open MIDI settings', ()=>jumpTo('system','midi')], ['Open Layer setup', ()=>jumpTo('program','setup')]],
  ['Vocoder and microphone', `<ol><li>Plug a <b>dynamic</b> microphone into MIC INPUT on the keytar. Condenser microphones aren't supported.</li><li>Set the MIC INPUT volume knob to about the middle.</li><li>Pick a program from the Vocoder/Voice category. Names that start with “Voc:” are ready to use.</li><li>Hold keys and speak or sing. The keys set the pitch.</li></ol>
    <p>If it picks up the room around you, turn on the mic noise suppressor in Global › General.</p>`, ['Open Vocoder', ()=>jumpTo('program','voc')], ['Open noise suppressor', ()=>jumpTo('system','general')]],
  ['Handy buttons on the keytar', `<dl><dt>Lock</dt><dd>Hold LOCK until it lights. The panel buttons stop working so you can't change sounds by accident. The neck still works. Hold it again to unlock.</dd>
    <dt>Favorites</dt><dd>Hold FAVORITE ON and press 0 to 9 to store the current program. After that, turn FAVORITE on and press the number.</dd>
    <dt>Battery</dt><dd>Hold SHIFT and press FAVORITE BANK to see the charge.</dd>
    <dt>Auto Off</dt><dd>The keytar can turn itself off when you stop playing. Change that in MENU › SYSTEM › Auto Off.</dd></dl>`],
];
// Settings people look for, as: label on screen | other words for it | tab.page
const FINDABLE = `Master tune|pitch hz 440 tuning|system.general
Key shift|transpose semitones|system.general
System tempo|bpm speed|system.general
Tempo from|bpm|system.general
Scale tune|tuning temperament arabic|system.general
Mic noise suppressor|microphone gate feedback|system.general
Velocity curve|touch keyboard feel light heavy sensitivity|system.general
Master EQ|equalizer bass treble tone|system.master
Master compressor|loudness threshold ratio|system.master
Chorus / Delay|echo global shared|system.effects
Reverb|room hall space global shared|system.effects
Neck buttons S1–S7|assign button portamento hold unison octave|system.ctl
Modulation bar|vibrato assign|system.ctl
Ribbon|pitch bend slide assign|system.ctl
Assignable Control knob|knob cutoff assign|system.ctl
Pedal|sustain expression polarity foot|system.ctl
Basic channel|midi layer channel|system.midi
Program change ch|midi switch programs channel|system.midi
Receive prog change|midi switch programs|system.midi
Send prog change|midi switch programs|system.midi
Remote keyboard|external midi keyboard|system.midi
Control sources|cc matrix|system.midi
Brightness|cutoff filter tone|program.layers
Resonance|filter peak|program.layers
Attack|envelope fade in|program.layers
Decay|envelope|program.layers
Release|envelope tail|program.layers
Octave|pitch range|program.layers
Pan|left right stereo|program.layers
Glide|portamento slide|program.layers
Glide time|portamento speed|program.layers
Voice|mono poly legato|program.layers
Chorus|send layer|program.layers
Key range|split keyboard zone low high|program.layers
Legato|mono|program.layers
Unison|thicken detune|program.layers
Bend range|pitch bend ribbon semitones|program.layers
Transpose|semitones pitch|program.layers
Fine tune|detune cents|program.layers
Vib rate|vibrato speed|program.layers
Vib depth|vibrato amount|program.layers
Copy layer to|duplicate|program.layers
Edit tone…|partial oscillator wave filter envelope lfo synth sound design user tone|program.layers
Effects in this program|turn off delay echo fx|program.fx
Layer effect (MFX)|distortion phaser delay fx|program.fx
Insert effect (IFX)|fx|program.fx
Input gain|layer eq equalizer|program.eq
Arpeggio|arp pattern|program.arp
Pattern|arpeggio up down random|program.arp
Gate time|arpeggio note length|program.arp
Shuffle|arpeggio swing|program.arp
Which layers respond|controller ribbon bar aftertouch|program.ctl
Vocoder|robot voice mic|program.voc
Voice assign|polyphony|program.setup
Voice reserve|polyphony notes|program.setup
Key & velocity zone|split layer fade|program.setup
Receives|midi filter|program.setup
MIDI out (master keyboard)|external synth mkb|program.setup
Simple mode|easy beginner basic fewer big buttons sliders|tools.options
App language|translate english deutsch español français|tools.options
Look|theme dark light high contrast color|tools.options
Reduce motion|animation|tools.options
Keep the screen on|sleep awake dim|tools.options
Start on|open first screen|tools.options
Switching with unsaved changes|ask discard|tools.options
Arrows step through|favorites next previous|tools.options
Middle C is called|octave c3 c4|tools.options
Back up|backup file save all|tools.backup
Restore|backup load|tools.backup
Undo last save|revert|tools.backup
Export this program|share file|tools.backup
Import tones|zenology svz bin file user tones|tools.tones
Connection check|not working usb bluetooth|tools.conn
MIDI Link|follow preset pedal another device switch|tools.conn
Stop all notes|stuck hanging panic|tools.conn
Show the tour again|intro welcome help first|tools.learn`.split('\n').map(l=>{ const [label,words,at]=l.split('|'), [tab,sub]=at.split('.'); return {label,words,tab,sub}; });
if(document.documentElement.classList.contains('ios')) FINDABLE.push({label:'Bluetooth',words:'pair wireless connect',tab:'tools',sub:'conn'});
const placeName = f => ({program:progTab(),system:'Global',tools:'Tools'}[f.tab])+' › '+(f.tab==='tools'? TOOL_TABS : f.tab==='system'? SYS_SUBS_ALL : PROG_SUBS_ALL).find(t=>t[0]===f.sub)[1];
// The setting's own row on the page that is showing now.
function findRow(f){
  const root=f.tab==='tools'? document.querySelector(`.tpane[data-p=${f.sub}]`) : f.tab==='system'? $('sysView') : $('pane-'+f.sub), want=[f.label,t_(f.label)].map(x=>x.toLowerCase());
  const hit=[...root.querySelectorAll('.ctl > span:first-child,.sh,.hwhead b,.sec,summary,.optrow b,.copyrow > span,.voc .tag,button')].filter(e=>{ const t=e.textContent.trim().toLowerCase(); return want.some(w=>t===w || (e.tagName==='BUTTON' && t.startsWith(w+' ('))); }).find(e=>{ const l=e.closest('.layer,.lcard'); return !l || l.classList.contains('sel'); });
  if(!hit) return null; for(let d=hit.closest('details'); d; d=d.parentElement.closest('details')) d.open=true;
  return hit.closest('.hwrow,.ctl,.optrow,.row') || (hit.matches('.sh')? hit.closest('.scard') : hit);
}
async function goFind(f){
  if(f.tab==='tools'){ $('setSearch').value=''; findSettings(); openTools(f.sub); } else { if(!connected) return toast('Connect the keytar or start the demo first'); await jumpTo(f.tab,f.sub); }
  const r=findRow(f); if(r) flashRow(r);
}
function openTip(title){ openTools('learn'); $('setSearch').value=''; findSettings(); for(const d of document.querySelectorAll('.tut')) d.open = [title,t_(title)].includes(d.querySelector('summary').textContent); const t=document.querySelector('.tut[open]'); if(t) t.scrollIntoView({block:'start'}); }
function findSettings(){
  const words=$('setSearch').value.trim().toLowerCase().split(/\s+/).filter(Boolean), out=$('setHits'); out.innerHTML=''; $('learnBox').style.display=words.length?'none':''; if(!words.length) return;
  const score=(l,rest)=>{ l=l.toLowerCase(); if(!words.every(w=>(l+' '+rest).toLowerCase().includes(w))) return 0; return l.startsWith(words[0])?3: words.every(w=>l.includes(w))?2:1; };
  const plain=h=>h.replace(/<[^>]+>/g,' ');
  // on-screen words first, then the English ones, so both find a setting
  const hits=[...FINDABLE.map(f=>({s:Math.max(score(t_(f.label),f.label+' '+f.words+' '+t_(placeName(f))),score(f.label,f.words)),n:f.label,w:placeName(f),go:()=>goFind(f)})), ...TUTORIALS.filter(t=>t[1]).map(t=>({s:Math.max(score(t_(t[0]),plain(tH(t[1]))),score(t[0],plain(t[1])))*.9,n:t[0],w:'Tip',go:()=>openTip(t[0])}))].filter(h=>h.s).sort((a,b)=>b.s-a.s).slice(0,14);
  for(const h of hits) out.append(el('button',{class:'fhit',onclick:h.go}, el('b',{},h.n), el('small',{},h.w)));
  if(!hits.length) out.append(el('div',{class:'hint'},'Nothing matches. Try another word, such as “echo” or “tuning”.'));
}
$('setSearch').oninput=findSettings;
function renderLearn(){
  const box=$('learnBox'); if(box.childElementCount) return;
  const names=t=>t.replaceAll('{P}', t_(progTab()));
  for(const [title,html,...go] of TUTORIALS){
    if(!html){ box.append(el('div',{class:'sec tuth'},title.toUpperCase())); continue; }
    const body=el('div',{}); body.innerHTML=names(tH(html)); fixText(body);
    if(go.length) body.append(el('div',{class:'go'}, ...go.map(([n,f])=>el('button',{onclick:f},n))));
    box.append(el('details',{class:'tut'}, el('summary',{},title), body));
  }
}
// Leave Tools for the screen a tutorial talks about, and point out the setting.
async function jumpTo(tab, sub, target){
  if(!connected) return toast('Connect the keytar or start the demo first');
  $('toolsModal').classList.remove('show');
  if(opts.simple && tab!=='play'){ setOpt('simple',false); toast('Simple mode is off. It\'s in Tools › Options.'); }  // the setting isn't on the simple screens
  if(tab==='system'){ sysSub=sub; localStorage.sysSub=sub; } else { progSub=sub; localStorage.progSub=sub; render(); }
  await setTab(tab); $('main').scrollTop=0;
  const t=target && sysTab===tab && document.querySelector(target); if(t) flashRow(t.closest('.hwrow')||t);
}
/* ===================== TOOLS: options ===================== */
const native = m => { try{ window.webkit.messageHandlers.midi.postMessage(m); return true; }catch(e){ return false; } };
const lightQ = matchMedia('(prefers-color-scheme: light)');
let wakeSentinel=null;
async function keepAwake(tell){
  if(native({cmd:'awake',on:opts.awake})) return;
  if(!opts.awake){ if(wakeSentinel) wakeSentinel.release().catch(()=>{}); wakeSentinel=null; return; }
  if(wakeSentinel || document.hidden) return;
  try{ const w=await navigator.wakeLock.request('screen'); wakeSentinel=w; w.addEventListener('release',()=>{ if(wakeSentinel===w) wakeSentinel=null; }); if(!opts.awake) keepAwake(); }
  catch(e){ if(tell) toast('This browser can\'t keep the screen on here'); }
}
function applyOpts(){
  const h=document.documentElement; h.dataset.theme=themeOf(opts.theme); h.classList.toggle('calm',opts.calm); h.classList.toggle('simple',opts.simple);
  native({cmd:'theme',mode:opts.theme,light:h.dataset.theme==='light'});
}
function setOpt(k,v){
  opts[k]=v; localStorage.opts=JSON.stringify(opts); applyOpts();
  if(k==='awake') keepAwake(true);
  if(k==='simple'){ stopSolo(); if(connected) rerenderAll(); $('main').scrollTop=0; }
  if(k==='midC'){ buildKeyboard(); if(connected) rerenderAll(); }
  if(k==='step') renderList();
  if(k==='lang') applyLang();
  if(k==='vibrate' && v) haptic('light');
  renderOptions();
}
function renderOptions(){
  const box=$('optBox'), refocus=box.contains(document.activeElement)? document.activeElement.dataset.o : null; box.innerHTML='';
  const line=(name,hint,ctl)=>el('div',{class:'optrow'}, el('div',{}, el('b',{},name), hint?el('div',{class:'hint'},hint):null), ctl);
  const onoff=(k,name,hint)=>line(name,hint,el('button',{class:'toggle'+(opts[k]?' on':''),'data-o':k,'aria-label':name,'aria-pressed':String(!!opts[k]),onclick:()=>setOpt(k,!opts[k])}));
  const pick=(k,name,hint,list)=>{ const s=el('select',{'aria-label':name,'data-o':k}); list.forEach(([v,n])=>s.append(el('option',{value:v},n))); s.value=opts[k]; s.onchange=()=>setOpt(k, typeof OPT_DEF[k]==='number'? +s.value : s.value); return line(name,hint,s); };
  const themes=el('div',{class:'themes',role:'group','aria-label':'Theme'}, ...[['dark','Dark','#171a21','#f1f3f7','#ff5a36'],['light',lang==='en'?'Light':'Light theme','#ffffff','#14171d','#c93812'],['contrast','High contrast','#000000','#ffffff','#ffd60a'],['auto','Match device','linear-gradient(90deg,#fff 50%,#171a21 50%)','#14171d','#ff5a36']]
    .map(([k,n,bg,fg,ac])=>el('button',{class:opts.theme===k?'on':'','data-o':'theme-'+k,'aria-pressed':String(opts.theme===k),onclick:()=>setOpt('theme',k)}, el('i',{'aria-hidden':'true',style:{background:bg,color:fg,'--sw':ac}},'Aa'), n)));
  box.append(
    el('div',{class:'scard'}, onoff('simple','Simple mode','Play, Sound and Global show just a few big sliders and buttons. Nothing is lost: turn it off to see every control again.')),
    el('div',{class:'scard'}, el('div',{class:'sh'},'Language'), pick('lang','App language','Names printed on the keytar or shown on its screen stay in English.',[['auto','Match device'],...Object.entries(LANGS)])),
    el('div',{class:'scard'}, el('div',{class:'sh'},'Look'), themes, el('div',{class:'hint'},'Match device follows the light or dark setting of your phone or computer.'),
      onoff('calm','Reduce motion','Turns off sliding, fading and shaking.')),
    el('div',{class:'scard'}, el('div',{class:'sh'},'Playing and editing'),
      onoff('awake','Keep the screen on','Stops the screen from going dark while the editor is open. Uses more battery.'),
      pick('start','Start on','The screen that opens after connecting.',[['program',progTab()],['play','Play'],['system','Global']]),
      pick('unsaved','Switching with unsaved changes','What happens when you pick another program before saving.',[['ask','Ask me'],['discard','Discard them']]),
      pick('step','Arrows step through','The ‹ › buttons beside the program name.',[['all','All programs'],['fav','Favorites'],...sets.map(s=>['set:'+s.id,s.name])]),
      pick('midC','Middle C is called','Brands number octaves differently. Roland uses C4.',[[4,'C4'],[3,'C3']]),
      document.documentElement.classList.contains('ios')? onoff('vibrate','Vibration','A short buzz with warnings.') : null),
    el('div',{class:'row',style:{margin:0}}, el('button',{'data-o':'reset',onclick:()=>{ opts={...OPT_DEF}; localStorage.removeItem('opts'); applyOpts(); applyLang(); keepAwake(); buildKeyboard(); if(connected) rerenderAll(); renderList(); renderOptions(); toast('Options reset'); }},'Reset options'), el('span',{class:'hint'},'Options stay on this device. They never change the keytar.')));
  box.append(el('p',{class:'hint legal'},'EZ Edge Editor is an independent app. It is not made, endorsed or supported by Roland Corporation. Roland and AX-Edge are trademarks of Roland Corporation.'));
  box.append(el('p',{class:'hint legal'},'Tone and ZENOLOGY data maps: ax-edge-editor by Kryštof Andráš, © 2026, used under the MIT License.'));
  box.append(el('p',{class:'hint legal'},'EZ Edge Editor is open source under the MIT License. Source code: github.com/jetpackjuggler/ez-edge-editor'));
  if(refocus){ const f=box.querySelector(`[data-o="${refocus}"]`); f && f.focus({preventScroll:true}); }
}
lightQ.addEventListener('change',()=>{ if(opts.theme==='auto') applyOpts(); });
document.addEventListener('visibilitychange',()=>{ if(!document.hidden) keepAwake(); });
function renderDoctor(){
  const box=$('doctorBox'); box.innerHTML='';
  const btn=el('button',{class:'primary'},doctorBusy?'Checking…':'Run connection check'); btn.disabled=doctorBusy; btn.onclick=runDoctor;
  box.append(el('div',{class:'row'},btn, doctorOut&&!doctorBusy? el('button',{onclick:()=>copyText(doctorText())},'Copy results') : null, el('span',{class:'hint'},'Finds out why the keytar isn\'t talking to the editor, and how to fix it.')));
  if(doctorOut) box.append(el('div',{class:'checks'}, ...doctorOut.map(r=>el('div',{class:'chk '+r.st}, el('span',{class:'ci'},{ok:'✓',warn:'!',bad:'✕'}[r.st]), el('div',{}, el('div',{},r.t), r.fix? el('div',{class:'hint'},r.fix):null, r.act? el('button',{style:{marginTop:'4px'},onclick:r.act[1]},r.act[0]):null)))));
}
function progressBar(job){ const pct=Math.round(100*job.done/job.total); return el('div',{}, el('div',{class:'pbar'},el('div',{style:{width:pct+'%'}})), el('div',{class:'row'}, el('span',{class:'hint'},`${job.restoring?'Restoring':'Reading'}… ${job.done}/${job.total}`), el('button',{onclick:()=>{ job.cancel=true; }},'Cancel'))); }
let loadedBackup=null;
function renderBackup(){
  const box=$('backupBox'); box.innerHTML='';
  let info=null; try{ info=JSON.parse(localStorage.lastBackupInfo||'null'); }catch(e){}
  const dis=!connected||!!backupJob;
  // Back up
  const bAll=el('button',{class:'primary',onclick:backupAll},'Back up the whole keytar'); bAll.disabled=dis;
  box.append(el('div',{class:'scard'}, el('div',{class:'sh'},'Back up'),
    el('div',{class:'hint'},'Reads all 320 programs, your user tones and the global settings into one file, along with your favorites and set lists. Do this before you save anything to the real keytar. Takes a few minutes over USB.'),
    backupJob && !backupJob.restoring && !backupJob.other? progressBar(backupJob) : el('div',{class:'row'}, bAll),
    el('div',{class:'hint'}, info? `Last backup: ${new Date(info.when).toLocaleString()} · ${info.programs} programs${info.tones!=null?` · ${info.tones} user tones`:''}${info.failed?` · ${info.failed} failed`:''}${info.demo?' · simulated keytar':''}` : 'No backup yet.')));
  // Restore
  const bOpen=el('button',{onclick:async()=>{ const t=await pickFile(); if(!t) return; const d=parseBackup(t); if(!d) return toast('That file is not an Edge Editor backup'); loadedBackup=d; renderBackup(); }},'Open backup file…');
  const bLast=el('button',{onclick:()=>{ const d=parseBackup(localStorage.lastBackup||''); if(!d) return toast('No backup is kept in this browser'); loadedBackup=d; renderBackup(); }},'Use last backup');
  bLast.disabled=!localStorage.lastBackup;
  const rc=el('div',{class:'scard'}, el('div',{class:'sh'},'Restore'), el('div',{class:'row'}, bOpen, bLast));
  if(loadedBackup){ const d=loadedBackup;
    rc.append(el('div',{class:'hint'},`${d.kind==='program'?'Program file':'Backup'} from ${new Date(d.created).toLocaleString()}: ${d.programs.length} program${d.programs.length===1?'':'s'}${d.tones&&d.tones.length?` + ${d.tones.length} user tones`:''}${d.system?' + global settings':''}.`));
    const pick=el('select',{style:{width:'auto',flex:'1',minWidth:'180px'}}); d.programs.forEach((p,i)=>pick.append(el('option',{value:i},`${p.number}  ${p.name}`)));
    const bOne=el('button',{onclick:()=>{ loadIntoEditor(d.programs[+pick.value]); $('toolsModal').classList.remove('show'); setTab('program'); }},'Load into editor'); bOne.disabled=!connected||curProg==null;
    rc.append(row('One program', el('div',{class:'row',style:{margin:0}}, pick, bOne)), el('div',{class:'hint'},`Loads it into program ${curProg!=null?progLabel(curProg):'—'} in the editor so you can listen first. Nothing is written until you press Save.`));
    if(d.kind!=='program'){
      const bA=el('button',{onclick:()=>restoreBackup(d,'all')},'Restore everything'), bP=el('button',{onclick:()=>restoreBackup(d,'programs')},'Programs only'), bS=el('button',{onclick:()=>restoreBackup(d,'system')},'Global settings only'), bT=el('button',{onclick:()=>restoreBackup(d,'tones')},'User tones only');
      [bA,bP,bS,bT].forEach(b=>b.disabled=dis); if(!d.system){ bA.disabled=true; bS.disabled=true; }
      rc.append(el('div',{class:'row'}, bA, bP, ...(d.tones&&d.tones.length?[bT]:[]), bS));
    }
  }
  if(backupJob && backupJob.restoring) rc.append(progressBar(backupJob));
  box.append(rc);
  // This program
  let ls=null; try{ ls=JSON.parse(localStorage.lastSave||'null'); }catch(e){}
  const bExp=el('button',{onclick:exportProgram},'Export this program'); bExp.disabled=curProg==null;
  const bUndo=el('button',{onclick:undoLastSave}, ls? `Undo last save (program ${progLabel(ls.n)}, ${new Date(ls.when).toLocaleTimeString()})` : 'Undo last save'); bUndo.disabled=!ls||!connected;
  box.append(el('div',{class:'scard'}, el('div',{class:'sh'},'This program'), el('div',{class:'row'}, bExp, bUndo),
    el('div',{class:'hint'},'Export saves the program you are editing to a file you can share or load later. Undo last save puts back what a program held before your most recent save.')));
}
/* ===================== TOOLS: MIDI log ===================== */
const LOG_MAX=1500; const logRows=[];
function addrName(a){
  const [b0,b1,b2,b3]=toBytes(a); const h=hex([b0,b1,b2,b3]);
  const prog=b2=>{ if(b2===0) return 'common'; if(b2>=0x10&&b2<=0x14) return `layer ${b2-0x0F} tone`; if(b2>=0x20&&b2<=0x24) return `layer ${b2-0x1F} EQ`;
    if(b2>=0x30&&b2<=0x37) return `layer ${((b2-0x30)>>1)+1} MFX`; if(b2>=0x40&&b2<=0x44) return `layer ${b2-0x3F} zone`; return ({0x50:'IFX',0x51:'IFX',0x52:'chorus',0x53:'reverb',0x54:'arpeggio',0x55:'vocoder'})[b2]||''; };
  if(b0===0 && b1===0) return `${h} global ${['common','controls','chorus','reverb','master EQ','master comp'][b2]||''}`;
  if(b0===1 && b1===0) return `${h} edit buffer ${prog(b2)}`;
  const tone=o=>{ const t=T_LIST.filter(t=>t.o<=o).pop(); return t? `${{common:'common',mfx:'effect',pmt:'partial mix',part:'wave',pitch:'pitch envelope',filt:'filter envelope',amp:'level envelope',lfo:'LFO',eq:'EQ',syn:'common 2',spmt:'structure',spart:'oscillator'}[t.b]}${TBLK[t.b][1]?' '+(t.p+1):''}` : ''; }, off=A(0,0,b2,b3);
  if(b0===1) return off<16? `${h} layer ${(b1+1)>>1} tone name` : `${h} layer ${(b1+1)>>1} tone ${tone(off)}`;
  if(b0===0x0F) return `${h} list request`;
  if(b0>=0x20) return `${h} user tone ${((b0-0x20)<<6)+(b1>>1)+1} ${tone(off)}`;
  if(b0===2) return `${h} current program`;
  if(b0>=0x10) return `${h} program ${progLabel((b0-0x10)*128+b1)} ${prog(b2)}`;
  return h;
}
function describe(d){
  const st=d[0]&0xF0, ch=(d[0]&15)+1;
  if(d[0]===0xF0){
    if(d[1]===0x7E && d[3]===6) return d[4]===1?'Identity request':'Identity reply '+hex(d);
    if(d[1]===0x41){ const ml=d[6]===0x52?4:3, c=d[3+ml], a0=4+ml, addr=A(d[a0],d[a0+1],d[a0+2],d[a0+3]);
      if(c===0x11) return `RQ1 read ${addrName(addr)} (${A(...d.slice(a0+4,a0+8))} bytes)`;
      if(c===0x12){ const data=d.slice(a0+4,d.length-2); const an=addrName(addr); if(/tone name$/.test(an)) return `DT1 ${an} = "${String.fromCharCode(...data).trimEnd()}"`; return `DT1 ${an} = ${data.length>12? data.length+' bytes' : hex(data)}`; } }
    return 'SysEx '+hex(d);
  }
  const NN=n=>noteName(n);
  if(st===0x90&&d[2]) return `Ch${ch} note on ${NN(d[1])} vel ${d[2]}`;
  if(st===0x80||st===0x90) return `Ch${ch} note off ${NN(d[1])}`;
  if(st===0xB0) return `Ch${ch} CC${d[1]} = ${d[2]}`;
  if(st===0xC0) return `Ch${ch} program change ${d[1]+1}`;
  if(st===0xE0) return `Ch${ch} pitch bend ${((d[2]<<7)|d[1])-8192}`;
  if(st===0xD0) return `Ch${ch} aftertouch ${d[1]}`;
  if(st===0xA0) return `Ch${ch} poly aftertouch ${NN(d[1])} ${d[2]}`;
  return hex(d);
}
function logMsg(dir, d){
  if(backupJob) return; if(dir==='←' && d[0]===0xF0 && waiters.length && waiters.every(w=>w.bg)) return;  // replies to background polling stay out of the log if(d[0]===0xF8||d[0]===0xFE) return;
  const kind = d[0]===0xF0? (d[1]===0x41 && d[d[6]===0x52?7:6]===0x11? 'req':'sysex') : 'ch';
  logRows.push({t:new Date().toTimeString().slice(0,8), dir, kind, s:describe(d), raw:hex(d)}); if(logRows.length>LOG_MAX) logRows.shift();
  if(toolTab==='log' && !logPaused && $('toolsModal').classList.contains('show')) scheduleLogRender();
}
let logRT=null; function scheduleLogRender(){ if(!logRT) logRT=setTimeout(()=>{ logRT=null; renderLogLines(); },120); }
function logInfo(s){ logRows.push({t:new Date().toTimeString().slice(0,8), dir:'•', kind:'info', s, raw:''}); if(logRows.length>LOG_MAX) logRows.shift(); if(toolTab==='log') scheduleLogRender(); }
const LOG_FILTERS=[['all','Everything'],['edits','Edits'],['in','From keytar'],['ch','Notes & CC']];
function logVisible(){ return logRows.filter(r=> logFilter==='all' ? true : logFilter==='edits' ? (r.dir==='→' && r.kind==='sysex') || r.kind==='info' : logFilter==='in' ? r.dir==='←' : r.kind==='ch'); }
function logText(){ return logVisible().map(r=>`${r.t} ${r.dir} ${r.s}${r.raw&&r.kind!=='ch'?'\n           '+r.raw:''}`).join('\n'); }
function renderLog(){
  const bar=$('logBar'); bar.innerHTML='';
  const seg=el('div',{class:'seg',style:{width:'360px',maxWidth:'100%'}}); LOG_FILTERS.forEach(([k,n])=>{ const b=el('button',{class:k===logFilter?'on':''},n); b.onclick=()=>{ logFilter=k; renderLog(); }; seg.append(b); });
  bar.append(seg, el('button',{onclick:()=>{ logPaused=!logPaused; renderLog(); }}, logPaused?'Resume':'Pause'), el('button',{onclick:()=>copyText(logText())},'Copy'), el('button',{onclick:()=>{ logRows.length=0; logLines.length=0; renderLogLines(); }},'Clear'));
  renderLogLines();
}
function renderLogLines(){ const box=$('log'); if(!box) return; const showRaw=$('logRawCb') && $('logRawCb').checked;
  box.textContent = logVisible().slice(-600).map(r=>`${r.t} ${r.dir} ${r.s}${showRaw&&r.raw&&r.kind!=='ch'?'\n           '+r.raw:''}`).join('\n') || 'Nothing yet. Messages between the editor and the keytar show up here.';
  box.scrollTop=1e9; }

/* ===================== UNSAVED-CHANGES NUDGE ===================== */
function haptic(kind='warning'){ if(!opts.vibrate) return; try{ if(window.webkit && window.webkit.messageHandlers.haptic){ window.webkit.messageHandlers.haptic.postMessage(kind); return; } }catch(e){} try{ navigator.vibrate && navigator.vibrate([30,40,30]); }catch(e){} }
function wiggle(node){ if(!node) return; node.classList.remove('wiggle'); void node.offsetWidth; node.classList.add('wiggle'); setTimeout(()=>node.classList.remove('wiggle'),600); }
let unsavedRes=null;
function askUnsaved(target){
  if(unsavedRes){ const r=unsavedRes; unsavedRes=null; r('cancel'); }
  haptic(); wiggle(tourPhone()? $('hSave') : document.querySelector('.pactions'));
  $('unsavedText').textContent = `Program ${progLabel(curProg)} has changes you haven't saved. Save them before going to ${progLabel(target)}${progNames[target]?' '+progNames[target]:''}?`;
  $('unsavedModal').classList.add('show'); wiggle($('unsavedBox'));
  return new Promise(res=>{ unsavedRes=res; });
}
function answerUnsaved(a){ $('unsavedModal').classList.remove('show'); const r=unsavedRes; unsavedRes=null; r && r(a); }

/* ===================== PLAY (XY pad) ===================== */
// Drag on the pad: X and Y each move a sound setting live. Nothing counts as an unsaved edit unless you press "Keep".
const play = Object.assign({x:'cutoff', y:'reso', layer:'all', spring:false}, JSON.parse(localStorage.play||'{}'));
if(play.v!==2 && play.v!==3){ play.spring=false; play.v=2; }  // spring back now starts off
if(play.v===2){ if(play.x==='coarse' && play.y==='fine') play.x='vibDepth'; play.v=3; }  // the Pitch preset used to jump in semitones left to right
const savePlay = () => localStorage.play = JSON.stringify(play);
function liveSet(base,key,v){ const p=P[key], a=base+p.o; const bytes = p.nib? range(0,p.nib-1,i=>(v>>(4*(p.nib-1-i)))&15) : [v&127]; histMute++; try{ write(a,bytes); } finally{ histMute--; } }
function liveFx(a,v){ const w=Math.max(-20000,Math.min(20000,v))+32768; histMute++; try{ write(a,[(w>>12)&15,(w>>8)&15,(w>>4)&15,w&15]); } finally{ histMute--; } }
const PLAY_TONE = [['cutoff','Brightness'],['reso','Resonance'],['attack','Attack'],['decay','Decay'],['release','Release'],['level','Volume'],['pan','Pan'],
  ['reverb','Reverb send'],['chorus','Chorus send'],['vibDepth','Vibrato depth'],['vibRate','Vibrato speed'],['fine','Fine tune'],['coarse','Pitch (semitones)'],['portaTime','Glide time']];
const PLAY_PRESETS = [['Filter','cutoff','reso'],['Space','reverb','chorus'],['Shape','attack','release'],['Vibrato','vibRate','vibDepth'],['Pitch','vibDepth','fine'],['Mix','level','pan']];
const playLayers = () => play.layer==='all' || opts.simple ? range(0,4,i=>i).filter(i=>get(ZONE(i),'zOn')) : [+play.layer];
// The layer whose effect settings the pad can reach: the chosen layer, or the first one that's on.
function playFxLayer(){ const L=playLayers().filter(i=>i<4); const i = L.length? L[0] : null; return (i!=null && !get(PTONE(i),'followMfx'))? i : null; }
function playOptions(){
  const opts = PLAY_TONE.map(([k,l])=>({id:k,label:l,group:'Sound'}));
  const k=playFxLayer();
  if(k!=null){ const [tname,params]=MFX_TYPES[Math.min(90,get(PMFX(k),'mfxType'))];
    params.forEach(([name,spec],j)=>{ const inf=specInfo(spec); if(spec===OFFON || / Sync$/.test(name) || / Note$/.test(name)) return; if(inf.opts && inf.opts.length<3) return;
      opts.push({id:'mfx'+(j+1),label:`${name}`,group:`Layer ${k+1} effect: ${tname}`}); }); }
  return opts;
}
// Raw value -> the number a player would type for it (offsets count from 0, units as shown on the pad).
function numFor(spec){ if(spec==='pan') return v=>v-64; if(spec==='predelay') return v=>+PREDELAY_MS(v); if(Array.isArray(spec) && typeof spec[0]==='number'){ const st=spec[3]||1; return v=>+(v*st).toFixed(4); } return v=>v; }
function rawFromNum(t,x){ let best=t.min, d=Infinity; for(let v=t.min;v<=t.max;v++){ const e=Math.abs(t.num(v)-x); if(e<d){ d=e; best=v; } } return best; }
// Remember the bytes behind some targets, then file the difference as one undo step.
const liveBytes = T => T.map(t=>({a:t.a, old:range(0,t.len-1,i=>mem.get(t.a+i)??0)}));
function pushLive(before, step){
  const e=before.map(r=>({a:r.a, old:r.old, now:r.old.map((_,i)=>mem.get(r.a+i)??0)})).filter(r=>r.old.some((b,i)=>b!==r.now[i])); if(!e.length) return;
  const last=hist[hist.length-1], t=Date.now(); e.live=true;
  if(step && last && last.live && last.step && t-last.t<900 && last.length===e.length && last.every((r,i)=>r.a===e[i].a)){ last.forEach((r,i)=>r.now=e[i].now); last.t=t; redoHist.length=0; updateUndo(); return; }
  pushHist(e); if(step){ e.step=true; e.t=t; }
}
// Each axis resolves to a list of "targets" (one per layer), each with read/write in raw units.
function playTargets(id){
  if(id.startsWith('mfx')){ const k=playFxLayer(); if(k==null) return []; const n=+id.slice(3); const [,params]=MFX_TYPES[Math.min(90,get(PMFX(k),'mfxType'))]; const sp=params[n-1]; if(!sp) return [];
    const inf=specInfo(sp[1]), a=mfxParamAddr(PMFX(k),n), min=inf.opts?0:inf.min, max=inf.opts?inf.opts.length-1:inf.max;
    return [{a,len:4,min,max,opts:inf.opts,num:numFor(sp[1]),read:()=>getFx(a),write:v=>liveFx(a,v),commit:v=>setFx(a,v),fmt:v=>inf.opts? inf.opts[v] : inf.fmt(v)}]; }
  const p=P[id]; if(!p) return [];
  return playLayers().map(i=>{ const b=PTONE(i); return {a:b+p.o,len:p.nib||1,num:p.def===64?v=>v-64:v=>v,min:p.min??0,max:p.max??127,read:()=>get(b,id),write:v=>liveSet(b,id,v),commit:v=>set(b,id,v),fmt:p.fmt||String}; });
}
// Undo every live (pad) change: put back the loaded value wherever the sound differs and you haven't edited it yourself.
function resetLive(){ const runs=[]; for(const [a,v] of [...orig.entries()].sort((x,y)=>x[0]-y[0])){ if(dirty.has(a) || mem.get(a)===v) continue; const r=runs[runs.length-1]; if(r && a===r.a+r.d.length) r.d.push(v); else runs.push({a,d:[v]}); }
  const e=runs.map(r=>({a:r.a, old:r.d.map((_,i)=>mem.get(r.a+i)??0), now:r.d})); e.live=true;
  histMute++; try{ for(const r of runs) write(r.a,r.d); } finally{ histMute--; } pushHist(e,{what:'Reset sound'}); }
// Pick the two most "playable" effect settings for the Effect preset.
function playFxPair(k, ids){ const [,ps]=MFX_TYPES[Math.min(90,get(PMFX(k),'mfxType'))]; const nm=id=>ps[+id.slice(3)-1][0];
  const pref=[/feedback/i,/rate hz/i,/cutoff/i,/resonance|peak/i,/depth/i,/drive/i,/^delay|time/i,/balance/i];
  const ranked=[]; for(const re of pref) for(const id of ids) if(re.test(nm(id)) && !ranked.includes(id) && !/^level$/i.test(nm(id))) ranked.push(id);
  for(const id of ids) if(!ranked.includes(id) && !/^level$/i.test(nm(id))) ranked.push(id);
  return [ranked[0], ranked[1]||ids[1]]; }
let playSnap=null, padBefore=[], playActive=false, playPos=null, trail=[], trailRaf=null;
function playLabel(id){ const o=playOptions().find(o=>o.id===id); return o? o.label : '—'; }
function axisValue(T,f){ const t=T[0]; return t? Math.round(t.min + f*(t.max-t.min)) : 0; }
function applyPad(fx,fy){
  const X=playTargets(play.x), Y=playTargets(play.y);
  for(const t of X) t.write(Math.round(t.min + fx*(t.max-t.min)));
  for(const t of Y) t.write(Math.round(t.min + fy*(t.max-t.min)));
  playPos=[fx,fy]; drawPadReadout(X,Y);
}
function drawPadReadout(X,Y){
  const xv=$('padXv'), yv=$('padYv'); if(!xv) return;
  const fx=playPos?playPos[0]:0, fy=playPos?playPos[1]:0;
  xv.textContent = X[0]? X[0].fmt(axisValue(X,fx)) : 'Not available'; yv.textContent = Y[0]? Y[0].fmt(axisValue(Y,fy)) : 'Not available';
  const dot=$('padDot'); if(dot){ dot.style.left=(fx*100)+'%'; dot.style.top=((1-fy)*100)+'%'; }
  [['x',X,fx],['y',Y,fy]].forEach(([k,T,f])=>{ const n=$('axn-'+k); if(!n || !T[0]) return; const x=axisValue(T,f); if(T[0].opts) n.value=x; else { n.textContent=T[0].fmt(x); n.parentElement.querySelector('input').value=x; } });
  const hx=$('padHx'), hy=$('padHy'); if(hx){ hx.style.top=((1-fy)*100)+'%'; hy.style.left=(fx*100)+'%'; }
}
function snapshotPlay(){ playSnap = [...playTargets(play.x), ...playTargets(play.y)].map(t=>({t, v:t.read()})); }
function restorePlay(){ if(!playSnap) return; for(const {t,v} of playSnap) t.write(v); playSnap=null; }
function currentPos(){ const X=playTargets(play.x), Y=playTargets(play.y); const f=(T)=>{ const t=T[0]; if(!t||t.max===t.min) return .5; return Math.max(0,Math.min(1,(t.read()-t.min)/(t.max-t.min))); }; return [f(X), f(Y)]; }
function trailLoop(){
  const c=$('padTrail'); if(!c){ trailRaf=null; return; } const g=c.getContext('2d'); const W=c.width, H=c.height;
  g.clearRect(0,0,W,H); const now=performance.now(); trail=trail.filter(p=>now-p.t<700);
  for(let i=1;i<trail.length;i++){ const a=trail[i-1], b=trail[i], age=(now-b.t)/700; g.strokeStyle=`rgba(255,90,54,${(1-age)*.9})`; g.lineWidth=(1-age)*10*devicePixelRatio; g.lineCap='round'; g.beginPath(); g.moveTo(a.x*W,(1-a.y)*H); g.lineTo(b.x*W,(1-b.y)*H); g.stroke(); }
  trailRaf = (trail.length||playActive)? requestAnimationFrame(trailLoop) : null;
}
function renderPlay(){
  const v=$('playView'); if(!v || sysTab!=='play') return; closeNudge(); v.innerHTML='';
  if(!connected){ v.append(el('div',{class:'hint'},'Connect the keytar (or start the demo) to play with its sounds.')); return; }
  const simple=opts.simple, choices=playOptions(); if(!choices.some(o=>o.id===play.x)) play.x='cutoff'; if(!choices.some(o=>o.id===play.y)) play.y='reso';
  if(simple && !PLAY_PRESETS.slice(0,5).some(([,x,y])=>x===play.x && y===play.y)){ play.x='cutoff'; play.y='reso'; }
  const mkSel=(axis)=>{ const s=el('select',{}); let grp=null, cur=null; for(const o of choices){ if(o.group!==grp){ grp=o.group; cur=el('optgroup',{label:grp}); s.append(cur); } cur.append(el('option',{value:o.id},o.label)); }
    s.value=play[axis]; s.onchange=()=>{ play[axis]=s.value; savePlay(); renderPlay(); }; return s; };
  // which layers
  const lay=el('div',{class:'seg playlay'}); [['all','All on'],...range(0,4,i=>[String(i),'L'+(i+1)])].forEach(([k,l])=>{ const on = k==='all' || get(ZONE(+k),'zOn');
    const b=el('button',{class:(String(play.layer)===k?'on ':'')+(on?'':'dim'),style:k==='all'?{}:{'--lc':`var(${LAYER_COLORS[+k]})`}},l); b.onclick=()=>{ play.layer=k; savePlay(); renderPlay(); }; lay.append(b); });
  // quick presets
  const pre=el('div',{class:'chips playpre'}, ...PLAY_PRESETS.slice(0,simple?5:6).map(([n,x,y])=>{ const c=el('button',{class:'chip'+(play.x===x&&play.y===y?' on':'')},n); c.onclick=()=>{ play.x=x; play.y=y; savePlay(); renderPlay(); }; return c; }));
  const fxk=playFxLayer(); if(fxk!=null && !simple){ const [,ps]=MFX_TYPES[Math.min(90,get(PMFX(fxk),'mfxType'))]; const ids=playOptions().filter(o=>o.id.startsWith('mfx')).map(o=>o.id);
    if(ids.length>=2){ const pick=playFxPair(fxk, ids); const c=el('button',{class:'chip'+(play.x===pick[0]&&play.y===pick[1]?' on':'')},'Effect'); c.onclick=()=>{ play.x=pick[0]; play.y=pick[1]; savePlay(); renderPlay(); }; pre.append(c); } }
  const name = curProg!=null? `${progLabel(curProg)}  ${progNames[curProg]||''}` : '';
  const openList=()=>{ if(tourPhone()) document.body.classList.add('drawer'); };
  v.append(el('div',{class:'playhead'}, el('div',{class:'playnav'}, el('button',{onclick:()=>goProgram(-1),'aria-label':'Previous program'},'‹'),
    el('div',{class:'playnow'}, el('button',{class:'playname',onclick:openList,title:'Program list'},name), el('button',{class:'fav',onclick:()=>{ if(curProg!=null) toggleFav(curProg); }},'☆')),
    el('button',{onclick:()=>goProgram(1),'aria-label':'Next program'},'›')), lay), pre); drawFav();
  // the pad
  const pad=el('div',{class:'xypad',id:'xypad'},
    el('canvas',{id:'padTrail'}), el('div',{class:'hx',id:'padHx'}), el('div',{class:'hy',id:'padHy'}), el('div',{class:'pdot',id:'padDot'}),
    el('div',{class:'pax px'}, el('span',{},playLabel(play.x)+' →'), el('b',{id:'padXv'})),
    el('div',{class:'pax py'}, el('span',{},playLabel(play.y)+' ↑'), el('b',{id:'padYv'})));
  v.append(pad);
  if(simple) v.append(el('div',{class:'simtop'}, ezReset(), el('button',{class:'primary hideMobile',id:'playSave',style:{display:dirty.size?'':'none'},onclick:save},'Save')), ezExit()); else {
  // exact values: type a number or step it, one axis at a time
  const mkNum=(axis)=>{ const T=playTargets(play[axis])[0]; if(!T) return el('small',{},'Not available on this layer');
    const put=raw=>{ const X=playTargets(play[axis]), was=liveBytes(X), val=Math.max(T.min,Math.min(T.max,raw)); X.forEach(t=>t.write(val)); pushLive(was,true); playPos=currentPos(); drawPadReadout(playTargets(play.x),playTargets(play.y)); };
    const id='axn-'+axis, name=playLabel(play[axis])+' exact value';
    if(T.opts){ const s=el('select',{id,'aria-label':name}); T.opts.forEach((o,i)=>s.append(el('option',{value:i},o))); s.onchange=()=>put(+s.value); return s; }
    // the number works like the ones beside sliders: tap it for − and +, or type into the pop-up
    const raw=T.read(), sg=n=>n<0?'−'+(-n):String(n), out=el('span',{class:'v',id,role:'button',tabindex:'0','aria-label':name},T.fmt(raw));
    const r=el('input',{type:'range',min:T.min,max:T.max,step:1,value:raw}); r.oninput=()=>put(+r.value);
    r._num={get:()=>T.num(+r.value), set:x=>{ r.value=rawFromNum(T,x); put(+r.value); }};
    if(P[play[axis]]?.def!=null) r.ondblclick=()=>{ r.value=P[play[axis]].def; put(+r.value); };
    return el('div',{class:'axval'}, el('small',{},`${sg(T.num(T.min))} to ${sg(T.num(T.max))}`), r, out); };
  v.append(el('div',{class:'axsel'}, el('div',{class:'axcol'},el('span',{},'X (left–right)'),mkSel('x'),mkNum('x')), el('div',{class:'axcol'},el('span',{},'Y (down–up)'),mkSel('y'),mkNum('y'))));
  const spring=el('button',{class:'toggle'+(play.spring?' on':'')}); spring.onclick=()=>{ play.spring=!play.spring; savePlay(); spring.classList.toggle('on',play.spring); };
  const reset=el('button',{onclick:()=>{ playSnap=null; resetLive(); renderPlay(); toast('Pad changes undone'); }},'Reset sound');
  const keep=el('button',{onclick:()=>{ const pos=playPos||currentPos(); const X=playTargets(play.x), Y=playTargets(play.y); for(const t of X) t.commit(axisValue([t],pos[0])); for(const t of Y) t.commit(axisValue([t],pos[1])); toast('Kept as an edit. Press Save to store it.'); }},'Keep as edit');
  const psave=el('button',{class:'primary',id:'playSave',style:{display:dirty.size?'':'none'},onclick:save},'Save');
  v.append(el('div',{class:'playfoot'}, voiceSeg(renderPlay), el('div',{class:'spacer'}), reset, keep, psave), el('div',{class:'playfoot'}, el('label',{class:'springlbl'}, spring, el('span',{},'Spring back when you let go')), el('div',{class:'spacer'}), el('button',{class:'ghost',onclick:stopNotes,title:'Silences any note that keeps ringing.'},'Stop all notes')));
  v.append(el('div',{class:'hint',style:{marginTop:'8px'}}, fxk==null && playLayers().some(i=>i<4)? 'Tip: to put effect settings on the pad, set this layer\'s effect to Custom in Sound › Effects.' : 'Drag on the pad while you play, or tap a number for exact values. Changes are live and reset when you change program, unless you press Keep as edit.')); }
  // size the trail canvas and wire pointer events
  requestAnimationFrame(()=>{ const c=$('padTrail'); if(!c) return; const r=pad.getBoundingClientRect(); c.width=r.width*devicePixelRatio; c.height=r.height*devicePixelRatio; });
  playPos=currentPos(); drawPadReadout(playTargets(play.x), playTargets(play.y));
  const posOf=e=>{ const r=pad.getBoundingClientRect(); return [Math.max(0,Math.min(1,(e.clientX-r.left)/r.width)), Math.max(0,Math.min(1,1-(e.clientY-r.top)/r.height))]; };
  pad.onpointerdown=e=>{ e.preventDefault(); try{ pad.setPointerCapture(e.pointerId); }catch(err){} closeNudge(); playActive=true; pad.classList.add('active'); snapshotPlay(); padBefore=liveBytes([...playTargets(play.x), ...playTargets(play.y)]); const [x,y]=posOf(e); applyPad(x,y); trail.push({x,y,t:performance.now()}); if(!trailRaf) trailLoop(); };
  pad.onpointermove=e=>{ if(!playActive) return; const [x,y]=posOf(e); applyPad(x,y); trail.push({x,y,t:performance.now()}); };
  const up=()=>{ if(!playActive) return; playActive=false; pad.classList.remove('active'); if(simple){ const pos=playPos, X=playTargets(play.x), Y=playTargets(play.y); restorePlay(); histGroup(()=>{ for(const [T,f] of [[X,pos[0]],[Y,pos[1]]]) for(const t of T) t.commit(Math.round(t.min+f*(t.max-t.min))); }); } else if(play.spring){ restorePlay(); playPos=currentPos(); drawPadReadout(playTargets(play.x), playTargets(play.y)); } else { playSnap=null; pushLive(padBefore); } };
  pad.onpointerup=up; pad.onpointercancel=up; pad.onlostpointercapture=up;
}

/* ===================== FIRST-TIME TOUR ===================== */
const tourPhone = () => matchMedia('(max-width:820px)').matches;
const tourNav = k => tourPhone()? document.querySelector(`#bnav [data-b=${k}]`) : k==='tools'? $('btnSettings') : document.querySelector(`.tabs [data-t=${k}]`);
const TOUR = [
  {tab:'program', at:()=>tourPhone()? $('btnDrawer') : document.querySelector('aside'), title:'Programs', text:'All 320 programs, grouped by category. Pick one and the keytar switches to it. Star the ones you use most.'},
  {tab:'program', at:()=>tourNav('program'), title:()=>progTab(), simple:'A few big sliders for the program you picked. Surprise me jumps to a random program and mixes up its sound. Undo takes you back.', text:'Shape the program you picked: five layers, each with its own tone, plus effects, EQ, arpeggio and vocoder.'},
  {tab:'program', at:()=>tourPhone()? $('hSave') : $('btnSave'), title:'Save', text:'You hear every change right away, but it only stays on the keytar once you press Save. Undo and redo are at the top of the screen.'},
  {tab:'play', at:()=>tourNav('play'), title:'Play', simple:'Drag on the pad to change the sound while you play.', text:'Drag on the pad to move two settings at once while you play, or tap a number below it for exact values. The arrows at the top change program.'},
  {tab:'system', at:()=>tourNav('system'), title:'Global', simple:'Transpose, tuning and key feel for the whole keytar.', text:'Settings for the whole keytar: tuning, master EQ, shared reverb, controllers and MIDI.'},
  {tab:'program', at:()=>tourNav('tools'), title:'Tools', text:'Back up your keytar here before you save over anything. Tips explain what the knobs and buttons do and can find any setting. The connection check helps if it won\'t connect.'},
];
let tourI=-1, tourBack='program';
function startTour(){ if(tourI>=0 || !connected || document.querySelector('.modal.show')) return; document.body.classList.remove('drawer'); tourBack=sysTab; $('tour').classList.add('show'); showTour(0); }
function endTour(){ if(tourI<0) return; tourI=-1; $('tour').classList.remove('show'); localStorage.tourDone='1'; setTab(tourBack); }
function showTour(i){
  if(i>=TOUR.length) return endTour(); tourI=i; const s=TOUR[i];
  if(sysTab!==s.tab) setTab(s.tab); $('main').scrollTop=0;
  $('tourTitle').textContent=typeof s.title==='function'? s.title() : s.title; $('tourText').textContent=opts.simple && s.simple || s.text;
  $('tourDots').innerHTML=''; TOUR.forEach((_,k)=>$('tourDots').append(el('i',{class:k===i?'on':''}))); $('tourSkip').style.display=i===TOUR.length-1?'none':''; $('tourNext').textContent=i===TOUR.length-1?'Done':'Next';
  placeTour(); $('tourNext').focus({preventScroll:true});
}
function placeTour(){
  if(tourI<0) return; const r=TOUR[tourI].at().getBoundingClientRect(), H=$('tourHole').style, B=$('tourBox'), pad=r.height>innerHeight*.5?-3:5, W=innerWidth, V=innerHeight;
  H.left=(r.left-pad)+'px'; H.top=(r.top-pad)+'px'; H.width=(r.width+2*pad)+'px'; H.height=(r.height+2*pad)+'px';
  const bw=B.offsetWidth, bh=B.offsetHeight, gap=70, cx=r.left+r.width/2; let x,y,p0,p1,c;
  if(r.height>V*.5){ x=r.right+gap+20; y=Math.max(16,V*.32-bh/2); const my=y+bh/2; p0=[x-8,my]; p1=[r.right+12,my-26]; c=[(p0[0]+p1[0])/2,my+14]; }
  else { x=Math.max(16,Math.min(W-bw-16,cx-bw/2)); const below=r.top+r.height/2<V/2; y=below? r.bottom+gap : r.top-gap-bh;
    const sx=Math.max(x+30,Math.min(x+bw-30,cx+(cx<W/2?46:-46))); p0=[sx,below?y-8:y+bh+8]; p1=[cx,below?r.bottom+14:r.top-14]; c=[sx,(p0[1]+p1[1])/2+(below?-14:14)]; }
  B.style.left=x+'px'; B.style.top=y+'px';
  $('tourLine').setAttribute('d',`M${p0} Q${c} ${p1}`);
  const an=Math.atan2(p1[1]-c[1],p1[0]-c[0]), h=q=>[p1[0]-13*Math.cos(an+q),p1[1]-13*Math.sin(an+q)]; $('tourHead').setAttribute('d',`M${h(.55)} L${p1} L${h(-.55)}`);
}
$('tourNext').onclick=()=>showTour(tourI+1); $('tourSkip').onclick=endTour; addEventListener('resize',placeTour);
document.addEventListener('keydown',e=>{ if(tourI<0) return; e.stopPropagation(); if(e.key==='Escape') endTour(); else if(e.key==='ArrowRight') showTour(tourI+1); else if(e.key==='ArrowLeft' && tourI>0) showTour(tourI-1); else if(e.key==='Tab'){ e.preventDefault(); (document.activeElement===$('tourNext') && $('tourSkip').style.display!=='none'? $('tourSkip') : $('tourNext')).focus(); } },true);
$('btnTour').onclick=()=>{ if(!connected) return toast('Connect the keytar or start the demo first'); $('toolsModal').classList.remove('show'); startTour(); };

/* ===================== FINE STEPS ===================== */
// Tap the number beside any slider for − and + buttons that move it one step at a time.
let ndgR=null, ndgV=null, ndgT=0, ndgY=0;
const nudgeBox=el('div',{id:'nudge',role:'group','aria-label':'Fine adjust'}); document.body.append(nudgeBox);
function closeNudge(){ clearTimeout(ndgT); if(nudgeBox.contains(document.activeElement)) document.activeElement.blur(); ndgR=null; nudgeBox.classList.remove('show'); }
function openNudge(r,v){
  ndgR=r; ndgV=v; const num=r._num, val=num? el('input',{type:'number',step:'any','aria-label':'Type a value'}) : el('b',{'aria-live':'polite'}), show=()=>{ if(num) val.value=num.get(); else val.textContent=v.textContent; }; show();
  if(num){ val.onfocus=()=>val.select(); val.onkeydown=e=>{ if(e.key==='Enter') val.blur(); if(e.key==='ArrowUp'||e.key==='ArrowDown'){ e.preventDefault(); bump(e.key==='ArrowUp'?1:-1); } };
    val.onblur=()=>{ if(r.isConnected && val.value!=='' && +val.value!==num.get()) num.set(+val.value); show(); }; }
  const bump=d=>{ if(!r.isConnected || r.closest('[inert]')) return closeNudge(); if(document.activeElement===val) val.blur(); const st=+r.step||1, x=Math.max(+r.min,Math.min(+r.max,+r.value+d*st)); if(x!==+r.value){ r.value=x; r.dispatchEvent(new Event('input',{bubbles:true})); } show(); };
  const stop=()=>clearTimeout(ndgT);
  const btn=(t,d,name)=>{ const b=el('button',{'aria-label':name},t); b.onpointerdown=e=>{ e.preventDefault(); bump(d); let n=0; const rep=()=>{ bump(d); ndgT=setTimeout(rep, ++n>12?35:90); }; clearTimeout(ndgT); ndgT=setTimeout(rep,420); };
    b.onpointerup=b.onpointercancel=b.onpointerleave=stop; b.onclick=e=>{ if(!e.detail) bump(d); }; b.oncontextmenu=e=>e.preventDefault(); return b; };
  nudgeBox.replaceChildren(btn('−',-1,'Down one step'), val, btn('+',1,'Up one step'));
  if(r.ondblclick) nudgeBox.append(el('button',{class:'rst',onclick:()=>{ r.ondblclick(); show(); }},'Reset'));
  nudgeBox.classList.add('show'); const q=v.getBoundingClientRect(); ndgY=q.top; const w=nudgeBox.offsetWidth, h=nudgeBox.offsetHeight;
  nudgeBox.style.left=Math.max(8,Math.min(innerWidth-w-8,q.right-w))+'px'; nudgeBox.style.top=(q.top-h-8>60? q.top-h-8 : q.bottom+8)+'px';
}
document.addEventListener('click',e=>{ if(nudgeBox.contains(e.target)) return; const ax=e.target.closest('.axval'), v=ax? ax.querySelector('.v') : e.target.closest('.ctl .v,#plevelV'), r=v&&v.parentElement.querySelector('input[type=range]');
  if(r && !(ndgR===r && nudgeBox.classList.contains('show'))){ e.preventDefault(); openNudge(r,v); } else closeNudge(); });
document.addEventListener('keydown',e=>{ if(e.key==='Escape' && ndgR) closeNudge(); else if((e.key==='Enter'||e.key===' ') && e.target.matches?.('.axval .v')){ e.preventDefault(); e.target.click(); } });
document.addEventListener('scroll',()=>{ if(ndgR && !nudgeBox.contains(document.activeElement) && Math.abs(ndgV.getBoundingClientRect().top-ndgY)>30) closeNudge(); },{capture:true,passive:true});

/* ===================== TONES: map, user memory, checked writes ===================== */
// Tone parameter, default and ZENOLOGY file maps come from github.com/andras-k/ax-edge-editor.
/*! MIT License. Copyright (c) 2026 Kryštof Andráš.
Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:
The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.
THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE. */
const TD = {"note":"Tone parameter, default and file maps from andras-k/ax-edge-editor, (c) 2026 Krystof Andras, MIT License","p":{"cat":{"b":"common","o":16,"l":"Category","x":[0,49],"k":"cat"},"level":{"b":"common","o":21,"l":"Level","x":[0,127]},"pan":{"b":"common","o":22,"l":"Pan","x":[0,127],"k":"pan"},"prio":{"b":"common","o":23,"l":"Note priority","x":[0,1],"k":"list","i":0},"coarse":{"b":"common","o":24,"l":"Transpose","x":[16,112],"c":64},"fine":{"b":"common","o":25,"l":"Fine tune","x":[14,114],"c":64,"u":"cent"},"oct":{"b":"common","o":26,"l":"Octave","x":[61,67],"c":64},"stretch":{"b":"common","o":27,"l":"Stretch tuning","x":[0,3],"k":"list","i":1},"analog":{"b":"common","o":28,"l":"Analog feel","x":[0,127]},"poly":{"b":"common","o":29,"l":"Voice","x":[0,1],"k":"list","i":2},"uni":{"b":"syn","o":0,"l":"Unison","x":[0,1],"k":"sw"},"uniSize":{"b":"syn","o":1,"l":"Unison voices","x":[2,8]},"uniDet":{"b":"syn","o":2,"l":"Unison detune","x":[0,100]},"leg":{"b":"common","o":30,"l":"Legato","x":[0,1],"k":"sw"},"legRe":{"b":"common","o":31,"l":"Legato retrigger interval","x":[0,13],"k":"list","i":3},"porta":{"b":"common","o":32,"l":"Glide","x":[0,1],"k":"sw"},"portaMode":{"b":"common","o":33,"l":"Glide mode","x":[0,1],"k":"list","i":4},"portaType":{"b":"common","o":34,"l":"Glide type","x":[0,1],"k":"list","i":5},"portaStart":{"b":"common","o":35,"l":"Glide starts from","x":[0,1],"k":"list","i":6},"portaTime":{"b":"common","o":36,"l":"Glide time","x":[0,1023],"n":4},"bendUp":{"b":"common","o":40,"l":"Bend up","x":[0,48]},"bendDn":{"b":"common","o":41,"l":"Bend down","x":[0,48]},"bendUpF":{"b":"syn","o":3,"l":"Bend up, fine","x":[0,100]},"bendDnF":{"b":"syn","o":4,"l":"Bend down, fine","x":[0,100]},"bendMode":{"b":"common","o":42,"l":"Bend mode","x":[0,1],"k":"list","i":7},"soft":{"b":"common","o":43,"l":"Soft pedal level","x":[0,100]},"adsr":{"b":"spart","o":16,"l":"Simple envelope (ADSR)","x":[0,1],"k":"sw"},"sw":{"b":"pmt","o":2,"l":"On","x":[0,1],"t":9,"k":"sw"},"st12":{"b":"spmt","o":0,"l":"Partials 1 + 2","x":[0,4],"k":"list","i":8},"st34":{"b":"spmt","o":1,"l":"Partials 3 + 4","x":[0,4],"k":"list","i":8},"ring12":{"b":"spmt","o":2,"l":"Ring level","x":[0,127]},"ring34":{"b":"spmt","o":3,"l":"Ring level","x":[0,127]},"ro1":{"b":"spmt","o":4,"l":"Partial 1 level","x":[0,127]},"ro2":{"b":"spmt","o":5,"l":"Partial 2 level","x":[0,127]},"ro3":{"b":"spmt","o":6,"l":"Partial 3 level","x":[0,127]},"ro4":{"b":"spmt","o":7,"l":"Partial 4 level","x":[0,127]},"xm12":{"b":"spmt","o":8,"l":"Cross mod depth","x":[0,10800],"n":4},"xm34":{"b":"spmt","o":12,"l":"Cross mod depth","x":[0,10800],"n":4},"xx12":{"b":"spmt","o":21,"l":"Cross mod depth","x":[0,127]},"xx34":{"b":"spmt","o":22,"l":"Cross mod depth","x":[0,127]},"xo1":{"b":"spmt","o":16,"l":"Partial 1 level","x":[0,127]},"xo2":{"b":"spmt","o":17,"l":"Partial 2 level","x":[0,127]},"xo3":{"b":"spmt","o":18,"l":"Partial 3 level","x":[0,127]},"xo4":{"b":"spmt","o":19,"l":"Partial 4 level","x":[0,127]},"phase":{"b":"spmt","o":20,"l":"Lock oscillator phase","x":[0,1],"k":"sw"},"velCtl":{"b":"pmt","o":0,"l":"Switch partials by velocity","x":[0,3],"k":"list","i":9},"pmtCurve":{"b":"pmt","o":1,"l":"Fade curve","x":[0,1],"k":"list","i":10},"kLo":{"b":"pmt","o":3,"l":"Lowest key","x":[0,127],"t":9,"k":"note"},"kHi":{"b":"pmt","o":4,"l":"Highest key","x":[0,127],"t":9,"k":"note"},"kFLo":{"b":"pmt","o":5,"l":"Fade low","x":[0,127],"t":9},"kFHi":{"b":"pmt","o":6,"l":"Fade high","x":[0,127],"t":9},"vLo":{"b":"pmt","o":7,"l":"Velocity low","x":[1,127],"t":9},"vHi":{"b":"pmt","o":8,"l":"Velocity high","x":[1,127],"t":9},"vFLo":{"b":"pmt","o":9,"l":"Vel fade low","x":[0,127],"t":9},"vFHi":{"b":"pmt","o":10,"l":"Vel fade high","x":[0,127],"t":9},"osc":{"b":"spart","o":0,"l":"Source","x":[0,4],"k":"list","i":11},"wGrp":{"b":"part","o":27,"l":"Wave group","x":[0,3],"k":"list","i":12},"wId":{"b":"part","o":28,"l":"Wave bank","x":[0,16383],"n":4},"wL":{"b":"part","o":32,"l":"Wave (left)","x":[0,16383],"n":4},"wR":{"b":"part","o":36,"l":"Wave (right)","x":[0,16383],"n":4},"va":{"b":"spart","o":1,"l":"Waveform","x":[0,8],"k":"list","i":13},"vaInv":{"b":"spart","o":22,"l":"Invert wave","x":[0,1],"k":"sw"},"sync":{"b":"spart","o":2,"l":"Sync wave","x":[0,47],"n":4,"k":"list","i":14},"gain":{"b":"part","o":40,"l":"Wave gain","x":[0,5],"u":"dB","k":"list","i":15},"pw":{"b":"spart","o":6,"l":"Pulse width","x":[0,127]},"pwm":{"b":"spart","o":7,"l":"Pulse width by LFO","x":[1,127],"c":64},"ssaw":{"b":"spart","o":8,"l":"Detune","x":[0,127]},"click":{"b":"spart","o":9,"l":"Key click","x":[0,3],"k":"list","i":16},"fat":{"b":"spart","o":17,"l":"Fat","x":[0,127]},"att":{"b":"spart","o":19,"l":"Oscillator level","x":[0,255],"n":2},"fxm":{"b":"part","o":41,"l":"FXM (frequency modulation)","x":[0,1],"k":"sw"},"fxmCol":{"b":"part","o":42,"l":"FXM color","x":[1,4]},"fxmDep":{"b":"part","o":43,"l":"FXM depth","x":[0,16]},"dMode":{"b":"part","o":13,"l":"Note delay mode","x":[0,3],"k":"list","i":17},"dSync":{"b":"part","o":14,"l":"Note delay follows tempo","x":[0,1],"k":"sw"},"dNote":{"b":"part","o":15,"l":"Note delay","x":[0,21],"k":"list","i":18},"dTime":{"b":"part","o":16,"l":"Note delay","x":[0,1023],"n":4},"wSync":{"b":"part","o":127,"l":"Wave follows tempo","x":[0,1],"k":"sw"},"pCoarse":{"b":"part","o":1,"l":"Transpose","x":[16,112],"c":64},"pFine":{"b":"part","o":2,"l":"Fine tune","x":[14,114],"c":64,"u":"cent"},"pRnd":{"b":"part","o":3,"l":"Random pitch","x":[0,1200],"n":4,"u":"cent"},"pKF":{"b":"part","o":44,"l":"Follow the keys","x":[824,1224],"n":4,"c":1024},"pVib":{"b":"part","o":80,"l":"Vibrato amount","x":[28,228],"n":2,"c":128},"pSt":{"b":"part","o":124,"l":"Stereo detune","x":[14,114],"c":64,"u":"cent"},"pDep":{"b":"pitch","o":0,"l":"Envelope amount","x":[28,228],"n":2,"c":128},"pVS":{"b":"pitch","o":2,"l":"Envelope by velocity","x":[28,228],"n":2,"c":128},"pT1V":{"b":"pitch","o":4,"l":"Attack by velocity","x":[28,228],"n":2,"c":128},"pT4V":{"b":"pitch","o":6,"l":"Release by velocity","x":[28,228],"n":2,"c":128},"pTKF":{"b":"part","o":74,"l":"Envelope time follows the keys","x":[28,228],"n":2,"c":128},"pVC":{"b":"pitch","o":44,"l":"Envelope velocity curve","x":[0,7],"k":"list","i":19},"pTrg":{"b":"spart","o":24,"l":"LFO restarts the envelope","x":[0,1],"k":"sw"},"pT1":{"b":"pitch","o":8,"l":"Attack","x":[0,1023],"n":4},"pT2":{"b":"pitch","o":12,"l":"Time 2","x":[0,1023],"n":4},"pT3":{"b":"pitch","o":16,"l":"Decay","x":[0,1023],"n":4},"pT4":{"b":"pitch","o":20,"l":"Release","x":[0,1023],"n":4},"pL0":{"b":"pitch","o":24,"l":"Start level","x":[513,1535],"n":4,"c":1024},"pL1":{"b":"pitch","o":28,"l":"Level 1","x":[513,1535],"n":4,"c":1024},"pL2":{"b":"pitch","o":32,"l":"Level 2","x":[513,1535],"n":4,"c":1024},"pL3":{"b":"pitch","o":36,"l":"Sustain","x":[513,1535],"n":4,"c":1024},"pL4":{"b":"pitch","o":40,"l":"End level","x":[513,1535],"n":4,"c":1024},"fKind":{"b":"spart","o":14,"l":"Filter model","x":[0,1],"k":"list","i":20},"tvf":{"b":"part","o":49,"l":"Filter type","x":[0,6],"k":"list","i":21},"vcf":{"b":"spart","o":18,"l":"VCF type","x":[0,3],"k":"list","i":22},"slope":{"b":"spart","o":15,"l":"Slope","x":[0,2],"u":"dB/oct","k":"list","i":23},"hpf":{"b":"spart","o":10,"l":"Low cut","x":[0,1023],"n":4},"cut":{"b":"part","o":50,"l":"Cutoff","x":[0,1023],"n":4},"cKF":{"b":"part","o":54,"l":"Follow the keys","x":[824,1224],"n":4,"c":1024},"cVC":{"b":"part","o":58,"l":"Velocity curve","x":[0,7]},"cVS":{"b":"part","o":59,"l":"Cutoff by velocity","x":[28,228],"n":2,"c":128},"kfBase":{"b":"spart","o":21,"l":"Follow the keys from","x":[0,127]},"res":{"b":"part","o":61,"l":"Resonance","x":[0,1023],"n":4},"rVS":{"b":"part","o":65,"l":"Resonance by velocity","x":[28,228],"n":2,"c":128},"cVib":{"b":"part","o":82,"l":"Vibrato amount","x":[28,228],"n":2,"c":128},"fDep":{"b":"filt","o":0,"l":"Envelope amount","x":[1,127],"c":64},"fDepF":{"b":"spart","o":23,"l":"Envelope amount, fine","x":[1,127],"c":64},"fVC":{"b":"filt","o":1,"l":"Envelope velocity curve","x":[0,7]},"fVS":{"b":"filt","o":2,"l":"Envelope by velocity","x":[28,228],"n":2,"c":128},"fT1V":{"b":"filt","o":4,"l":"Attack by velocity","x":[28,228],"n":2,"c":128},"fT4V":{"b":"filt","o":6,"l":"Release by velocity","x":[28,228],"n":2,"c":128},"fTKF":{"b":"part","o":76,"l":"Envelope time follows the keys","x":[28,228],"n":2,"c":128},"fTrg":{"b":"spart","o":25,"l":"LFO restarts the envelope","x":[0,1],"k":"sw"},"fT1":{"b":"filt","o":8,"l":"Attack","x":[0,1023],"n":4},"fT2":{"b":"filt","o":12,"l":"Time 2","x":[0,1023],"n":4},"fT3":{"b":"filt","o":16,"l":"Decay","x":[0,1023],"n":4},"fT4":{"b":"filt","o":20,"l":"Release","x":[0,1023],"n":4},"fL0":{"b":"filt","o":24,"l":"Start level","x":[0,1023],"n":4},"fL1":{"b":"filt","o":28,"l":"Level 1","x":[0,1023],"n":4},"fL2":{"b":"filt","o":32,"l":"Level 2","x":[0,1023],"n":4},"fL3":{"b":"filt","o":36,"l":"Sustain","x":[0,1023],"n":4},"fL4":{"b":"filt","o":40,"l":"End level","x":[0,1023],"n":4},"aLev":{"b":"part","o":0,"l":"Level","x":[0,127]},"aVC":{"b":"part","o":71,"l":"Velocity curve","x":[0,7]},"aVS":{"b":"part","o":72,"l":"Level by velocity","x":[28,228],"n":2,"c":128},"bias":{"b":"part","o":67,"l":"Level across the keys","x":[28,228],"n":2,"c":128},"biasPos":{"b":"part","o":69,"l":"Starting at key","x":[0,127]},"biasDir":{"b":"part","o":70,"l":"Direction","x":[0,3],"k":"list","i":24},"aPan":{"b":"part","o":7,"l":"Pan","x":[0,127],"k":"pan"},"aPanKF":{"b":"part","o":8,"l":"Pan follows the keys","x":[28,228],"n":2,"c":128},"aPanR":{"b":"part","o":10,"l":"Random pan","x":[0,63]},"aPanA":{"b":"part","o":11,"l":"Alternating pan","x":[0,127],"k":"pan"},"aVib":{"b":"part","o":84,"l":"Vibrato amount","x":[28,228],"n":2,"c":128},"width":{"b":"part","o":123,"l":"Stereo width","x":[0,100]},"aT1V":{"b":"amp","o":0,"l":"Attack by velocity","x":[28,228],"n":2,"c":128},"aT4V":{"b":"amp","o":2,"l":"Release by velocity","x":[28,228],"n":2,"c":128},"aTrg":{"b":"spart","o":26,"l":"LFO restarts the envelope","x":[0,1],"k":"sw"},"aT1":{"b":"amp","o":4,"l":"Attack","x":[0,1023],"n":4},"aT2":{"b":"amp","o":8,"l":"Time 2","x":[0,1023],"n":4},"aT3":{"b":"amp","o":12,"l":"Decay","x":[0,1023],"n":4},"aT4":{"b":"amp","o":16,"l":"Release","x":[0,1023],"n":4},"aL1":{"b":"amp","o":20,"l":"Level 1","x":[0,1023],"n":4},"aL2":{"b":"amp","o":24,"l":"Level 2","x":[0,1023],"n":4},"aL3":{"b":"amp","o":28,"l":"Sustain","x":[0,1023],"n":4},"aTKF":{"b":"part","o":78,"l":"Envelope time follows the keys","x":[28,228],"n":2,"c":128},"l1Wave":{"b":"lfo","o":0,"l":"Waveform","x":[0,10],"k":"list","i":25},"l1Sync":{"b":"lfo","o":1,"l":"Follow tempo","x":[0,1],"k":"sw"},"l1Note":{"b":"lfo","o":2,"l":"Rate","x":[0,22],"k":"list","i":26},"l1Rate":{"b":"lfo","o":4,"l":"Rate","x":[0,1023],"n":4},"l1Ofs":{"b":"lfo","o":8,"l":"Offset","x":[28,228],"n":2,"c":128},"l1Det":{"b":"lfo","o":10,"l":"Rate variation","x":[0,127]},"l1Dly":{"b":"lfo","o":11,"l":"Delay","x":[0,1023],"n":4},"l1DlyKF":{"b":"lfo","o":15,"l":"Delay follows the keys","x":[28,228],"n":2,"c":128},"l1Fade":{"b":"lfo","o":17,"l":"Fade mode","x":[0,3],"k":"list","i":27},"l1FadeT":{"b":"lfo","o":18,"l":"Fade time","x":[0,1023],"n":4},"l1Key":{"b":"lfo","o":22,"l":"Restart on every key","x":[0,1],"k":"sw"},"l1P":{"b":"lfo","o":23,"l":"To pitch","x":[28,228],"n":2,"c":128},"l1F":{"b":"lfo","o":25,"l":"To filter","x":[28,228],"n":2,"c":128},"l1A":{"b":"lfo","o":27,"l":"To level","x":[28,228],"n":2,"c":128},"l1Pan":{"b":"lfo","o":29,"l":"To pan","x":[1,127],"c":64},"l1Ph":{"b":"lfo","o":30,"l":"Start phase","x":[0,3]},"l2Wave":{"b":"lfo","o":79,"l":"Waveform","x":[0,10],"k":"list","i":25},"l2Sync":{"b":"lfo","o":80,"l":"Follow tempo","x":[0,1],"k":"sw"},"l2Note":{"b":"lfo","o":81,"l":"Rate","x":[0,22],"k":"list","i":26},"l2Rate":{"b":"lfo","o":83,"l":"Rate","x":[0,1023],"n":4},"l2Ofs":{"b":"lfo","o":87,"l":"Offset","x":[28,228],"n":2,"c":128},"l2Det":{"b":"lfo","o":89,"l":"Rate variation","x":[0,127]},"l2Dly":{"b":"lfo","o":90,"l":"Delay","x":[0,1023],"n":4},"l2DlyKF":{"b":"lfo","o":94,"l":"Delay follows the keys","x":[28,228],"n":2,"c":128},"l2Fade":{"b":"lfo","o":96,"l":"Fade mode","x":[0,3],"k":"list","i":27},"l2FadeT":{"b":"lfo","o":97,"l":"Fade time","x":[0,1023],"n":4},"l2Key":{"b":"lfo","o":101,"l":"Restart on every key","x":[0,1],"k":"sw"},"l2P":{"b":"lfo","o":102,"l":"To pitch","x":[28,228],"n":2,"c":128},"l2F":{"b":"lfo","o":104,"l":"To filter","x":[28,228],"n":2,"c":128},"l2A":{"b":"lfo","o":106,"l":"To level","x":[28,228],"n":2,"c":128},"l2Pan":{"b":"lfo","o":108,"l":"To pan","x":[1,127],"c":64},"l2Ph":{"b":"lfo","o":109,"l":"Start phase","x":[0,3]},"l1Len":{"b":"lfo","o":3,"l":"Steps","x":[0,15],"c":-1},"l1S1":{"b":"lfo","o":31,"l":"Step 1","x":[56,200],"n":2,"c":128},"l1S2":{"b":"lfo","o":33,"l":"Step 2","x":[56,200],"n":2,"c":128},"l1S3":{"b":"lfo","o":35,"l":"Step 3","x":[56,200],"n":2,"c":128},"l1S4":{"b":"lfo","o":37,"l":"Step 4","x":[56,200],"n":2,"c":128},"l1S5":{"b":"lfo","o":39,"l":"Step 5","x":[56,200],"n":2,"c":128},"l1S6":{"b":"lfo","o":41,"l":"Step 6","x":[56,200],"n":2,"c":128},"l1S7":{"b":"lfo","o":43,"l":"Step 7","x":[56,200],"n":2,"c":128},"l1S8":{"b":"lfo","o":45,"l":"Step 8","x":[56,200],"n":2,"c":128},"l1S9":{"b":"lfo","o":47,"l":"Step 9","x":[56,200],"n":2,"c":128},"l1S10":{"b":"lfo","o":49,"l":"Step 10","x":[56,200],"n":2,"c":128},"l1S11":{"b":"lfo","o":51,"l":"Step 11","x":[56,200],"n":2,"c":128},"l1S12":{"b":"lfo","o":53,"l":"Step 12","x":[56,200],"n":2,"c":128},"l1S13":{"b":"lfo","o":55,"l":"Step 13","x":[56,200],"n":2,"c":128},"l1S14":{"b":"lfo","o":57,"l":"Step 14","x":[56,200],"n":2,"c":128},"l1S15":{"b":"lfo","o":59,"l":"Step 15","x":[56,200],"n":2,"c":128},"l1S16":{"b":"lfo","o":61,"l":"Step 16","x":[56,200],"n":2,"c":128},"l1C1":{"b":"lfo","o":63,"l":"Step 1","x":[0,36]},"l1C2":{"b":"lfo","o":64,"l":"Step 2","x":[0,36]},"l1C3":{"b":"lfo","o":65,"l":"Step 3","x":[0,36]},"l1C4":{"b":"lfo","o":66,"l":"Step 4","x":[0,36]},"l1C5":{"b":"lfo","o":67,"l":"Step 5","x":[0,36]},"l1C6":{"b":"lfo","o":68,"l":"Step 6","x":[0,36]},"l1C7":{"b":"lfo","o":69,"l":"Step 7","x":[0,36]},"l1C8":{"b":"lfo","o":70,"l":"Step 8","x":[0,36]},"l1C9":{"b":"lfo","o":71,"l":"Step 9","x":[0,36]},"l1C10":{"b":"lfo","o":72,"l":"Step 10","x":[0,36]},"l1C11":{"b":"lfo","o":73,"l":"Step 11","x":[0,36]},"l1C12":{"b":"lfo","o":74,"l":"Step 12","x":[0,36]},"l1C13":{"b":"lfo","o":75,"l":"Step 13","x":[0,36]},"l1C14":{"b":"lfo","o":76,"l":"Step 14","x":[0,36]},"l1C15":{"b":"lfo","o":77,"l":"Step 15","x":[0,36]},"l1C16":{"b":"lfo","o":78,"l":"Step 16","x":[0,36]},"l2Len":{"b":"lfo","o":82,"l":"Steps","x":[0,15],"c":-1},"l2S1":{"b":"lfo","o":110,"l":"Step 1","x":[56,200],"n":2,"c":128},"l2S2":{"b":"lfo","o":112,"l":"Step 2","x":[56,200],"n":2,"c":128},"l2S3":{"b":"lfo","o":114,"l":"Step 3","x":[56,200],"n":2,"c":128},"l2S4":{"b":"lfo","o":116,"l":"Step 4","x":[56,200],"n":2,"c":128},"l2S5":{"b":"lfo","o":118,"l":"Step 5","x":[56,200],"n":2,"c":128},"l2S6":{"b":"lfo","o":120,"l":"Step 6","x":[56,200],"n":2,"c":128},"l2S7":{"b":"lfo","o":122,"l":"Step 7","x":[56,200],"n":2,"c":128},"l2S8":{"b":"lfo","o":124,"l":"Step 8","x":[56,200],"n":2,"c":128},"l2S9":{"b":"lfo","o":126,"l":"Step 9","x":[56,200],"n":2,"c":128},"l2S10":{"b":"lfo","o":128,"l":"Step 10","x":[56,200],"n":2,"c":128},"l2S11":{"b":"lfo","o":130,"l":"Step 11","x":[56,200],"n":2,"c":128},"l2S12":{"b":"lfo","o":132,"l":"Step 12","x":[56,200],"n":2,"c":128},"l2S13":{"b":"lfo","o":134,"l":"Step 13","x":[56,200],"n":2,"c":128},"l2S14":{"b":"lfo","o":136,"l":"Step 14","x":[56,200],"n":2,"c":128},"l2S15":{"b":"lfo","o":138,"l":"Step 15","x":[56,200],"n":2,"c":128},"l2S16":{"b":"lfo","o":140,"l":"Step 16","x":[56,200],"n":2,"c":128},"l2C1":{"b":"lfo","o":142,"l":"Step 1","x":[0,36]},"l2C2":{"b":"lfo","o":143,"l":"Step 2","x":[0,36]},"l2C3":{"b":"lfo","o":144,"l":"Step 3","x":[0,36]},"l2C4":{"b":"lfo","o":145,"l":"Step 4","x":[0,36]},"l2C5":{"b":"lfo","o":146,"l":"Step 5","x":[0,36]},"l2C6":{"b":"lfo","o":147,"l":"Step 6","x":[0,36]},"l2C7":{"b":"lfo","o":148,"l":"Step 7","x":[0,36]},"l2C8":{"b":"lfo","o":149,"l":"Step 8","x":[0,36]},"l2C9":{"b":"lfo","o":150,"l":"Step 9","x":[0,36]},"l2C10":{"b":"lfo","o":151,"l":"Step 10","x":[0,36]},"l2C11":{"b":"lfo","o":152,"l":"Step 11","x":[0,36]},"l2C12":{"b":"lfo","o":153,"l":"Step 12","x":[0,36]},"l2C13":{"b":"lfo","o":154,"l":"Step 13","x":[0,36]},"l2C14":{"b":"lfo","o":155,"l":"Step 14","x":[0,36]},"l2C15":{"b":"lfo","o":156,"l":"Step 15","x":[0,36]},"l2C16":{"b":"lfo","o":157,"l":"Step 16","x":[0,36]},"eq":{"b":"eq","o":26,"l":"EQ","x":[0,1],"k":"sw"},"eLG":{"b":"eq","o":0,"l":"Low gain","x":[784,1264],"n":4,"c":1024,"s":0.1,"u":"dB"},"eMG":{"b":"eq","o":4,"l":"Mid gain","x":[784,1264],"n":4,"c":1024,"s":0.1,"u":"dB"},"eHG":{"b":"eq","o":8,"l":"High gain","x":[784,1264],"n":4,"c":1024,"s":0.1,"u":"dB"},"eLF":{"b":"eq","o":12,"l":"Low frequency","x":[20,16000],"n":4,"u":"Hz"},"eMF":{"b":"eq","o":16,"l":"Mid frequency","x":[20,16000],"n":4,"u":"Hz"},"eHF":{"b":"eq","o":20,"l":"High frequency","x":[20,16000],"n":4,"u":"Hz"},"eQ":{"b":"eq","o":24,"l":"Mid width","x":[5,160],"n":2,"s":0.1},"out":{"b":"part","o":26,"l":"Output","x":[0,1],"k":"list","i":28},"rev":{"b":"part","o":21,"l":"Reverb send","x":[0,127]},"envMode":{"b":"part","o":12,"l":"Envelope mode","x":[0,1],"k":"list","i":29},"damp":{"b":"part","o":122,"l":"Ring freely above key","x":[0,127],"k":"list","i":30},"dampDec":{"b":"part","o":125,"l":"Free ring decay","x":[28,228],"n":2,"c":128},"rxB":{"b":"part","o":22,"l":"Pitch bend","x":[0,1],"k":"sw"},"rxE":{"b":"part","o":23,"l":"Expression","x":[0,1],"k":"sw"},"rxH":{"b":"part","o":24,"l":"Hold","x":[0,1],"k":"sw"},"redamp":{"b":"part","o":25,"l":"Redamper","x":[0,1],"k":"sw"},"softEq":{"b":"part","o":48,"l":"Soft pedal tone","x":[0,100]},"m1S":{"b":"part","o":86,"l":"Source","x":[0,108],"k":"list","i":31},"m1D1":{"b":"part","o":87,"l":"Target","x":[0,48],"k":"list","i":32},"m1A1":{"b":"part","o":88,"l":"Amount","x":[1,127],"c":64},"m1D2":{"b":"part","o":89,"l":"Target","x":[0,48],"k":"list","i":32},"m1A2":{"b":"part","o":90,"l":"Amount","x":[1,127],"c":64},"m1D3":{"b":"part","o":91,"l":"Target","x":[0,48],"k":"list","i":32},"m1A3":{"b":"part","o":92,"l":"Amount","x":[1,127],"c":64},"m1D4":{"b":"part","o":93,"l":"Target","x":[0,48],"k":"list","i":32},"m1A4":{"b":"part","o":94,"l":"Amount","x":[1,127],"c":64},"m2S":{"b":"part","o":95,"l":"Source","x":[0,108],"k":"list","i":31},"m2D1":{"b":"part","o":96,"l":"Target","x":[0,48],"k":"list","i":32},"m2A1":{"b":"part","o":97,"l":"Amount","x":[1,127],"c":64},"m2D2":{"b":"part","o":98,"l":"Target","x":[0,48],"k":"list","i":32},"m2A2":{"b":"part","o":99,"l":"Amount","x":[1,127],"c":64},"m2D3":{"b":"part","o":100,"l":"Target","x":[0,48],"k":"list","i":32},"m2A3":{"b":"part","o":101,"l":"Amount","x":[1,127],"c":64},"m2D4":{"b":"part","o":102,"l":"Target","x":[0,48],"k":"list","i":32},"m2A4":{"b":"part","o":103,"l":"Amount","x":[1,127],"c":64},"m3S":{"b":"part","o":104,"l":"Source","x":[0,108],"k":"list","i":31},"m3D1":{"b":"part","o":105,"l":"Target","x":[0,48],"k":"list","i":32},"m3A1":{"b":"part","o":106,"l":"Amount","x":[1,127],"c":64},"m3D2":{"b":"part","o":107,"l":"Target","x":[0,48],"k":"list","i":32},"m3A2":{"b":"part","o":108,"l":"Amount","x":[1,127],"c":64},"m3D3":{"b":"part","o":109,"l":"Target","x":[0,48],"k":"list","i":32},"m3A3":{"b":"part","o":110,"l":"Amount","x":[1,127],"c":64},"m3D4":{"b":"part","o":111,"l":"Target","x":[0,48],"k":"list","i":32},"m3A4":{"b":"part","o":112,"l":"Amount","x":[1,127],"c":64},"m4S":{"b":"part","o":113,"l":"Source","x":[0,108],"k":"list","i":31},"m4D1":{"b":"part","o":114,"l":"Target","x":[0,48],"k":"list","i":32},"m4A1":{"b":"part","o":115,"l":"Amount","x":[1,127],"c":64},"m4D2":{"b":"part","o":116,"l":"Target","x":[0,48],"k":"list","i":32},"m4A2":{"b":"part","o":117,"l":"Amount","x":[1,127],"c":64},"m4D3":{"b":"part","o":118,"l":"Target","x":[0,48],"k":"list","i":32},"m4A3":{"b":"part","o":119,"l":"Amount","x":[1,127],"c":64},"m4D4":{"b":"part","o":120,"l":"Target","x":[0,48],"k":"list","i":32},"m4A4":{"b":"part","o":121,"l":"Amount","x":[1,127],"c":64},"portaCurve":{"b":"common","o":52,"l":"Glide curve","x":[0,2],"k":"list","i":33},"lfoLock":{"b":"common","o":53,"l":"Lock LFOs together","x":[0,1],"k":"sw"},"drift":{"b":"syn","o":5,"l":"Pitch drift","x":[0,255],"n":2},"driftCyc":{"b":"syn","o":7,"l":"Pitch drift cycle","x":[0,8],"k":"list","i":34},"cond":{"b":"syn","o":8,"l":"Condition (aging)","x":[0,100]},"cho":{"b":"part","o":20,"l":"Chorus send","x":[0,127]},"pDown":{"b":"spart","o":27,"l":"Pitch drop","x":[0,120]},"vcfGain":{"b":"spart","o":28,"l":"Filter gain correction","x":[0,127]}},"lists":[["LAST","LOUDEST"],["OFF","1","2","3"],["MONO","POLY"],["0","1","2","3","4","5","6","7","8","9","10","11","12","OFF"],["NORMAL","LEGATO"],["RATE","TIME"],["PITCH","NOTE"],["NORMAL","CATCH+LAST"],["OFF","SYNC","RING","XMOD","XMOD2"],["OFF","ON","RANDOM","CYCLE"],["EXP","LINEAR"],["PCM","VA","PCM-Sync","SuperSAW","Noise"],["INT","EXP","SAMP","MSAMP"],["SAW","SQR","TRI","SIN","RAMP","JUNO","TRI2","TRI3","SIN2"],["White Nz","Polishing Nz","Dentist Nz","Machine Nz","Tekno Lead","Syn Strings","Saw Sync","DistSaw Wave","Sync Wave","FeedbackWave","SubOSC Wave","Doo","MMM Vox","Digital Vox","Spark Vox","Aah Formant","Eeh Formant","Iih Formant","Ooh Formant","Bell Wave","Digi Wave 1","Digi Wave 2","Cutters","Bad Axe L","Bad Axe R","Vint. EP mp","X-Mod Wave 1","X-Mod Wave 2","X-Mod Wave 3","X-Mod Wave 4","X-Mod Wave 5","Sync Saw","Sync Squ","Sync Pulse","Sync Tri","Sync Sine","Organ Wave","Lead Wave 1","Lead Wave 2","Engine Nz 1","Engine Nz 2","Engine Nz 3","Engine Nz 4","MG Tri Saw","SH-101 SubOS","JP-8 Tri","JP-8 Sine","JX-8P Pulse"],["-18","-12","-6","0","+6","+12"],["SOFT","HARD","NATURAL","OFF"],["NORMAL","HOLD","KEYOFF-NORMAL","KEYOFF_DECAY"],["1/64T","1/64","1/32T","1/32","1/16T","1/32.","1/16","1/8T","1/16.","1/8","1/4T","1/8.","1/4","1/2T","1/4.","1/2","1T","1/2.","1","2T","1.","2"],["FIXED","1","2","3","4","5","6","7"],["TVF","VCF"],["OFF","LPF","BPF","HPF","PKG","LPF2","LPF3"],["1","2","3","4"],["-12","-18","-24"],["LOWER","UPPER","LOWER&UPPER","ALL"],["SIN","TRI","SAW-UP","SAW-DW","SQR","RND","TRP","S&H","CHS","VSIN","STEP"],["1/64T","1/64","1/32T","1/32","1/16T","1/32.","1/16","1/8T","1/16.","1/8","1/4T","1/8.","1/4","1/2T","1/4.","1/2","1T","1/2.","1","2T","1.","2","4"],["ON-IN","ON-OUT","OFF-IN","OFF-OUT"],["DRY","MFX"],["NO-SUS","SUSTAIN"],["OFF","1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20","21","22","23","24","25","26","27","28","29","30","31","32","33","34","35","36","37","38","39","40","41","42","43","44","45","46","47","48","49","50","51","52","53","54","55","56","57","58","59","60","61","62","63","64","65","66","67","68","69","70","71","72","73","74","75","76","77","78","79","80","81","82","83","84","85","86","87","88","89","90","91","92","93","94","95","96","97","98","99","100","101","102","103","104","105","106","107","108","109","110","111","112","113","114","115","116","117","118","119","120","121","122","123","124","125","126","127"],["OFF","CC01: MODULATION","CC02: BREATH","CC03","CC04: FOOT","CC05","CC06","CC07: LEVEL","CC08","CC09","CC10: PAN","CC11: EXPRESSION","CC12","CC13","CC14","CC15","CC16","CC17","CC18","CC19","CC20","CC21","CC22","CC23","CC24","CC25","CC26","CC27","CC28","CC29","CC30","CC31","CC33","CC34","CC35","CC36","CC37","CC38","CC39","CC40","CC41","CC42","CC43","CC44","CC45","CC46","CC47","CC48","CC49","CC50","CC51","CC52","CC53","CC54","CC55","CC56","CC57","CC58","CC59","CC60","CC61","CC62","CC63","CC64: HOLD","CC65","CC66: SOSTENUTO","CC67: SOFT","CC68","CC69","CC70","CC71","CC72","CC73","CC74","CC75","CC76","CC77","CC78","CC79","CC80","CC81","CC82","CC83","CC84","CC85","CC86","CC87","CC88","CC89","CC90","CC91","CC92","CC93","CC94","CC95","BEND","AFTERTOUCH","SYS-CTRL1","SYS-CTRL2","SYS-CTRL3","SYS-CTRL4","VELOCITY","KEYFOLLOW","TEMPO","LFO1","LFO2","PIT-ENV","FLT-ENV","AMP-ENV"],["OFF","PCH","CUT","RES","LEV","PAN","CHO","REV","PIT-LFO1","PIT-LFO2","FLT-LFO1","FLT-LFO2","AMP-LFO1","AMP-LFO2","PAN-LFO1","PAN-LFO2","LFO1-RATE","LFO2-RATE","PIT-ATK","PIT-DCY","PIT-REL","FLT-ATK","FLT-DCY","FLT-REL","AMP-ATK","AMP-DCY","AMP-REL","PMT","FXM","MFX_CTRL1","MFX_CTRL2","MFX_CTRL3","MFX_CTRL4","PW","PWM","FAT","XMOD","LFO1_STEP","LFO2_STEP","SSAW-DETN","PIT_DEPTH","FLT_DEPTH","AMP_DEPTH","XMOD2","ATT","RING-OSC1-LEV","RING-OSC2-LEV","XMOD-OSC1-LEV","XMOD-OSC2-LEV"],["LIN","EXP-L","EXP-H"],["FREE","1","2","3","4","5","6","7","8"]],"zc":{"common":{"at":[0],"f":[0,0,32,127,0,1,0,0,1,0,32,127,1,1,0,0,2,0,32,127,2,1,0,0,3,0,32,127,3,1,0,0,4,0,32,127,4,1,0,0,5,0,32,127,5,1,0,0,6,0,32,127,6,1,0,0,7,0,32,127,7,1,0,0,8,0,32,127,8,1,0,0,9,0,32,127,9,1,0,0,10,0,32,127,10,1,0,0,11,0,32,127,11,1,0,0,12,0,32,127,12,1,0,0,13,0,32,127,13,1,0,0,14,0,32,127,14,1,0,0,15,0,32,127,15,1,0,0,16,0,0,49,16,1,0,0,17,4,0,0,19,1,0,0,21,0,0,127,20,1,0,0,22,0,0,127,21,1,1,64,23,0,0,1,24,1,0,0,24,0,16,112,25,1,1,64,25,0,14,114,26,1,1,64,26,0,61,67,27,1,1,64,27,0,0,3,28,1,0,0,28,0,0,127,29,1,0,0,29,0,0,1,30,1,0,0,30,0,0,1,31,1,0,0,31,0,0,13,32,1,0,0,32,0,0,1,33,1,0,0,33,0,0,1,34,1,0,0,34,0,0,1,35,1,0,0,35,0,0,1,37,1,0,0,36,4,0,1023,38,2,0,0,40,0,0,48,40,1,0,0,41,0,0,48,41,1,0,0,42,0,0,1,42,1,0,0,43,0,0,100,43,1,0,0,44,2,0,0,44,1,0,0,46,2,0,0,45,1,0,0,48,2,0,0,46,1,0,0,50,2,0,0,47,1,0,0,52,0,0,2,48,1,0,0,53,0,0,1,49,1,0,0]},"mfx":{"at":[64],"f":[0,0,0,90,0,1,0,0,1,0,0,1,1,1,0,0,2,0,0,127,2,1,0,0,3,0,0,127,3,1,0,0,4,0,0,100,4,1,0,0,5,0,1,127,5,1,1,64,6,0,0,100,6,1,0,0,7,0,1,127,7,1,1,64,8,0,0,100,8,1,0,0,9,0,1,127,9,1,1,64,10,0,0,100,10,1,0,0,11,0,1,127,11,1,1,64,12,0,0,11,12,1,0,0,13,0,0,11,13,1,0,0,14,0,0,11,14,1,0,0,15,0,0,11,15,1,0,0,16,4,12768,52768,16,2,1,32768,20,4,12768,52768,18,2,1,32768,24,4,12768,52768,20,2,1,32768,28,4,12768,52768,22,2,1,32768,32,4,12768,52768,24,2,1,32768,36,4,12768,52768,26,2,1,32768,40,4,12768,52768,28,2,1,32768,44,4,12768,52768,30,2,1,32768,48,4,12768,52768,32,2,1,32768,52,4,12768,52768,34,2,1,32768,56,4,12768,52768,36,2,1,32768,60,4,12768,52768,38,2,1,32768,64,4,12768,52768,40,2,1,32768,68,4,12768,52768,42,2,1,32768,72,4,12768,52768,44,2,1,32768,76,4,12768,52768,46,2,1,32768,80,4,12768,52768,48,2,1,32768,84,4,12768,52768,50,2,1,32768,88,4,12768,52768,52,2,1,32768,92,4,12768,52768,54,2,1,32768,96,4,12768,52768,56,2,1,32768,100,4,12768,52768,58,2,1,32768,104,4,12768,52768,60,2,1,32768,108,4,12768,52768,62,2,1,32768,112,4,12768,52768,64,2,1,32768,116,4,12768,52768,66,2,1,32768,120,4,12768,52768,68,2,1,32768,124,4,12768,52768,70,2,1,32768,128,4,12768,52768,72,2,1,32768,132,4,12768,52768,74,2,1,32768,136,4,12768,52768,76,2,1,32768,140,4,12768,52768,78,2,1,32768]},"pmt":{"at":[148],"f":[0,0,0,3,0,1,0,0,1,0,0,1,1,1,0,0,2,0,0,1,4,1,0,0,3,0,0,127,8,1,0,0,4,0,0,127,9,1,0,0,5,0,0,127,10,1,0,0,6,0,0,127,11,1,0,0,7,0,1,127,12,1,0,0,8,0,1,127,13,1,0,0,9,0,0,127,14,1,0,0,10,0,0,127,15,1,0,0,11,0,0,1,16,1,0,0,12,0,0,127,20,1,0,0,13,0,0,127,21,1,0,0,14,0,0,127,22,1,0,0,15,0,0,127,23,1,0,0,16,0,1,127,24,1,0,0,17,0,1,127,25,1,0,0,18,0,0,127,26,1,0,0,19,0,0,127,27,1,0,0,20,0,0,1,28,1,0,0,21,0,0,127,32,1,0,0,22,0,0,127,33,1,0,0,23,0,0,127,34,1,0,0,24,0,0,127,35,1,0,0,25,0,1,127,36,1,0,0,26,0,1,127,37,1,0,0,27,0,0,127,38,1,0,0,28,0,0,127,39,1,0,0,29,0,0,1,40,1,0,0,30,0,0,127,44,1,0,0,31,0,0,127,45,1,0,0,32,0,0,127,46,1,0,0,33,0,0,127,47,1,0,0,34,0,1,127,48,1,0,0,35,0,1,127,49,1,0,0,36,0,0,127,50,1,0,0,37,0,0,127,51,1,0,0]},"part":{"at":[200,324,448,572],"f":[0,0,0,127,0,1,0,0,1,0,16,112,2,1,1,64,2,0,14,114,3,1,1,64,3,4,0,1200,4,2,0,0,7,0,0,127,6,1,1,64,8,2,28,228,7,1,1,128,10,0,0,63,8,1,0,0,11,0,0,127,9,1,1,64,12,0,0,1,10,1,0,0,13,0,0,3,11,1,0,0,14,0,0,1,12,1,0,0,15,0,0,21,13,1,0,0,16,4,0,1023,14,2,0,0,20,0,0,127,16,1,0,0,21,0,0,127,17,1,0,0,22,0,0,1,18,1,0,0,23,0,0,1,19,1,0,0,24,0,0,1,20,1,0,0,25,0,0,1,21,1,0,0,26,0,0,1,22,1,0,0,27,0,0,3,23,1,0,0,28,4,0,16383,24,2,0,0,32,4,0,16383,26,2,0,0,36,4,0,16383,28,2,0,0,40,0,0,5,30,1,0,0,41,0,0,1,31,1,0,0,42,0,1,4,32,1,0,0,43,0,0,16,33,1,0,0,44,4,824,1224,34,2,1,1024,48,0,0,100,36,1,0,0,49,0,0,6,37,1,0,0,50,4,0,1023,40,2,0,0,54,4,824,1224,42,2,1,1024,58,0,0,7,44,1,0,0,59,2,28,228,45,1,1,128,61,4,0,1023,46,2,0,0,65,2,28,228,48,1,1,128,67,2,28,228,49,1,1,128,69,0,0,127,50,1,0,0,70,0,0,3,51,1,0,0,71,0,0,7,52,1,0,0,72,2,28,228,53,1,1,128,74,2,28,228,54,1,1,128,76,2,28,228,55,1,1,128,78,2,28,228,56,1,1,128,80,2,28,228,57,1,1,128,82,2,28,228,58,1,1,128,84,2,28,228,59,1,1,128,86,0,0,108,60,1,0,0,87,0,0,48,61,1,0,0,88,0,1,127,62,1,1,64,89,0,0,48,63,1,0,0,90,0,1,127,64,1,1,64,91,0,0,48,65,1,0,0,92,0,1,127,66,1,1,64,93,0,0,48,67,1,0,0,94,0,1,127,68,1,1,64,95,0,0,108,72,1,0,0,96,0,0,48,73,1,0,0,97,0,1,127,74,1,1,64,98,0,0,48,75,1,0,0,99,0,1,127,76,1,1,64,100,0,0,48,77,1,0,0,101,0,1,127,78,1,1,64,102,0,0,48,79,1,0,0,103,0,1,127,80,1,1,64,104,0,0,108,84,1,0,0,105,0,0,48,85,1,0,0,106,0,1,127,86,1,1,64,107,0,0,48,87,1,0,0,108,0,1,127,88,1,1,64,109,0,0,48,89,1,0,0,110,0,1,127,90,1,1,64,111,0,0,48,91,1,0,0,112,0,1,127,92,1,1,64,113,0,0,108,96,1,0,0,114,0,0,48,97,1,0,0,115,0,1,127,98,1,1,64,116,0,0,48,99,1,0,0,117,0,1,127,100,1,1,64,118,0,0,48,101,1,0,0,119,0,1,127,102,1,1,64,120,0,0,48,103,1,0,0,121,0,1,127,104,1,1,64,122,0,0,127,108,1,0,0,123,0,0,100,109,1,0,0,124,0,14,114,110,1,1,64,125,2,28,228,111,1,1,128,127,0,0,1,112,1,0,0]},"pitch":{"at":[696,720,744,768],"f":[0,2,28,228,0,1,1,128,2,2,28,228,1,1,1,128,4,2,28,228,2,1,1,128,6,2,28,228,3,1,1,128,8,4,0,1023,4,2,0,0,12,4,0,1023,6,2,0,0,16,4,0,1023,8,2,0,0,20,4,0,1023,10,2,0,0,24,4,513,1535,12,2,1,1024,28,4,513,1535,14,2,1,1024,32,4,513,1535,16,2,1,1024,36,4,513,1535,18,2,1,1024,40,4,513,1535,20,2,1,1024,44,0,0,7,22,1,0,0]},"filt":{"at":[792,816,840,864],"f":[0,0,1,127,0,1,1,64,1,0,0,7,1,1,0,0,2,2,28,228,2,1,1,128,4,2,28,228,3,1,1,128,6,2,28,228,4,1,1,128,8,4,0,1023,6,2,0,0,12,4,0,1023,8,2,0,0,16,4,0,1023,10,2,0,0,20,4,0,1023,12,2,0,0,24,4,0,1023,14,2,0,0,28,4,0,1023,16,2,0,0,32,4,0,1023,18,2,0,0,36,4,0,1023,20,2,0,0,40,4,0,1023,22,2,0,0]},"amp":{"at":[888,904,920,936],"f":[0,2,28,228,0,1,1,128,2,2,28,228,1,1,1,128,4,4,0,1023,2,2,0,0,8,4,0,1023,4,2,0,0,12,4,0,1023,6,2,0,0,16,4,0,1023,8,2,0,0,20,4,0,1023,10,2,0,0,24,4,0,1023,12,2,0,0,28,4,0,1023,14,2,0,0]},"lfo":{"at":[952,1056,1160,1264],"f":[0,0,0,10,0,1,0,0,1,0,0,1,1,1,0,0,2,0,0,22,2,1,0,0,3,0,0,15,3,1,0,0,4,4,0,1023,4,2,0,0,8,2,28,228,6,1,1,128,10,0,0,127,7,1,0,0,11,4,0,1023,8,2,0,0,15,2,28,228,10,1,1,128,17,0,0,3,11,1,0,0,18,4,0,1023,12,2,0,0,22,0,0,1,14,1,0,0,23,2,28,228,15,1,1,128,25,2,28,228,16,1,1,128,27,2,28,228,17,1,1,128,29,0,1,127,18,1,1,64,30,0,0,3,19,1,0,0,31,2,56,200,20,1,1,128,33,2,56,200,21,1,1,128,35,2,56,200,22,1,1,128,37,2,56,200,23,1,1,128,39,2,56,200,24,1,1,128,41,2,56,200,25,1,1,128,43,2,56,200,26,1,1,128,45,2,56,200,27,1,1,128,47,2,56,200,28,1,1,128,49,2,56,200,29,1,1,128,51,2,56,200,30,1,1,128,53,2,56,200,31,1,1,128,55,2,56,200,32,1,1,128,57,2,56,200,33,1,1,128,59,2,56,200,34,1,1,128,61,2,56,200,35,1,1,128,63,0,0,36,36,1,0,0,64,0,0,36,37,1,0,0,65,0,0,36,38,1,0,0,66,0,0,36,39,1,0,0,67,0,0,36,40,1,0,0,68,0,0,36,41,1,0,0,69,0,0,36,42,1,0,0,70,0,0,36,43,1,0,0,71,0,0,36,44,1,0,0,72,0,0,36,45,1,0,0,73,0,0,36,46,1,0,0,74,0,0,36,47,1,0,0,75,0,0,36,48,1,0,0,76,0,0,36,49,1,0,0,77,0,0,36,50,1,0,0,78,0,0,36,51,1,0,0,79,0,0,10,52,1,0,0,80,0,0,1,53,1,0,0,81,0,0,22,54,1,0,0,82,0,0,15,55,1,0,0,83,4,0,1023,56,2,0,0,87,2,28,228,58,1,1,128,89,0,0,127,59,1,0,0,90,4,0,1023,60,2,0,0,94,2,28,228,62,1,1,128,96,0,0,3,63,1,0,0,97,4,0,1023,64,2,0,0,101,0,0,1,66,1,0,0,102,2,28,228,67,1,1,128,104,2,28,228,68,1,1,128,106,2,28,228,69,1,1,128,108,0,1,127,70,1,1,64,109,0,0,3,71,1,0,0,110,2,56,200,72,1,1,128,112,2,56,200,73,1,1,128,114,2,56,200,74,1,1,128,116,2,56,200,75,1,1,128,118,2,56,200,76,1,1,128,120,2,56,200,77,1,1,128,122,2,56,200,78,1,1,128,124,2,56,200,79,1,1,128,126,2,56,200,80,1,1,128,128,2,56,200,81,1,1,128,130,2,56,200,82,1,1,128,132,2,56,200,83,1,1,128,134,2,56,200,84,1,1,128,136,2,56,200,85,1,1,128,138,2,56,200,86,1,1,128,140,2,56,200,87,1,1,128,142,0,0,36,88,1,0,0,143,0,0,36,89,1,0,0,144,0,0,36,90,1,0,0,145,0,0,36,91,1,0,0,146,0,0,36,92,1,0,0,147,0,0,36,93,1,0,0,148,0,0,36,94,1,0,0,149,0,0,36,95,1,0,0,150,0,0,36,96,1,0,0,151,0,0,36,97,1,0,0,152,0,0,36,98,1,0,0,153,0,0,36,99,1,0,0,154,0,0,36,100,1,0,0,155,0,0,36,101,1,0,0,156,0,0,36,102,1,0,0,157,0,0,36,103,1,0,0]},"eq":{"at":[1368,1384,1400,1416],"f":[0,4,784,1264,0,2,1,1024,4,4,784,1264,2,2,1,1024,8,4,784,1264,4,2,1,1024,12,4,20,16000,6,2,0,0,16,4,20,16000,8,2,0,0,20,4,20,16000,10,2,0,0,24,2,5,160,12,1,0,0,26,0,0,1,13,1,0,0]},"syn":{"at":[1432],"f":[0,0,0,1,0,1,0,0,1,0,2,8,1,1,0,0,2,0,0,100,2,1,0,0,3,0,0,100,4,1,0,0,4,0,0,100,5,1,0,0,5,2,0,255,6,1,0,0,7,0,0,8,7,1,0,0,8,0,0,100,8,1,0,0]},"spmt":{"at":[1452],"f":[0,0,0,4,0,1,0,0,1,0,0,4,1,1,0,0,2,0,0,127,4,1,0,0,3,0,0,127,5,1,0,0,4,0,0,127,6,1,0,0,5,0,0,127,7,1,0,0,6,0,0,127,8,1,0,0,7,0,0,127,9,1,0,0,8,4,0,10800,12,2,0,0,12,4,0,10800,14,2,0,0,16,0,0,127,16,1,0,0,17,0,0,127,17,1,0,0,18,0,0,127,18,1,0,0,19,0,0,127,19,1,0,0,20,0,0,1,20,1,0,0,21,0,0,127,21,1,0,0,22,0,0,127,22,1,0,0]},"spart":{"at":[1488,1524,1560,1596],"f":[0,0,0,4,0,1,0,0,1,0,0,8,1,1,0,0,2,4,0,16383,2,2,0,0,6,0,0,127,4,1,0,0,7,0,1,127,5,1,1,64,8,0,0,127,6,1,0,0,9,0,0,3,7,1,0,0,10,4,0,1023,8,2,0,0,14,0,0,1,10,1,0,0,15,0,0,2,11,1,0,0,16,0,0,1,12,1,0,0,17,0,0,127,13,1,0,0,18,0,0,3,14,1,0,0,19,2,0,255,15,1,0,0,21,0,0,127,16,1,0,0,22,0,0,1,17,1,0,0,23,0,1,127,18,1,1,64,24,0,0,1,19,1,0,0,25,0,0,1,20,1,0,0,26,0,0,1,21,1,0,0,27,0,0,120,22,1,0,0,28,0,0,127,23,1,0,0]}},"init":{"common":"494E495420544F4E45202020202020200000000000644000404040000001000C00000000000004090202000000000000000000000000","mfx":"00017F7F0040004000400040000000000800000008000000080000000800000008000000080000000800000008000000080000000800000008000000080000000800000008000000080000000800000008000000080000000800000008000000080000000800000008000000080000000800000008000000080000000800000008000000080000000800000008000000","pmt":"010001007F0000017F000000007F0000017F000000007F0000017F000000007F0000017F0000","part":"7F40400000000040080000400100000C0000000000000101010001000000000800000001000000000300010000040604000100030F0F0004000001080000000000080008003C03010B02080008000800080A0800080061084A004000400040620440004000400040630040004000400040640236004000400040006440080000","pitch":"08000800080008000000060400000C080000060400000000000406040004000000040000000400000004000001","filt":"40010800080008000000000000000C0800000C08000109000000000000030F0F00030F0F00030F0F00000000","amp":"08000800000000000000010E000109000000010E00030F0F00030F0F00030F0F","lfo":"0100090F00020A0008000000000000080000000000000008000800080040000800080008000800080008000800080008000800080008000800080008000800010101010101010101010101010101010100090F00020A000800000000000008000000000000000800080008004000080008000800080008000800080008000800080008000800080008000800080001010101010101010101010101010101","eq":"00040000000400000004000000000C0800030E0800070D00000A01","syn":"000414000000000000","spmt":"00007F7F0000000000040B0000040B007F007F00016464","spart":"000000000000404040020000000000000040000F0F3C00400000000000"}};
const TCATS=['No Assign','Ac.Piano','Pop Piano','E.Grand Piano','E.Piano 1','E.Piano 2','E.Organ','Pipe Organ','Reed Organ','Harpsichord','Clav','Celesta','Accordion','Harmonica','Bell','Mallet','Ac.Guitar','E.Guitar','Dist.Guitar','Ac.Bass','E.Bass','Synth Bass','Plucked/Stroke','Solo Strings','Ensemble Strings','Orchestral','Solo Brass','Ensemble Brass','Wind','Flute','Sax','Recorder','Vox/Choir','Scat','Synth Lead','Synth Brass','Synth Pad/Strings','Synth Bellpad','Synth PolyKey','FX','Synth Seq/Pop','Phrase','Pulsating','Beat&Groove','Hit','Sound FX','Drums','Percussion','Combination','Vocoder'];
// Block name -> [address byte 3 of the first partial's block, step per partial (0: one block for the whole tone), size]
const TBLK={common:[0,0,0x36],mfx:[1,0,144],pmt:[0x10,0,0x26],part:[0x20,1,128],pitch:[0x24,1,0x2D],filt:[0x28,1,0x2C],amp:[0x2C,1,0x20],lfo:[0x30,2,158],eq:[0x38,1,0x1B],syn:[0x3C,0,9],spmt:[0x3D,0,0x17],spart:[0x3E,1,0x1D]};
const tOff=(b,p=0)=>A(0,0,TBLK[b][0]+TBLK[b][1]*p,0);
const T_LIST=Object.keys(TBLK).flatMap(b=>range(0,TBLK[b][1]?3:0,p=>({b,p,o:tOff(b,p),n:TBLK[b][2]})));
const T_BLOCKS=T_LIST.map(t=>[t.o,t.n]);
const userTone=n=>A(0x20+(n>>6),(2*n)&127,0,0);  // 0..255, two address steps each
const isInitTone=nm=>!nm || /^INIT(IAL)? ?TONE/i.test(nm);
// Bytes of each block that hold a known setting. Only these are compared after a write.
const T_KNOWN={}; for(const b in TD.zc){ const s=T_KNOWN[b]=new Set(), f=TD.zc[b].f; for(let i=0;i<f.length;i+=8) for(let k=0;k<(f[i+1]||1);k++) s.add(f[i]+k); if(b==='common') for(let k=0;k<16;k++) s.add(k); }
const toneMask=o=>{ const t=T_LIST.find(t=>t.o===o); return t && T_KNOWN[t.b]; };
const initTone=(name='INIT TONE')=>{ const out={}; for(const t of T_LIST) out[offKey(t.o)]=TD.init[t.b].toLowerCase(); return nameTone(out,name); };
function nameTone(blocks,name){ const k=offKey(0); return {...blocks,[k]:toHex([...asciiName(name)].map(c=>c.charCodeAt(0)))+blocks[k].slice(32)}; }
const asciiName=s=>s.replace(/[^\x20-\x7E]/g,'').padEnd(16,' ').slice(0,16);
const blockName=blocks=>String.fromCharCode(...fromHex(blocks[offKey(0)]).slice(0,16)).trimEnd();

// Write blocks into the keytar's memory, read each one back and send again what doesn't match. mask(offset) limits the comparison.
async function writeBlocks(base, blocks, mask){
  let todo=blocksToRuns(blocks); outGap=20;
  try{ for(let go=0;go<3 && todo.length;go++){
    for(const r of todo) sendRaw(dt1Msg(base+r.o,r.d),true);
    while(outQ.length) await sleep(10); await sleep(demo?0:60);
    const bad=[];
    for(const r of todo){ const a=base+r.o, m=mask && mask(r.o); let ok=await request(a,r.d.length,800);
      if(ok) ok=r.d.every((b,i)=>mem.get(a+i)===b || (m && !m.has(i)));
      r.d.forEach((_,i)=>mem.delete(a+i)); if(!ok) bad.push(r); }
    todo=bad;
  } } finally{ outGap=12; }
  for(const r of todo) log('Could not confirm '+addrName(base+r.o));
  return !todo.length;
}
// A longer job: only one at a time, with the background polling and the MIDI log quiet meanwhile.
async function runJob(total, fn){
  if(!connected || backupJob) return null; if(namesBusy){ toast('Still reading program names. Try again in a moment.'); return null; }
  const job=backupJob={done:0,total,other:true}; namesBusy=true;
  try{ return await fn(job); } finally{ backupJob=null; namesBusy=false; }
}

/* ===================== TONES: names of the 256 user tones ===================== */
let utNames=null, utFor=null, utJob=null;  // [{name,cat}|null] by slot
function UT(){ const k=demo?'userTonesDemo':'userTones'; if(utFor!==k){ utFor=k; utNames=null; try{ utNames=JSON.parse(localStorage[k]||'null'); }catch(e){} } return utNames; }
function saveUT(){ try{ localStorage[utFor]=JSON.stringify(utNames); }catch(e){} }
function setUT(n,name,cat){ UT(); if(!utNames) utNames=Array(256).fill(null); utNames[n]={name,cat}; saveUT(); }
const userToneRef=n=>{ const u=(UT()||[])[n]; return {user:n,name:u&&u.name||`User Tone ${n+1}`,cat:u?TCATS[u.cat]||'':'',msb:87,lsb:n>>7,pc:n&127}; };
const usedTones=()=>(UT()||[]).flatMap((u,n)=>u && !isInitTone(u.name)? [userToneRef(n)] : []);
const freeSlots=()=>range(0,255,n=>n).filter(n=>{ const u=(UT()||[])[n]; return u && isInitTone(u.name); });
async function readUserTones(){
  if(!connected || utJob) return; const job=utJob={done:0,total:256}; UT(); const got=Array(256).fill(null); drawUT();
  for(let n=0;n<256 && !job.cancel;n+=24){
    while(userBusy||backupJob) await sleep(40);
    const list=range(n,Math.min(255,n+23),k=>k); await readMany(list.map(k=>[userTone(k),17]), ()=>job.cancel);
    for(const k of list){ const a=userTone(k), nm=nameAt(a); if(nm!=null) got[k]={name:nm,cat:mem.get(a+16)||0}; for(let i=0;i<17;i++) mem.delete(a+i); }
    if(!got[n]) break;
    job.done=Math.min(256,n+24); drawUT();
  }
  const ok=got.every(Boolean); if(ok){ utNames=got; saveUT(); } utJob=null; drawUT(); if(!ok && !job.cancel) toast('The keytar didn\'t send its user tones'); return ok;
}
const needUT=async()=>{ while(utJob) await sleep(60); return UT()? true : readUserTones(); };
function drawUT(){ if($('toneModal').classList.contains('show')) renderTP(); if(toolTab==='tones' && $('toolsModal').classList.contains('show')) renderToneImport(); }
// The line of buttons above the user tones, in the tone browser and in Tools (which has its own import button).
function userToneBar(inTools){
  const used=usedTones().length, bar=el('div',{class:'tpbar'});
  if(utJob){ bar.append(el('div',{class:'pbar'},el('div',{style:{width:Math.round(100*utJob.done/utJob.total)+'%'}})), el('span',{class:'hint'},'Reading user tones…')); return bar; }
  if(!inTools) bar.append(el('button',{onclick:()=>importZenology(tpLayer)},'Import from ZENOLOGY…')); bar.append(el('button',{class:'ghost',onclick:readUserTones},'Read again'));
  let u=null; try{ u=JSON.parse(localStorage.toneUndo||'null'); }catch(e){} if(u && u.demo===demo) bar.append(el('button',{class:'ghost',onclick:undoToneSave},'Undo last tone save'));
  if(UT()) bar.append(el('span',{class:'hint'}, used? `${used} of 256 slots used` : 'No user tones yet. Import some, or make one with Edit tone in a layer\'s More menu.'));
  return bar;
}
// Tools › Import tones: choose a file, and see what the keytar's user slots hold.
function renderToneImport(opened){
  if(opened && connected && !utJob && !UT()) return void readUserTones();  // draws this page as it reads
  const layer=curLayer<4? curLayer : 0, go=el('button',{class:'primary',onclick:()=>importZenology(layer)},'Choose a file…'), row=el('div',{class:'row'},go);
  go.disabled=!connected;
  if(!connected) row.append(el('span',{class:'hint'},'Connect the keytar first'), el('button',{onclick:()=>openTools('conn')},'Open Connection'));
  if(demo && connected) row.append(el('button',{onclick:async()=>{ if(await needUT()) zenSheet(t_('Example tones'),SIM_IMPORT.map(([name,cat])=>({name,cat:TCATS.indexOf(cat),blocks:simTone(name,cat)})),layer); }},'Try example tones'));
  const page=[el('div',{class:'scard'}, el('div',{class:'sh'},'Import tones'),
    el('div',{class:'hint'},'Add tones made in Roland\'s ZENOLOGY, as .svz or .bin files. You pick which ones to import and can listen to them first.'), row,
    el('div',{class:'hint'},'To make a file, use ZENOLOGY\'s Export for Hardware function. Sounds made with a Model Expansion can\'t be exported.'))];
  if(connected){ const used=usedTones();
    page.push(el('div',{class:'scard'}, el('div',{class:'sh'},'User tones'), userToneBar(true),
      used.length? el('div',{class:'utlist noTr'}, ...used.map(t=>el('div',{},el('b',{},String(t.user+1)),el('span',{},t.name)))) : null,
      used.length? el('div',{class:'hint'},'To play one, open the tone list on a layer and choose User tones.') : null)); }
  $('toneBox').replaceChildren(...page);
}
// Store a tone in a user slot. What the slot held before is kept so it can be put back.
async function storeUserTone(n, blocks, keep=true){
  const old=(UT()||[])[n];
  if(keep){ const b=old && isInitTone(old.name)? initTone() : await readBlocks(userTone(n),T_BLOCKS);
    if(b) try{ localStorage.toneUndo=JSON.stringify({n,demo,blocks:b}); }catch(e){} }
  const ok=await writeBlocks(userTone(n), blocks, toneMask);
  setUT(n,blockName(blocks),fromHex(blocks[offKey(0)])[16]); return ok;
}
async function undoToneSave(){
  let u=null; try{ u=JSON.parse(localStorage.toneUndo||'null'); }catch(e){} if(!u) return;
  if(await choose('Undo last tone save',`User tone ${u.n+1} goes back to what it held before.`,[['Undo','ok','primary'],['Cancel',null]])!=='ok') return;
  const ok=await runJob(1,()=>storeUserTone(u.n,u.blocks,false)); if(ok==null) return; localStorage.removeItem('toneUndo');
  drawUT(); toast(ok? `User tone ${u.n+1} restored` : 'The keytar did not confirm the tone. Check the MIDI log.');
}

/* ===================== DIALOGS ===================== */
const mkModal=(id,cls)=>{ const box=el('div',{class:'box '+cls}), m=el('div',{class:'modal',id},box); document.body.append(m); return [m,box]; };
const [chM,chBox]=mkModal('chooseModal','ubox'), [shM,shBox]=mkModal('sheetModal','sheet'); let chRes=null, shClose=null;
function choose(title,text,buttons){ if(chRes) chRes(null);
  chBox.replaceChildren(el('div',{class:'bb'}, el('h3',{style:{margin:'0 0 8px'}},title), el('div',{class:'hint',style:{fontSize:'14px'}},text), el('div',{class:'ubtns'}, ...buttons.map(([l,v,c])=>el('button',{class:c||(v==null?'ghost':''),onclick:()=>chRes(v)},l)))));
  chM.classList.add('show'); return new Promise(res=>{ chRes=v=>{ chRes=null; chM.classList.remove('show'); res(v); }; }); }
chM.onclick=e=>{ if(e.target===chM && chRes) chRes(null); };
function openSheet(title,body,foot,onClose){ shClose=onClose||null; shBox.replaceChildren(el('div',{class:'bh'},el('h3',{},title),el('div',{class:'spacer'}),el('button',{onclick:closeSheet},'Close')), body, ...(foot?[foot]:[])); shM.classList.add('show'); }
function closeSheet(){ if(!shM.classList.contains('show')) return; shM.classList.remove('show'); const f=shClose; shClose=null; f&&f(); }
shM.onclick=e=>{ if(e.target===shM) closeSheet(); };
// Keys while one of these windows is open. True: handled, the rest of the app ignores the key.
function featureKeys(e){
  const top=chRes? 'choose' : shM.classList.contains('show')? 'sheet' : te? 'tone' : arr? 'arr' : null; if(!top) return false;
  const cmd=e.metaKey||e.ctrlKey, k=e.key.toLowerCase();
  if(e.key==='Escape'){ if(ndgR) return true; top==='choose'? chRes(null) : top==='sheet'? closeSheet() : top==='tone'? teClose() : arrCancel(); return true; }
  if(top==='arr' && !(cmd && (k==='z'||k==='y'))) return false;
  if(cmd && (k==='z'||k==='y') && !(e.target.tagName==='INPUT' && e.target.type==='text')){ e.preventDefault(); if(top==='tone') (e.shiftKey||k==='y')? teRedo() : teUndo(); if(top==='arr') arrUndo(); }
  if(cmd && k==='s'){ e.preventDefault(); if(top==='tone') teSaveSheet(); }
  return true;
}
// Drag a row by its handle; drop(row) gets the row under the finger.
function gripFor(row,box,sel,drop){
  const g=el('span',{class:'grip','aria-hidden':'true'},'≡'); let on=null, over=null, tick=0, y=0;
  g.addEventListener('touchstart',e=>e.preventDefault(),{passive:false}); g.onclick=e=>e.stopPropagation();
  const look=(x)=>{ const t=document.elementFromPoint(x,y), r=t && t.closest(sel); if(r!==over){ over&&over.classList.remove('drop'); over=r&&r!==row&&box.contains(r)? r : null; over&&over.classList.add('drop'); } };
  g.onpointerdown=e=>{ e.preventDefault(); e.stopPropagation(); on=e.pointerId; y=e.clientY; const x=e.clientX; g.setPointerCapture(on); row.classList.add('lift');
    tick=setInterval(()=>{ const r=box.getBoundingClientRect(), d=y<r.top+46? -9 : y>r.bottom-46? 9 : 0; if(d){ box.scrollTop+=d; look(x); } },16); };
  g.onpointermove=e=>{ if(on!==e.pointerId) return; y=e.clientY; look(e.clientX); };
  g.onpointerup=g.onpointercancel=e=>{ if(on==null) return; on=null; clearInterval(tick); row.classList.remove('lift'); const t=over; over=null; if(t){ t.classList.remove('drop'); if(e.type==='pointerup') drop(t); } };
  return g;
}

/* ===================== PROGRAM LIST: set lists (inside Favorites) ===================== */
let sets=[]; try{ sets=JSON.parse(localStorage.sets||'[]'); }catch(e){} let curSet=localStorage.curSet||'', setPos=0, adding=false;
const theSet=()=>sets.find(s=>s.id===curSet), stepSet=()=>sets.find(s=>opts.step==='set:'+s.id);
function saveSets(){ localStorage.sets=JSON.stringify(sets); localStorage.curSet=curSet; if(opts.step.startsWith('set:') && !stepSet()) setOpt('step','all'); }
function newSet(){ nameSheet('New set list','',nm=>{ const s={id:Date.now().toString(36),name:nm,items:[]}; sets.push(s); curSet=s.id; saveSets(); renderList(); }); }
function nameSheet(title,v,done){ const i=el('input',{type:'text',maxlength:40,value:v,'aria-label':'Name',placeholder:'Name'}), ok=()=>{ const s=i.value.trim(); if(!s) return i.focus(); closeSheet(); done(s); };
  i.onkeydown=e=>{ if(e.key==='Enter') ok(); }; openSheet(title, el('div',{class:'bb'}, i), el('div',{class:'bf'}, el('button',{class:'primary',onclick:ok},'OK'))); setTimeout(()=>i.focus(),60); }
// Top of the Favorites tab: which list, and what the arrows do.
function favTop(q){
  const wrap=el('div',{class:'favtop'}), s=el('select',{'aria-label':'List'}); s.append(el('option',{value:''},'Favorites')); for(const x of sets) s.append(el('option',{value:x.id,class:'noTr'},x.name)); s.append(el('option',{value:'+'},'New set list…'));
  s.value=curSet; s.onchange=()=>{ if(s.value==='+'){ s.value=curSet; return newSet(); } curSet=s.value; adding=false; saveSets(); renderList(); };
  const st=theSet(), line=el('div',{class:'favline'},s); wrap.append(line); wrap.onclick=e=>e.stopPropagation();
  if(st) line.append(el('button',{class:adding?'primary':'',onclick:()=>{ adding=!adding; renderList(); }}, adding?'Done':'Add programs'),
    el('button',{class:'ghost','aria-label':'Set list options',title:'Set list options',onclick:async()=>{ const a=await choose(st.name,`${st.items.length} programs`,[['Rename','r'],['Delete set list','d'],['Cancel',null]]);
      if(a==='r') nameSheet('Rename',st.name,nm=>{ st.name=nm; saveSets(); renderList(); }); if(a==='d'){ sets=sets.filter(x=>x!==st); curSet=''; saveSets(); renderList(); } }},'⋯'));
  const key=st? 'set:'+st.id : 'fav', some=st? st.items.length : favs.size;
  if(some && !adding && !q){ const on=opts.step===key, t=el('button',{class:'toggle'+(on?' on':''),'aria-label':st?'Arrows step through this list':'Arrows step through favorites only','aria-pressed':String(on)});
    t.onclick=()=>{ setOpt('step',on?'all':key); renderList(); }; wrap.append(el('div',{class:'favstep'}, el('span',{},st?'‹ › arrows step through this list':'‹ › arrows step through favorites only'), t)); }
  return wrap;
}
function renderSet(box,q){
  const st=theSet(); st.items.forEach((n,i)=>{ if(q && !(progNames[n]||'').toLowerCase().includes(q)) return;
    const it=el('div',{class:'pitem'+(n===curProg&&(st.items[setPos]!==curProg||setPos===i)?' cur':''),'data-n':n,'data-i':i}, el('b',{},progLabel(n)), el('span',{},progNames[n]||'…'));
    it.append(el('button',{class:'px','aria-label':'Remove',title:'Remove',onclick:e=>{ e.stopPropagation(); st.items.splice(i,1); saveSets(); renderList(); }},'✕'));
    if(!q) it.append(gripFor(it,box,'.pitem',t=>{ const to=+t.dataset.i, [x]=st.items.splice(i,1); st.items.splice(to,0,x); saveSets(); renderList(); }));
    it.onclick=()=>{ setPos=i; selectProgram(n).then(renderList); }; box.append(it); });
  if(!st.items.length) box.append(el('div',{class:'hint',style:{padding:'10px'}},'This set list is empty. Press Add programs, then tap the ones you want in the order you play them.'));
}
// Previous or next program of the set list the arrows follow. False: they follow something else.
function stepInSet(d){ const s=stepSet(); if(!s || !s.items.length) return false;
  const at=s.items[setPos]===curProg? setPos : s.items.indexOf(curProg), to=at<0? (d>0?0:s.items.length-1) : (at+d+s.items.length)%s.items.length;
  setPos=to; if(s.items[to]===curProg) toast('That is the only program in this set list'); else selectProgram(s.items[to]).then(()=>{ if(showFavs) renderList(); }); return true; }

/* ===================== PROGRAM LIST: arrange (swap, copy, insert) ===================== */
let arr=null, arrKeep=null;  // arr: {mode, order[slot]=program that goes there, sel, hist, busy}
const arrChanged=()=>arr.order.flatMap((m,n)=>m!==n?[n]:[]);
function arrOpen(){ if(!connected) return toast('Connect the keytar first'); if(namesBusy) return toast('Still reading program names. Try again in a moment.');
  arr={mode:localStorage.arrMode||'swap',order:range(0,319,n=>n),sel:null,hist:[]}; $('psearch').value=''; document.body.classList.add('arranging'); renderList(); }
function arrClose(){ arr=null; document.body.classList.remove('arranging'); $('arrTop').innerHTML=$('arrFoot').innerHTML=''; renderList(); }
async function arrCancel(){ if(!arr || arr.busy) return; if(arrChanged().length && await choose('Leave without writing?','The new order has not been sent to the keytar yet.',[['Leave','ok'],['Keep arranging',null]])!=='ok') return; if(arr) arrClose(); }
function arrUndo(){ if(arr && !arr.busy && arr.hist.length){ arr.order=arr.hist.pop(); arr.sel=null; renderList(); } }
function arrMove(a,b){ if(a===b) return; arr.hist.push([...arr.order]); const o=arr.order;
  if(arr.mode==='swap') [o[a],o[b]]=[o[b],o[a]]; else if(arr.mode==='copy') o[b]=o[a]; else { const [x]=o.splice(a,1); o.splice(b,0,x); }
  arr.sel=null; renderList(); }
function readUndoArr(){ if(arrKeep) return arrKeep; try{ return JSON.parse(localStorage.arrUndo||'null'); }catch(e){ return null; } }
function renderArr(box,q){
  const o=arr.order, ch=arrChanged().length, top=$('arrTop'), foot=$('arrFoot'), seg=el('div',{class:'seg'});
  for(const [k,n] of [['swap','Swap'],['copy','Copy'],['insert','Insert']]) seg.append(el('button',{class:arr.mode===k?'on':'',onclick:()=>{ arr.mode=localStorage.arrMode=k; renderList(); }},n));
  top.replaceChildren(el('div',{class:'sh'},'Arrange programs'), seg, el('div',{class:'hint'}, arr.sel!=null? `“${progNames[o[arr.sel]]||''}” is picked. Tap where it should go.`
    : {swap:'Tap two programs to swap their places. Or drag one by its handle.',copy:'Tap a program, then the slot to copy it into.',insert:'Tap a program, then the slot to move it to. The ones in between shift.'}[arr.mode]));
  for(let c=0;c<10;c++){ const items=[];
    for(let n=c*32;n<c*32+32;n++){ const nm=progNames[o[n]]||''; if(q && !(nm.toLowerCase().includes(q)||progLabel(n)===q.padStart(3,'0'))) continue;
      const it=el('div',{class:'pitem'+(n===arr.sel?' cur':'')+(o[n]!==n?' moved':''),'data-n':n}, el('b',{},progLabel(n)), el('span',{},nm||'…'), o[n]!==n? el('small',{class:'was'},'‹ '+progLabel(o[n])) : null);
      it.append(gripFor(it,box,'.pitem',t=>arrMove(n,+t.dataset.n)));
      it.onclick=()=>{ if(arr.busy) return; if(arr.sel==null){ arr.sel=n; renderList(); } else if(arr.sel===n){ arr.sel=null; renderList(); } else arrMove(arr.sel,n); }; items.push(it); }
    if(items.length) box.append(el('section',{},el('div',{class:'phdr'},PROG_CATS[c],el('span',{},`${progLabel(c*32)}–${progLabel(c*32+31)}`)),...items)); }
  if(arr.busy){ foot.replaceChildren(el('div',{class:'pbar'},el('div',{style:{width:Math.round(100*arr.busy.done/arr.busy.total)+'%'}})), el('div',{class:'hint'},'Writing to the keytar. Keep it switched on.')); return; }
  const u=readUndoArr();
  foot.replaceChildren(...(ch? [el('div',{class:'hint'},`${ch} slots change. Nothing is written yet.`)] : []), el('div',{class:'arrbtns'},
    el('button',{onclick:arrCancel}, ch?'Cancel':'Done'),
    ...(ch? [el('button',{onclick:arrUndo},'Undo'), el('button',{class:'primary',onclick:arrWrite},'Write to keytar')] : u && u.demo===demo? [el('button',{onclick:arrTakeBack},'Undo last arrange')] : [])));
}
// Favorites, set lists and the MIDI Link table point at slots. Make them follow their programs.
function followPrograms(order){
  const at=m=>order[m]===m? m : order.indexOf(m), to=m=>{ const n=at(m); return n<0? m : n; };
  favs=new Set([...favs].filter(m=>at(m)>=0).map(to)); localStorage.favs=JSON.stringify([...favs]);
  for(const s of sets) s.items=s.items.map(to); saveSets(); for(const r of link.map) r.to=to(r.to); saveLink();
}
async function arrWrite(){
  if(dirty.size) return toast('Save or discard the changes to this program first');
  const ch=arrChanged(), need=[...new Set([...ch,...ch.map(n=>arr.order[n])])];
  if(await choose('Write the new order?',`${ch.length} programs on the keytar will be overwritten. Favorites and set lists follow their programs. You can undo this afterwards.`,[['Write to keytar','ok','primary'],['Cancel',null]])!=='ok' || !arr) return;
  const order=arr.order, bad=[];
  const res=await runJob(need.length+ch.length, async job=>{ arr.busy=job; renderList(); const got={};
    for(const n of need){ got[n]=await readBlocks(userProg(n),PROG_BLOCKS); if(!got[n]) return 'read'; job.done++; if(job.done%4===0) renderList(); }
    arrKeep={demo,when:Date.now(),blocks:Object.fromEntries(ch.map(n=>[n,got[n]])),names:Object.fromEntries(ch.map(n=>[n,progNames[n]])),favs:[...favs],sets:JSON.parse(JSON.stringify(sets)),link:JSON.parse(JSON.stringify(link.map))};
    try{ localStorage.arrUndo=JSON.stringify(arrKeep); }catch(e){ localStorage.removeItem('arrUndo'); }
    for(const n of ch){ if(!await writeBlocks(userProg(n),got[order[n]])) bad.push(progLabel(n)); job.done++; renderList(); }
    const nm=ch.map(n=>progNames[order[n]]); ch.forEach((n,i)=>progNames[n]=nm[i]); saveNames(); followPrograms(order); return 'ok'; });
  if(arr) arr.busy=null; if(res==null) return renderList();
  if(res==='read'){ renderList(); return toast('The keytar stopped answering. Nothing was changed.'); }
  arrClose(); localStorage.removeItem('lastSave'); if(ch.includes(curProg)) await selectProgramForce(curProg);
  if(bad.length) await choose('Not everything was confirmed',`The keytar did not confirm these programs: ${bad.join(', ')}. Check them, or open Arrange again and press Undo last arrange.`,[['OK','ok','primary']]); else toast('New order written and checked');
}
async function arrTakeBack(){
  const u=readUndoArr(), ns=Object.keys(u.blocks).map(Number); if(dirty.size) return toast('Save or discard the changes to this program first');
  if(await choose('Undo last arrange',`${ns.length} programs go back to what they held on ${new Date(u.when).toLocaleString()}. Changes saved to them since then are lost.`,[['Undo','ok','primary'],['Cancel',null]])!=='ok' || !arr) return;
  let bad=0; const res=await runJob(ns.length, async job=>{ arr.busy=job; renderList(); for(const n of ns){ if(!await writeBlocks(userProg(n),u.blocks[n])) bad++; progNames[n]=u.names[n]; job.done++; renderList(); } return 'ok'; });
  if(arr) arr.busy=null; if(!res) return renderList();
  saveNames(); favs=new Set(u.favs); localStorage.favs=JSON.stringify(u.favs); sets=u.sets; saveSets(); link.map=u.link; saveLink();
  if(!bad){ arrKeep=null; localStorage.removeItem('arrUndo'); } arrClose(); if(ns.includes(curProg)) await selectProgramForce(curProg);
  toast(bad? 'The keytar did not confirm everything. Try Undo last arrange again.' : 'Programs are back where they were');
}

/* ===================== GRAPHS WITH HANDLES ===================== */
// back(): SVG text for the drawing; dots(): [{x,y,c,move(x,y)}] in the same coordinates. The dots stay the same elements during a drag.
function dgraph(o){
  const W=340,H=o.H||130, NS='http://www.w3.org/2000/svg', svg=document.createElementNS(NS,'svg'), back=document.createElementNS(NS,'g'), front=document.createElementNS(NS,'g'); svg.setAttribute('viewBox',`0 0 ${W} ${H}`); svg.append(back,front);
  let nodes=[], drag=null;
  const n=viz('dg '+(o.cls||''), o.base, o.size, n=>{ back.innerHTML=o.back(); const ds=o.dots?o.dots():[];
    if(!drag && nodes.length!==ds.length){ front.innerHTML=ds.map(()=>'<g class="pt"><circle class="hit" r="17"/><circle class="dot" r="7"/></g>').join(''); nodes=[...front.children]; nodes.forEach(wire); }
    ds.forEach((d,i)=>{ if(!nodes[i]) return; nodes[i].setAttribute('transform',`translate(${d.x.toFixed(1)},${d.y.toFixed(1)})`); nodes[i].style.setProperty('--bc',d.c||'var(--vc)'); }); if(o.label) n.setAttribute('aria-label',o.label()); });
  function wire(g,i){
    g.addEventListener('touchstart',e=>e.preventDefault(),{passive:false});
    g.onpointerdown=e=>{ if(e.button||drag) return; e.preventDefault(); try{ g.setPointerCapture(e.pointerId); }catch(err){} const r=svg.getBoundingClientRect(), k=W/r.width, d=o.dots()[i];
      drag={i,id:e.pointerId,k,ox:d.x-(e.clientX-r.left)*k,oy:d.y-(e.clientY-r.top)*k}; g.classList.add('held'); o.start&&o.start(); };
    g.onpointermove=e=>{ if(!drag||drag.i!==i||drag.id!==e.pointerId) return; const r=svg.getBoundingClientRect(); o.dots()[i].move((e.clientX-r.left)*drag.k+drag.ox,(e.clientY-r.top)*drag.k+drag.oy); o.sync&&o.sync(); };
    g.onpointerup=g.onpointercancel=g.onlostpointercapture=()=>{ if(!drag||drag.i!==i) return; drag=null; g.classList.remove('held'); o.end&&o.end(); n._draw(); };
  }
  n.append(svg); return n;
}
const clampN=(v,a,b)=>Math.max(a,Math.min(b,v));
// Key range across, velocity up. cur() and others() give {lo,hi,vlo,vhi,flo,fhi,vflo,vfhi}; put(key,value) changes the current one.
function zoneGraph(o){
  const L=4,R=336,T=6,B=104, x=k=>L+(R-L)*k/128, y=v=>B-(B-T)*v/127;
  const shape=(z,c)=>{ const r=(a,b,lo,hi,f)=>`<rect x="${x(clampN(a,0,128)).toFixed(1)}" y="${y(clampN(hi,0,127)).toFixed(1)}" width="${Math.max(1,x(clampN(b,0,128))-x(clampN(a,0,128))).toFixed(1)}" height="${Math.max(1,y(clampN(lo,0,127))-y(clampN(hi,0,127))).toFixed(1)}" rx="3" class="${f}"/>`;
    return (z.flo||z.fhi||z.vflo||z.vfhi? r(z.lo-z.flo,z.hi+1+z.fhi,z.vlo-1-z.vflo,z.vhi+z.vfhi,c+' zf') : '')+r(z.lo,z.hi+1,z.vlo-1,z.vhi,c); };
  const black=[1,3,6,8,10];
  return dgraph({...o,cls:'zoneviz',H:130,label:()=>{ const z=o.cur(); return `${noteName(z.lo)}–${noteName(z.hi)}, ${z.vlo}–${z.vhi}`; },
    back:()=>`<rect x="${L}" y="${T}" width="${R-L}" height="${B-T}" class="zbg"/>`+o.others().map(z=>shape(z,'zo')).join('')+shape(o.cur(),'zc')+
      range(0,127,k=>`<rect x="${x(k).toFixed(1)}" y="${B+2}" width="${((R-L)/128-.35).toFixed(2)}" height="10" class="${black.includes(k%12)?'kb':'kw'}"/>`).join('')+range(1,9,i=>`<text x="${x(i*12+.5).toFixed(1)}" y="${B+23}" text-anchor="middle">${noteName(i*12)}</text>`).join(''),
    dots:()=>{ const z=o.cur(), kx=px=>clampN(Math.round((px-L)/(R-L)*128-.5),0,127), vy=py=>clampN(Math.round((B-py)/(B-T)*127),1,127);
      return [{x:x(z.lo),y:y(z.vlo-1),move:(px,py)=>{ o.put('lo',Math.min(kx(px),z.hi)); o.put('vlo',Math.min(vy(py),z.vhi)); }},{x:x(z.hi+1),y:y(z.vhi),move:(px,py)=>{ o.put('hi',Math.max(kx(px),z.lo)); o.put('vhi',Math.max(vy(py),z.vlo)); }}]; }});
}
const ZK={lo:'zLo',hi:'zHi',vlo:'zVLoS',vhi:'zVHiS',flo:'zFadeLo',fhi:'zFadeHi',vflo:'zVFadeLo',vfhi:'zVFadeHi'};
function layerZone(i){
  const z=k=>{ const zb=ZONE(k), o={}; for(const q in ZK) o[q]=get(zb,ZK[q]); o.vlo=Math.max(1,o.vlo); return o; }; let was=null; const zb=ZONE(i);
  const g=zoneGraph({base:TEMP+A(0,0,0x40,0),size:A(0,0,5,0),cur:()=>z(i),others:()=>range(0,4,k=>k).filter(k=>k!==i&&get(ZONE(k),'zOn')).map(z),put:(k,v)=>{ if(get(zb,ZK[k])!==v) set(zb,ZK[k],v); },
    start:()=>{ if(comparing) stopCompare(); was=z(i); histMute++; }, sync:()=>{ for(const e of g.parentNode.querySelectorAll('input[type=range],select')) e._sync&&e._sync(); },
    end:()=>{ histMute--; const now=z(i); pushHist(['lo','hi','vlo','vhi'].filter(k=>was[k]!==now[k]).map(k=>({a:zb+P[ZK[k]].o,old:[was[k]],now:[now[k]]}))); }});
  return g;
}

/* ===================== TONE EDITOR ===================== */
// Works on the layer's temporary tone: every change is heard at once, and only "Save" stores it, as a user tone.
let te=null;  // {i,base,p,tab,lfo,ready,orig,hist,redo,solo}
const [teM,teBox]=mkModal('teModal','te');
const FRIENDLY={va:['Saw','Square','Triangle','Sine','Ramp','Juno','Triangle 2','Triangle 3','Sine 2'],tvf:['Off','Low-pass','Band-pass','High-pass','Peak','Low-pass 2','Low-pass 3'],l1Wave:['Sine','Triangle','Saw up','Saw down','Square','Random','Trapezoid','Sample & hold','Chaos','Vintage sine','Steps'],
  st12:['Off','Sync','Ring','Cross mod','Cross mod 2'],poly:['Mono','Poly'],biasDir:['Below','Above','Both sides','All keys']}; FRIENDLY.l2Wave=FRIENDLY.l1Wave; FRIENDLY.st34=FRIENDLY.st12;
const tItems=id=>FRIENDLY[id]||TD.lists[TD.p[id].i]||[];
const tAddr=(id,p=te.p)=>{ const d=TD.p[id]; return te.base+tOff(d.b,TBLK[d.b][1]?p:0)+d.o+(d.t||0)*p; };
let toneMem=mem;  // where settings are read from (the demo sound reads the simulated keytar instead)
const rawT=(a,n)=>{ if(!n) return toneMem.get(a)??0; let v=0; for(let i=0;i<n;i++) v=(v<<4)|((toneMem.get(a+i)??0)&15); return v; };
const tv=(id,p)=>rawT(tAddr(id,p),TD.p[id].n);
function ts(id,v,p){ const d=TD.p[id]; v=clampN(Math.round(v),d.x[0],d.x[1]); if(tv(id,p)===v) return; write(tAddr(id,p), d.n? range(0,d.n-1,i=>(v>>(4*(d.n-1-i)))&15) : [v]); }
const tFmt=(id,v)=>{ const d=TD.p[id]; if(d.k==='note') return noteName(v); if(d.k==='pan') return P.pan.fmt(v); if(id==='pKF'||id==='cKF') v=(v-1024)/2+1024; if(d.x[1]>=16000&&d.u==='Hz') return v>=1000? (v/1000).toFixed(v%1000?1:0)+' kHz' : v+' Hz';
  let x=v-(d.c||0), s=d.s? (x*d.s).toFixed(1) : String(x); if((d.c||0)>0 && x>0) s='+'+s; return s+(d.u? (d.u==='cent'?' ct':' '+d.u) : ''); };
const inTone=a=>te && a>=te.base && a<te.base+A(0,1,0,0);
// Undo inside the editor. recordWrite() hands every byte that changes here to teRecord().
function teRecord(addr,bytes){
  if(!te.ready||te.mute) return; const run=bytes.map((b,i)=>[addr+i,mem.get(addr+i)??0,b]).filter(r=>r[1]!==r[2]); if(!run.length) return;
  let e=te.hist[te.hist.length-1]; const t=Date.now();
  if(!(e && (te.group? e.group===te.group : !e.group && e.a===addr && t-e.t<900))){ e={a:addr,group:te.group,m:new Map()}; te.hist.push(e); if(te.hist.length>200) te.hist.shift(); }
  e.t=t; for(const [a,o,v] of run){ const x=e.m.get(a); e.m.set(a,[x?x[0]:o,v]); } te.redo.length=0; setTimeout(teHead,0);
}
const teGroup=on=>{ if(te) te.group=on? {} : null; };
const teAll=fn=>{ teGroup(true); try{ fn(); } finally{ teGroup(false); } };
function teApply(list){ te.mute=true; try{ let run=null; const out=[]; for(const [a,v] of list.sort((x,y)=>x[0]-y[0])){ if(run && a===run.a+run.d.length && !T_BLOCKS.some(([o])=>te.base+o===a)) run.d.push(v); else out.push(run={a,d:[v]}); } flushWrites(); for(const r of out) write(r.a,r.d); } finally{ te.mute=false; } teDraw(); }
function teUndo(){ const e=te&&te.hist.pop(); if(!e) return; te.redo.push(e); e.t=0; teApply([...e.m].map(([a,x])=>[a,x[0]])); }
function teRedo(){ const e=te&&te.redo.pop(); if(!e) return; te.hist.push(e); e.t=0; teApply([...e.m].map(([a,x])=>[a,x[1]])); }
const teDiff=()=>te&&te.orig? [...te.orig].filter(([a,v])=>mem.get(a)!==v) : [];
async function openToneEditor(i){
  if(!connected||curProg==null||loading) return toast('Connect the keytar first'); if(comparing) stopCompare(); stopSolo();
  const t=te={i,base:TTONE_NAME(i),p:0,tab:'osc',lfo:1,hist:[],redo:[],solo:null}; teM.style.setProperty('--lc',`var(${LAYER_COLORS[i]})`); document.body.classList.add('toning'); teM.classList.add('show'); teDraw();
  if(await teLoad(t)) teDraw(); else if(te===t){ teEnd(); toast('The keytar didn\'t send this tone. Try again.'); }
}
async function teLoad(t){
  flushWrites(); while(outQ.length) await sleep(10); await sleep(demo?0:150);
  for(const [o,n] of T_BLOCKS) for(let k=0;k<n;k++) mem.delete(t.base+o+k);
  await readMany(T_BLOCKS.map(([o,n])=>[t.base+o,n]), ()=>te!==t); if(te!==t) return false;
  for(const [o,n] of T_BLOCKS) for(let k=0;k<n;k++) if(!mem.has(t.base+o+k)) return false;
  teMark(); t.p=range(0,3,p=>p).find(p=>tv('sw',p))||0; t.ready=true; return true;
}
function teMark(){ te.orig=new Map(); for(const [o,n] of T_BLOCKS) for(let k=0;k<n;k++) te.orig.set(te.base+o+k,mem.get(te.base+o+k)); }
const teBlocks=()=>Object.fromEntries(T_BLOCKS.map(([o,n])=>[offKey(o),toHex(range(0,n-1,k=>mem.get(te.base+o+k)??0))]));
function teEnd(){ closeNudge(); te=null; teM.classList.remove('show'); document.body.classList.remove('toning'); if(connected && !loading) render(); }
async function teClose(){
  if(!te) return; if(!te.ready) return teEnd(); const t=te;
  if(teDiff().length){ const a=await choose('Keep the changes to this tone?','They are lost when you pick another program, unless you save them as a user tone.',[['Save as user tone…','save','primary'],['Discard changes','drop'],['Keep editing',null]]); if(te!==t) return;
    if(a==='save') return teSaveSheet(true); if(a!=='drop') return; teSolo(null); teApply(teDiff()); await request(t.base,12); } else teSolo(null);
  if(te===t) teEnd();
}
function teProgramGone(){ if(te){ if(chRes) chRes(null); closeSheet(); teEnd(); } }  // the keytar switched program: the temporary tone is another one now
function teSolo(p){ if(!te||te.solo===p) return; te.solo=p; for(let k=0;k<4;k++) sendRaw(dt1Msg(tAddr('sw',k),[p==null? tv('sw',k) : +(k===p)])); }

const TE_TABS=[['osc','Wave'],['pitch','Pitch'],['filter','Filter'],['amp','Level'],['lfo','LFO'],['eq','EQ'],['keys','Keys'],['ctl','Control'],['tone','Whole tone'],['fx','Effect']];
let teUI={}; const teMore={};
function teHead(){ if(!te||!teUI.undo) return; teUI.undo.disabled=!te.hist.length; teUI.redo.disabled=!te.redo.length; teUI.save.disabled=!te.ready; }
function teDraw(){
  const t=te, icon=d=>`<svg viewBox="0 0 24 24" aria-hidden="true"><path d="${d}"/></svg>`, scroll=teUI.page&&teUI.tab===t.tab&&teUI.p===t.p? teUI.page.scrollTop : 0;
  const undo=el('button',{class:'ghost ib','aria-label':'Undo',title:'Undo',onclick:teUndo}), redo=el('button',{class:'ghost ib','aria-label':'Redo',title:'Redo',onclick:teRedo}); undo.innerHTML=icon('M8.5 5 4 9.5 8.5 14M4 9.5h10a5.5 5.5 0 0 1 0 11h-3.5'); redo.innerHTML=icon('M15.5 5 20 9.5 15.5 14M20 9.5H10a5.5 5.5 0 0 0 0 11h3.5');
  const name=el('input',{type:'text',class:'tename',maxlength:16,spellcheck:'false','aria-label':'Tone name',value:t.ready? nameAt(t.base)||'' : toneOf(t.i).name}); name.disabled=!t.ready; name.oninput=()=>write(t.base,[...asciiName(name.value)].map(c=>c.charCodeAt(0)));
  const save=el('button',{class:'primary',onclick:()=>teSaveSheet()},'Save');
  const page=el('div',{class:'bb tepage'}); teUI={undo,redo,save,page,tab:t.tab,p:t.p};
  const head=el('div',{class:'bh'}, el('button',{class:'ghost','aria-label':'Close',title:'Close',onclick:teClose},'✕'), el('div',{class:'tetitle'},el('small',{},`Edit tone · Layer ${t.i+1}`),name), undo, redo, save);
  if(!t.ready){ teBox.replaceChildren(head, el('div',{class:'bb teload'},el('span',{class:'hint'},'Reading the tone…'))); teHead(); return; }
  const whole=t.tab==='tone'||t.tab==='fx';
  teBox.replaceChildren(head, teParts(whole), subtabs(TE_TABS,t.tab,k=>{ t.tab=k; teDraw(); }), page); teHead();
  page.append(...TE_PAGE[t.tab]().filter(Boolean)); page.scrollTop=scroll;
}
const teSync=()=>{ for(const r of teUI.page.querySelectorAll('input[type=range]')) r._sync&&r._sync(); };
const srcName=p=>{ const o=tv('osc',p); return o===0? waveName(tv('wGrp',p),tv('wId',p),tv('wL',p)) : o===1? t_(tItems('va')[tv('va',p)]) : o===2? tItems('sync')[tv('sync',p)] : tItems('osc')[o]; };
// A tone mixes up to four partials. Tap one to edit it; the dot switches it on or off.
function teParts(whole){
  const row=el('div',{class:'teparts'+(whole?' dim':'')});
  for(let p=0;p<4;p++){ const on=!!tv('sw',p), tg=el('button',{class:'toggle'+(on?' on':''),'aria-label':`Partial ${p+1} on/off`,title:'On/off'});
    tg.onclick=e=>{ e.stopPropagation(); teSolo(null); ts('sw',on?0:1,p); teDraw(); };
    const b=el('div',{class:'tepart'+(p===te.p&&!whole?' sel':'')+(on?'':' off'),role:'button',tabindex:0,'aria-label':`Partial ${p+1}`}, el('div',{},el('b',{},`Partial ${p+1}`),el('span',{class:'noTr'},on? srcName(p) : t_('Off'))), tg);
    b.onclick=()=>{ te.p=p; if(whole) te.tab='osc'; if(te.solo!=null) teSolo(p); teDraw(); }; b.onkeydown=e=>{ if(e.target===b && (e.key==='Enter'||e.key===' ')){ e.preventDefault(); b.click(); } }; row.append(b); }
  return row;
}
// One control for a setting, picked by its kind.
function tc(id,label){
  const d=TD.p[id]; label=label||d.l;
  if(d.k==='sw'){ const tg=el('button',{class:'toggle'+(tv(id)?' on':''),'aria-label':label}); tg.onclick=()=>{ ts(id,tv(id)?0:1); teDraw(); }; return el('div',{class:'ctl tectl'},el('span',{},label),el('div',{},tg)); }
  if(d.k==='list'||d.k==='cat'){ const s=el('select',{'aria-label':label,class:FRIENDLY[id]?'':'noTr'}); (d.k==='cat'?TCATS:tItems(id)).forEach((n,i)=>s.append(el('option',{value:i},n+(d.u?' '+d.u:'')))); s.value=tv(id); s.onchange=()=>{ ts(id,+s.value); teDraw(); }; return el('div',{class:'ctl tectl wide'},el('span',{},label),s); }
  const out=el('span',{class:'v'}), p=te.p, hz=d.u==='Hz', k=Math.log(d.x[1]/20)/200, r=el('input',{type:'range',min:hz?0:d.x[0],max:hz?200:d.x[1],value:0,'aria-label':label,title:'Double-click to reset'});  // frequencies move in even musical steps
  r._sync=()=>{ const v=tv(id,p); r.value=hz? Math.log(v/20)/k : v; out.textContent=tFmt(id,v); }; r.oninput=()=>{ ts(id,hz? 20*Math.exp(k*r.value) : +r.value,p); out.textContent=tFmt(id,tv(id,p)); }; r._sync();
  const init=fromHex(TD.init[d.b].slice(2*(d.o+(d.t||0)*p),2*(d.o+(d.t||0)*p+(d.n||1)))), def=init.reduce((a,b)=>d.n?(a<<4)|b:b,0); r.ondblclick=()=>{ ts(id,def,p); r._sync(); };
  return el('div',{class:'ctl tectl'},el('span',{},label),r,out);
}
const tcs=(...ids)=>ids.map(id=>tc(id));
const moreBox=(key,...kids)=>{ const d=el('details',{},el('summary',{},'More settings'),el('div',{},...kids.flat().filter(Boolean))); d.open=!!teMore[key]; d.ontoggle=()=>teMore[key]=d.open; return d; };
const gOpt=()=>({base:te.base,size:A(0,1,0,0),start:()=>{ teGroup(true); },sync:teSync,end:()=>teGroup(false)});

/* ---- graphs ---- */
function envGraph(k,bip){  // k: p, f or a
  const p=te.p, L=6,R=334,T=10,B=112, SW=(R-L)/4.5, simple=()=>tv('adsr',p), fr=id=>{ const d=TD.p[id]; return (tv(id,p)-d.x[0])/(d.x[1]-d.x[0]); }, has=id=>!!TD.p[id], y=f=>B-(B-T)*f, z=bip?.5:0;
  const tm=n=>[0,L,L+SW,L+2*SW,L+3.5*SW][n], pt=()=>{ const s=simple(), lv=n=>{ const id=k+'L'+n; if(s) return n===1?1:n===3?fr(id):z; return has(id)? fr(id) : 0; };
    const q=[{x:L,f:lv(0),l:!s&&has(k+'L0')?k+'L0':null},{x:tm(1)+fr(k+'T1')*SW,f:lv(1),t:1,l:s?null:k+'L1'}]; if(!s) q.push({x:tm(2)+fr(k+'T2')*SW,f:lv(2),t:2,l:k+'L2'});
    q.push({x:tm(3)+fr(k+'T3')*SW,f:lv(3),t:3,l:k+'L3'},{x:tm(4),f:lv(3)},{x:tm(4)+fr(k+'T4')*SW,f:lv(4),t:4,l:!s&&has(k+'L4')?k+'L4':null}); return q; };
  return dgraph({...gOpt(),cls:'envviz',H:128,label:()=>t_('Envelope'),
    back:()=>{ const q=pt(), line=q.map((a,i)=>(i?'L':'M')+a.x.toFixed(1)+','+y(a.f).toFixed(1)).join(''); return `<path class="gz" d="M${L},${y(z)}H${R}"/><path class="unity" d="M${tm(4)},${T}V${B}"/><path class="fill" d="${line}L${R},${y(z)}L${L},${y(z)}Z"/><path class="curve" d="${line}"/><text x="${tm(4)+4}" y="${B+13}">${t_('key released')}</text>`; },
    dots:()=>pt().filter(a=>a.t||a.l).map(a=>({x:a.x,y:y(a.f),move:(x,yy)=>{ if(a.t){ const d=TD.p[k+'T'+a.t]; ts(k+'T'+a.t,d.x[0]+clampN((x-tm(a.t))/SW,0,1)*(d.x[1]-d.x[0]),p); } if(a.l){ const d=TD.p[a.l]; ts(a.l,d.x[0]+clampN((B-yy)/(B-T),0,1)*(d.x[1]-d.x[0]),p); } }}))});
}
const envCtls=k=>tcs(k+'T1',k+'T3',k+'L3',k+'T4');
const envMore=k=>[tc('adsr'), ...(tv('adsr')?[]:tcs(...[k+'T2',k+'L0',k+'L1',k+'L2',k+'L4'].filter(id=>TD.p[id]))), ...tcs(...[k+'VC',k+'T1V',k+'T4V',k+'TKF',k+'Trg'].filter(id=>TD.p[id]))];
function filterGraph(){
  const p=te.p, L=6,R=334,T=8,B=112, x=h=>L+(R-L)*Math.log(h/20)/Math.log(1000), y=d=>clampN(T+(B-T)*(24-d)/72,T-4,B+4), sq=v=>v*v, hzc=r=>20*Math.pow(1000,r/1023);
  const den=(w,q)=>sq(1-sq(w))+sq(w/q), lp=(w,q,n)=>{ let d=-10*Math.log10(den(w,q)); if(n===3) d-=10*Math.log10(1+sq(w)); if(n===4) d-=10*Math.log10(den(w,.707)); return d; };
  const f=h=>{ const c=hzc(tv('cut',p)), w=h/c, q=.707*Math.pow(20,tv('res',p)/1023), n=[2,3,4][tv('slope',p)]||2, k=tv('tvf',p);
    if(tv('fKind',p)){ let d=lp(w,q,n); const hc=tv('hpf',p); if(hc) d+=10*Math.log10(sq(h/hzc(hc))/(1+sq(h/hzc(hc)))); return d; }
    return k===0?0 : k===2?10*Math.log10(sq(w/q)/den(w,q)) : k===3?lp(1/w,q,n) : k===4?18*tv('res',p)/1023/(1+sq(4*Math.log2(w))) : lp(w,q,n); };
  return dgraph({...gOpt(),cls:'filtviz',H:128,label:()=>t_('Filter'),
    back:()=>{ const line=range(0,160,i=>{ const h=20*Math.pow(1000,i/160); return (i?'L':'M')+x(h).toFixed(1)+','+y(f(h)).toFixed(1); }).join(''); return `<path class="gz" d="M${L},${y(0)}H${R}"/>`+[100,1000,10000].map(h=>`<path class="gl" d="M${x(h).toFixed(1)},${T}V${B}"/><text x="${x(h).toFixed(1)}" y="${B+13}" text-anchor="middle">${fLabel(h)}</text>`).join('')+`<path class="fill" d="${line}L${R},${B}L${L},${B}Z"/><path class="curve" d="${line}"/>`; },
    dots:()=>tv('fKind',p)||tv('tvf',p)? [{x:L+(R-L)*tv('cut',p)/1023,y:B-8-(B-T-16)*tv('res',p)/1023,move:(a,b)=>{ ts('cut',(a-L)/(R-L)*1023,p); ts('res',(B-8-b)/(B-T-16)*1023,p); }}] : []});
}
function teEqGraph(){
  const p=te.p, L=26,R=334,T=8,B=112, x=h=>L+(R-L)*Math.log(h/20)/Math.log(1000), hz=a=>20*Math.pow(1000,clampN((a-L)/(R-L),0,1)), y=d=>T+(B-T)*(26-d)/52, g=id=>(tv(id,p)-1024)/10, bands=[['low','eLG','eLF'],['bell','eMG','eMF'],['high','eHG','eHF']];
  return dgraph({...gOpt(),cls:'teeq',H:128,label:()=>'EQ',
    back:()=>{ const cs=bands.map(([t,gi,f])=>[g(gi),bandCoef(t,tv(f,p),g(gi),Math.max(.5,tv('eQ',p)/10))]), line=range(0,160,i=>{ const h=20*Math.pow(1000,i/160); return (i?'L':'M')+x(h).toFixed(1)+','+clampN(y(cs.reduce((s,[v,c])=>s+(v?coefDb(c,h):0),0)),T-4,B+4).toFixed(1); }).join('');
      return [24,12,0,-12,-24].map(d=>`<path class="${d?'gl':'gz'}" d="M${L},${y(d)}H${R}"/><text x="${L-5}" y="${y(d)+3}" text-anchor="end">${d>0?'+':''}${d}</text>`).join('')+[100,1000,10000].map(h=>`<text x="${x(h).toFixed(1)}" y="${B+13}" text-anchor="middle">${fLabel(h)}</text>`).join('')+`<path class="fill" d="${line}L${R},${y(0)}L${L},${y(0)}Z"/><path class="curve" d="${line}"/>`; },
    dots:()=>bands.map(([,gi,f],i)=>({x:x(tv(f,p)),y:y(g(gi)),c:`var(${BAND_COLORS[i]})`,move:(a,b)=>{ ts(f,hz(a),p); ts(gi,1024+10*(26-(b-T)/(B-T)*52),p); }}))});
}
const rnd01=n=>{ const s=Math.sin(n*127.1+311.7)*43758.5453; return 2*(s-Math.floor(s))-1; };
function lfoAt(k,p,ph){ const c=Math.floor(ph), q=ph-c, sn=Math.sin(2*Math.PI*q), tri=q<.25?4*q:q<.75?2-4*q:4*q-4, mix=(a,b,t)=>a+(b-a)*(1-Math.cos(Math.PI*t))/2;
  switch(tv(`l${k}Wave`,p)){ case 0: return sn; case 1: return tri; case 2: return 2*q-1; case 3: return 1-2*q; case 4: return q<.5?1:-1; case 5: return mix(rnd01(2*c+(q<.5?0:1)),rnd01(2*c+(q<.5?1:2)),q<.5?2*q:2*q-1); case 6: return clampN(2*tri,-1,1); case 7: return rnd01(c);
    case 8: return .6*mix(rnd01(Math.floor(ph*1.7)),rnd01(Math.floor(ph*1.7)+1),ph*1.7%1)+.4*mix(rnd01(Math.floor(ph*4.3)+50),rnd01(Math.floor(ph*4.3)+51),ph*4.3%1); case 9: return Math.sign(sn)*Math.sqrt(Math.abs(sn));
    default: { const n=tv(`l${k}Len`,p)+1, i=Math.min(n-1,Math.floor(q*n)); return (tv(`l${k}S${i+1}`,p)-128)/72*stepCurve(tv(`l${k}C${i+1}`,p),q*n-i); } } }
// Rough shape of the keytar's 37 step curves.
function stepCurve(c,t){ const rep=k=>t*k%1, e=Math.exp(4), ex=u=>(Math.exp(4*u)-1)/(e-1), ch=u=>(1-Math.exp(-4*u))/(1-1/e);
  return c<=1?1 : c===2?+(t<.5) : c===3?+(t>=.5) : c===4?+(t<.25||t>=.75) : c===5?+(t>=.25&&t<.75) : c===6?+(t<.15) : c<=10?rep(c-6) : c<=14?1-rep(c-10) : c===15?Math.max(0,1-t/.12) : c<=19?ex(rep(c-15)) : c<=23?ex(1-rep(c-19)) : c<=27?ch(rep(c-23)) : c<=31?ch(1-rep(c-27)) : c===32?(1-Math.cos(Math.PI*t))/2 : c===33?(1+Math.cos(Math.PI*t))/2 : c===34?1-Math.abs(2*t-1) : c===35?Math.pow(1-Math.abs(2*t-1),2.5) : 1-Math.pow(Math.abs(2*t-1),4); }
const noteBeats=s=>{ const m=/^(\d+)(?:\/(\d+))?([T.]?)$/.exec(s); return m[1]/(m[2]||1)*4*({T:2/3,'.':1.5}[m[3]]||1); };
const lfoCycles=(k,p)=>tv(`l${k}Sync`,p)? clampN(2/noteBeats(tItems(`l${k}Note`)[tv(`l${k}Note`,p)]),.25,32) : Math.pow(2,tv(`l${k}Rate`,p)/1023*5);
function lfoGraph(k){ const p=te.p, L=6,R=334,T=8,B=92, y=v=>(T+B)/2-(B-T)/2*clampN(v,-1,1);
  return dgraph({...gOpt(),cls:'lfoviz',H:100,label:()=>'LFO', back:()=>{ const n=lfoCycles(k,p), del=tv(`l${k}Dly`,p)/1023*.22, fd=tv(`l${k}FadeT`,p)/1023*.22, mode=tv(`l${k}Fade`,p), st=mode>1?.4:0;
    const amt=x=>{ const f=x<st+del?0:x>=st+del+fd?1:(x-st-del)/fd; return [f,1-f,x<.4?0:f,x<.4?1:1-f][mode]; };
    return `<path class="gz" d="M${L},${y(0)}H${R}"/>`+(st?`<path class="unity" d="M${L+(R-L)*st},${T}V${B}"/>`:'')+`<path class="curve" d="${range(0,480,i=>(i?'L':'M')+(L+(R-L)*i/480).toFixed(1)+','+y(lfoAt(k,p,i/480*n)*amt(i/480)).toFixed(1)).join('')}"/>`; }}); }
// The step waveform: draw across the bars.
function stepGraph(k){
  const p=te.p, L=6,R=334,T=6,B=96, n=()=>tv(`l${k}Len`,p)+1; let down=null;
  const g=dgraph({...gOpt(),cls:'stepviz',H:112,label:()=>t_('Steps'),back:()=>{ const c=n(), w=(R-L)/c, m=(T+B)/2; return range(0,c-1,i=>{ const v=(tv(`l${k}S${i+1}`,p)-128)/72, h=Math.abs(v)*(B-T)/2; return `<rect class="zbg" x="${(L+i*w+1).toFixed(1)}" y="${T}" width="${(w-2).toFixed(1)}" height="${B-T}" rx="2"/><rect class="zc" x="${(L+i*w+1).toFixed(1)}" y="${(v>0?m-h:m).toFixed(1)}" width="${(w-2).toFixed(1)}" height="${Math.max(1.5,h).toFixed(1)}"/><text x="${(L+(i+.5)*w).toFixed(1)}" y="${B+12}" text-anchor="middle">${i+1}</text>`; }).join(''); }});
  const at=e=>{ const r=g.firstChild.getBoundingClientRect(), s=340/r.width, i=clampN(Math.floor(((e.clientX-r.left)*s-L)/(R-L)*n()),0,n()-1), v=1-2*((e.clientY-r.top)*s-T)/(B-T); ts(`l${k}S${i+1}`,128+72*clampN(v,-1,1),p); };
  g.style.touchAction='none'; g.addEventListener('touchstart',e=>e.preventDefault(),{passive:false}); g.onpointerdown=e=>{ e.preventDefault(); down=e.pointerId; g.setPointerCapture(down); teGroup(true); at(e); }; g.onpointermove=e=>{ if(down===e.pointerId) at(e); }; g.onpointerup=g.onpointercancel=()=>{ if(down!=null){ down=null; teGroup(false); } }; return g;
}
function waveGraph(){ const p=te.p, o=tv('osc',p); if(o===0) return null; const y=v=>34-26*v;
  return dgraph({...gOpt(),cls:'waveviz',H:68,label:()=>t_('Waveform'),back:()=>{ const ty=tv('osc',p), w=tv('va',p), pw=.5+tv('pw',p)/127*.45, inv=ty===1&&tv('vaInv',p)?-1:1, saw=q=>1-2*(((q%1)+1)%1);
    const f=x=>{ const q=x*3%1; if(ty===4) return rnd01(Math.floor(x*170))*.9; if(ty===3) return range(-3,3,i=>saw(x*3*(1+i*tv('ssaw',p)/1500)+i*.13)).reduce((a,b)=>a+b)/4.5; if(ty===2) return Math.sin(2*Math.PI*x*3)*.5+saw(x*7.4)*.45;
      return inv*[1-2*q, q<pw?1:-1, q<.5?4*q-1:3-4*q, Math.sin(2*Math.PI*q), 2*q-1, q<.5?1-2*q:-.2-1.6*(q-.5), (q<.5?4*q-1:3-4*q)*.9, clampN(1.4*(q<.5?4*q-1:3-4*q),-1,1), Math.sin(2*Math.PI*q)*.9][w]; };
    return `<path class="gz" d="M6,34H334"/><path class="curve" d="${range(0,480,i=>(i?'L':'M')+(6+328*i/480).toFixed(1)+','+y(f(i/480)).toFixed(1)).join('')}"/>`; }}); }

/* ---- pages ---- */
const pairOf=p=>tv(p<2?'st12':'st34',0), isMod=p=>p%2===1 && pairOf(p)>0;
const modHint=()=>isMod(te.p)? el('div',{class:'hint'},`This partial shapes partial ${te.p}, so some of its own settings have no effect. Change that in Whole tone.`) : null;
const TE_PAGE={
  osc(){ const o=tv('osc');
    return [modHint(), el('div',{class:'ctl tectl wide seltop'},el('span',{},'Source'),teSeg('osc')), waveGraph(),
      ...(o===0? [waveRow('wL'),waveRow('wR'),tc('gain')] : o===1? [tc('va'),...([1,5].includes(tv('va'))?tcs('pw','pwm'):[]),tc('fat')] : o===2? [tc('sync')] : o===3? [tc('ssaw')] : []),
      partTools(), moreBox('osc', o===1?tcs('vaInv','click'):[], tcs('att','fxm'), tv('fxm')?tcs('fxmCol','fxmDep'):[], o===0?tc('wSync'):[], tcs('dMode','dSync'), tc(tv('dSync')?'dNote':'dTime'))]; },
  pitch(){ return [...tcs('pCoarse','pFine','pRnd'), el('div',{class:'sec'},'PITCH ENVELOPE'), tc('pDep'), envGraph('p',true), ...envCtls('p'), moreBox('pitch', tcs('pKF','pVib','pSt','pDown'), envMore('p'), tc('pVS'))]; },
  filter(){ const v=tv('fKind'), on=v||tv('tvf');
    return [tc('fKind'), tc(v?'vcf':'tvf'), ...(on? [filterGraph(),...tcs('cut','res','slope'),...(v?[tc('hpf')]:[]), el('div',{class:'sec'},'FILTER ENVELOPE'), tc('fDep'), envGraph('f'), ...envCtls('f')] : []),
      moreBox('filter', tcs('cKF','kfBase','cVS','cVC','rVS','cVib','fDepF','fVS'), envMore('f'), v?tc('vcfGain'):[])]; },
  amp(){ return [...tcs('aLev','aPan','aVS'), el('div',{class:'sec'},'LEVEL ENVELOPE'), envGraph('a'), ...envCtls('a'), moreBox('amp', envMore('a'), tcs('envMode','aVC','bias','biasPos','biasDir','width','aPanKF','aPanR','aPanA','aVib'))]; },
  lfo(){ const k=te.lfo, L=s=>`l${k}${s}`, seg=el('div',{class:'seg'}); for(const n of [1,2]) seg.append(el('button',{class:n===k?'on':'',onclick:()=>{ te.lfo=n; teDraw(); }},'LFO '+n)); const w=tv(L('Wave')), step=w===10;
    return [seg, el('div',{class:'hint'},'An LFO moves a setting up and down by itself: vibrato, wah or tremolo.'), lfoGraph(k), tc(L('Wave')), ...(step?[stepGraph(k),tc(L('Len'))]:[]), tc(L('Sync')), tc(L(tv(L('Sync'))?'Note':'Rate')), ...tcs(L('P'),L('F'),L('A'),L('Pan')),
      moreBox('lfo', tcs(L('Dly'),L('FadeT'),L('Fade'),L('Key')), tv(L('Key'))&&![5,7,8].includes(w)?tc(L('Ph')):[], tcs(L('Ofs'),L('Det'),L('DlyKF')), step? [el('div',{class:'sec'},'STEP CURVES'),...range(1,tv(L('Len'))+1,i=>tc(L('C'+i),`Step ${i}`))] : [])]; },
  eq(){ return [tc('eq'), ...(tv('eq')? [teEqGraph(),...tcs('eLG','eLF','eMG','eMF','eQ','eHG','eHF')] : [])]; },
  keys(){ const m={lo:'kLo',hi:'kHi',vlo:'vLo',vhi:'vHi',flo:'kFLo',fhi:'kFHi',vflo:'vFLo',vfhi:'vFHi'}, z=p=>Object.fromEntries(Object.entries(m).map(([k,id])=>[k,tv(id,p)])), p=te.p;
    if(isMod(p)) return [modHint()];
    return [el('div',{class:'hint'},'Drag the corners. Left to right are the keys, bottom to top is how hard they are played.'), zoneGraph({...gOpt(),cur:()=>z(p),others:()=>range(0,3,q=>q).filter(q=>q!==p&&tv('sw',q)).map(z),put:(k,v)=>ts(m[k],v,p)}),
      ...tcs('kLo','kHi','vLo','vHi'), moreBox('keys', tcs('kFLo','kFHi','vFLo','vFHi'), el('div',{class:'sec'},'ALL PARTIALS'), tcs('velCtl','pmtCurve'))]; },
  ctl(){ return [el('div',{class:'hint'},'Let a controller move this partial while you play. Each source can move up to four settings.'),
      ...range(1,4,c=>{ const d=el('details',{class:'mxd'},el('summary',{},`Control ${c}`),el('div',{},tc(`m${c}S`),...range(1,4,j=>[tc(`m${c}D${j}`,`Target ${j}`),tc(`m${c}A${j}`)]).flat())); d.open=teMore['m'+c]??(c===1||tv(`m${c}S`)>0); d.ontoggle=()=>teMore['m'+c]=d.open; return d; }),
      el('div',{class:'sec'},'OUTPUT'), tc('out'), ...(tv('out')? [] : tcs('cho','rev')), moreBox('ctl', el('div',{class:'sec'},'RECEIVES'), tcs('rxB','rxE','rxH','redamp','damp','dampDec','softEq'))]; },
  tone(){ const pair=(id,a,lv)=>{ const m=tv(id,0), n=a===1?'12':'34', b=a+1; return [tc(id), ...(m===2? [tc('ring'+n),tc('ro'+a),tc('ro'+b)] : m===3? [tc('xm'+n),tc('xo'+a),tc('xo'+b)] : m===4? [tc('xx'+n),tc('xo'+a),tc('xo'+b)] : [])]; };
    return [...tcs('cat','level','pan','oct','coarse','fine'), el('div',{class:'sec'},'PLAY'), ...tcs('poly','leg','porta','portaTime'), tc('uni'), ...(tv('uni')?tcs('uniSize','uniDet'):[]),
      el('div',{class:'sec'},'COMBINE PARTIALS'), el('div',{class:'hint'},'The second partial of a pair can shape the first one for metallic or harder sounds.'), ...pair('st12',1), ...pair('st34',3),
      moreBox('tone', tcs('phase','analog','drift','driftCyc','cond','stretch','prio','legRe','portaMode','portaType','portaStart','portaCurve','bendUp','bendUpF','bendDn','bendDnF','bendMode','lfoLock','soft'))]; },
  fx(){ const i=te.i, own=!get(PTONE(i),'followMfx');
    return [own? el('div',{class:'fxwarn'}, el('span',{},'This layer plays its own effect, not the tone\'s, so changes here are not heard.'), el('button',{onclick:()=>{ set(PTONE(i),'followMfx',1); teDraw(); }},'Use the tone\'s effect')) : null,
      el('div',{class:'hint'},'Partials with their output set to MFX go through this effect.'),
      fxBlock(te.base+tOff('mfx'),'tone',(snap,base)=>{ if(!te) return; const m=new Map(); snap.forEach((o,k)=>{ const v=mem.get(base+k)??0; if(v!==o) m.set(base+k,[o,v]); }); if(m.size){ te.hist.push({a:base,t:0,m}); te.redo.length=0; } teDraw(); })]; },
};
function teSeg(id){ const s=el('div',{class:'seg'}); tItems(id).forEach((n,i)=>s.append(el('button',{class:'noTr'+(tv(id)===i?' on':''),onclick:()=>{ ts(id,i); teDraw(); }},n))); return s; }
function partTools(){
  const p=te.p, s=el('select',{'aria-label':'Partial'}); for(let q=0;q<4;q++) if(q!==p) s.append(el('option',{value:q},`Partial ${q+1}`));
  const parts=q=>[...T_LIST.filter(t=>TBLK[t.b][1]&&t.p===q).map(t=>[t.o,t.n]),[tOff('pmt')+2+9*q,9]], read=q=>parts(q).map(([o,n])=>range(0,n-1,k=>mem.get(te.base+o+k)??0)), put=(q,d)=>parts(q).forEach(([o],k)=>write(te.base+o,d[k]));
  const act=(f)=>()=>{ teSolo(null); teAll(f); teDraw(); }, d=el('details',{},el('summary',{},'Copy, swap or reset this partial'),el('div',{}, el('div',{class:'row',style:{margin:0}}, s, el('button',{onclick:act(()=>put(+s.value,read(p)))},'Copy to'), el('button',{onclick:act(()=>{ const q=+s.value, a=read(p), b=read(q); put(p,b); put(q,a); })},'Swap'),
    el('button',{onclick:act(()=>{ T_LIST.filter(t=>TBLK[t.b][1]&&t.p===p).forEach(t=>write(te.base+t.o,fromHex(TD.init[t.b]))); write(te.base+tOff('pmt')+3+9*p,[0,127,0,0,1,127,0,0]); })},'Reset'),
    el('button',{class:te.solo===p?'primary':'','aria-pressed':String(te.solo===p),onclick:()=>{ teSolo(te.solo===p?null:p); teDraw(); }},'Solo')))); d.open=!!teMore.tools; d.ontoggle=()=>teMore.tools=d.open; return d;
}

/* ---- saving ---- */
async function teSaveSheet(thenClose){
  if(!te||!te.ready) return; const t=te; teSolo(null); if(!await needUT() || te!==t) return;
  const cur=[get(PTONE(t.i),'bankMSB'),get(PTONE(t.i),'bankLSB'),get(PTONE(t.i),'pc')], own=cur[0]===87&&cur[1]<2? cur[1]*128+cur[2] : null; let slot=own??freeSlots()[0]??0;
  const name=el('input',{type:'text',maxlength:16,value:nameAt(t.base)||'','aria-label':'Tone name'}), list=el('div',{class:'slots noTr'}), go=el('button',{class:'primary'});
  const draw=()=>{ list.replaceChildren(...range(0,255,n=>{ const u=UT()[n], e=!u||isInitTone(u.name); return el('button',{class:(n===slot?'on ':'')+(e?'free':''),onclick:()=>{ slot=n; draw(); }},el('b',{},String(n+1)),el('span',{},e?t_('Empty'):u.name)); })); const u=UT()[slot]; go.textContent= u&&!isInitTone(u.name)? `Replace user tone ${slot+1}` : `Save as user tone ${slot+1}`; };
  go.onclick=async()=>{ const u=UT()[slot], nm=name.value.trim()||'My Tone';
    if(u&&!isInitTone(u.name)&&slot!==own && await choose('Replace this tone?',`User tone ${slot+1} holds “${u.name}”. Programs that use it will play the new sound.`,[['Replace','ok','primary'],['Cancel',null]])!=='ok') return; if(te!==t) return;
    go.disabled=true; go.textContent='Saving…'; if(nameAt(t.base)!==nm) write(t.base,[...asciiName(nm)].map(c=>c.charCodeAt(0))); flushWrites();
    const ok=await runJob(1,()=>storeUserTone(slot,teBlocks())); if(ok==null||te!==t){ go.disabled=false; draw(); return; }
    if(!ok){ go.disabled=false; draw(); return toast('The keytar did not confirm the tone. Check the MIDI log.'); }
    setTone(t.i,userToneRef(slot)); flushWrites(); teMark(); t.hist.length=t.redo.length=0; closeSheet(); toast(`Saved as user tone ${slot+1}. Save the program too, so this layer keeps using it.`); if(thenClose===true) teEnd(); else teDraw(); };
  draw(); openSheet('Save tone', el('div',{class:'bb'}, el('div',{class:'row'},el('label',{},'Name'),name), el('div',{class:'hint'},'The keytar has 256 slots for your own tones. Any program can use them.'), list), el('div',{class:'bf'},go));
  setTimeout(()=>{ const o=list.querySelector('.on'); o&&(list.scrollTop=o.offsetTop-list.offsetTop-60); },30);
}

/* ---- names of the keytar's recorded waves ---- */
let waves=null, waveKey=null, waveHook=null;
const WAVE_BANK={10:'INT-A',8:'INT-B',11:'INT-C'};
function WV(){ const k=demo?'wavesDemo':'waves'; if(waveKey!==k){ waveKey=k; waves=null; try{ waves=JSON.parse(localStorage[k]||'null'); }catch(e){} } return waves; }
const waveBank=(g,id)=>(WV()||[]).find(b=>b.g===g&&b.id===id);
const waveName=(g,id,n)=>{ if(!n) return t_('Off'); const b=waveBank(g,id); return b&&b.names[n-1] || `${g===1? 'EXZ'+String(id%1000).padStart(3,'0') : g===0? WAVE_BANK[id]||'INT '+id : 'SMP '+id} #${n}`; };
function waveQuery(data,reply,count){ return new Promise(res=>{ const out=[]; let t; const end=()=>{ clearTimeout(t); waveHook=null; res(out); }, arm=()=>{ clearTimeout(t); t=setTimeout(end,1500); };
  waveHook=(a,d)=>{ if(a!==reply) return; if(d.every(b=>!b)) return end(); out.push(d); if(out.length>=count) return end(); arm(); }; sendRaw(dt1Msg(A(0x0F,0,1,0),data),true); arm(); }); }
async function readWaves(){
  const nib=(v,n)=>range(0,n-1,i=>(v>>(4*(n-1-i)))&15), num=(d,at,n)=>d.slice(at,at+n).reduce((v,b)=>(v<<4)|(b&15),0), out=[];
  const run=async()=>{ for(let s=0;s<3;s++){ const [c]=await waveQuery([0,...nib(s,2),0,0,0,0,0,0,0,0],A(0x0F,0,1,0x20),1), n=c?num(c,3,4):0; if(!n) continue;
    const names=[]; let id=[10,8,11][s]; for(const d of await waveQuery([0,...nib(s,2),0,0,0,0,...nib(n,4)],A(0x0F,0,1,0x28),n)){ if(d.length<24) continue; id=num(d,4,4); names[num(d,8,4)]=String.fromCharCode(...d.slice(12,24)).trim(); }
    if(names.length) out.push({g:0,id,names:Array.from(names,x=>x||'')}); } };
  const p=reqChain.then(run); reqChain=p.then(()=>sleep(8)); await p; if(!out.length) return false; waves=out; try{ localStorage[waveKey]=JSON.stringify(out); }catch(e){} return true;
}
function waveRow(id){ const b=el('button',{class:'wavebtn noTr'},waveName(tv('wGrp'),tv('wId'),tv(id))); b.onclick=()=>pickWave(id); return el('div',{class:'ctl tectl wide'},el('span',{},TD.p[id].l),b); }
async function pickWave(id){
  const t=te, p=t.p, list=el('div',{class:'slots noTr'}), q=el('input',{type:'text',placeholder:'Search waves…','aria-label':'Search waves…'}), bank=el('select',{class:'noTr','aria-label':'Wave bank'}), body=el('div',{class:'bb'}, el('div',{class:'row',style:{margin:'0 0 8px',flexWrap:'nowrap'}},bank,q), list);
  openSheet(TD.p[id].l,body,null,()=>{ if(te===t) teDraw(); });
  if(!WV()){ list.replaceChildren(el('div',{class:'hint'},'Reading the list of waves…')); if(!await readWaves()){ if(te!==t) return; const n=el('input',{type:'number',min:0,max:16383,value:tv(id,p)}); n.onchange=()=>ts(id,+n.value,p); body.replaceChildren(el('div',{class:'hint'},'The keytar didn\'t send its wave names. Pick a wave by number instead.'),el('div',{class:'row'},el('label',{},'Wave number'),n)); return; } if(te!==t) return; }
  WV().forEach((b,i)=>bank.append(el('option',{value:i},WAVE_BANK[b.id]||String(b.id)))); bank.value=Math.max(0,WV().findIndex(b=>b.g===tv('wGrp',p)&&b.id===tv('wId',p)));
  const draw=()=>{ const b=WV()[+bank.value], here=b.g===tv('wGrp',p)&&b.id===tv('wId',p), cur=tv(id,p), s=q.value.trim().toLowerCase(), hit=b.names.map((n,i)=>[n,i+1]).filter(([n])=>n&&n.toLowerCase().includes(s));
    list.replaceChildren(...(id==='wR'&&!s? [el('button',{class:!cur?'on':'',onclick:()=>{ ts(id,0,p); draw(); }},el('b',{},'–'),el('span',{},t_('Off')))] : []), ...hit.map(([n,i])=>el('button',{class:here&&cur===i?'on':'',onclick:()=>{
      teAll(()=>{ if(!here){ ts('wGrp',b.g,p); ts('wId',b.id,p); ts(id==='wL'?'wR':'wL',id==='wL'?0:i,p); } ts(id,i,p); const m=/^(.*)L$/.exec(n); if(id==='wL'){ if(m && b.names[i]===m[1]+'R') ts('wR',i+1,p); else if(tv('wR',p)&&/R$/.test(b.names[tv('wR',p)-1]||'')) ts('wR',0,p); } }); draw(); }},el('b',{},String(i)),el('span',{},n)))); };
  bank.onchange=q.oninput=draw; draw(); setTimeout(()=>{ const o=list.querySelector('.on'); o&&(list.scrollTop=o.offsetTop-list.offsetTop-60); },30);
}

/* ===================== ZENOLOGY FILES ===================== */
// Unpack zlib data. Small built-in version, because older iPhones have no DecompressionStream.
function inflate(src, at, size){
  const out=new Uint8Array(size), err=()=>{ throw Error('damaged'); }; let ip=at+2, op=0, bit=0, nb=0;
  const bits=n=>{ while(nb<n){ if(ip>=src.length) err(); bit|=src[ip++]<<nb; nb+=8; } const v=bit&((1<<n)-1); bit>>>=n; nb-=n; return v; };
  const table=len=>{ const cnt=new Uint16Array(16), off=new Uint16Array(16), sym=new Uint16Array(len.length); for(const l of len) cnt[l]++; cnt[0]=0; for(let i=1;i<16;i++) off[i]=off[i-1]+cnt[i-1]; len.forEach((l,i)=>{ if(l) sym[off[l]++]=i; }); return {cnt,sym}; };
  const code=t=>{ let c=0,f=0,i=0; for(let l=1;l<16;l++){ c|=bits(1); const n=t.cnt[l]; if(c-n<f) return t.sym[i+c-f]; i+=n; f=(f+n)<<1; c<<=1; } err(); };
  const LB=[3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258], LX=[0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0], DB=[1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577], DX=[0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13];
  let last=0; while(!last){ last=bits(1); const type=bits(2);
    if(type===0){ bit=nb=0; const n=src[ip]|(src[ip+1]<<8); ip+=4; if(ip+n>src.length||op+n>size) err(); out.set(src.subarray(ip,ip+n),op); ip+=n; op+=n; continue; }
    if(type===3) err(); let lt,dt;
    if(type===1){ lt=table(range(0,287,i=>i<144?8:i<256?9:i<280?7:8)); dt=table(Array(30).fill(5)); }
    else { const nl=bits(5)+257, nd=bits(5)+1, nc=bits(4)+4, cl=Array(19).fill(0); [16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15].slice(0,nc).forEach(i=>cl[i]=bits(3)); const ct=table(cl), len=[]; while(len.length<nl+nd){ const s=code(ct); if(s<16) len.push(s); else { const [v,n]= s===16? [len[len.length-1],3+bits(2)] : s===17? [0,3+bits(3)] : [0,11+bits(7)]; if(v==null) err(); for(let i=0;i<n;i++) len.push(v); } } lt=table(len.slice(0,nl)); dt=table(len.slice(nl,nl+nd)); }
    for(;;){ const s=code(lt); if(s<256){ if(op>=size) err(); out[op++]=s; } else if(s===256) break; else { const n=LB[s-257]+bits(LX[s-257]), d=code(dt), back=DB[d]+bits(DX[d]); if(back>op||op+n>size) err(); for(let i=0;i<n;i++,op++) out[op]=out[op-back]; } } }
  if(op!==size) err(); return out;
}
// Tones in a .svz export or .bin bank: [{name,cat,blocks}], blocks null when a value can't exist on the AX-Edge.
function readZenology(buf){
  const u=new Uint8Array(buf), dv=new DataView(buf), REC=1624, str=(a,n)=>String.fromCharCode(...u.subarray(a,a+n)), bad=()=>{ throw Error('format'); };
  if(u.length<0x20||str(0,4)!=='SVZa') bad();
  for(let p=0x10;p+16<=u.length;p+=16){ if(u[p+3]!==97||str(p+4,4)!=='ZCOR') break; const tag=str(p,3), off=dv.getUint32(p+8,true), size=dv.getUint32(p+12,true); if(off+size>u.length) bad();
    if(tag==='PAT'){ const n=dv.getUint32(off,true), len=dv.getUint32(off+4,true); if(len<REC+8||16+n*len>size) bad(); return range(0,n-1,i=>zenTone(u,off+16+i*len+8)); }
    if(tag==='EXT'){ if(size<0x42||u[off+0x40]!==0x78) bad(); const full=dv.getUint32(off+0x28,true); if(full>64e6) bad(); const d=inflate(u.subarray(off,off+size),0x40,full), v=new DataView(d.buffer); if(String.fromCharCode(...d.subarray(0,4))!=='SVDx') bad();
      const h=v.getUint32(4,true), len=v.getUint32(8,true), n=v.getUint32(12,true); if(len<REC+16||h+n*len>d.length) bad(); return range(0,n-1,i=>zenTone(d,h+i*len+16)).filter(t=>!isInitTone(t.name)); } }
  bad();
}
function zenTone(u,at){
  const dv=new DataView(u.buffer,u.byteOffset+at,1624), blocks={}; let ok=true, exp=false;
  for(const t of T_LIST){ const m=TD.zc[t.b], base=m.at[t.p]??m.at[0], f=m.f, d=new Array(t.n).fill(0);
    for(let i=0;i<f.length;i+=8){ const [o,nib,min,max,q,w,s,c]=f.slice(i,i+8), v=(w===1? (s?dv.getInt8(base+q):dv.getUint8(base+q)) : w===2? (s?dv.getInt16(base+q,true):dv.getUint16(base+q,true)) : dv.getInt32(base+q,true))+c;
      if(v<min||v>max) ok=false; else if(!nib) d[o]=v; else for(let k=0;k<nib;k++) d[o+k]=(v>>(4*(nib-1-k)))&15; }
    if(t.b==='part' && d[27]>0) exp=true; blocks[offKey(t.o)]=toHex(d); }
  const name=String.fromCharCode(...u.subarray(at,at+16)).replace(/[^\x20-\x7E]/g,' ').trimEnd(); return {name,cat:fromHex(blocks[offKey(0)])[16],blocks:ok?nameTone(blocks,name):null,exp};
}
function importZenology(layer){ if(!connected) return toast('Connect the keytar first'); const i=el('input',{type:'file'});  // no accept: iPhones hide .svz files when it is set
  i.onchange=async()=>{ const f=i.files[0]; if(!f) return; let list; try{ list=readZenology(await f.arrayBuffer()); }catch(e){ return toast('That is not a ZENOLOGY tone file (.svz or .bin)'); } if(!list.length) return toast('There are no tones in that file'); if(await needUT()) zenSheet(f.name,list,layer); }; i.click(); }
// The demo keys can be out of sight here, so play a short note for the tone being tried.
function demoTaste(layer){
  const now=AC.currentTime+.02, lv=AC.createGain(); lv.gain.value=.9; lv.connect(master);
  for(const f of [261.63,392]) for(const v of toneVoice(layer,f,100,now,lv)){ v.g.gain.setTargetAtTime(0,now+.9,v.r/3+.02); v.oscs.forEach(o=>o.stop(now+1.2+v.r*2)); }
}
function zenSheet(file,list,layer){
  const pick=new Set(list.length===1&&list[0].blocks?[0]:[]), q=el('input',{type:'text',placeholder:'Search tones…','aria-label':'Search tones…'}), box=el('div',{class:'zlist'}), go=el('button',{class:'primary'}), all=el('button',{}), note=el('div',{class:'hint'}); let snap=null, heard=null, busy=false, gone=false;
  const shown=()=>list.map((t,i)=>[t,i]).filter(([t])=>t.name.toLowerCase().includes(q.value.trim().toLowerCase())), free=freeSlots().length;
  const foot=()=>{ go.disabled=busy||!pick.size||pick.size>free; go.textContent=pick.size>1? `Import ${pick.size} tones` : 'Import 1 tone'; note.textContent=pick.size>free? `Only ${free} user slots are free.` : `${free} user slots are free. Imported tones go into the first ones.`; const v=shown().filter(([t])=>t.blocks); all.textContent=v.length&&v.every(([,i])=>pick.has(i))?'Select none':'Select all'; };
  const listen=async i=>{ if(busy) return; busy=true; if(demo){ audio(); if(AC.state==='suspended') AC.resume(); }  // sound has to start from the tap itself
    try{ const base=TTONE_NAME(layer); snap=snap||await readBlocks(base,T_BLOCKS); if(!snap) return toast('The keytar didn\'t send this tone. Try again.'); const r=heard===i? snap : list[i].blocks; heard=heard===i?null:i; for(const x of blocksToRuns(r)) sendRaw(dt1Msg(base+x.o,x.d),true); if(demo && heard!=null){ while(outQ.length) await sleep(10); if(!gone) demoTaste(layer); } } finally{ busy=false; draw(); } };
  const draw=()=>{ box.replaceChildren(...shown().map(([t,i])=>{ const c=el('input',{type:'checkbox','aria-label':t.name}); c.checked=pick.has(i); c.disabled=!t.blocks; c.onchange=()=>{ c.checked?pick.add(i):pick.delete(i); foot(); };
      return el('label',{class:'zrow'+(t.blocks?'':' off')},c,el('span',{},el('b',{class:'noTr'},t.name),el('small',{}, !t.blocks? 'Can\'t be used on the AX-Edge' : t.exp? 'Uses an expansion wave, may sound different' : TCATS[t.cat]||'')), t.blocks? el('button',{class:heard===i?'primary':'',onclick:e=>{ e.preventDefault(); listen(i); }},heard===i?'Stop':'Listen') : null); })); foot(); };
  all.onclick=()=>{ const v=shown().filter(([t])=>t.blocks), on=!v.every(([,i])=>pick.has(i)); for(const [,i] of v) on?pick.add(i):pick.delete(i); draw(); }; q.oninput=draw;
  go.onclick=async()=>{ const slots=freeSlots(), todo=[...pick].sort((a,b)=>a-b); busy=true; let bad=0; foot();
    if(namesBusy){ go.textContent=`Importing… 0/${todo.length}`; while(namesBusy && connected && !gone) await sleep(80); if(gone) return; }  // names still coming in: wait, don't refuse
    const ok=await runJob(todo.length, async job=>{ for(const i of todo){ go.textContent=`Importing… ${job.done+1}/${todo.length}`; if(!await storeUserTone(slots[job.done],list[i].blocks,false)) bad++; job.done++; } return true; }); busy=false; if(!ok) return foot();
    closeSheet(); tpCat='user'; drawUT(); toast(bad? `${bad} tones could not be confirmed. Check them before you play.` : todo.length>1? `${todo.length} tones imported to the user tones` : 'Tone imported to the user tones'); };
  openSheet('Import tones', el('div',{class:'bb zen'}, el('div',{class:'hint'},'From: ',el('span',{class:'noTr'},file)), el('div',{class:'row',style:{margin:'8px 0',flexWrap:'nowrap'}},q,all), box, el('div',{class:'hint'},`Listen plays a tone on layer ${layer+1} for now, without saving it.`)), el('div',{class:'bf'},note,go),
    ()=>{ gone=true; if(heard!=null&&snap) for(const x of blocksToRuns(snap)) sendRaw(dt1Msg(TTONE_NAME(layer)+x.o,x.d),true); }); draw();
}

/* ===================== DEMO: tones of the simulated keytar ===================== */
let simM=null; const simEdited=[]; // layers whose tone was changed, so the preview plays the edited sound
const T_SEC=r=>.002+8*Math.pow(r/1023,3), T_RAW=s=>Math.round(1023*Math.cbrt(clampN((s-.002)/8,0,1)));
function simTone(name,cat){
  const b=nameTone(initTone(),name), D=k=>fromHex(b[k]), sh=voiceShape(cat), put=(id,v,p=0)=>{ const d=TD.p[id], k=offKey(tOff(d.b,TBLK[d.b][1]?p:0)), a=D(k), o=d.o+(d.t||0)*p; if(d.n) for(let i=0;i<d.n;i++) a[o+i]=(v>>(4*(d.n-1-i)))&15; else a[o]=v; b[k]=toHex(a); };
  put('cat',Math.max(0,TCATS.indexOf(cat))); put('poly',1); for(let p=0;p<(sh.det?2:1);p++){ put('sw',1,p); put('osc',1,p); put('va',{sawtooth:0,square:1,triangle:2}[sh.wave],p); if(sh.det) put('pFine',64+(p?-sh.det:sh.det),p); put('adsr',1,p); put('tvf',1,p); put('cut',Math.round(Math.log(sh.cut/20)/Math.log(1000)*1023),p); put('res',60,p); put('fDep',64+Math.round(sh.env/90),p);
    for(const k of ['a','f']){ put(k+'T1',T_RAW(k==='a'?sh.a:.004),p); put(k+'T3',T_RAW(sh.d*1.6),p); put(k+'L3',Math.round(1023*(k==='a'?sh.s:.2)),p); put(k+'T4',T_RAW(sh.r),p); } put('l1Rate',560,p); put('aLev',110,p); }
  return b;
}
const SIM_IMPORT=[['Solar Lead','Synth Lead'],['Velvet Pad','Synth Pad/Strings'],['Deep Sub','Synth Bass'],['Rainy Keys','E.Piano 1'],['Silver Strings','Synth Pad/Strings'],['Big Brass','Synth Brass']];  // to try the import without a file
const SIM_USER=[['Neon Lead','Synth Lead'],['Glass Pad','Synth Pad/Strings'],['Rubber Bass','Synth Bass'],['Night Keys','E.Piano 1'],['Wide Strings','Synth Pad/Strings'],['Soft Brass','Synth Brass']], simCache=new Map();
function simUserByte(a){ const n=(a-userTone(0))>>14>>1, off=a-userTone(n); if(n<0||n>255||off>=A(0,1,0,0)) return undefined; if(!simCache.has(n)){ const u=SIM_USER[n], m=new Map(); for(const r of blocksToRuns(u?simTone(...u):initTone())) r.d.forEach((v,i)=>m.set(r.o+i,v)); simCache.set(n,m); } return simCache.get(n).get(off); }
const SIM_WAVES=['Saw','Square','Triangle','Sine','Pulse','Soft Saw','Bright Saw','Gr.Piano L','Gr.Piano R','E.Piano','Clav','Organ 1','Organ 2','Strings L','Strings R','Choir Aah L','Choir Aah R','Choir Ooh','Brass','Trumpet','Sax','Flute','Nylon Gtr','Steel Gtr','Dist Gtr','Pick Bass','Slap Bass','Fretless','Bell','Marimba','Vibraphone','Harp','White Noise','Breath','Kick','Snare'];
// The tone the preview should play on a layer: null for an untouched preset.
function toneVoice(i,f,vel,t0,out){
  const s=te,q=[]; te={base:TTONE_NAME(i),p:0}; toneMem=simM;
  try{ for(let p=0;p<4;p++){ if(s&&s.i===i&&s.solo!=null? s.solo!==p : !tv('sw',p)) continue; const o=tv('osc',p), v=id=>tv(id,p), ms=v('adsr');
      const fr=f*Math.pow(2,(v('pCoarse')-64)/12+(v('pFine')-64)/1200), g=AC.createGain(), flt=AC.createBiquadFilter(), pan=AC.createStereoPanner(), osc=[], lv=Math.pow(v('aLev')/127,2)*.2, pk=ms?1:v('aL1')/1023, a=T_SEC(v('aT1')), d=T_SEC(v('aT3')), su=v('aL3')/1023, r=T_SEC(v('aT4'));
      g.gain.setValueAtTime(0,t0); g.gain.linearRampToValueAtTime(lv*pk,t0+a); g.gain.setTargetAtTime(lv*su,t0+a,d/3+.001);
      const k=v('fKind')?1:v('tvf'); flt.type=['allpass','lowpass','bandpass','highpass','peaking','lowpass','lowpass'][k]; const c=20*Math.pow(1000,v('cut')/1023), dep=(v('fDep')-64)/63*6, top=clampN(c*Math.pow(2,dep),20,18000), sus=clampN(c*Math.pow(2,dep*v('fL3')/1023),20,18000);
      flt.Q.value=v('res')/1023*20; if(k===4) flt.gain.value=v('res')/60; flt.frequency.setValueAtTime(dep?clampN(c,20,18000):top,t0); flt.frequency.linearRampToValueAtTime(top,t0+T_SEC(v('fT1'))); flt.frequency.setTargetAtTime(sus,t0+T_SEC(v('fT1')),T_SEC(v('fT3'))/3+.01);
      const add=(type,cents)=>{ const x=AC.createOscillator(); x.type=type; x.frequency.value=fr; x.detune.value=cents; x.connect(flt); osc.push(x); };
      if(o===4){ const n=AC.createBufferSource(), b=AC.createBuffer(1,AC.sampleRate,AC.sampleRate), z=b.getChannelData(0); for(let j=0;j<z.length;j++) z[j]=Math.random()*2-1; n.buffer=b; n.loop=true; n.connect(flt); osc.push(n); }
      else if(o===3) [-1,-.5,0,.5,1].forEach(x=>add('sawtooth',x*v('ssaw')/3)); else if(o===1) add(['sawtooth','square','triangle','sine','sawtooth','square','triangle','triangle','sine'][v('va')],0); else add(o===2?'square':'triangle',0);
      for(const n of [1,2]){ const L=x=>v(`l${n}${x}`), P1=L('P')-128, F1=L('F')-128, A1=L('A')-128; if(!P1&&!F1&&!A1) continue; const l=AC.createOscillator(); l.type=['sine','triangle','sawtooth','sawtooth','square'][L('Wave')]||'sine'; l.frequency.value=L('Sync')? get(COMMON,'pTempo')/60/noteBeats(tItems(`l${n}Note`)[L('Note')])||2 : .1*Math.pow(200,L('Rate')/1023);
        const to=(amt,par)=>{ if(!amt) return; const x=AC.createGain(); x.gain.value=amt; l.connect(x); x.connect(par); }; for(const x of osc) if(x.detune&&x.frequency) to(P1*3,x.detune); to(F1*24,flt.detune); to(A1/100*lv*.8,g.gain); osc.push(l); }
      pan.pan.value=clampN((v('aPan')-64)/63,-1,1); osc.forEach(x=>x.start(t0)); flt.connect(g); g.connect(pan); pan.connect(out); q.push({oscs:osc,g,r}); } }
  finally{ te=s; toneMem=mem; }
  return q;
}
/* ===================== SIMPLE MODE ===================== */
// Tools › Options › Simple mode. Play keeps the pad, Sound becomes a few fat sliders, Global keeps three controls.
// It edits the same program as the full screens: one slider moves a setting on every layer that is on.
// Everything here counts as an edit, so Save, Undo and Start over work on all of it.
const ezLayers=()=>{ const L=range(0,4,i=>i).filter(i=>get(ZONE(i),'zOn')); return L.length? L : [0]; };
const ezAvg=a=>a.reduce((s,x)=>s+x,0)/a.length;

// One position (0-1) for the same kind of setting in several places. The differences between the layers, as the
// program was saved, stay: at the saved position every layer has its saved value, and all reach the ends together.
function ezMacro(list){
  const one=([b,k])=>{ const p=P[k], n=v=>(v-p.min)/(p.max-p.min); return {b,k,p,home:n(orig.get(b+p.o)??get(b,k)),now:()=>n(get(b,k))}; }, T=list.map(one), home=ezAvg(T.map(t=>t.home));
  return {home, get:()=>ezAvg(T.map(t=>t.now())), put(x){ for(const t of T){ const v= x<=home? (home? t.home*x/home : t.home) : t.home+(1-t.home)*(x-home)/(1-home), raw=Math.round(t.p.min+v*(t.p.max-t.p.min)); if(raw!==get(t.b,t.k)) set(t.b,t.k,raw); } }};
}
const ezTone=key=>ezMacro(ezLayers().map(i=>[PTONE(i),key]));

/* ---- Reverb, delay and chorus: every place one can come from ---- */
// A delay can sit in the program's chorus/delay unit, in a layer's own effect, in the effect built into a layer's tone, in the
// insert effect, and in a few odder places (a delay type of reverb, a pitch shifter, notes that a tone plays late). Each slider
// moves all of its kind together. At zero they are switched off, not just turned down: a tone also feeds the shared units
// through sends of its own, which a program can't reach.
const EZ_ROOM=.6;  // where a reverb or chorus that is already all the way up sits, so there is always room to go further
const EZ_PURE={delay:/^(Delay|Modulation Delay|[234]Tap Pan Delay|Multi Tap Delay|Reverse Delay|Time Ctrl Delay|Tape Echo|M\/S Delay)$/, chorus:/^(Chorus|Flanger|Step Flanger|Hexa-Chorus|Tremolo Chorus|Space-D|CE-1.*|SBF-325.*|SDD-320.*|JUNO-106 Chorus)$/};
// What an effect type holds of one kind. wet: the settings that say how much. off: settings to change as well when it goes to zero. pure: the effect does nothing else.
function ezType(kind,type){
  const [name,ps]=MFX_TYPES[Math.min(90,type)], at=re=>ps.flatMap(([n],i)=>re.test(n)?[i+1]:[]), to=(re,v)=>at(re).map(n=>[n,v]);
  if(EZ_PURE[kind]?.test(name)) return {pure:true, wet:at(/^(Balance|Echo Level|Intensity|Mid Level|Side Level)$/), off:[]};
  if(kind==='chorus'){ const wet=at(/^(Chorus|Flanger) Balance$/); return wet.length? {wet, sw:at(/^(Chorus|Flanger) Switch$/)[0], off:[...to(/^(Chorus|Flanger) (Depth|Feedback|Switch)$/,0)]} : null; }
  if(kind!=='delay') return null;
  const wet=at(/^Delay Balance$/); if(wet.length) return {wet, sw:at(/^Delay Switch$/)[0], off:[...to(/^Delay (Feedback|Switch|Sync)$/,0),...to(/^Delay( Time)?$/,1)]};
  if(/Pitch Shifter$/.test(name)) return {cut:[...at(/Feedback$/),...at(/Delay$/)], wet:[], off:[...to(/(Feedback|Delay Sync)$/,0),...to(/Delay$/,1)]};  // it keeps shifting the pitch, without the repeats
  if(/Looper$/.test(name)) return {loop:at(/^Loop (Switch|Mode)$/)[0], wet:[], off:to(/^Loop (Switch|Mode)$/,0)};
  return null;
}
// What the layers' tones hold is read once per program, because the program itself doesn't say.
let ezGen=0, ezKey='', ezDone='', ezLate=[], ezLateOff=false, ezRef=null; const ezToneFx=i=>TTONE_NAME(i)+tOff('mfx');
const ezToneKey=()=>[ezGen,...ezLayers().flatMap(i=>[i,...range(0,2,k=>mem.get(PTONE(i)+k))])].join();
const ezReady=()=>ezDone===ezKey && ezKey!=='';
let ezLoading=null;
function ezLoad(){
  const key=ezToneKey(); if(key===ezKey) return ezLoading; ezKey=key; const L=ezLayers(), list=[[SYS_CHO,0x54],[SYS_REV,0x53]], stale=()=>ezKey!==key;
  for(const i of L){ const t=TTONE_NAME(i), own=[[ezToneFx(i),MFX_SIZE],[t+0x20,8],[t+tOff('pmt'),TBLK.pmt[2]],...range(0,3,p=>[t+tOff('part',p)+13,9])]; for(const [a,n] of own) for(let k=0;k<n;k++) mem.delete(a+k); list.push(...own); }
  return ezLoading=(async()=>{
    flushWrites(); while(outQ.length && !stale()) await sleep(10); await readMany(list,stale); if(stale()) return;
    // sounding parts of a tone that start clearly late: heard as an echo. The two key-off modes are meant for release noises.
    ezLateOff=false; ezLate=L.flatMap(i=>range(0,3,p=>TTONE_NAME(i)+tOff('part',p)+13).filter((a,p)=>mem.get(TTONE_NAME(i)+tOff('pmt')+2+9*p) && mem.get(a)<2 && (mem.get(a+1)? mem.get(a+2)>2 : ezNib(x=>mem.get(x),a+3)>=128)).map(a=>({a,d:range(0,6,k=>mem.get(a+k))})));
    ezDone=key; if(opts.simple && !loading) renderSimple();
  })();
}
const ezNib=(R,a)=>range(0,3,k=>k).reduce((v,k)=>v*16+(R(a+k)??0),0);
// The late notes are part of the tone, which a program can't store: they are silenced for as long as the program is loaded.
function ezLateSync(off){ if(off===ezLateOff || !ezLate.length) return; ezLateOff=off; for(const {a,d} of ezLate){ const b=off?[d[0],0,d[2],0,0,0,0]:d; b.forEach((v,k)=>mem.set(a+k,v)); sendRaw(dt1Msg(a,b)); }
  if(off) toast('One of this program\'s tones also plays notes late. That is off until you change program.'); }

// All sources of one kind, as R(address) shows the program. h: how strong it is now, 0-1. put(w,m): move it, m(h) gives the new strength. off(w): silence it.
function ezSources(kind,R){
  const out=[], g=(b,k)=>R(b+P[k].o)??0, L=ezLayers(), fx=a=>ezNib(R,a)-32768, add=o=>out.push(o);
  const block=(from,to,follow)=>{ const T=ezType(kind,g(from,'mfxType')); if(!T || !g(from,'mfxSw') || T.sw && !fx(mfxParamAddr(from,T.sw)) || T.loop && !fx(mfxParamAddr(from,T.loop))) return;
    const own=w=>{ if(follow==null) return; for(let k=0;k<MFX_SIZE;k++) w.set(to+k,R(from+k)??0); w.set(PTONE(follow)+P.followMfx.o,0); }, bal=n=>/Balance$/.test(MFX_TYPES[g(from,'mfxType')][1][n-1][0]);
    const S=T.wet.map(n=>{ const raw=Math.max(0,fx(mfxParamAddr(from,n))), top=bal(n)?Math.max(50,raw):127; return {n,top,h:Math.min(1,raw/top)}; });
    const deep=kind==='chorus'? MFX_TYPES[g(from,'mfxType')][1].flatMap(([n],j)=>/^((Chorus|Flanger) )?Depth$/.test(n)?[j+1]:[]) : [], room=kind==='chorus'?EZ_ROOM:1;
    const C=(T.cut||[]).map(n=>({n,raw:fx(mfxParamAddr(from,n)),top:/Feedback$/.test(MFX_TYPES[g(from,'mfxType')][1][n-1][0])?49:1300})), h=S.length? room*Math.max(...S.map(s=>s.h)) : C.length? Math.min(1,Math.max(...C.map(c=>Math.abs(c.raw)/c.top))) : .5;
    add({h:C.length&&h<.04?0:h, fixed:!S.length&&!C.length,
      put(w,m){ if(S.length){ own(w); const y=m(h), t=y>h?(y-h)/(1-h):0; for(const s of S) w.fx(mfxParamAddr(to,s.n),(t? s.h+(1-s.h)*t : room<1? s.h*y/h : m(s.h))*s.top);
        if(t) for(const n of deep){ const d=fx(mfxParamAddr(from,n)); w.fx(mfxParamAddr(to,n),d+(Math.max(d,110)-d)*t); } } else if(C.length && m(h)<h){ own(w); for(const c of C) w.fx(mfxParamAddr(to,c.n),c.raw*m(h)/h); } },
      off(w){ own(w); for(const s of S) w.fx(mfxParamAddr(to,s.n),0); for(const [n,v] of T.off) w.fx(mfxParamAddr(to,n),v); if(T.pure) w.set(to+P.mfxSw.o,0); }}); };
  for(const i of L) if(g(PTONE(i),'followMfx')){ const a=ezToneFx(i); if(R(a)!=null) block(a,PMFX(i),i);
      else if(i<4 && kind==='delay') add({h:.5,fixed:true,put(){},off(w){ w.set(PTONE(i)+P.followMfx.o,0); w.set(PMFX(i)+P.mfxSw.o,0); }}); }  // the tone didn't answer: rather no effect than a stray echo
    else if(R(PMFX(i))!=null) block(PMFX(i),PMFX(i));
  if(L.some(i=>g(PTONE(i),'outAssign'))) block(PIFX,PIFX);
  // the shared units
  const unit=cho=>{ const src=COMMON+P[cho?'pChoSrc':'pRevSrc'].o, sys=R(src)===1, own=cho?PRG_CHO:PRG_REV, b=sys?(cho?SYS_CHO:SYS_REV):own, n=cho?0x54:0x53;
    return {src,own,b,on:!!R(b) && R(b+2)>0 && ezLive(cho,R,b), type:R(b+1)??0, level:R(b+2)??0, mine(w){ if(sys){ if(R(b+n-1)!=null) for(let k=0;k<n;k++) w.set(own+k,R(b+k)??0); w.set(src,0); } }}; };
  const rev=unit(false), cho=unit(true);
  if(kind==='reverb'? rev.on : cho.on && choKind(cho.type)===kind){
    const u=kind==='reverb'?rev:cho, key=kind==='reverb'?'reverb':'chorus', fk=kind==='reverb'?'mfxRev':'mfxCho', s=L.map(i=>g(PTONE(i),key)/127), more=[];
    for(const i of L){ const f=g(PTONE(i),'followMfx')? ezToneFx(i) : PMFX(i); more.push(g(f,fk)/127); for(let p=0;p<4;p++) if(R(TTONE_NAME(i)+tOff('pmt')+2+9*p)) more.push((R(TTONE_NAME(i)+tOff('part',p)+(kind==='reverb'?21:20))??0)/127); }
    if(L.some(i=>g(PTONE(i),'outAssign'))) more.push(g(PIFX,fk)/127);
    // the sends inside a tone can't be seen from the program: when only they are open, show a modest amount
    const h=(kind==='delay'?1:EZ_ROOM)*(ezAvg(s) || Math.min(.3,Math.max(...more)));
    add({h, put(w,m){ const y=m(h); if(h>0 && y<h){ u.mine(w); w.set(u.own+2,Math.max(1,Math.round(u.level*y/h))); }  // below the saved spot the unit's level moves, so the tones' own sends follow
        else if(y>h){ const t=(y-h)/(1-h); u.mine(w); w.set(u.own+2,Math.round(u.level+(127-u.level)*t)); ezSend(kind!=='reverb',t,w,R); ezMore(kind,u.type,u.b,t,w,R); } },
      off(w){ u.mine(w); w.set(u.own,0); w.set(u.own+2,0); }});  // level too, for a keytar button set to switch it back on
  }
  if(kind==='delay'){
    const ch=rev.b+3; if(rev.on && rev.type===4 && R(ch)!=null && fx(ch)>=6) add({h:.5,fixed:true,put(){},off(w){ rev.mine(w); w.fx(rev.own+3,3); }});  // GS reverb set to Delay or Pan-delay becomes a hall
    if(ezReady() && ezLate.length) add({h:.5,fixed:true,put(){},off(){}});
  }
  return out;
}
// The saved strength of a kind: the average of its sources. Ones that are only on or off count when there is nothing else.
function ezMix(S){ const live=S.filter(s=>s.h>0), a=live.filter(s=>!s.fixed); return live.length? ezAvg((a.length?a:live).map(s=>s.h)) : 0; }
// A unit can be on and still make no sound: its type can be Off, and so can the Integra reverb's own type.
const ezLive=(cho,R,b)=>{ const t=R(b+1)??0; return t>0 && !(!cho && t===1 && R(b+3)!=null && ezNib(R,b+3)===32768); };
// Roland's block diagram: a layer's own send only takes what comes out of the layer's effect. Parts of a tone that skip that
// effect never reach the reverb or chorus that way. Everything does pass the insert effect, which has sends of its own, so the
// layers are led through it. Left on Thru it changes nothing. When it holds another effect only the layers already on it are used.
const ezIfxOther=R=>R(PIFX)>0 && ezLayers().some(i=>R(PTONE(i)+P.outAssign.o));
function ezThru(w,R){ if(ezIfxOther(R)) return false; w.set(PIFX,0); w.set(PIFX+1,1); for(const i of ezLayers()) w.set(PTONE(i)+P.outAssign.o,1); return true; }
// Raise every send to a shared unit. t: 0 as saved, 1 full.
function ezSend(cho,t,w,R){
  const up=a=>{ const v=R(a)??0; w.set(a,Math.round(v+(127-v)*t)); }, k=cho?'mfxCho':'mfxRev'; ezThru(w,R); up(PIFX+P[k].o); const all=!ezIfxOther(R);
  for(const i of ezLayers()){ up(PTONE(i)+P[cho?'chorus':'reverb'].o); if(!all && !R(PTONE(i)+P.outAssign.o) && i<4 && !R(PTONE(i)+P.followMfx.o) && R(PMFX(i))!=null) up(PMFX(i)+P[k].o); }
}
// Above the saved position the effect itself grows too: a longer reverb tail, a deeper chorus. b: where the unit's settings are now.
const EZ_TAIL={1:[3,85],3:[2,127],4:[3,127],7:[2,127]};  // reverb type: number of its time setting, longest
function ezFill(cho,type,v,w){ const own=cho?PRG_CHO:PRG_REV; w.set(own+1,type); for(let k=0;k<20;k++) w.fx(own+(cho?4:3)+4*k,v[k]??0); }
function ezMore(kind,type,b,t,w,R){
  const cho=kind!=='reverb', own=cho?PRG_CHO:PRG_REV, head=cho?4:3, at=n=>R(b+head)==null? 0 : ezNib(R,b+head+4*(n-1))-32768, up=(n,top)=>w.fx(own+head+4*(n-1),at(n)+(Math.max(at(n),top)-at(n))*t);
  if(kind==='reverb'){ const T=EZ_TAIL[type]; if(!T) ezFill(false,1,[4,20,26+59*t,127,127,50,50,127,127],w); else if(type!==4 || at(1)<6) up(...T); }  // Warm Hall and the two SRV2000 types: a hall that is known to get this long takes over
  if(kind==='chorus'){ if(type===1){ up(1,45); up(2,120); up(3,45); } if(type===2) up(1,127); if(type===3 && t>.5 && at(1)<3) w.fx(own+head,3); if(type===9 && t>.5 && at(1)===0) w.fx(own+head,1); }
}
const ezChoBusy=R=>{ const b=R(COMMON+P.pChoSrc.o)===1? SYS_CHO : PRG_CHO; return !!R(b) && R(b+2)>0 && ezLive(true,R,b); };
// Bring in a new source, or a further one next to those there are. Reverb: its unit. Delay and chorus: the insert effect if it's free, which
// all sound passes, or else the shared unit. must: when neither is free, take the insert effect's place.
function ezAdd(kind,x,w,R,must){
  const rev=kind==='reverb', own=rev?PRG_REV:PRG_CHO, src=COMMON+P[rev?'pRevSrc':'pChoSrc'].o, sys=rev?SYS_REV:SYS_CHO, n=rev?0x53:0x54, d=kind==='delay';
  const t=R(own+1)??0, other=ezIfxOther(R);
  if(rev || other && !ezChoBusy(R) && (!d || choKind(t)==='delay')){
    let type=t, b=own; if(!ezLive(!rev,R,own) || !rev && choKind(t)!==kind){ if(rev && ezLive(false,R,sys) && R(sys+n-1)!=null){ b=sys; type=R(sys+1); for(let k=1;k<n;k++) w.set(own+k,R(sys+k)??0); } else { rev? ezFill(false,1,[4,20,20+65*x,127,127,50,50,127,127],w) : ezFill(true,1,[45,50+70*x,45*x],w); type=0; } }
    w.set(src,0); w.set(own,1); w.set(own+2,Math.max(R(own+2)||0,Math.round(64+63*x))); ezSend(!rev,x,w,R); if(type) ezMore(kind,type,b,x,w,R); return; }
  if(other && !must) return;
  const type=MFX_TYPES.findIndex(t=>t[0]===(d?'Delay':'Chorus')); w.set(PIFX,type); w.set(PIFX+1,1); for(let k=12;k<16;k++) w.set(PIFX+k,0);  // no leftover control targets
  MFX_TYPES[type][1].forEach(([n,spec],j)=>{ const inf=specInfo(spec); w.fx(mfxParamAddr(PIFX,j+1), n==='Balance'? x*50 : n==='Depth'? 50+70*x : EZ_FX[n]??(inf.opts?0:inf.def)); }); for(const i of ezLayers()) w.set(PTONE(i)+P.outAssign.o,1);
}
const EZ_FX={'Delay L Sync':1,'Delay L Note':11,'Delay R Sync':1,'Delay R Note':12,'Feedback Mode':1,'Feedback':16,'HF Damp':13,'Pre Delay':20,'Rate Hz':16,'Phase':180,'Level':127};
// One slider. All three are worked out together, from the program as it was before the first of them moved (was), so they share the
// insert effect and the units without getting in each other's way, and going down and up again brings everything back.
const EZ_KINDS=['delay','chorus','reverb'];
// The settings so far, if nothing else has changed them since. Undo and redo find the positions that belong to what they bring back.
function ezNow(){
  const r=ezRef; if(!r || r.gen!==ezGen) return null; const same=out=>[...r.was].every(([a,v])=>(mem.get(a)??0)===(out.get(a)??v));
  if(!same(r.out)){ const p=[...r.past].reverse().find(p=>same(p.out)); if(!p) return null; r.out=p.out; r.x=p.x; } return r;
}
function ezFx(kind){
  const now=a=>mem.get(a), saved=a=>isProgAddr(a)&&orig.has(a)? orig.get(a) : mem.get(a), full=(R,k)=>!ezSources(k,R).length && k!=='reverb' && ezIfxOther(R) && (ezChoBusy(R) || k==='delay' && choKind(R(PRG_CHO+1)??0)!=='delay');
  return {home:ezMix(ezSources(kind,saved)), get:()=>ezNow()?.x[kind] ?? ezMix(ezSources(kind,now)),
    adds:()=>full(now,kind),
    put(x){
      const r=ezNow() || (ezRef={gen:ezGen,was:new Map(),out:new Map(),x:{},past:[{out:new Map(),x:{}}]}), T=new Map(), was=a=>r.was.has(a)? r.was.get(a) : mem.get(a), R=a=>T.has(a)? T.get(a) : was(a);
      const w={set:(a,v)=>T.set(a,v), fx:(a,v)=>{ const n=Math.round(v)+32768; for(let k=0;k<4;k++) T.set(a+k,(n>>(12-4*k))&15); }}, first=r.x[kind]==null; r.x={...r.x,[kind]:x};
      for(const k of EZ_KINDS){ const x=r.x[k]; if(x==null) continue; const S=ezSources(k,R), H=ezMix(S);
        if(x<=0){ for(const s of S) s.off(w); continue; } if(Math.abs(x-H)<=.004) continue;
        if(!S.length && k===kind && first && full(R,k)) toast('This takes the place of another effect in the program. Undo brings it back.');
        const live=S.filter(s=>s.h>0), use=live.length?live:S, t=(x-H)/(1-H); for(const s of use) s.put(w,h=>x<=H? h*x/H : h+(1-h)*t);
        if(x>H && (k!=='delay' || use.every(s=>s.fixed)) && (k!=='reverb' || !S.length)) ezAdd(k,t,w,R,!S.length); }
      ezWrite(r,T); r.past.push({out:r.out,x:r.x}); if(r.past.length>80) r.past.splice(1,1); if(r.x.delay!=null) ezLateSync(r.x.delay<=0);
    }};
}
// Send only what changed. Four-byte settings always go out whole, and a layer's switch between its tone's effect and its own goes last.
function ezWrite(r,T){
  const todo=new Set(), types=[], whole=a=>{ for(const [b,n] of [...range(0,4,i=>[PMFX(i)+16,128]),[PIFX+16,128],[PRG_CHO+4,80],[PRG_REV+3,80]]) if(a>=b && a<b+n) return range(0,3,k=>b+((a-b)&~3)+k); return [a]; };
  const want=a=>T.has(a)? T.get(a) : r.was.has(a)? r.was.get(a) : mem.get(a);
  for(const a of new Set([...r.was.keys(),...T.keys()])) if(want(a)!==(mem.get(a)??0)) for(const b of whole(a)) todo.add(b);
  // a new effect type goes out together with all its settings, in case the keytar fills in its own for a new type
  for(const [t,b,n] of [...range(0,4,i=>[PMFX(i),PMFX(i),MFX_SIZE]),[PIFX,PIFX,MFX_SIZE],[PRG_CHO+1,PRG_CHO,0x54],[PRG_REV+1,PRG_REV,0x53]]) if(todo.has(t)){ if(want(t)!==(mem.get(t)??0)) types.push([t+1,n-1-(t-b)]); for(let k=0;k<n;k++) todo.add(b+k); }
  const val=new Map([...todo].map(a=>[a,want(a)??0])), runs=ezRuns([...todo]); for(const a of T.keys()) if(!r.was.has(a)) r.was.set(a,mem.get(a)??0);
  for(const [a,n] of runs){ write(a,range(0,n-1,k=>val.get(a+k))); markDirty(a,n); } r.out=new Map([...r.was.keys()].map(a=>[a,mem.get(a)??0]));
  // and once more a moment later, for the same reason
  const gen=ezGen; for(const t of types) setTimeout(()=>{ if(gen!==ezGen || loading) return; flushWrites(); const [b,n]=t; sendRaw(dt1Msg(b,range(0,n-1,k=>mem.get(b+k)??0))); },300);
}
function ezRuns(list){ const last=a=>range(0,4,PTONE).some(b=>a===b+P.followMfx.o), out=[]; for(const a of list.sort((x,y)=>last(x)-last(y)||x-y)){ const q=out[out.length-1]; if(q && a===q[0]+q[1] && !last(a)) q[1]++; else out.push([a,1]); } return out; }

const EZ_SLIDERS=[
  ['Volume','--accent',()=>{ const p=P.pLevel, home=(orig.get(COMMON+p.o)??get(COMMON,'pLevel'))/127; return {home, get:()=>get(COMMON,'pLevel')/127, put:x=>set(COMMON,'pLevel',Math.round(x*127))}; }],
  ['Brightness','--accent2',()=>ezTone('cutoff')], ['Release','--accent2',()=>ezTone('release')], ['Vibrato','--accent2',()=>ezTone('vibDepth')], ezGlideSlider,
  ['Reverb','--l4',()=>ezFx('reverb'),1], ['Delay','--l4',()=>ezFx('delay'),1], ['Chorus','--l4',()=>ezFx('chorus'),1]];

// All moves of one drag are one undo step.
function ezEdit(what, tok, now, fn){
  const prev=hist[hist.length-1]; histGroup(fn,{what,...now}); const e=hist[hist.length-1]; if(!e || e===prev) return; e.tok=tok;
  if(!prev || prev.tok!==tok) return;
  // byte by byte, because the moves of one drag don't all touch the same settings
  const m=new Map(); for(const r of [...prev,...e]) r.old.forEach((o,k)=>{ const q=m.get(r.a+k); if(q) q[1]=r.now[k]; else m.set(r.a+k,[o,r.now[k]]); });
  prev.splice(0,prev.length,...ezRuns([...m.keys()]).map(([a,n])=>({a,old:range(0,n-1,k=>m.get(a+k)[0]),now:range(0,n-1,k=>m.get(a+k)[1])})));
  prev.meta.now=e.meta.now; hist.pop(); updateUndo();
}
// Let the page run on after a flick that began on a slider.
let ezHeld=false, ezRun=0;
function ezGlide(page,v){ cancelAnimationFrame(ezRun); let t=performance.now(), y=page.scrollTop; const step=now=>{ const dt=Math.min(40,now-t); t=now; y+=v*dt; v*=Math.pow(.997,dt); page.scrollTop=y; if(Math.abs(v)>.02 && Math.abs(page.scrollTop-y)<2) ezRun=requestAnimationFrame(step); }; ezRun=requestAnimationFrame(step); }
document.addEventListener('pointerdown',()=>cancelAnimationFrame(ezRun),true);
// A wide slider: drag anywhere on it, or tap a spot. o: name, color, min, max, get, put, fmt, home (the saved position), mid (fill from there).
function fatSlider(o){
  const span=o.max-o.min, fmt=o.fmt||String, val=el('b',{class:'noTr'}), bar=el('i'), r=el('input',{type:'range',min:o.min,max:o.max,step:o.step||1,'aria-label':o.name});
  const box=el('div',{class:'fat'+(o.wait?' wait':''),style:{'--fc':`var(${o.color})`}}, bar, o.home>0&&o.home<1? el('u',{style:{left:o.home*100+'%'}}) : null, el('span',{},o.name), val, r);
  const show=v=>{ const f=clampN((v-o.min)/span,0,1), m=o.mid??0; r.value=v; bar.style.left=Math.min(f,m)*100+'%'; bar.style.right=(1-Math.max(f,m))*100+'%'; bar.classList.toggle('neg',f<m); val.textContent=fmt(v); r.setAttribute('aria-valuetext',fmt(v)); };
  let tok=null, start=0, keyT=0;
  const put=v=>{ if(v===cur) return; cur=v; ezEdit(o.name,tok,{old:fmt(start),now:fmt(v)},()=>o.put(v)); show(v); }; let cur=o.get(); show(cur);
  const at=e=>{ const b=box.getBoundingClientRect(); let f=clampN((e.clientX-b.left)/b.width,0,1); if(o.home!=null && Math.abs(f-o.home)<.018) f=o.home; const st=o.step||1; return Math.round((o.min+f*span)/st)*st; };
  if(o.wait){ r.disabled=true; val.textContent='…'; return box; }  // still reading what the tones hold
  // The page never scrolls by itself from here (touch-action), so a drag can't be taken over halfway. The first few
  // pixels decide: clearly up or down moves the page, anything else holds the slider until the finger lifts.
  let id=null, x0=0, y0=0, mode='', page=null, top=0, seen=[];
  box.onpointerdown=e=>{ if(id!=null||e.button) return; id=e.pointerId; x0=e.clientX; y0=e.clientY; mode=''; ezHeld=true; try{ box.setPointerCapture(id); }catch(err){} };
  box.onpointermove=e=>{ if(e.pointerId!==id) return; const dx=Math.abs(e.clientX-x0), dy=Math.abs(e.clientY-y0);
    if(!mode){ if(Math.hypot(dx,dy)<7) return;
      if(e.pointerType!=='mouse' && dy>dx*1.5){ mode='page'; page=box.parentElement; while(page && !(page.scrollHeight>page.clientHeight && /auto|scroll/.test(getComputedStyle(page).overflowY))) page=page.parentElement; y0=e.clientY; top=page?page.scrollTop:0; seen=[]; }
      else { mode='slide'; box.classList.add('drag'); tok={}; start=cur=o.get(); } }
    if(mode==='slide') put(at(e)); else if(page){ page.scrollTop=top+y0-e.clientY; seen.push([e.timeStamp,e.clientY]); if(seen.length>5) seen.shift(); } };
  const end=(e,ok)=>{ if(e.pointerId!==id) return; id=null; ezHeld=false; box.classList.remove('drag'); if(ok && !mode){ tok={}; start=cur=o.get(); put(at(e)); } else if(ok && mode==='page' && page && seen.length>1){ const [t0,p0]=seen[0], [t1,p1]=seen[seen.length-1]; if(t1>t0 && e.timeStamp-t1<60) ezGlide(page,(p0-p1)/(t1-t0)); } };
  box.onpointerup=e=>end(e,true); box.onpointercancel=e=>end(e,false);
  r.oninput=()=>{ if(Date.now()-keyT>900){ tok={}; start=cur=o.get(); } keyT=Date.now(); put(+r.value); };
  return box;
}
// One glide time for every layer, 0 is off. As saved, layers can differ, and one set to TONE uses the tone's own (0-1023).
const ezGlideOf=(i,R)=>{ const g=k=>R(PTONE(i)+P[k].o)??0, c=TTONE_NAME(i), on=g('porta'), t=g('portaTime')*16+(R(PTONE(i)+P.portaTime.o+1)??0); return (on===2? R(c+0x20) : on)? Math.max(1,Math.min(127,t===128? Math.round(ezNib(R,c+0x24)/8.06) : t)) : 0; };
function ezGlideSlider(){
  const avg=R=>Math.round(ezAvg(ezLayers().map(i=>ezGlideOf(i,R))));
  return fatSlider({name:'Glide time',color:'--accent2',wait:!ezReady(),min:0,max:127,home:avg(a=>isProgAddr(a)&&orig.has(a)? orig.get(a) : mem.get(a))/127,fmt:v=>v?String(v):'Off',get:()=>avg(a=>mem.get(a)),
    put:v=>{ for(let i=0;i<5;i++){ set(PTONE(i),'porta',v?1:0); if(v) set(PTONE(i),'portaTime',v); } }});
}
const ezPct=([name,color,make,fx])=>{ const m=make(); return fatSlider({name,color,wait:fx && !ezReady(),min:0,max:100,home:m.home,get:()=>Math.round(m.get()*100),put:v=>m.put(Math.abs(v/100-m.home)<.005? m.home : v/100)}); };
const ezExit=()=>el('div',{class:'simexit'}, el('button',{class:'linkbtn',onclick:()=>{ setOpt('simple',false); toast('Simple mode is off. It\'s in Tools › Options.'); }},'Show all controls'));
const ezReset=()=>el('button',{class:'simreset',disabled:dirty.size?null:'',onclick:()=>$('btnRevert').onclick()},'Start over');
const ezToggle=(name,on,flip,after)=>el('button',{class:'bigtog'+(on?' on':''),'aria-pressed':String(on),onclick:()=>{ histGroup(()=>flip(!on),{what:name,old:on?'On':'Off',now:on?'Off':'On'}); render(); after&&after(!on); }}, el('span',{},name), el('b',{},on?'On':'Off'));

// The tempo that is playing: the program's own or the keytar's, whichever Global settings point to. Moving it sets both, so it is also saved with the program.
function ezTempo(){
  const at=SYS_COMMON+P.tempoSrc.o, sys=mem.get(at)===1, home=orig.has(COMMON+P.pTempo.o) && !sys? ((orig.get(COMMON+P.pTempo.o)<<4|orig.get(COMMON+P.pTempo.o+1))-40)/200 : null;
  if(!mem.has(at)) request(SYS_COMMON+P.sTempo.o,3).then(ok=>{ if(ok) renderSimple(); });
  return fatSlider({name:'Tempo',color:'--l3',min:40,max:240,home,get:()=>sys? get(SYS_COMMON,'sTempo') : get(COMMON,'pTempo')||120,put:v=>{ set(COMMON,'pTempo',v); if(sys) set(SYS_COMMON,'sTempo',v); }});
}
// More for the arpeggio, shown while it's on.
function ezArp(){
  const pick=(key,name,list)=>el('div',{class:'arprow'}, el('span',{},name), el('div',{class:'chips',role:'group','aria-label':name}, ...list.map(([v,n])=>{ const on=get(PARP,key)===v; return el('button',{class:'chip'+(on?' on':''),'aria-pressed':String(on),onclick:()=>{ set(PARP,key,v); render(); }},n); })));
  const grid=get(PARP,'arpGrid'), hold=!!get(PARP,'arpHold');
  return el('div',{class:'arpbox',id:'arpBox'}, pick('arpMotif','Pattern',P.arpMotif.opts.map((n,i)=>[i,n])),
    pick('arpGrid','Speed',P.arpGrid.opts.map((n,i)=>[i,n]).filter(([i])=>[0,1,3,5].includes(i)||i===grid)), pick('arpOct','Octaves',[1,2,3,4].map(n=>[63+n,String(n)])), ezTempo(),
    el('div',{class:'arphold'}, el('div',{},el('b',{},'Hold'),el('div',{class:'hint'},'Keeps playing after you let go.')), el('button',{class:'toggle'+(hold?' on':''),'aria-label':'Hold','aria-pressed':String(hold),onclick:()=>{ set(PARP,'arpHold',hold?0:1); render(); }})));
}
function renderSimple(){
  const v=$('simpleView'); if(!opts.simple){ v.replaceChildren(); return; } if(ezHeld && v.childElementCount) return;
  if(connected && !loading && curProg!=null){ ezLoad(); if(ezReady()) ezLateSync(ezLate.length>0 && ezFx('delay').get()<=0); }
  const L=ezLayers(), arp=!!get(PARP,'arpSw'), oct=L.map(i=>get(PTONE(i),'octave')), o0=oct[0]-64, voice=voiceState();
  const step=d=>el('button',{'aria-label':d<0?'Octave down':'Octave up',disabled:oct.some(x=>x+d<61||x+d>67)?'':null,onclick:()=>{ histGroup(()=>L.forEach((i,n)=>set(PTONE(i),'octave',oct[n]+d)),{what:'Octave',old:sgn(o0,0),now:sgn(o0+d,0)}); render(); }},d<0?'−':'+');
  v.replaceChildren(
    el('div',{class:'simtop'}, el('button',{class:'primary simdice',onclick:surprise},'Surprise me'), ezReset()),
    el('div',{class:'fats'}, ...EZ_SLIDERS.map(s=>typeof s==='function'? s() : ezPct(s))),
    el('div',{class:'bigtogs'},
      el('div',{class:'bigtog oct'}, el('span',{},'Octave'), el('div',{},step(-1),el('b',{class:'noTr'},sgn(o0,0)),step(1))),
      el('div',{class:'bigtog duo'}, el('span',{},'Voice'), el('div',{role:'group','aria-label':'Voice'}, ...[['poly','Poly',1],['mono','Mono',0]].map(([k,n,x])=>el('button',{class:voice===k?'on':'','aria-pressed':String(voice===k),onclick:()=>{ histGroup(()=>{ for(let i=0;i<5;i++) set(PTONE(i),'mono',x); },{what:'Voice on every layer',old:{poly:'Poly',mono:'Mono',mixed:'Mixed'}[voice],now:n}); render(); }},n)))),
      ezToggle('Arpeggio',arp,on=>{ set(PARP,'arpSw',on?1:0); if(on && !L.some(i=>get(ZONE(i),'zArp'))) L.forEach(i=>set(ZONE(i),'zArp',1)); }, on=>{ if(on) $('arpBox').scrollIntoView({block:'nearest',behavior:opts.calm?'auto':'smooth'}); })),
    arp? ezArp() : '',
    ezExit());
}
// Another program, picked at random, with new random settings: always playable, volume and notes left alone.
// Nothing is lost: one Undo returns to the program you came from, with the edits it had.
let surprising=false;
async function surprise(){
  if(!connected || surprising || loading) return; surprising=true;
  try{
    if(comparing) stopCompare(); const back=curProg==null? null : {n:curProg, runs:dirtyRuns(a=>mem.get(a)), hist:[...hist]};
    // the last bank is left out: vocoder programs are silent without a microphone
    const list=range(0,287,n=>n).filter(n=>n!==curProg && !/^init\b/i.test(progNames[n]||'')), n=list[Math.floor(Math.random()*list.length)];
    dirty.clear(); await selectProgram(n); if(curProg!==n) return;  // another program was picked meanwhile
    if(loadOk) await ezLoad(); if(curProg!==n || loading) return; const had=hist.length; if(loadOk) surpriseMix(); if(hist.length===had) hist.push([]);
    if(back) hist[hist.length-1].back=back; redoHist.length=0; updateUndo(); rerenderAll();
  } finally{ surprising=false; }
}
function surpriseMix(){
  const rnd=(a,b)=>a+Math.random()*(b-a), some=(p,a,b)=>Math.random()<p? rnd(a,b) : 0;
  histGroup(()=>{ ezTone('cutoff').put(rnd(.3,.85)); ezTone('release').put(rnd(.35,.8)); const w=ezTone('vibDepth'); w.put(Math.random()<.65? w.home : rnd(.5,.72));
    ezFx('reverb').put(some(.85,.1,.55)); for(const k of ['delay','chorus']){ const m=ezFx(k); if(!m.adds()) m.put(some(.55,.15,.65)); } },{what:'Surprise me'});
}
async function surpriseBack(b){
  const from=curProg; dirty.clear(); await selectProgram(b.n); if(curProg!==b.n) return;
  histMute++; try{ for(const r of b.runs){ write(r.a,r.d); r.d.forEach((_,i)=>dirty.add(r.a+i)); } } finally{ histMute--; }
  hist.splice(0,hist.length,...b.hist); redoHist.length=0; updateDirty(); rerenderAll();
  undoBubble('Undid',[{what:'Surprise me',change:`${progLabel(from)} → ${progLabel(b.n)}`}],$('btnUndo'));
}
function renderSimpleSystem(v){
  const C=SYS_COMMON, K=SYS_CTRL, cur=get(K,'velCurve');
  const feel=el('div',{class:'seg bigseg'}, ...['Light','Medium','Heavy'].map((n,i)=>el('button',{class:i===cur?'on':'','aria-pressed':String(i===cur),onclick:()=>{ set(K,'velCurve',i); renderSystem(); }},n)));
  v.append(el('div',{class:'hint',style:{margin:'0 0 12px'}},'These apply to every program. ', el('button',{class:'linkbtn',onclick:()=>openTip('What gets saved, and where')},'How to keep them after a restart')),
    el('div',{class:'fats'},
      fatSlider({name:'Transpose',color:'--accent',min:-12,max:12,mid:.5,home:.5,fmt:x=>sgn(x,0),get:()=>get(C,'mKey')-64,put:x=>set(C,'mKey',x+64)}),
      fatSlider({name:'Tuning',color:'--accent2',min:524,max:1524,step:10,mid:.5,home:.5,fmt:P.mTune.fmt,get:()=>get(C,'mTune'),put:x=>set(C,'mTune',Math.round((x-1024)/10)*10+1024)})),
    el('div',{class:'simfeel'}, el('div',{class:'sec'},'KEY FEEL'), feel, el('div',{class:'hint'},'Light plays loud with a soft touch. Heavy needs a firmer one.')),
    el('div',{class:'simtop'}, el('button',{onclick:stopNotes,title:'Silences any note that keeps ringing.'},'Stop all notes')), ezExit());
}

/* ===================== WIRING ===================== */
document.querySelectorAll('.tabs button').forEach(b=>b.onclick=()=>setTab(b.dataset.t));
initKeyboard(); applyOpts(); applyLang(); keepAwake();
const openBT=()=>{ try{ window.webkit.messageHandlers.midi.postMessage({cmd:'bluetooth'}); }catch(e){} };
$('btnBT').onclick=$('btnBT3').onclick=openBT; $('btnBT2').onclick=()=>{ openBT(); if(!midi) connect(); };
$('btnDrawer').onclick=()=>document.body.classList.toggle('drawer');
$('scrim').onclick=()=>document.body.classList.remove('drawer');
$('unSave').onclick=()=>answerUnsaved('save'); $('unDiscard').onclick=()=>answerUnsaved('discard'); $('unCancel').onclick=()=>answerUnsaved('cancel');
$('unsavedModal').onclick=e=>{ if(e.target.id==='unsavedModal') answerUnsaved('cancel'); };

// the bottom bar stays visible under Tools on phones; keep its highlight in sync
function syncNav(){ const t=$('toolsModal').classList.contains('show'); document.querySelectorAll('#bnav button').forEach(b=>b.classList.toggle('on', t? b.dataset.b==='tools' : b.dataset.b===sysTab)); }
new MutationObserver(syncNav).observe($('toolsModal'),{attributes:true,attributeFilter:['class']});
document.querySelectorAll('#bnav button').forEach(b=>b.onclick=()=>{ const k=b.dataset.b; document.body.classList.remove('drawer'); if(k!=='tools') $('toolsModal').classList.remove('show');
  if(k==='tools') return openTools(); if($('editor').style.display!=='none') setTab(k); syncNav(); });
// swipe between layers on phones
(()=>{ let x0=null,y0=0; const L=$('layers');
  L.addEventListener('touchstart',e=>{ if(e.target.closest('input,select,button,.seg,details')){ x0=null; return; } x0=e.touches[0].clientX; y0=e.touches[0].clientY; },{passive:true});
  L.addEventListener('touchend',e=>{ if(x0==null) return; const dx=e.changedTouches[0].clientX-x0, dy=e.changedTouches[0].clientY-y0; x0=null; if(Math.abs(dx)>60 && Math.abs(dx)>2*Math.abs(dy)) pickLayer(curLayer+(dx<0?1:-1)); },{passive:true}); })();
$('plist').addEventListener('click',()=>{ if(!arr && !(showFavs&&adding)) document.body.classList.remove('drawer'); });
if(IOS){ $('btnConnect2').textContent='Look again'; $('btnConnect2').classList.remove('primary'); connect(); }
$('btnDemo').onclick=connectDemo; $('btnDemo2').onclick=connectDemo; $('btnResetDemo').onclick=resetDemo;
$('linkTest').onclick=()=>linkPC(+$('linkTestN').value||1, 0);

$('btnConnect').onclick=connect; $('btnPanic').onclick=stopNotes;
$('psearch').oninput=renderList; $('btnArr').onclick=arrOpen;
$('tabAll').onclick=()=>{ showFavs=false; $('tabAll').classList.add('on'); $('tabFav').classList.remove('on'); renderList(); };
$('tabFav').onclick=()=>{ showFavs=true; $('tabFav').classList.add('on'); $('tabAll').classList.remove('on'); renderList(); };
$('prev').onclick=()=>goProgram(-1); $('next').onclick=()=>goProgram(1);
PROG_CATS.forEach((n,c)=>$('pjump').append(el('button',{onclick:()=>jumpCat(c)},n)));
$('favBtn').onclick=()=>{ if(curProg!=null) toggleFav(curProg); };
$('btnSave').onclick=$('hSave').onclick=save;
$('btnRevert').onclick=()=>{ if(curProg==null) return; const d=dirty.size; dirty.clear(); selectProgramForce(curProg); if(d) toast('Changes discarded'); };
async function selectProgramForce(n){ dirty.clear(); await selectProgram(n); }
$('pname').oninput=()=>{ const s=$('pname').value.replace(/[^\x20-\x7E]/g,'').padEnd(16,' ').slice(0,16); const bytes=[...s].map(c=>c.charCodeAt(0)); write(COMMON,bytes); bytes.forEach((_,i)=>dirty.add(COMMON+i)); updateDirty(); };
$('plevel').oninput=()=>{ $('plevelV').textContent=$('plevel').value; set(COMMON,'pLevel',+$('plevel').value); };
$('ptempo').onchange=()=>{ const v=Math.max(20,Math.min(250,+$('ptempo').value||120)); $('ptempo').value=v; set(COMMON,'pTempo',v); };
$('tpSearch').oninput=()=>renderTP(); $('tpDone').onclick=closeTP;
$('toneModal').onclick=e=>{ if(e.target.id==='toneModal') closeTP(); };
document.addEventListener('keydown',e=>{
  if(featureKeys(e)) return;
  if(e.key==='Escape'){ if($('unsavedModal').classList.contains('show')) answerUnsaved('cancel'); if($('toneModal').classList.contains('show')) closeTP(); $('linkModal').classList.remove('show'); $('toolsModal').classList.remove('show'); }
  if((e.metaKey||e.ctrlKey) && (e.key==='z'||e.key==='Z'||e.key==='y') && !(e.target.tagName==='INPUT' && e.target.type==='text') && !$('toolsModal').classList.contains('show')){ e.preventDefault(); (e.shiftKey||e.key==='y')? redo() : undo(); return; }
  if((e.metaKey||e.ctrlKey) && e.key==='s'){ e.preventDefault(); save(); }
  if(e.target.tagName==='INPUT') return;
  if(e.key==='ArrowRight' && !$('toneModal').classList.contains('show')) $('next').click();
  if(e.key==='ArrowLeft' && !$('toneModal').classList.contains('show')) $('prev').click();
});
// settings
for(let i=0;i<32;i++) $('selDev').append(el('option',{value:i},`${i+1} (${i.toString(16).toUpperCase().padStart(2,'0')}H)`));
$('selDev').value=devId; $('selModel').value=modelLen;
for(let c=0;c<16;c++) $('selPcCh').append(el('option',{value:c},'Ch '+(c+1)));
$('selPcCh').value=+localStorage.pcCh||0; $('selPcMode').value=localStorage.pcMode||'sysex';
$('selPcCh').onchange=()=>localStorage.pcCh=$('selPcCh').value; $('selPcMode').onchange=()=>localStorage.pcMode=$('selPcMode').value;
$('selDev').onchange=()=>{ devId=+$('selDev').value; localStorage.devId=devId; };
$('selModel').onchange=()=>{ modelLen=+$('selModel').value; localStorage.modelLen=modelLen; };
$('selIn').onchange=()=>{ inPort=midi.inputs.get($('selIn').value); localStorage.inId=inPort.id; handshake(); };
$('selOut').onchange=()=>{ outPort=midi.outputs.get($('selOut').value); localStorage.outId=outPort.id; handshake(); };
$('btnSettings').onclick=()=>openTools();
$('setClose').onclick=()=>$('toolsModal').classList.remove('show');
$('toolsModal').onclick=e=>{ if(e.target.id==='toolsModal') $('toolsModal').classList.remove('show'); };
$('logRawCb').onchange=renderLogLines;
$('btnUndo').onclick=undo; $('btnRedo').onclick=redo; $('btnAB').onclick=()=>comparing? stopCompare() : startCompare();
window.addEventListener('beforeunload',e=>{ if(dirty.size||backupJob){ e.preventDefault(); e.returnValue=''; } });
$('btnRescan').onclick=()=>{ if(connected){ $('toolsModal').classList.remove('show'); readAllNames(); } };
// link
$('linkCh').append(el('option',{value:-1},'Any channel')); for(let c=0;c<16;c++) $('linkCh').append(el('option',{value:c},'Ch '+(c+1)));
$('btnLink').onclick=$('btnLink2').onclick=()=>{ fillLinkPorts(); renderLink(); $('linkModal').classList.add('show'); };
$('linkClose').onclick=()=>$('linkModal').classList.remove('show');
$('linkOn').onclick=()=>{ link.on=!link.on; saveLink(); renderLink(); };
$('linkIn').onchange=()=>{ link.inId=$('linkIn').value; saveLink(); };
$('linkCh').onchange=()=>{ link.ch=+$('linkCh').value; saveLink(); };
$('linkOffset').onchange=()=>{ link.offset=+$('linkOffset').value; saveLink(); };
[...$('linkMode').children].forEach(b=>b.onclick=()=>{ link.mode=b.dataset.v; saveLink(); renderLink(); });
$('linkAdd').onclick=()=>{ link.map.push({from:link.map.length+1,to:curProg??0}); saveLink(); renderLink(); };
saveLink(); renderList();
// expose for console debugging
window.edge={mem,TONES,request,sendRaw,dt1Msg,rq1Msg,A,hex};
</script>
</body>
</html>

"""#

let midiPolyfillJS = #"""
(function(){
  if (!(window.webkit && window.webkit.messageHandlers && window.webkit.messageHandlers.midi)) return;
  var post = function(m){ window.webkit.messageHandlers.midi.postMessage(m); };
  var access = { inputs:new Map(), outputs:new Map(), onstatechange:null, sysexEnabled:true };
  var waiters = [], ready = false;
  function mkIn(p){ return { id:p.id, name:p.name, type:'input', state:'connected', onmidimessage:null }; }
  function mkOut(p){ return { id:p.id, name:p.name, type:'output', state:'connected', send:function(d){ post({cmd:'send', id:p.id, data:Array.from(d)}); } }; }
  function keep(map, arr, mk){
    var next = new Map();
    arr.forEach(function(p){ var old = map.get(p.id); if(old){ old.state='connected'; next.set(p.id, old); } else next.set(p.id, mk(p)); });
    map.forEach(function(v,k){ if(!next.has(k)) v.state='disconnected'; });
    map.clear(); next.forEach(function(v,k){ map.set(k,v); });
  }
  window.__midiPorts = function(list){
    keep(access.inputs, list.inputs, mkIn); keep(access.outputs, list.outputs, mkOut);
    if(!ready){ ready=true; waiters.forEach(function(r){ r(access); }); waiters=[]; }
    else if(access.onstatechange) access.onstatechange({});
  };
  window.__midiIn = function(id, msgs){
    var p = access.inputs.get(id); if(!p || !p.onmidimessage) return;
    msgs.forEach(function(m){ p.onmidimessage({data:new Uint8Array(m), target:p}); });
  };
  var req = function(){ return new Promise(function(res){ if(ready) return res(access); waiters.push(res); post({cmd:'open'}); }); };
  try { Object.defineProperty(Navigator.prototype, 'requestMIDIAccess', {value:req, configurable:true, writable:true}); } catch(e) { navigator.requestMIDIAccess = req; }
  window.__edgeIOS = true;
})();

"""#
