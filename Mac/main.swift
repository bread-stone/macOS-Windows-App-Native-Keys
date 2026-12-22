import Cocoa
import ServiceManagement
import ApplicationServices

final class Controller: NSObject, NSApplicationDelegate, NSMenuDelegate {
    var tap: CFMachPort?
    var state = RouteState()
    let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    let defaults = UserDefaults.standard
    var tabs = 0
    var caps = 0
    var enabled = true
    var useCaps = true
    var bundle: String { NSWorkspace.shared.frontmostApplication?.bundleIdentifier ?? "" }
    let targets = ["com.microsoft.rdc.macos", "com.microsoft.rdc.macos.beta"]

    func applicationDidFinishLaunching(_ note: Notification) {
        useCaps = !defaults.bool(forKey: "disableCaps")
        let menu = NSMenu()
        menu.delegate = self
        item.menu = menu
        if #available(macOS 13.0, *), !defaults.bool(forKey: "loginSetupAttempted") {
            defaults.set(true, forKey: "loginSetupAttempted")
            if SMAppService.mainApp.status == .notRegistered { toggleLogin() }
        }
        connect()
        if tap == nil { permission() }
    }
    func connect() {
        if let t = tap {
            CGEvent.tapEnable(tap: t, enable: true)
        } else {
            let mask = [CGEventType.keyDown, .keyUp, .flagsChanged].reduce(CGEventMask(0)) {
                $0 | (CGEventMask(1) << $1.rawValue)
            }
            if let t = CGEvent.tapCreate(tap: .cgSessionEventTap, place: .headInsertEventTap,
                options: .defaultTap, eventsOfInterest: mask,
                callback: { proxy, type, event, ptr in
                    guard let p = ptr else { return Unmanaged.passUnretained(event) }
                    return Unmanaged<Controller>.fromOpaque(p).takeUnretainedValue().process(proxy,type,event)
                }, userInfo: Unmanaged.passUnretained(self).toOpaque()) {
                tap = t
                let source = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, t, 0)
                CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes)
                CGEvent.tapEnable(tap: t, enable: true)
            }
        }
        item.button?.title = tap == nil ? "RDP !" : (enabled ? "RDP ⇥" : "RDP ‖")
    }
    func process(_ proxy: CGEventTapProxy, _ type: CGEventType, _ event: CGEvent) -> Unmanaged<CGEvent>? {
        let pass = Unmanaged.passUnretained(event)
        if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
            state = RouteState()
            if type == .tapDisabledByTimeout { connect() } else { item.button?.title = "RDP !" }
            return pass
        }
        let key = Int32(event.getIntegerValueField(.keyboardEventKeycode))
        guard key == 48 || key == 57 else { return pass }
        let f = event.flags
        let kind: Int32 = type == .keyDown ? 1 : (type == .keyUp ? 2 : 3)
        let extra = f.contains(.maskAlternate) || f.contains(.maskControl) || (key == 57 && f.contains(.maskShift))
        let action = routeKey(&state,kind,key,enabled && targets.contains(bundle) ? 1 : 0,
            f.contains(.maskCommand) ? 1 : 0,extra ? 1 : 0,useCaps ? 1 : 0,
            f.contains(.maskAlphaShift) ? 1 : 0,
            event.getIntegerValueField(.keyboardEventAutorepeat) != 0 ? 1 : 0,
            ProcessInfo.processInfo.systemUptime)
        switch action {
        case 1:
            if kind == 1 { tabs += 1 }
            event.setIntegerValueField(.keyboardEventKeycode, value: 97) // F6
            return pass
        case 2:
            guard let down = CGEvent(keyboardEventSource: nil, virtualKey: 100, keyDown: true),
                  let up = CGEvent(keyboardEventSource: nil, virtualKey: 100, keyDown: false) else { return pass }
            down.flags = []
            up.flags = []
            down.tapPostEvent(proxy)
            up.tapPostEvent(proxy)
            caps += 1
            return nil
        case 3: return nil
        default: return pass
        }
    }
    func menuNeedsUpdate(_ menu: NSMenu) {
        menu.removeAllItems()
        func row(_ label: String, _ action: Selector? = nil) {
            let entry = menu.addItem(withTitle: label, action: action, keyEquivalent: "")
            entry.target = self
        }
        row("RDP Keys  ·  1.1")
        row("Tab  \(tabs)     Caps Lock  \(caps)")
        menu.addItem(.separator())
        row(enabled ? "일시 정지" : "다시 시작", #selector(toggle))
        row(useCaps ? "Caps Lock 연동 끄기" : "Caps Lock 연동 켜기", #selector(toggleCaps))
        if #available(macOS 13.0, *) {
            switch SMAppService.mainApp.status {
            case .enabled: row("로그인 시 자동 실행 끄기", #selector(toggleLogin))
            case .requiresApproval: row("로그인 항목 승인하기…", #selector(loginSettings))
            default: row("로그인 시 자동 실행 켜기", #selector(toggleLogin))
            }
        }
        row("손쉬운 사용 설정 열기", #selector(permission))
        row("연결 다시 시도", #selector(retry))
        menu.addItem(.separator())
        row("종료", #selector(quit))
    }
    @objc func loginSettings() {
        if #available(macOS 13.0, *) { SMAppService.openSystemSettingsLoginItems() }
    }
    @objc func toggleLogin() {
        guard #available(macOS 13.0, *) else { return }
        let service = SMAppService.mainApp
        do {
            switch service.status {
            case .enabled: try service.unregister()
            case .requiresApproval: loginSettings()
            default:
                try service.register()
                if service.status == .requiresApproval { loginSettings() }
            }
        } catch {
            let alert = NSAlert()
            alert.messageText = "로그인 항목 설정을 변경하지 못했습니다"
            alert.informativeText = error.localizedDescription + "\n시스템 설정 → 일반 → 로그인 항목에서 RDPKeys를 확인하세요."
            alert.addButton(withTitle: "설정 열기")
            alert.addButton(withTitle: "닫기")
            if alert.runModal() == .alertFirstButtonReturn { loginSettings() }
        }
    }
    @objc func toggle() { enabled.toggle(); connect() }
    @objc func toggleCaps() { useCaps.toggle(); defaults.set(!useCaps, forKey:"disableCaps") }
    @objc func permission() {
        if let url = URL(string:"x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility") {
            NSWorkspace.shared.open(url)
        }
    }
    @objc func retry() { connect() }
    @objc func quit() { NSApp.terminate(nil) }
}
let app = NSApplication.shared
let controller = Controller()
app.setActivationPolicy(.accessory)
app.delegate = controller
app.run()
