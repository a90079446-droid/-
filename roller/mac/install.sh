#!/bin/bash
# 썸네일 뽑기 — 맥 메뉴 막대(오른쪽 위) 앱 설치 스크립트
# 하는 일: ~/Applications/ThumbRoller.app 을 만들고 실행, 로그인 시 자동 실행 등록(허용 시)
set -e
URL="https://a90079446-droid.github.io/-/roller/"
APP="$HOME/Applications/ThumbRoller.app"

if ! xcode-select -p >/dev/null 2>&1; then
  echo "애플 개발 도구(Command Line Tools)가 필요해요. 설치 창이 뜨면 '설치'를 누르고, 끝나면 이 명령을 다시 붙여 넣어 주세요."
  xcode-select --install || true
  exit 1
fi

TMP="$(mktemp -d)"
cat > "$TMP/main.swift" <<'SWIFT'
import Cocoa
import WebKit

final class AppDelegate: NSObject, NSApplicationDelegate {
    var item: NSStatusItem!
    let popover = NSPopover()
    var web: WKWebView!
    let url = URL(string: "https://a90079446-droid.github.io/-/roller/")!

    func applicationDidFinishLaunching(_ notification: Notification) {
        item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        if let button = item.button {
            if #available(macOS 11.0, *) {
                button.image = NSImage(systemSymbolName: "dice", accessibilityDescription: "썸네일 뽑기")
                button.image?.isTemplate = true
            }
            if button.image == nil { button.title = "🎲" }
            button.target = self
            button.action = #selector(clicked(_:))
            button.sendAction(on: [.leftMouseUp, .rightMouseUp])
        }
        let config = WKWebViewConfiguration()
        config.websiteDataStore = WKWebsiteDataStore.default()
        web = WKWebView(frame: NSRect(x: 0, y: 0, width: 400, height: 720), configuration: config)
        web.load(URLRequest(url: url))
        let vc = NSViewController()
        vc.view = web
        popover.contentViewController = vc
        popover.contentSize = NSSize(width: 400, height: 720)
        popover.behavior = .transient
        popover.animates = true
    }

    @objc func clicked(_ sender: NSStatusBarButton) {
        if NSApp.currentEvent?.type == .rightMouseUp { showMenu(); return }
        if popover.isShown {
            popover.performClose(sender)
        } else {
            popover.show(relativeTo: sender.bounds, of: sender, preferredEdge: .minY)
            NSApp.activate(ignoringOtherApps: true)
        }
    }

    func showMenu() {
        let menu = NSMenu()
        let r = NSMenuItem(title: "새로고침", action: #selector(reload), keyEquivalent: "r"); r.target = self; menu.addItem(r)
        let o = NSMenuItem(title: "브라우저로 열기", action: #selector(openInBrowser), keyEquivalent: ""); o.target = self; menu.addItem(o)
        menu.addItem(NSMenuItem.separator())
        let q = NSMenuItem(title: "종료", action: #selector(quit), keyEquivalent: "q"); q.target = self; menu.addItem(q)
        item.menu = menu
        item.button?.performClick(nil)
        item.menu = nil
    }

    @objc func reload() { web.reload() }
    @objc func openInBrowser() { NSWorkspace.shared.open(url) }
    @objc func quit() { NSApp.terminate(nil) }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
SWIFT

mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
echo "앱을 만드는 중..."
swiftc -O "$TMP/main.swift" -o "$APP/Contents/MacOS/ThumbRoller" -framework Cocoa -framework WebKit
cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>ThumbRoller</string>
<key>CFBundleDisplayName</key><string>썸네일 뽑기</string>
<key>CFBundleIdentifier</key><string>club.nodnod.thumbroller</string>
<key>CFBundleExecutable</key><string>ThumbRoller</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>1.0</string>
<key>LSMinimumSystemVersion</key><string>11.0</string>
<key>LSUIElement</key><true/>
</dict></plist>
PLIST
rm -rf "$TMP"
pkill -x ThumbRoller 2>/dev/null || true
open "$APP"
osascript -e "tell application \"System Events\" to if not (exists login item \"ThumbRoller\") then make login item at end with properties {path:\"$APP\", hidden:true}" >/dev/null 2>&1 \
  && echo "로그인할 때 자동으로 켜지게 등록했어요." \
  || echo "자동 실행 등록은 건너뛰었어요. 시스템 설정 → 일반 → 로그인 항목에서 ThumbRoller를 추가하면 돼요."
echo "완료! 화면 오른쪽 위 메뉴 막대의 주사위 아이콘을 누르세요. (오른쪽 클릭: 새로고침·브라우저로 열기·종료)"
