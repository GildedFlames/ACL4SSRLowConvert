[YAML]
tcp-concurrent: true
unified-delay: true
keep-alive-interval: 15
log-level: info
rule-providers:
  Geosite_CN:
    type: http
    behavior: domain
    format: mrs
    url: 'https://raw.githubusercontent.com/MetaCubeX/meta-rules-dat/meta/geo/geosite/cn.mrs'
    path: ./rule_provider/geosite-cn.mrs
    interval: 86400
  AWAvenue_Ads:
    type: http
    behavior: domain
    format: mrs
    url: 'https://raw.githubusercontent.com/TG-Twilight/AWAvenue-Ads-Rule/main/Filters/AWAvenue-Ads-Rule-Clash.mrs'
    path: ./rule_provider/AWAvenue-Ads-Rule-Clash.mrs
    interval: 86400
  CategoryAdsAll:
    type: http
    behavior: domain
    format: mrs
    url: 'https://raw.githubusercontent.com/MetaCubeX/meta-rules-dat/meta/geo/geosite/category-ads-all.mrs'
    path: ./rule_provider/category-ads-all.mrs
    interval: 86400
  Apple_CN:
    type: http
    behavior: domain
    format: mrs
    url: 'https://raw.githubusercontent.com/MetaCubeX/meta-rules-dat/meta/geo/geosite/apple@cn.mrs'
    path: ./rule_provider/geosite-apple-cn.mrs
    interval: 86400
  Apple:
    type: http
    behavior: domain
    format: mrs
    url: 'https://raw.githubusercontent.com/MetaCubeX/meta-rules-dat/meta/geo/geosite/apple.mrs'
    path: ./rule_provider/geosite-apple.mrs
    interval: 86400
  Microsoft_CN:
    type: http
    behavior: domain
    format: mrs
    url: 'https://raw.githubusercontent.com/MetaCubeX/meta-rules-dat/meta/geo/geosite/microsoft@cn.mrs'
    path: ./rule_provider/geosite-microsoft-cn.mrs
    interval: 86400
  GitHub:
    type: http
    behavior: domain
    format: mrs
    url: 'https://raw.githubusercontent.com/MetaCubeX/meta-rules-dat/meta/geo/geosite/github.mrs'
    path: ./rule_provider/geosite-github.mrs
    interval: 86400
  OneDrive:
    type: http
    behavior: domain
    format: mrs
    url: 'https://raw.githubusercontent.com/MetaCubeX/meta-rules-dat/meta/geo/geosite/onedrive.mrs'
    path: ./rule_provider/geosite-onedrive.mrs
    interval: 86400
  WinUpdate:
    type: http
    behavior: domain
    format: mrs
    url: 'https://raw.githubusercontent.com/MetaCubeX/meta-rules-dat/meta/geo/geosite/win-update.mrs'
    path: ./rule_provider/geosite-win-update.mrs
    interval: 86400
  Microsoft:
    type: http
    behavior: domain
    format: mrs
    url: 'https://raw.githubusercontent.com/MetaCubeX/meta-rules-dat/meta/geo/geosite/microsoft.mrs'
    path: ./rule_provider/geosite-microsoft.mrs
    interval: 86400

[Overwrite]
ruby_edit "$CONFIG_FILE" "['rules']" "(g = (Value['proxy-groups'] || []).map{|x| x['name'].to_s}; dir = g.include?('🎯 全球直连') ? '🎯 全球直连' : 'DIRECT'; blk = g.include?('🚫 Block') ? '🚫 Block' : 'REJECT'; prefixes = ['RULE-SET,AWAvenue_Ads,', 'RULE-SET,CategoryAdsAll,', 'RULE-SET,Apple_CN,', 'RULE-SET,Apple,', 'RULE-SET,Microsoft_CN,', 'RULE-SET,GitHub,', 'RULE-SET,OneDrive,', 'RULE-SET,WinUpdate,', 'RULE-SET,Microsoft,', 'RULE-SET,Geosite_CN,']; r = (Value['rules'] || []).reject{|x| prefixes.any?{|p| x.to_s.start_with?(p)}}; mid = []; if g.include?('🚀 主要节点'); mid += ['RULE-SET,Apple_CN,' + dir, 'RULE-SET,Apple,🚀 主要节点']; end; has_low = g.include?('⏬ 低倍率优先'); has_ms = g.include?('Ⓜ️ 微软服务'); if has_low || has_ms; mid << 'RULE-SET,Microsoft_CN,' + dir; end; if has_low; mid += ['RULE-SET,GitHub,⏬ 低倍率优先', 'RULE-SET,OneDrive,⏬ 低倍率优先', 'RULE-SET,WinUpdate,⏬ 低倍率优先']; end; if has_ms; mid << 'RULE-SET,Microsoft,Ⓜ️ 微软服务'; end; unless mid.empty?; m_idx = r.index{|x| x.to_s.end_with?(',🌐 国际综合')} || r.index{|x| x.to_s.start_with?('GEOIP,CN')}; m_idx ? (r = r[0, m_idx] + mid + r[m_idx, r.length]) : r.concat(mid); end; idx = r.index{|x| x.to_s.start_with?('GEOIP,CN')}; idx ? r.insert(idx, 'RULE-SET,Geosite_CN,' + dir) : r.push('RULE-SET,Geosite_CN,' + dir); ['RULE-SET,AWAvenue_Ads,' + blk, 'RULE-SET,CategoryAdsAll,' + blk] + r)"
