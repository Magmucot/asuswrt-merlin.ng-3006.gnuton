// Run: node --test tests/magmucot-services/service-pages.test.cjs (Node 18+, no npm).
// Execute the actual ASP startup scripts with a small, offline DOM/Ajax fixture.
// Does not check CSS layout, the firmware image, the CGI process, or real devices.
'use strict';
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const test = require('node:test');
const router = path.resolve(__dirname, '../../release/src/router');
const readRaw = file => fs.readFileSync(path.join(router, 'www', file));
const read = file => readRaw(file).toString('utf8').replace(/^\uFEFF/, '');
const { packages } = JSON.parse(read('../rom/magmucot/catalog.json'));
const pages = {
  adguardhome: ['Tools_AdGuardHome.asp', 'adguard_status'],
  amneziawg: ['Tools_AmneziaWG.asp', 'status'],
  librespeed: ['Tools_Speedtest.asp', 'speed_status', '#librespeed'],
  vnstat: ['Tools_TrafficStats.asp', 'stats_traffic', '#vnstat'],
  syncthing: ['Tools_Syncthing.asp', 'sync_status'],
  rclone: ['Tools_Rclone.asp', 'sync_status'],
  zerotier: ['Tools_ZeroTier.asp', 'status'],
  netbird: ['Tools_NetBird.asp', 'status'],
  'usb-webdav': ['Tools_USBWebDAV.asp', 'webdav_status'],
  'threat-guard': ['Tools_ThreatGuard.asp', 'threat_status'],
  'notify-hub': ['Tools_Notifications.asp', 'notify_status'],
};
const center = 'Tools_ServiceCenter.asp';
const routes = [center, ...Object.values(pages).map(([file]) => file)];
const vpnIds = ['amneziawg', 'zerotier', 'netbird'];
const magmucotWebuiFiles = [
  center,
  ...Object.values(pages).map(([file]) => file),
  'js/magmucot-vpn.js',
  'js/magmucot-sync.js',
];
const syncIds = ['syncthing', 'rclone'];
const noop = () => {};

function expand(source, lang) {
  return source.replace(/<%[\s\S]*?%>/g, tag => tag.includes('preferred_lang') ? lang : tag.includes('lan_ipaddr') ? '192.168.1.1' : '');
}

