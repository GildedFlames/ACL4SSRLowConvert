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

[Overwrite]
ruby_edit "$CONFIG_FILE" "['rules']" "(r = (Value['rules'] || []).reject{|x| ['RULE-SET,AWAvenue_Ads,', 'RULE-SET,CategoryAdsAll,', 'RULE-SET,Geosite_CN,'].any?{|p| x.to_s.start_with?(p)}}; idx = r.index{|x| x.to_s.start_with?('GEOIP,CN')}; idx ? r.insert(idx, 'RULE-SET,Geosite_CN,DIRECT') : r.push('RULE-SET,Geosite_CN,DIRECT'); ['RULE-SET,AWAvenue_Ads,REJECT', 'RULE-SET,CategoryAdsAll,REJECT'] + r)"