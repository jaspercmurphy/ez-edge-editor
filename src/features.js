/* ===================== TONES: map, user memory, checked writes ===================== */
// Tone parameter, default and ZENOLOGY file maps come from github.com/andras-k/ax-edge-editor.
/*! MIT License. Copyright (c) 2026 Kryštof Andráš.
Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:
The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.
THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE. */
const TD = /*TONEDATA*/;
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