function load(file, lang, flags = {}, hash = '') {
  const html = expand(read(file), lang);
  const elements = {};
  const requests = [];
  const timers = new Set();
  let menuCalls = 0;
  // Only serve elements that exist in the page; a typo must not create a button.
  for (const [tag, id] of html.slice(html.indexOf('<body')).matchAll(/<[^<>]*\sid="([^"]+)"[^<>]*>/gi)) {
    assert(!elements[id], file + ' duplicate id ' + id);
    elements[id] = { id, style: {}, events: {},
      querySelectorAll: () => [], addEventListener(event, fn) { this.events[event] = fn; }, disabled: /\sdisabled\b/.test(tag),
      value: tag.match(/\svalue="([^"]*)"/)?.[1] || '', textContent: '', innerHTML: '',
      getAttribute: name => tag.match(new RegExp('\\s' + name + '="([^"]*)"'))?.[1] || null };
  }
  for (const [, id, value] of html.matchAll(/<select\b[^>]*\sid="([^"]+)"[^>]*>\s*<option value="([^"]*)"/gi))
    elements[id].value = value;
  const doc = { createElement: () => ({appendChild: noop}), title: html.match(/<title>(.*)<\/title>/)?.[1],
    hidden: false, addEventListener: noop, querySelectorAll: () => [], getElementById(id) {
      if (elements.sc_pkg_grid?.innerHTML.includes('id="' + id + '"'))
        return {focus() { doc.focused = id; }};
      return elements[id] || null;
    } };
  function $(selector) {
    const nodes = typeof selector === 'string'
      ? selector.split(/\s*,\s*/).filter(s => s.startsWith('#')).map(s => elements[s.slice(1)]).filter(Boolean)
      : [selector];
    const api = { length: nodes.length, each(fn) { nodes.forEach((n, i) => fn.call(n, i, n)); return api; } };
    for (const method of ['toggle', 'removeClass', 'toggleClass', 'css'])
      api[method] = () => api;
    for (const [method, key] of Object.entries({text: 'textContent', html: 'innerHTML', val: 'value'}))
      api[method] = val => val === undefined ? nodes[0]?.[key] : api.each(function () { this[key] = val; });
    api.hide = () => api.each(function () { this.hidden = true; });
    api.show = () => api.each(function () { this.hidden = false; });
    api.insertBefore = target => api.each(function () { this.before = target; });
    api.addClass = cls => api.each(function () { this.addedClass = cls; });
    api.empty = () => api.html('');
    api.append = () => api;
    api.prop = (k, v) => v === undefined ? nodes[0]?.[k] : api.each(function () { this[k] = v; });
    api.attr = api.prop;
    api.on = (event, fn) => api.each(function () { (this.events ||= {})[event] = fn; });
    return api;
  }
  $.trim = value => String(value).trim();
  $.ajax = options => {
    assert.equal(options.url, '/magmucot_api.cgi');
    const req = { options, action: options.data.action, method: options.method || options.type || 'GET',
      abort() {
        const index = requests.indexOf(req);
        if (index < 0) return;
        requests.splice(index, 1);
        req.failHandler?.(null, 'abort');
        req.alwaysHandler?.();
      } };
    for (const name of ['done', 'fail', 'always'])
      req[name] = callback => { req[name + 'Handler'] = callback; return req; };
    requests.push(req);
    return req;
  };
  function answer(action, response) {
    const i = requests.findIndex(r => r.action === action);
    assert(i >= 0, 'missing ' + action + ' in ' + file);
    const [req] = requests.splice(i, 1);
    const reply = req.options.dataType === 'text' ? JSON.stringify(response) : response;
    req.doneHandler(reply);
    req.alwaysHandler?.();
  }
  const scope = vm.createContext({ document: doc, $, jQuery: $, location: {hash, pathname: '/' + file, replace(url) { this.href = url; }},
    based_modelid: 'RT-BE58U', usb_support: true, re_mode: '0', ui_lang: lang, ...flags,
    show_menu: () => menuCalls++, confirm: () => true, addEventListener: noop,
    setTimeout(fn) { timers.add(fn); return fn; }, clearTimeout(fn) { timers.delete(fn); } });
  scope.window = scope;
  for (const [, attrs, inline] of html.matchAll(/<script\b([^>]*)>([\s\S]*?)<\/script>/gi)) {
    const src = attrs.match(/\bsrc="\/(js\/magmucot-[\w-]+\.js)"/)?.[1];
    vm.runInContext(src ? read(src) : inline, scope, { filename: src || file });
  }
  const onload = html.match(/<body\b[^>]*\bonload="([^"]+)"/i)?.[1];
  assert(onload, 'missing startup handler: ' + file);
  vm.runInContext(onload, scope, { filename: file });
  assert(requests.every(r => r.method === 'GET'), file + ': mutated state on entry');
  return { elements, requests, answer, menuCalls, scope, tick() {
    assert.equal(timers.size, 1);
    const [fn] = timers; timers.delete(fn); fn();
  } };
}

function status(ready) {
  return { ok: true, system: {model: 'RT-BE58U', usb_mounted: ready, usb_free_kb: ready ? 1048576 : 0, entware_ready: ready,
    jffs_scripts_enabled: ready}, packages: packages.map(p => {
    const installed = p.install_type === 'builtin';
    return { ...p, available_version: p.version, installed, pid: 0, autostart: false,
      state: !ready && p.requires_usb ? 'missing_usb' : installed ? 'stopped' : 'not_installed' };
  }) };
}

test('non-ASCII Magmucot ASP and JS files carry UTF-8 BOM for LnxRmvTabs', () => {
  for (const file of magmucotWebuiFiles) {
    const raw = readRaw(file);
    if (raw.some(byte => byte >= 0x80)) {
      assert.deepEqual([...raw.subarray(0, 3)], [0xef, 0xbb, 0xbf], file + ' missing UTF-8 BOM');
    }
  }
});

test('catalog has precisely one distinct, existing ASP for every service', () => {
  assert.deepEqual(packages.map(p => p.id).sort(), Object.keys(pages).sort());
  assert.equal(new Set(packages.map(p => p.ui_page)).size, packages.length);
  for (const {id, ui_page} of packages) {
    assert.equal(ui_page, pages[id][0], id);
    const body = read(ui_page);
    for (const name of ['current_page', 'next_page'])
      assert(body.includes('name="' + name + '" value="' + ui_page + '"'), ui_page + ' ' + name);
    assert(body.includes('id="mainMenu"') && body.includes('id="tabMenu"'), ui_page);
  }
});

