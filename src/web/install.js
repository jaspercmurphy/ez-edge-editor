/* ===================== WEB VERSION: install as an app, Android wording ===================== */
const ANDROID=/Android/.test(navigator.userAgent), INSTALLED=matchMedia('(display-mode: standalone)').matches;
let installAsk=null, installDone=INSTALLED;
if('serviceWorker' in navigator && /^http/.test(location.protocol)) navigator.serviceWorker.register('sw.js').catch(()=>{});
// Android gets the option in every browser that can reach the keytar. Other systems get it when the browser offers to install.
const canInstall=()=>!installDone && !!(installAsk || (ANDROID && navigator.requestMIDIAccess));
async function installApp(hint){
  if(installAsk){ const p=installAsk; installAsk=null; p.prompt(); await p.userChoice.catch(()=>{}); showInstall(); return; }
  setH(hint,'Open the browser menu and choose <b>Add to Home screen</b> or <b>Install app</b>.');
}
function installCard(){
  if(!canInstall()) return null;
  const hint=el('div',{class:'hint',role:'status'},'Opens full screen from its own icon and works without internet.');
  return el('div',{class:'installcard'}, el('button',{onclick:()=>installApp(hint)},'Install app'), hint);
}
function showInstall(){
  $('installBox').replaceChildren(...[installCard()].filter(Boolean));
  const o=$('optInstall'); if(o){ const c=installCard(); c? o.replaceChildren(c) : o.remove(); }
}
addEventListener('beforeinstallprompt',e=>{ e.preventDefault(); installAsk=e; showInstall(); });
addEventListener('appinstalled',()=>{ installAsk=null; installDone=true; showInstall(); toast('Installed. Open it from its icon.'); });
setTimeout(()=>{
  showInstall();
  if(!ANDROID) return;
  $('btHelp').style.display=$('storeHint').style.display='none';
  setH(document.querySelector('#empty .desktopOnly'),'Plug the keytar into this phone or tablet with a USB cable, turn it on, then press <b>Connect keytar</b>.<br>You may need a USB-C adapter. When the browser asks to allow MIDI devices, choose Allow.');
},0);
