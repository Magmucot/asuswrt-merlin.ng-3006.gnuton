# Перехват DNS-запросов, `DNSQUERY_INTERCEPT` и DNS Director на RT-BE58U

## 1. Различие между `DNSQUERY_INTERCEPT` и `DNS Director`

В прошивке AsusWrt-Merlin 3006 присутствуют два разных механизма, связанных с DNS:

1. **`DNSQUERY_INTERCEPT` (`RTCONFIG_DNSQUERY_INTERCEPT`, `rc_support: dns_dpi`)** — встроенный закрытый демон `dnsqd` (`libdns_app_client.so`, `dns_dpi_check`). Он **не перенаправляет** DNS-запросы клиентов и **не занимает порт 53**. Через Netfilter `mangle POSTROUTING` (`-p udp --sport 53 -j NFQUEUE --queue-num 0 --queue-bypass`) он пассивно анализирует UDP-ответы DNS и формирует базы SQLite (`/jffs/dns_query.db`, `/jffs/app_client.db`, `/jffs/app_sum.db` с жёсткими квотами 2 / 4 / 8 МБ в `jffs.json`) для страниц **Анализатор трафика → Статистика** (`TrafficAnalyzer_Statistic.asp`) и **Монитор полосы пропускания → Анализ приложений** (`AdaptiveQoS_Bandwidth_Monitor.asp`) без принятия EULA Trend Micro.
2. **`DNS Director` (`RTCONFIG_DNSFILTER`, `LAN → DNS Director`, `DNSDirector.asp`)** — настоящий перехват и перенаправление DNS-запросов локальной сети на порту **53 (TCP и UDP)** для IPv4 и IPv6 (`nat PREROUTING REDIRECT/DNAT`), плюс блокировка стороннего **DNS-over-TLS (TCP/853)** (`DNSFILTER_DOT`).

> [!NOTE]
> `DNSQUERY_INTERCEPT=y` восстановлен в `release/src-rt/target.mak` для `RT-BE58U` (коммит `84f6540`). Из опционального сокращённого профиля в upstream PR #88 флаг `DNSQUERY_INTERCEPT` также убран (`d706c1f450`).
> Когда оба переключателя анализа (`dns_dpi_trf_analysis` и `dns_dpi_apps_analysis`) выключены, `nfcm_enable=0`, `dnsqd` не запускается, правила NFQUEUE не добавляются, а базы в JFFS не растут.

## 2. Исправленные ошибки IPv6 и loopback в `firewall.c`

При проверке `release/src/router/rc/firewall.c` были обнаружены и исправлены три реальных дефекта:

- В `mangle_setting()` (обычный режим single-WAN / failover) ветка IPv6 ошибочно вызывала `iptables` вместо `ip6tables`, из-за чего добавлялось дублирующее IPv4-правило и не создавалось правило IPv6 NFQUEUE. Исправлено на `ip6tables`.
- В правилах NFQUEUE (`mangle_setting()` и `mangle_setting2()`, non-HNS ветка) добавлен фильтр `! -o lo`, чтобы локальные ответы `stubby (127.0.1.1:53) → dnsmasq (127.0.0.1)` не проходили лишнюю обработку через userspace NFQUEUE.
- Вызов `ip6tables-restore /tmp/mangle_rules_ipv6.dnsfilter` выполнялся без `--noflush`, что на RT-BE58U (`!defined(BCM4912)`) полностью очищало таблицу IPv6 `mangle` (включая `POSTROUTING` NFQUEUE, `QOSO*` и `ipv6_ns_drop`) при включении `DNS Director` + IPv6. Исправлено: `ip6tables-restore --noflush` обновляет только цепочки `DNSFILTERI`/`DNSFILTERF`/`DNSFILTER_DOT` и точки входа DNS Director, не очищая общие цепочки. При повторном запуске правила NFQUEUE добавляются только при их отсутствии (`-C`); выключение анализа убирает это правило. Старые дубли, созданные предыдущей версией, могут сохраняться до чистой перезагрузки.

## 3. Совместимость со всеми DNS- и VPN-режимами

| Компонент | Поведение и совместимость |
|---|---|
| **IPv4 / IPv6** | `DNS Director` перехватывает TCP+UDP/53 IPv4 и IPv6 (`-i br+`). `dnsqd` анализирует UDP `--sport 53` IPv4 и IPv6 (TCP-ответы DNSSEC в `dnsqd` не попадают). |
| **DNS-over-TLS (`DNSPRIVACY` / `stubby`)** | `stubby` слушает `127.0.1.1@53`, `dnsmasq` — `br0:53` и `127.0.0.1:53`. При режиме `DNS Director = Router` запросы проходят через `dnsmasq → stubby`. Внешний DoT (TCP/853) клиентов блокируется цепочкой `DNSFILTER_DOT`. |
| **DNSSEC** | Локальная валидация `dnsmasq` (`edns-packet-max=1232`) совместима с `dnsqd`. |
| **DoH (DNS-over-HTTPS)** | Обычный перехват порта 53 **не перехватывает** зашифрованный HTTPS/443 DoH. На странице **WAN** доступна опция *Prevent Automatic DoH* (`dns_priv_override=0`), возвращающая NXDOMAIN для `use-application-dns.net`, `_dns.resolver.arpa`, `mask.icloud.com`, `mask-h2.icloud.com`. |
| **VPN Director / OpenVPN / WireGuard** | Клиенты OpenVPN и WireGuard в режиме **Exclusive DNS** вставляют цепочки `DNSVPN<N>` в начало `nat PREROUTING`, поэтому имеют приоритет над `DNS Director`. |
| **AmneziaWG (Entware)** | После вынесения AmneziaWG 3.1 в пакет `william-aqn`, перенаправление DNS для туннелей выполняется скриптами самого аддона вне `dnsfilter.c`. |
| **AdGuard Home** | По умолчанию `dnsmasq` остаётся на порту 53 и пересылает внешние запросы в AdGuard Home на `127.0.0.1:5353` — конфликтов на порту 53 и циклов нет. Если в `DNS Director` указан отдельный локальный резолвер в LAN, обязательно добавьте для его MAC исключение **No Redirection**. |

## 4. Проверка на устройстве (не выполнялась локально)

После прошивки RT-BE58U проверьте по SSH:

```sh
nvram get dns_dpi_trf_analysis
nvram get dns_dpi_apps_analysis
iptables -t mangle -S POSTROUTING | grep NFQUEUE
ip6tables -t mangle -S POSTROUTING | grep NFQUEUE
iptables -t nat -S PREROUTING | grep DNSFILTER
```

При включённом анализе проверьте, что повторное применение настроек не увеличивает число правил NFQUEUE, а счётчики QoS продолжают работать. Убедитесь, что настройки `DNS Director` сохраняются после перезагрузки, а на вкладке **Локальная сеть → DNS Director** отображается пояснение по порту 53, DoT/DoH и AdGuard Home.