for (const lang of ['EN', 'RU']) {
  for (const [id, [file, action, hash]] of Object.entries(pages)) {
    test(lang + ' direct entry: ' + id, () => {
      const {menuCalls, requests, scope, elements, answer} = load(file, lang, {}, hash);
      assert.equal(menuCalls, 1);
      assert(requests.some(r => r.action === action), file + ': expected ' + action);
      assert(scope.document.title, file + ': no page title');
      if (id === 'librespeed') {
        assert.equal(elements.sp_pane_wan.addedClass, 'is-active');
        assert.deepEqual(requests.map(r => r.action), ['speed_status']); // No external server list on load.
        answer(action, {librespeed_installed: false, running: false, history: []});
        assert(elements.sp_load_servers.disabled && elements.sp_wan_start.disabled);
      }
      if (id === 'vnstat') {
        assert.equal(elements.ts_vn_panel?.before, '#ts_iface_panel');
        answer(action, {vnstat_installed: false, interfaces: [], arp: {count: 0, devices: []}});
        assert.match(elements.ts_vn_missing.addedClass, /is-visible/);
      }
      if (id === 'adguardhome') {
        answer(action, {ok: true, installed: false, running: false});
        assert(elements.ag_btn_start.disabled && elements.ag_btn_stop.disabled);
        assert.match(elements.ag_badge.textContent, lang === 'RU' ? /не установлен/i : /not installed/i);
      }
      if (id === 'usb-webdav') assert(requests.every(r => r.action.startsWith('webdav_')));
      if (syncIds.includes(id)) assert(requests.every(r => r.action.startsWith('sync_')));
    });
  }
  test(lang + ' every page links back to its own Service Center card', () => {
    for (const [id, [file]] of Object.entries(pages)) {
      assert(read(file).includes('href="' + center + '#' + id + '"'), 'missing return link: ' + id);
      const v = load(center, lang, {}, '#' + id);
      v.answer('status', status(true));
      assert.equal(v.scope.document.focused, 'sc_pkg_' + id);
      assert.equal(v.requests.length, 0, 'returning to a card triggered an action');
    }
  });
  test(lang + ' AdGuard: losing status clears stale running state until refresh', () => {
    const v = load(pages.adguardhome[0], lang);
    const el = v.elements;
    const running = {ok: true, installed: true, running: true, dns_mode: 'upstream', ui_port: 8888};
    v.answer('adguard_status', running);
    v.answer('adguard_stats', {ok: true, total_queries: 101});
    assert.equal(el.ag_kpi_total.textContent, '101');
    assert(!el.ag_link_webui.hidden && !el.ag_btn_stop.disabled);
    v.tick();
    v.answer('adguard_status', {ok: false});
    assert.equal(el.ag_badge.textContent, lang === 'RU' ? 'Неизвестно' : 'Unknown');
    assert(el.ag_link_webui.hidden && !el.ag_btn_refresh.disabled);
    for (const key of ['start', 'stop', 'restart', 'cleanup', 'save']) assert(el['ag_btn_' + key].disabled);
    assert.equal(el.ag_kpi_total.textContent, '—');
    v.tick();
    v.answer('adguard_status', running);
    assert(!el.ag_btn_stop.disabled && !el.ag_link_webui.hidden);
  });
  test(lang + ' Service Center: installed LibreSpeed links to its test', () => {
    const v = load(center, lang);
    const data = status(true);
    Object.assign(data.packages.find(p => p.id === 'librespeed'), {installed:true, state:'installed'});
    v.answer('status', data);
    assert(v.elements.sc_pkg_grid.innerHTML.includes('href="Tools_Speedtest.asp#librespeed"'));
  });
  for (const ready of [false, true]) {
    test(lang + ' Service Center: settings links before installation, USB=' + ready, () => {
      const v = load(center, lang);
      v.answer('status', status(ready));
      const cards = v.elements.sc_pkg_grid.innerHTML.split(/(?=<div class="mag-pkg-card")/);
      assert.equal(cards.length, packages.length);
      for (const [id, [file, , hash = '']] of Object.entries(pages)) {
        const card = cards.find(c => c.includes('data-pkg="' + id + '"'));
        assert.equal(card?.includes('href="' + file + hash + '"'), id !== 'librespeed', id);
      }
    });
  }
}

