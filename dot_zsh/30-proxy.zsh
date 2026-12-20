proxy-on() {
  if [[ "$OSTYPE" != darwin* ]]; then
    echo "proxy-on: macOS only" >&2
    return 1
  fi
  networksetup -setwebproxy "Wi-Fi" 127.0.0.1 7890
  networksetup -setsecurewebproxy "Wi-Fi" 127.0.0.1 7890
  echo "System proxy: ON → 127.0.0.1:7890"
}
proxy-off() {
  if [[ "$OSTYPE" != darwin* ]]; then
    echo "proxy-off: macOS only" >&2
    return 1
  fi
  networksetup -setwebproxystate "Wi-Fi" off
  networksetup -setsecurewebproxystate "Wi-Fi" off
  echo "System proxy: OFF"
}
proxyon() {
  export http_proxy=http://127.0.0.1:7890
  export https_proxy=http://127.0.0.1:7890
  export HTTP_PROXY=http://127.0.0.1:7890
  export HTTPS_PROXY=http://127.0.0.1:7890
  echo "Shell proxy: ON → 127.0.0.1:7890"
}
proxyoff() {
  unset http_proxy https_proxy HTTP_PROXY HTTPS_PROXY
  echo "Shell proxy: OFF"
}
