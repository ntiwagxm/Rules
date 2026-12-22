allow-lan: false
mode: rule
log-level: info
ipv6: true
find-process-mode: strict
tcp-concurrent: true
keep-alive-interval: 30
unified-delay: true
tun:
  dns-hijack:
    - 'any:53'
    - 'tcp://any:53'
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
  default-nameserver:
    - 'https://223.5.5.5/dns-query'
    - 'https://223.6.6.6/dns-query'
  proxy-server-nameserver:
    - 'https://223.5.5.5/dns-query'
    - 'https://doh.pub/dns-query'
  nameserver:
    - 'https://cloudflare-dns.com/dns-query#🥥 DNS Improvement'
    - 'https://dns.google/dns-query#🥥 DNS Improvement'
  direct-nameserver: &cnDoH
    - 'https://doh.pub/dns-query#DIRECT'
    - 'https://dns.alidns.com/dns-query#DIRECT'
  direct-nameserver-follow-policy: true
  nameserver-policy:
    'localhost.ptlogin2.qq.com,localhost.sec.qq.com,localhost.weixin.qq.com,localhost.work.weixin.qq.com': *cnDoH
    'geosite:private':
      - 'rcode://name_error'
    'geosite:cn': *cnDoH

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
