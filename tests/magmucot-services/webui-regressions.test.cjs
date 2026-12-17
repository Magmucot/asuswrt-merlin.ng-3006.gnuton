'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const {execFileSync} = require('node:child_process');
const read = file => fs.readFileSync(path.resolve(__dirname, '../../release/src/router/www', file), 'utf8');
function section(source, start, end) {
  const pos = source.indexOf(start), stop = source.indexOf(end, pos);
  assert(pos >= 0 && stop > pos, start);
  return source.slice(pos, stop);
}

test('firmware switch gates both modes and ignores a late poll', () => {
  const page = read('Advanced_FirmwareUpgrade_Content.asp');
  const controls = {update: {}, check_states: {style:{}}, update_states: {style:{}}, update_scan: {style:{}}};
  let off = true, request, count = 0;
  const c = vm.createContext({document: {getElementById: id => controls[id], querySelector: () => off},
    httpApi: {nvramSet() {}}, ui_lang: 'RU', cfg_sync_support: true,
    $: {ajax(options) { request = options; count++; }}});
  vm.runInContext(section(page, 'function firmwareCheckEnabled()', 'function upgrade_modem_fw') +
    section(page, 'function detect_update()', 'var dead =') +
    section(page, 'function detect_firmware(flag)', 'function do_show_confirm') +
    section(page, 'function cfgsync_firmware_check()', 'function cfgsync_firmware_upgrade'), c);
  c.syncFirmwareCheck();
  assert(controls.update.disabled);
  for (const sync of [false, true]) {
    c.cfg_sync_support = sync;
    c.detect_update();
    c.cfgsync_firmware_check();
    c.detect_firmware();
  }
  assert.equal(count, 0);
  off = false;
  c.toggle_fw_check(1);
  assert(!controls.update.disabled);
  c.detect_update();
  assert.equal(count, 1);
  c.detect_firmware();
  off = true;
  c.toggle_fw_check(0);
  request.success();
  assert(controls.update.disabled);
  assert.equal(controls.update_states.textContent, '');
  assert.equal(controls.check_states.style.display, 'none');
});

test('stock QoS statistics keep classification, DPI and unavailable states', () => {
  const source = read('QoS_Stats.asp');
  assert(!source.includes('cake_diag_block'));
  for (const [type, dpi, expected] of [[9,false,0],[9,true,1],[0,false,1],[1,true,1]]) {
    let calls = 0;
    const elements = {};
    const c = vm.createContext({ui_lang:'EN', qos_type:type, show_menu(){}, bwdpi_app_rulelist_row:[],
      document:{getElementById:id => elements[id] ||= {style:{}}}, check_bwdpi_engine_status:()=>dpi,
      get_data(){calls++;}});
    vm.runInContext(section(source, 'function localizeStats(', 'function get_qos_class('), c);
    c.initial();
    assert.equal(calls, expected);
    if (!expected) assert.equal(elements.no_stats_notice.style.display, '');
  }
});

test('USB app removal preserves the modem and Time Machine destinations', () => {
  const state = read('state.js'), apps = read('APP_Installation.asp');
  const c = vm.createContext({based_modelid:'RT-BE58U', isSupport:()=>false, sw_mode:1, re_mode:'0',
    printer_support:true, noprinter_support:false, modem_support:true, nomodem_support:false,
    timemachine_support:true, tencent_game_acc_support:false, usb_index:1, wan_unit_orig:0, htmlcode:''});
  vm.runInContext(section(state,'Array.prototype.getIndexByValue =','var cookie =') +
    section(state,'var noaidisk_support =',';') + ';' +
    section(apps,'default_apps_array = [[','if(re_mode == "1")') +
    section(apps,'if(sw_mode == 2 || sw_mode == 3','trNum = default_apps_array.length') +
    section(apps,'//show default Apps','// show all apps'), c);
  assert(!c.htmlcode.includes('aidisk.asp'));
  assert.match(c.htmlcode, /id="modem_png"[^>]+go_modem_page\(1\)/);
  assert.match(c.htmlcode, /href="Advanced_TimeMachine.asp"/);
});

test('3006 feed compares beta and stable builds and requires the exact model', t => {
  const dir = fs.mkdtempSync(path.join(require('node:os').tmpdir(), 'merlin-feed-'));
  t.after(() => fs.rmSync(dir, {recursive:true, force:true}));
  // Isolate NVRAM, network and all runtime files from the host.
  const source = read('../rom/webs_scripts/merlin_webs_update.sh')
    .replaceAll('/tmp/', './').replaceAll('/usr/sbin/wget', 'wget');
  const fixture = `
nvram() {
  if [ "$1" = set ]; then printf '%s\\n' "$2" >> vars; return; fi
  case "$2" in
    firmver) echo 3.0.0.6;; buildno) echo 102.10;; extendno) echo "$CURRENT";;
    productid) echo RT-BE58U;; *) sed -n "s/^$2=//p" vars | tail -1;;
  esac
}
wget() {
  case "$*" in
    *manifest_3006.txt*) echo "$ENTRY" > wlan_update.txt;;
    *3006_102.10_1-gnuton1_note.txt*) echo note > release_note0.txt;;
    *) exit 2;;
  esac
}
`;
  for (const [current, model, flag, error] of [['beta3','RT-BE58U',1,0],['1-gnuton1','RT-BE58U',0,0],
    ['2-gnuton1','RT-BE58U',0,0],['beta3','XRT-BE58U',0,1]]) {
    fs.writeFileSync(path.join(dir,'vars'), '');
    execFileSync('bash',['-c',fixture + source], {
      cwd:dir, encoding:'utf8', env:{PATH:process.env.PATH,CURRENT:current,ENTRY:model+'#FW3006.102.10#EXT1-gnuton1'}});
    const vars = Object.fromEntries(fs.readFileSync(path.join(dir,'vars'),'utf8').trim().split('\n').map(l=>l.split('=')));
    assert.equal(vars.webs_state_update,'1');
    assert.equal(vars.webs_state_flag,String(flag));
    assert.equal(vars.webs_state_error,String(error));
    if (flag) assert(fs.existsSync(path.join(dir,'release_note0.txt')));
  }
});

test('port forwarding log renders both table headings and empty states in Russian', () => {
  const page = read('Main_IPTStatus_Content.asp');
  const tables = {vserverblock:{}, upnpblock:{}};
  const c = vm.createContext({ui_lang:'RU', vserverarray:[], upnparray:[],
    document:{getElementById:id=>tables[id]}});
  vm.runInContext(section(page, 'function show_upnp()', '</script>'), c);
  c.show_upnp();
  c.show_vserver();
  assert.match(tables.vserverblock.innerHTML, /Виртуальные серверы.*Нет активных правил/);
  assert.match(tables.upnpblock.innerHTML, /Локальный порт.*Нет активных правил/);
});