// Render state.js from the same entry point as the pages. Load the real menu
// module and its exclusions on a cold cache; then use the stored keys unchanged.
const menu = read('require/menuTrees/menuTree.js');
const state = read('state.js');
const apps = read('APP_Installation.asp');
function navigation(lang, flags = {}) {
  const elements = {mainMenu: {}, tabMenu: {querySelectorAll: () => []}, app_table: {}, usbHint: {}};
  const source = state.slice(state.indexOf('function show_menu()'), state.indexOf('function set_NM_height('));
  const appSource = apps.slice(apps.indexOf('function show_apps()'), apps.indexOf('function show_partition()'));
  const defaults = Object.fromEntries([...menu.concat(appSource).matchAll(/\b\w+_support\b/g)].map(([key]) => [key, false]));
  const dict = Object.fromEntries([...read(lang + '.dict').matchAll(/^(Magmucot_\w+)=(.*)$/gm)].map(([, k, v]) => [k, v]));
  const tree = expand(menu, lang).replace(/<#(Magmucot_\w+)#>/g, (_, key) => {
    assert(dict[key], 'missing ' + lang + ' dictionary entry: ' + key);
    return dict[key];
  });
  const session = new Map();
  const c = vm.createContext({ ...defaults, Guest_Network_naming: 'Guest', ui_lang: lang,
    based_modelid: 'RT-BE58U', odmpid: '', re_mode: '0',
    usb_index: -1, sw_mode: 1, usb_support: true, tagged_based_vlan: false, dualwan_enabled: false,
    isGundam: false, isKimetsu: false, isEva: false, media_support: true, ...flags,
    document: {body: {}, titleForm: {preferred_lang: {value: lang}}, getElementById: id => elements[id]},
    location: {}, parent: {}, cookie: new Map(), Session: session, setTimeout: noop,
    show_banner: noop, show_footer: noop, show_selected_language: noop, autoFocus: noop,
    browser_compatibility: noop, isSupport: feature => feature === 'wifi7', isSwMode: mode => mode === 'RT',
    define: factory => { c.tree = factory(); }, require: (deps, done) => done(c.tree),
    $: () => ({height: () => 0}), divdisplayctrl: noop,
    apps_array: Object.assign([], {getIndexByValue2D: () => -1}), default_apps_array: [] });
  vm.runInContext(tree, c);
  vm.runInContext(expand(source + '\n' + appSource, lang), c);
  c.show_apps();
  return { cards: elements.app_table.innerHTML, render(file) {
    c.current_url = file;
    c.show_menu();
    return {menus: elements.mainMenu.innerHTML, tabs: elements.tabMenu.innerHTML};
  }, session, tree: c.tree };
}

for (const lang of ['EN', 'RU']) {
  for (const rog_support of [false, true]) {
    test(lang + ' standard menu: direct selection without duplicate USB application cards, ROG flag=' + rog_support, () => {
      const nav = navigation(lang, {rog_support});
      for (const file of routes) {
        assert(nav.tree.list.some(group => group.tab.some(t => t.url === file)), 'missing menu route: ' + file);
        const {menus, tabs} = nav.render(file);
        assert(menus.includes('menuClicked'), file + ': parent section was not selected');
        if (file === pages.librespeed[0]) {
          assert.equal(tabs, '', 'speed test is available only through the installed service');
          continue;
        }
        assert.equal(tabs.match(/class="tabClicked"[^>]+data-url="([^"]+)"/)?.[1], file);
        assert.equal(tabs.split('data-url="' + file + '"').length, 2, file + ': duplicate tab');
      }
      for (const id of ['usb-webdav', ...syncIds]) {
        assert(!nav.cards.includes(pages[id][0]), 'duplicate USB card: ' + id);
      }
      assert(!nav.session.has('menuList.' + lang + '.rt-be58u-services-v1'), 'pre-upgrade cache reused');
    });
  }
  for (const flags of [{re_mode: '1'}, {based_modelid: 'RT-BE82U'}, {based_modelid: 'GT-BE98', rog_support: true}, {usb_support: false}]) {
    test(lang + ' excluded routes: ' + JSON.stringify(flags), () => {
      const nav = navigation(lang, flags);
      nav.render('Advanced_System_Content.asp');
      const hidden = flags.usb_support === false
        ? [...vpnIds, ...syncIds, 'usb-webdav'].map(id => pages[id][0]) : routes;
      const exclusions = [...nav.session.values()].find(value => value?.tabs && value?.menus);
      const unavailable = new Set(exclusions.tabs);
      const excludedMenus = exclusions.menus;
      for (const item of nav.tree.list.filter(item => !excludedMenus.includes(item.index)))
        for (const {url} of item.tab)
          if (hidden.includes(url)) assert(unavailable.has(url), 'visible service tab: ' + url);
      if (flags.usb_support === false) {
        const v = load(center, lang, flags);
        v.answer('status', status(false));
        for (const file of hidden) assert(!v.elements.sc_pkg_grid.innerHTML.includes(file));
      }
      for (const file of hidden) {
        assert(!nav.cards.includes(file), 'unexpected USB card: ' + file);
        const v = load(file, lang, flags);
        assert.equal(v.requests.length, 0, 'API request on unsupported direct entry: ' + file);
        assert.equal(v.menuCalls, 0, 'inaccessible route asked for menu: ' + file);
        assert.equal(v.scope.location.href, '/index.asp', file);
      }
    });
  }
}

