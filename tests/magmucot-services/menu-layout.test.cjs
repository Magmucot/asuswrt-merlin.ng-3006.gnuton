// Run with node --test tests/magmucot-services/menu-layout.test.cjs and Chromium on PATH.
'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const {pathToFileURL} = require('node:url');
const {execFileSync} = require('node:child_process');
const read = file => fs.readFileSync(path.resolve(__dirname, '../../release/src/router/www', file), 'utf8');
const state = read('state.js');
const compat = state.slice(state.indexOf('function browser_compatibility()'), state.indexOf('var mouseClick ='));
const index = read('index.asp');
const map = index.slice(index.indexOf('<div id="tabMenu">'), index.indexOf('<div id="NM_table_div">'));
const page = read('Tools_Notifications.asp');
const content = page.slice(page.indexOf('<table class="content"'), page.indexOf('<div id="footer"'));

// Run the production renderer inside the actual service page table. A fresh AMD
// factory per load models navigation while retaining the same browser session.
function checkMenu() {
  const strip = document.getElementById('tabMenu');
  const vendor = 'TrafficAnalyzer_Statistic.asp';
  const local = 'Tools_TrafficStats.asp';
  const tab = url => strip.querySelector('[data-url="' + url + '"]');
  function check(pass, reason) {
    if (!pass) throw new Error(current_url + ' ' + provider + ' ' + reason);
  }
  function visit(url) {
    current_url = url;
    show_menu();
    const active = strip.querySelector('.tabClicked');
    check(active?.dataset.url === url, 'selection');
    const box = (strip.querySelector('.tabStrip') || strip).getBoundingClientRect();
    const rect = active.getBoundingClientRect();
    check(rect.left >= box.left - 1 && rect.right <= box.right + 1, 'active tab clipped');
    check(box.width <= 761 && document.querySelector('.content').offsetWidth <= 999, 'shell widened');
    for (const label of strip.querySelectorAll('.tabNameDiv')) {
      check(label.scrollWidth <= label.clientWidth + 1 && label.scrollHeight <= label.parentElement.clientHeight + 1,
        'label clipped: ' + label.textContent);
    }
  }
  for (provider of ['', 'traffic_analyzer', 'dns_dpi', 'ark_qoe', '']) {
    visit(local);
    check(!!tab(vendor) === !!provider, 'vendor capability');
    check(document.querySelector('#mainMenu .menuClicked')?.dataset.url ===
      (provider ? 'Main_TrafficMonitor_realtime.asp' : local), 'traffic landing page');
    if (provider) {
      visit(vendor);
      if (ui_lang === 'RU') check(tab(vendor).textContent === 'Статистика' && tab(local).textContent === 'Статистика трафика', 'RU labels');
    }
  }
  check(!tab('Tools_Speedtest.asp'), 'speed test advertised without package');
  visit('AiProtection_InfectedDevicePreventBlock.asp');
  visit('Main_IPTStatus_Content.asp');
  visit('Main_ConnStatus_Content.asp');
  visit('Main_Security_Change_Notification.asp');
  visit('Tools_Notifications.asp');
  visit('Tools_Rclone.asp');
  visit('Tools_ZeroTier.asp');
  visit('Tools_AmneziaWG.asp');
  // A warm menu cache renders before the compatibility wrapper is inserted.
  applyWrapper();
  const row = strip.querySelector('.tabStrip');
  const [prev, next] = strip.querySelectorAll('.tabArrow');
  check(row.scrollLeft > 0 && prev && next, 'missing navigation '+row.scrollWidth+' '+row.clientWidth);
  prev.click();
  check(row.scrollLeft === 0, 'previous button');
  row.dispatchEvent(new WheelEvent('wheel', {deltaY:50, cancelable:true}));
  check(row.scrollLeft > 0, 'wheel');
  next.click();
  check(row.scrollLeft + row.clientWidth >= row.scrollWidth - 1, 'next button');
  provider = 'traffic_analyzer';
  re_mode = '1';
  visit(vendor);
  check(!tab(local), 'service visible on node');
  re_mode = '0';
  based_modelid = 'RT-BE82U';
  visit(vendor);
  check(!tab(local), 'service visible on another model');

  current_url = 'index.asp';
  const cell = document.createElement('td');
  cell.vAlign = 'top';
  document.querySelector('.content tr').appendChild(cell);
  strip.remove();
  cell.innerHTML = mapMarkup;
  applyWrapper();
  const top = document.getElementById('NM_table').getBoundingClientRect().top;
  check(Math.abs(top - cell.getBoundingClientRect().top + 140) < 1, 'map offset '+(top - cell.getBoundingClientRect().top));
}

