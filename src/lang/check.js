const fs=require('fs');const pw=require('playwright');
const [,,file,lang,phone,shot]=process.argv;
(async()=>{const b=await pw.chromium.launch();
const ctx=await b.newContext({viewport:phone==='1'?{width:390,height:844}:{width:1366,height:900},locale:({'zh-Hans':'zh-CN','zh-Hant':'zh-TW',pt:'pt-BR'})[lang]||lang});
const pg=await ctx.newPage();const errs=[];pg.on('pageerror',e=>errs.push(e.message));pg.on('dialog',d=>{if(shot==='shots')console.log('DIALOG',d.message());d.dismiss()});
await pg.route('**/*',r=>r.fulfill({contentType:'text/html; charset=utf-8',body:fs.readFileSync(file)}));
await pg.goto('http://localhost/x');
await pg.evaluate(()=>{localStorage.tourDone='1';
 window.miss=new Set();window.over=new Set();const vis=e=>{const r=e.getBoundingClientRect();return r.width&&r.height&&getComputedStyle(e).visibility!=='hidden'};
 window.scan=tag=>{const w=document.createTreeWalker(document.body,4);while(w.nextNode()){const n=w.currentNode,s=textSrc.get(n);if(!n.data.trim()||!/[A-Za-z]{2}/.test(n.data)||fixed.has(n)||n.parentElement.closest(KEEP_EN)||n.parentElement.closest('script,style'))continue;
   const src=s?s.src:n.data;if(!s||s.out===s.src){const c=src.trim();if(!TR.exact.has(c)&&!TR.low.has(c.toLowerCase()))!/^(CC\d+|.* \(CC\d+\)|[\d.+ -]+k? ?(dB|Hz|kHz|ms|BPM)|#\d+ · .*|\d+ \(\w+H\))$/.test(c)&&miss.add(c.slice(0,120));}}
  for(const e of document.querySelectorAll('[title],[placeholder],[aria-label],[label]')){if(e.closest('.viz'))continue;for(const a of TR_ATTRS){const v=e.getAttribute(a),m=(attrSrc.get(e)||{})[a];if(v&&/[A-Za-z]{2}/.test(v)&&(!m||m.src===m.out)&&!TR.exact.has(v)&&!TR.low.has(v.toLowerCase()))miss.add('@'+a+' '+v.slice(0,100));}}
  // overflow: clipped text and page-wide horizontal scroll
  const W=innerWidth;if(document.scrollingElement.scrollWidth>W+1)over.add(tag+' PAGE '+document.scrollingElement.scrollWidth);const M=$('main');if(M.scrollWidth>M.clientWidth+1)over.add(tag+' MAIN '+M.scrollWidth+'>'+M.clientWidth);
  for(const e of document.querySelectorAll('button,label,.ctl > span:first-child,.sec,.sh,.optrow b,.optrow select,h3,.hint,header,.bh,.seg,.pax,.fxrowall,.linkrow,.springlbl')){if(!vis(e))continue;if(e.closest('.subtabs,.playpre,.cats,.lpick,#pjump,.playname'))continue;const r=e.getBoundingClientRect();
   if(e.scrollWidth>e.clientWidth+1&&e.clientWidth&&!e.matches('.playname,select'))over.add(e.tagName+'.'+e.className+' "'+e.textContent.trim().slice(0,50)+'" '+e.scrollWidth+'>'+e.clientWidth);
   else if((r.right>W+1||r.left<-1)&&!e.closest('aside'))over.add('OFF '+e.tagName+'.'+e.className+' "'+e.textContent.trim().slice(0,40)+'" '+Math.round(r.right));}};
});
const snap=async t=>{await pg.waitForTimeout(120);await pg.evaluate(t=>scan(t),t);if(shot)await pg.screenshot({path:`${shot}/${lang}-${phone}-${t}.png`})};
await snap('home');
await pg.evaluate(()=>connectDemo());await pg.waitForFunction(()=>connected&&!namesBusy,{},{timeout:60000});await pg.waitForTimeout(500);
for(const s of ['layers','fx','eq','arp','ctl','voc','setup']){await pg.evaluate(s=>{setTab('program');progSub=s;render();document.querySelectorAll('details').forEach(d=>d.open=true);},s);await snap('prog-'+s)}
for(const p of [2,3,4,290]){await pg.evaluate(async p=>{progSub='fx';await selectProgram(p);document.querySelectorAll('details').forEach(d=>d.open=true)},p);await pg.waitForTimeout(400);await snap('fx'+p)}
for(const s of ['general','master','effects','ctl','midi']){await pg.evaluate(s=>{sysSub=s;setTab('system');renderSystem();document.querySelectorAll('details').forEach(d=>d.open=true)},s);await pg.waitForTimeout(200);await snap('sys-'+s)}
await pg.evaluate(()=>{sysSub='master';localStorage.compTogether='0';renderSystem()});await snap('comp3');
await pg.evaluate(()=>{setTab('play')});await snap('play');
await pg.evaluate(()=>{setOpt('simple',true)});for(const t of ['play','program','system']){await pg.evaluate(t=>{setTab(t);if(t==='program'){surpriseMix();set(PARP,'arpSw',1);render()}},t);await pg.waitForTimeout(200);await snap('simple-'+t)}await pg.evaluate(()=>{setOpt('simple',false);dirty.clear();updateDirty()});await snap('simple-off');
for(const s of ['conn','learn','backup','tones','options','log']){await pg.evaluate(s=>{openTools(s);document.querySelectorAll('.tpane details').forEach(d=>d.open=true)},s);if(s==='conn'){await pg.evaluate(()=>runDoctor());await pg.waitForTimeout(900)}await snap('tools-'+s)}
await pg.evaluate(async()=>{localStorage.lastBackup=JSON.stringify({format:'edge-editor-backup',created:new Date().toISOString(),programs:[{n:0,number:'001',name:'X',blocks:{}}],system:{}});localStorage.lastBackupInfo=JSON.stringify({when:Date.now(),programs:320,failed:2});localStorage.lastSave=JSON.stringify({n:4,when:Date.now(),runs:[]});loadedBackup=parseBackup(localStorage.lastBackup);openTools('backup');});await snap('backup2');
await pg.evaluate(()=>{restoreBackup(loadedBackup,'all');undoLastSave();resetDemo();$('toolsModal').classList.remove('show');setTab('program');progSub='layers';render();set(PTONE(0),'cutoff',90);set(PTONE(0),'mono',0);openTonePicker(1)});await snap('tones');
await pg.evaluate(()=>{closeTP();$('btnLink').click();link.mode='map';renderLink()});await snap('link');
await pg.evaluate(()=>{link.mode='offset';renderLink();linkPC(3,0);$('linkModal').classList.remove('show')});await pg.waitForTimeout(500);
// undo bubble, one per change
const bub=await pg.evaluate(async()=>{const out=[];const hit=async f=>{f();undo();await sleep(20);out.push($('undoBubble').textContent)};
 for(const [b,g] of [[COMMON,'common'],[PTONE(1),'tone'],[ZONE(1),'zone'],[PEQ(1),'eq'],[PMFX(1),'fx'],[PARP,'arp'],[VOC,'voc'],[PRG_CHO,'cho'],[PRG_REV,'rev'],[SYS_COMMON,'sys'],[SYS_CTRL,'ctl'],[SYS_EQ,'meq'],[SYS_COMP,'comp']]) for(const k of Object.keys(UNDO_NAMES[g])){hist.length=0;await hit(()=>set(b,k,(get(b,k)+1)%(P[k].opts?P[k].opts.length:128)))}return out});
if(shot==='shots')fs.writeFileSync(`shots/bub-${lang}.txt`,bub.join('\n'));
await pg.evaluate(()=>{hist.length=0;set(PTONE(0),'cutoff',91);selectProgram(9)});await snap('unsaved');
await pg.evaluate(()=>{answerUnsaved('discard')});await pg.waitForTimeout(400);
for(let i=0;i<6;i++){await pg.evaluate(i=>{i?showTour(i):(tourI=-1,startTour())},i);await pg.waitForTimeout(300);await snap('tour'+i)}
await pg.evaluate(()=>endTour());
// arranging, set lists, user tones, tone editor, tone files (features.js)
if(phone==='1') await pg.evaluate(()=>document.body.classList.add('drawer'));
await pg.evaluate(()=>{localStorage.arrMode='swap';arrOpen()});
for(const m of ['swap','copy','insert']){await pg.evaluate(m=>{arr.mode=m;arr.sel=m==='copy'?2:null;renderList()},m);await snap('arr-'+m)}
await pg.evaluate(()=>{arr.mode='swap';arrMove(1,4);arrWrite()});await snap('arr-write');await pg.evaluate(()=>{chRes(null);arrCancel()});await snap('arr-leave');
await pg.evaluate(()=>{chRes(null);arrKeep={demo:true,when:Date.now(),blocks:{1:{},4:{}}};arr.order=range(0,319,n=>n);arrTakeBack()});await snap('arr-undo');await pg.evaluate(()=>{chRes(null);arrKeep=null;arrClose();document.querySelector('#tabFav').click()});await snap('fav');
await pg.evaluate(()=>newSet());await snap('set-new');await pg.evaluate(()=>{closeSheet();sets=[{id:'x',name:'Gig',items:[]}];curSet='x';saveSets();renderList()});await snap('set-empty');
await pg.evaluate(()=>{adding=true;renderList()});await snap('set-add');await pg.evaluate(()=>{adding=false;sets[0].items=[3,4];renderList();document.querySelectorAll('.favline button')[1].click()});await snap('set-menu');
await pg.evaluate(()=>{chRes(null);sets=[];curSet='';saveSets();document.querySelector('#tabAll').click();document.body.classList.remove('drawer');openTonePicker(1);tpCat='user';renderTP();userToneBar()});await snap('user0');
await pg.evaluate(async()=>{await readUserTones();localStorage.toneUndo=JSON.stringify({n:2,demo:true,blocks:{}});drawUT();undoToneSave()});await snap('user1');
await pg.evaluate(()=>{chRes(null);localStorage.removeItem('toneUndo');const b=initTone('Test');zenSheet('test.svz',[{name:'One',cat:34,blocks:b},{name:'Two',cat:34,blocks:b,exp:true},{name:'Three',cat:34,blocks:null}])});await snap('zen');
await pg.evaluate(()=>{closeSheet();closeTP();openToneEditor(0)});await pg.waitForFunction(()=>te&&te.ready);
const open=()=>document.querySelectorAll('#teModal details').forEach(d=>d.open=true);
for(const t of ['osc','pitch','filter','amp','lfo','eq','keys','ctl','tone','fx']) for(const v of [0,1]){
 await pg.evaluate(([t,v])=>{te.tab=t;te.p=v;ts('osc',v?1:0);ts('fxm',1);ts('dSync',v);ts('adsr',v);ts('fKind',v);ts('tvf',1);ts('l1Wave',v?10:0);ts('l1Len',3);ts('l1Sync',v);ts('l1Key',1);ts('eq',1);ts('uni',1);ts('st12',t==='keys'||t==='osc'?v:v?2:3);ts('st34',4);teDraw()},[t,v]);await pg.evaluate(open);await pg.waitForTimeout(60);await snap('te-'+t+v)}
await pg.evaluate(()=>{teSaveSheet()});await pg.waitForTimeout(300);await snap('te-save');
await pg.evaluate(()=>{closeSheet();te.tab='osc';te.p=0;ts('osc',0);teDraw();pickWave('wL')});await pg.waitForTimeout(600);await snap('te-wave');
await pg.evaluate(()=>{closeSheet();teClose()});await snap('te-close');await pg.evaluate(()=>{chRes('drop')});await pg.waitForTimeout(400);
// every toast in the source
const src=fs.readFileSync(file,'utf8');
const lits=[...src.matchAll(/(?:toast|status|ask_|confirm|showBanner|choose)\(\s*('(?:[^'\\]|\\.)*'|`(?:[^`\\]|\\.)*`)/g)].map(m=>m[1].slice(1,-1).replace(/\\(['"])/g,'$1').replace(/\\n/g,'\n').replace(/\$\{[^}]*(\{[^}]*\}[^}]*)*\}/g,'7'));
const un=await pg.evaluate(l=>l.filter(s=>t_(s)===s),lits);
const lab=await pg.evaluate(()=>[...Object.values(TD.p).map(d=>d.l),...Object.values(FRIENDLY).flat()].filter(s=>!TR.exact.has(s)&&!TR.low.has(s.toLowerCase())&&t_(s)===s));un.push(...new Set(lab));
const r=await pg.evaluate(()=>({miss:[...miss],over:[...over],lang:document.documentElement.lang}));
console.log(lang,phone,'lang='+r.lang,'errs',errs,'\nMISS',r.miss.join('\n     '),'\nTOAST',un.join('\n     '),'\nOVER',r.over.join('\n     '));
await b.close()})()