for (const lang of ['EN', 'RU']) {
  for (const id of vpnIds) {
    test(lang + ' ' + id + ': offline, installation latch and refreshed process state', () => {
      const v = load(pages[id][0], lang);
      const button = action => v.elements['vpn-' + action];
      const locked = () => {
        for (const key of ['install', 'start', 'stop', 'autostart']) assert(button(key).disabled, key);
      };
      locked();
      v.answer('status', status(false));
      locked();
      assert.match(button('hint').textContent, /USB/);
      v.tick();
      const data = status(true);
      v.answer('status', data);
      assert.match(button('state').textContent, lang === 'RU' ? /не установлен/i : /not installed/i);
      assert(!button('install').disabled && !button('install').hidden);
      button('install').events.click();
      button('install').events.click();
      locked();
      assert.equal(v.requests.length, 1);
      assert.equal(v.requests[0].method, 'POST');
      assert.deepEqual({...v.requests[0].options.data}, {action: 'pkg_install', id});
      const job = {ok: true, job_id: 'sample-1', action: 'install', id};
      v.answer('pkg_install', {ok: true, job_id: job.job_id});
      v.tick();
      v.answer('job_status', {...job, state: 'running'});
      locked();
      v.tick();
      v.answer('job_status', {...job, state: 'ok', exit_code: 0});
      locked(); // A successful installation says nothing about a live VPN connection.
      Object.assign(data.packages.find(p => p.id === id), {installed: true, state: 'stopped'});
      v.answer('status', data);
      assert(!button('start').disabled && button('stop').disabled);
      v.tick();
      v.answer('status', {ok: false});
      locked();
      assert.equal(button('process').textContent, '—');
    });
  }

  for (const id of syncIds) {
    test(lang + ' ' + id + ': own logs, no USB, no package, stale and pending state', () => {
      const v = load(pages[id][0], lang);
      const el = v.elements;
      const button = id === 'rclone' ? el.rc_add_job_btn : el.st_start_btn;
      const data = {usb_mounted: false,
        syncthing: {installed: false, running: false, usb_mounted: false, port: 8384, lan_ip: '192.168.1.1'},
        rclone: {installed: false, running: false, configured: false, jobs: []}};
      assert(!v.requests.some(r => r.action === 'sync_logs'), 'log requested without a click');
      assert(button.disabled);
      v.answer('sync_status', data);
      assert(button.disabled);
      assert.match(el.sync_usb.textContent, lang === 'RU' ? /не подключ/i : /not mounted/i);
      v.tick();
      data.usb_mounted = data.syncthing.usb_mounted = true;
      v.answer('sync_status', data);
      assert(button.disabled);
      assert.match(el.sync_package.textContent, lang === 'RU' ? /не установлен/i : /not installed/i);
      v.tick();
      data[id].installed = true;
      data.rclone.configured = true;
      if (id === 'rclone')
        v.answer('sync_remotes', {installed: true, configured: true, remotes: ['archive:']});
      v.answer('sync_status', data);
      assert(!button.disabled);
      el.sync_logs_btn.events.click();
      assert.equal(v.requests.find(r => r.action === 'sync_logs')?.options.data.target, id);
      v.answer('sync_logs', {logs: ['sample log']});
      if (id === 'syncthing') {
        button.events.click();
        button.events.click();
        assert(button.disabled && el.st_stop_btn.disabled);
        assert.equal(v.requests.filter(r => r.method === 'POST').length, 1);
        v.answer('sync_start', {running: true});
        assert(button.disabled && el.st_stop_btn.disabled);
      } else v.tick();
      v.answer('sync_status', {ok: false});
      assert(button.disabled);
      assert.equal(el.sync_package.textContent, '—');
    });
  }
}