for (const lang of ['RU', 'EN']) {
  const dict = Object.fromEntries([...read(lang + '.dict').matchAll(/^([\w]+)=(.*)$/gm)].map(([, k, v]) => [k, v]));
  const expand = text => text.replace(/<%.*?%>/g, tag => tag.includes('preferred_lang') ? lang : '')
    .replace(/<#([\w-]+)#>/g, (tag, key) => dict[key] ?? tag);
  const menu = expand(read('require/menuTrees/menuTree.js'));
  const render = expand(state.slice(state.indexOf('function show_menu()'), state.indexOf('function set_NM_height(')));
  const flags = Object.fromEntries([...menu.concat(render).matchAll(/\b\w+_support\b/g)].map(([key]) => [key, false]));
  for (const theme of ['legacy', 'light', 'dark']) test(lang + ' menu geometry and capability changes, ' + theme, t => {
    const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'router-menu-'));
    t.after(() => fs.rmSync(dir, {recursive: true, force: true}));
    const file = path.join(dir, 'menu.html');
    const css = ['index_style.css', 'form_style.css', 'NM_style.css'];
    if (theme !== 'legacy') {
      const suffixes = ['', '-icons', '-pages', ...(theme === 'light' ? ['-light', '-wrt6'] : ['-wrt6', '-wrt6-dark'])];
      css.push('css/color-table.css', ...suffixes.map(s => 'css/webui-modern/webui-modern' + s + '.css'));
    }
    fs.writeFileSync(file, `<!doctype html><html data-webui-theme="${theme === 'legacy' ? 'legacy' : 'modern'}"
      data-webui-skin="wrt6" data-webui-variant="${theme}"><meta charset="utf-8">
      ${css.map(name => '<style>' + read(name) + '</style>').join('')}
      <body><form name="titleForm"><input type="hidden" name="preferred_lang" value="${lang}"></form>
      <script>${read("js/jquery.js")}</script>
      ${content}<pre id="result"></pre>
      <script>onerror = message => document.getElementById('result').textContent = message;</script>
      <script>
      Object.assign(window, ${JSON.stringify(flags)}, {based_modelid:'RT-BE58U', ui_lang:'${lang}', odmpid:'',
        re_mode:'0', sw_mode:1, media_support:true, usb_support:true, ipv6_support:true, tor_support:true, openvpnd_support:true, gre_support:true, nfsd_support:true, WebDav_support:true,
        frs_feedback_support:true, usb_index:-1, tagged_based_vlan:false, dualwan_enabled:false,
        Guest_Network_naming:'Guest', isGundam:false, isKimetsu:false, isEva:false});
      var provider, current_url, factory, Session = new Map(), cookie = new Map();
      var show_banner = show_footer = show_selected_language = autoFocus = browser_compatibility = setTimeout = () => {};
      function isSupport(f) { return f === provider || ['Instant_Guard','dpi_mals','dpi_cc','dpi_vp','wifi7'].includes(f) || f === 'traffic_limiter'; }
      function isSwMode(m) { return m === 'RT'; }
      function define(f) { factory = f; }
      function require(deps, done) { done(factory()); }
      const mapMarkup = ${JSON.stringify(map)};
      const isiOS = false;
      ${compat.replace('function browser_compatibility()', 'function applyWrapper()')}
      ${menu}
      ${render}
      (${checkMenu})();
      document.getElementById('result').textContent = 'pass';
      </script></body></html>`);
    const dom = execFileSync(process.env.CHROMIUM || 'chromium', ['--headless', '--disable-gpu',
      '--disable-background-networking', '--user-data-dir=' + path.join(dir, 'profile'), '--window-size=1280,900',
      '--dump-dom', pathToFileURL(file).href], {encoding: 'utf8', timeout: 10000});
    assert.equal(dom.match(/<pre id="result">([\s\S]*?)<\/pre>/)?.[1], 'pass');
  });
}
