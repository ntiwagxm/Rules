allow-lan: false
mode: rule
log-level: info
ipv6: true
find-process-mode: strict
tcp-concurrent: true
keep-alive-interval: 30
unified-delay: true
# 由客户端控制是否开启 TUN。此处仅指定开启时应接管的明文 DNS。
tun:
  dns-hijack:
    - 'any:53'
    - 'tcp://any:53'
# 使用内置解析器，不额外开放独立的 DNS 监听端口。
dns:
  enable: true
  ipv6: true
  use-hosts: true
  use-system-hosts: false
  enhanced-mode: fake-ip
  fake-ip-range: 198.18.0.1/16
  fake-ip-range6: 'fdfe:dcba:9876::1/64'
  fake-ip-filter-mode: blacklist
  fake-ip-filter:
    - '*.example'
    - '+.arpa'
    - '+.internal'
    - '+.market.xiaomi.com'
    - 'localhost.ptlogin2.qq.com'
    - 'localhost.sec.qq.com'
    - 'localhost.weixin.qq.com'
    - 'localhost.work.weixin.qq.com'
    - 'geosite:private'
    - '*.invalid'
    - '*.lan'
    - '*.local'
    - '*.localdomain'
    - '*.localhost'
    - '*.test'
    - '*.router.asus.com'
    - '*.linksys.com'
    - '*.linksyssmartwifi.com'
    - '*.ipv6.microsoft.com'
    - '*.msftconnecttest.com'
    - '*.msftncsi.com'
    - 'msftconnecttest.com'
    - 'msftncsi.com'
    - 'ntp.*.com'
    - 'ntp1.*.com'
    - 'ntp2.*.com'
    - 'ntp3.*.com'
    - 'ntp4.*.com'
    - 'ntp5.*.com'
    - 'ntp6.*.com'
    - 'ntp7.*.com'
    - 'time.*.apple.com'
    - 'time.*.com'
    - 'time.*.gov'
    - 'time1.*.com'
    - 'time2.*.com'
    - 'time3.*.com'
    - 'time4.*.com'
    - 'time5.*.com'
    - 'time6.*.com'
    - 'time7.*.com'
    - 'time.*.edu.cn'
    - '*.time.edu.cn'
    - '*.ntp.org.cn'
    - '+.pool.ntp.org'
  # 数值地址的 DoH 负责冷启动。两项均保留证书验证，不回退到明文。
  default-nameserver:
    - 'https://223.5.5.5/dns-query'
    - 'https://223.6.6.6/dns-query'
  # 代理节点域名独立解析，节点未连接时也能启动。
  proxy-server-nameserver:
    - 'https://223.5.5.5/dns-query'
    - 'https://doh.pub/dns-query'
  # 与 INI 中的同名组配套。未命中策略的域名默认由代理访问境外 DoH。
  nameserver:
    - 'https://cloudflare-dns.com/dns-query#🥥 DNS Improvement'
    - 'https://dns.google/dns-query#🥥 DNS Improvement'
  # 直连出站也沿用此表，避免按出口把非国内域名重新交给国内 DNS。
  nameserver-policy:
    # 这些是厂商使用的公开登录域名，与设备上的私有主机名分开处理。
    'localhost.ptlogin2.qq.com,localhost.sec.qq.com,localhost.weixin.qq.com,localhost.work.weixin.qq.com':
      - 'https://doh.pub/dns-query#DIRECT'
      - 'https://dns.alidns.com/dns-query#DIRECT'
    # 未指定可信内网 DNS 时不向公网发送私有名称。需要时仅在设备端改为可信内网 DNS。
    'geosite:private':
      - 'rcode://name_error'
    # 公共 IP 支持普通 DNS 不代表支持 HTTPS，此处只列验证可用的 DoH。
    'geosite:cn':
      - 'https://doh.pub/dns-query#DIRECT'
      - 'https://dns.alidns.com/dns-query#DIRECT'

rule-providers:
  AdiProxy:
    type: http
    behavior: classical
    format: yaml
    url: https://raw.githubusercontent.com/LM-Firefly/Rules/master/Clash-RuleSet-Classical/PROXY.yaml
    proxy: 🔯 故障转移
    interval: 3600
  AdiGlobal:
    type: http
    behavior: classical
    format: text
    url: https://raw.githubusercontent.com/LM-Firefly/Rules/master/CCC-Global.list
    proxy: 🔯 故障转移
    interval: 3600
  AdiChinaIP:
    type: http
    behavior: classical
    format: text
    url: https://raw.githubusercontent.com/LM-Firefly/Rules/master/CN-IP.list
    proxy: 🔯 故障转移
    interval: 3600

  # 补齐上游 DNS.list 未覆盖的 Cloudflare 与 Google 地址。随订阅更新。
  AdiDNSExtra:
    type: inline
    behavior: classical
    payload:
      - 'IP-CIDR,1.0.0.1/32,no-resolve'
      - 'IP-CIDR6,2606:4700:4700::1111/128,no-resolve'
      - 'IP-CIDR6,2606:4700:4700::1001/128,no-resolve'
      - 'IP-CIDR6,2606:4700:4700::1112/128,no-resolve'
      - 'IP-CIDR6,2606:4700:4700::1002/128,no-resolve'
      - 'IP-CIDR6,2606:4700:4700::1113/128,no-resolve'
      - 'IP-CIDR6,2606:4700:4700::1003/128,no-resolve'
      - 'IP-CIDR6,2001:4860:4860::8888/128,no-resolve'
      - 'IP-CIDR6,2001:4860:4860::8844/128,no-resolve'
