#!/usr/bin/env bash

__main() {
  {
    cat >/tmp/launch_cdp_chrome_beta.applescript <<EOF
# 我的用法是 Google Chrome Beta 独占为测试环境, , 所以 open -a 不使用 -n
do shell script "mkdir -p '${HOME}/.chrome/cdp-beta' && open -a '/Applications/Google Chrome Beta.app' --args --remote-debugging-port=9222 --user-data-dir='${HOME}/.chrome/cdp-beta'"
EOF
    osacompile -o "/Users/lwmacct/Library/Mobile Documents/com~apple~CloudDocs/Apps/Chrome-CDP.app" /tmp/launch_cdp_chrome_beta.applescript
  }
}

__main
