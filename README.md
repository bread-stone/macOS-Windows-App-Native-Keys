# macOS Windows App Native Keys

Mac에 연결한 Windows 키보드로 **Microsoft Windows App의 원격 Windows 창**에서 Alt+Tab, Win 단축키와 한/영 전환을 쓰는 도구입니다. 메뉴 막대 앱 이름은 RDPKeys입니다. Mac과 Windows 모두 v1.1입니다.

macOS에서 Command와 Option을 서로 바꿔 쓰는 사용자를 위한 구성입니다. 창 모드에서도 원격 창에 포커스를 둔 채 왼쪽 Alt를 누르고 Tab을 반복해 앱을 고를 수 있습니다. Mac의 다른 앱에서는 기존 키 배치를 유지합니다.

## 설치 전 확인

- Mac에서 Windows 키보드의 Command와 Option만 서로 바꾼 상태를 가정합니다. Ctrl과 Caps Lock은 기본값입니다. 기본 배치에서 그대로 실행하면 Alt와 Win이 반대로 동작할 수 있습니다.
- 원격 PC에서 한국어 Microsoft 입력기를 선택하세요. Windows App 메뉴에서 **Connections → Keyboard Mode → Scancode**를 선택한 뒤 재접속합니다. [Microsoft의 입력 모드 설명](https://learn.microsoft.com/ko-kr/windows-app/input-keyboard-mouse-touch-pen)
- Mac에는 Swift 빌드용 Apple Command Line Tools가 필요합니다. Windows에서는 AutoHotkey v2를 사용합니다. Karabiner나 Hammerspoon은 필요하지 않습니다.

## 설치

두 기기에서 GitHub의 **Code → Download ZIP**으로 받아 압축을 전부 풉니다. 파일을 한 개씩 실행할 경우 필요한 파일이 누락될 수 있습니다.

### 1. 원격 Windows PC마다 설치

1. 원격 접속에 사용할 계정으로 로그인하고 [Windows](Windows/) 폴더의 **Install.cmd**를 실행합니다.
2. 설치 프로그램이 AutoHotkey v2를 찾지 못하면 winget으로 설치를 시도합니다. winget이 없다면 [AutoHotkey v2](https://www.autohotkey.com/)를 설치한 뒤 다시 실행합니다.
3. 작업 표시줄 트레이에서 **RDP Keys 1.1**을 찾아 **Mac bridge (Alt+F6 / F8)**와 **CapsLock to Hangul**이 선택되어 있는지 확인합니다. 스크립트는 로그인할 때 자동으로 시작됩니다.

기존 RDPKeys 표준 경로의 설정은 백업 후 교체합니다. 다른 이름으로 등록한 스크립트는 중복 실행되지 않도록 종료하세요.

### 2. Mac에 한 번 설치

1. [Mac](Mac/) 폴더의 **Install.command**를 실행합니다. 실행 권한이 없다면 터미널에서 해당 폴더로 이동해 아래 명령을 실행합니다.

   ```bash
   bash Install.command
   ```

2. 개발 도구 설치 안내가 나오면 설치를 마치고 다시 실행합니다. Mac에서 소스를 컴파일하고 로컬 서명한 앱을 `~/Applications/RDPKeys.app`에 설치합니다.
3. **시스템 설정 → 개인정보 보호 및 보안 → 손쉬운 사용**에서 RDPKeys를 허용합니다. 메뉴 막대의 **RDP ! → 연결 다시 시도**를 누르거나 앱을 다시 엽니다. **RDP ⇥**가 표시되면 원격 창에서 테스트합니다.
4. macOS 13 이상에서는 첫 실행 시 현재 사용자의 로그인 항목에 자동 등록을 시도합니다. 메뉴에 **로그인 시 자동 실행 끄기**가 보이면 등록된 상태입니다. **로그인 항목 승인하기**가 보이면 시스템 설정에서 승인하세요. 자동 실행을 직접 끄면 다음 실행 때 다시 등록하지 않습니다.

기존 Mac 앱은 메뉴에서 종료한 뒤 설치하세요. 업데이트해도 앱 설정은 유지됩니다. Windows v1.1은 다시 설치할 필요가 없습니다. macOS 13 미만에서는 시스템 설정에서 로그인 항목을 수동으로 추가하세요.

### Mac 업데이트 후에도 메뉴 막대에 RDP !가 표시될 때

손쉬운 사용 권한이 켜져 있어도 **RDP !**가 계속 표시되면 앱을 다시 등록하세요.

1. **시스템 설정 → 개인정보 보호 및 보안 → 손쉬운 사용**을 엽니다.
2. 목록에서 **RDPKeys**를 선택하고 **−** 버튼으로 목록에서 제거합니다.
3. **+** 버튼을 누르고 `Shift + Command + G`를 누릅니다.
4. `~/Applications/RDPKeys.app`을 입력하고 Return 키를 누릅니다. **열기**를 눌러 앱을 추가합니다.
5. **RDPKeys**의 손쉬운 사용 권한을 켭니다.
6. 메뉴 막대에서 **RDP ! → 연결 다시 시도**를 선택합니다. **RDP ⇥**가 표시되면 연결된 상태입니다.

## 키 동작 확인

Windows에서 메모장과 탐색기 등 창을 두 개 이상 열고 테스트하세요.

| 물리 키 | 원격 Windows에서 기대하는 동작 |
|---|---|
| 왼쪽 Alt + Tab | 창 목록에서 다음 앱 선택. Alt를 떼면 전환 |
| 왼쪽 Alt + Shift + Tab | 역방향 선택 |
| 왼쪽 Win + Tab | 작업 보기 |
| 왼쪽 Win + E | 파일 탐색기 |
| 오른쪽 Alt 또는 Caps Lock | 한국어 입력기의 한/영 전환 |
| Ctrl + C / V | 복사 및 붙여넣기 |

## 동작 원리와 제약

Mac 앱은 Windows App이 앞에 있을 때 Command+Tab의 Tab을 F6으로 바꾸고 Caps Lock 단독 입력을 F8로 보냅니다. Windows 스크립트는 RDP 세션에서 왼쪽 Alt와 Win을 교환하고, F6을 Tab으로 복원하며 F8과 오른쪽 Win을 한/영 전환으로 처리합니다. v1.1은 왼쪽 Win 입력과 F6이 같은 시점에 도착할 때 첫 Tab을 놓치지 않도록 원본 키 상태도 확인합니다.

- Mac은 앱 단위로 판별하므로 Windows App의 PC 목록과 설정 창에도 적용됩니다. 메뉴 막대에서 일시 정지할 수 있습니다.
- Windows는 클라이언트 종류를 구분하지 않아 이 계정의 다른 RDP 연결에도 적용됩니다. 로컬 콘솔에서는 키를 교환하지 않습니다.
- F8과 왼쪽 Alt+F6이 필요한 경우 Mac에서 일시 정지하고 Windows 트레이의 Mac bridge를 끕니다. 오른쪽 Win은 한/영 전용입니다.
- 사용 환경에 따라 첫 창 목록이 약 0.5초 늦게 표시될 수 있습니다. 반복 전환은 즉시 반응한 사례가 있으며 최초 지연 원인은 확인되지 않았습니다.
- Mac 앱은 키 이벤트를 처리하며 Tab과 Caps Lock 변환 횟수만 메모리에 집계합니다. Windows의 AutoHotkey Key History에는 키 입력 내역이 표시될 수 있으므로 민감한 입력 기록은 공유하지 마세요.

## 문제 해결 및 제거

- **IME 표시만 바뀜** — Unicode 대신 Scancode인지 확인하고 재접속합니다.
- **Alt+Tab 또는 Caps Lock이 동작하지 않음** — Mac 메뉴의 카운터와 Windows 트레이의 Mac bridge를 확인합니다. 원격 메모장에서 F8로 한/영 전환을, 물리 왼쪽 Alt+F6으로 창 전환을 시험합니다.
- **보조 키가 계속 눌림** — Mac 앱과 해당 AutoHotkey 스크립트를 종료하고 재접속합니다. Windows 시작 메뉴에서 시작프로그램 폴더의 WindowsApp RDP Alt-Win Swap 바로가기를 실행한 다음 Mac 앱을 다시 엽니다.
- **Windows 복원** — [Restore.cmd](Windows/Restore.cmd)를 실행하면 직전 설치 상태로 돌아갑니다. 초기 설치 이전으로 복원해도 AutoHotkey 자체와 백업은 남습니다.
- **Mac 제거** — 메뉴에서 종료하고 손쉬운 사용 권한 및 로그인 항목을 제거한 후 앱을 휴지통에 넣습니다.

## 소스 및 테스트

[Mac 이벤트 처리](Mac/main.swift) · [키 판정 로직](Mac/Router.h) · [Windows 키 매핑](Windows/Keys.ahk) · [설치 및 복원](Windows/Setup.ahk)

저장소 루트에서 다음 명령으로 키 판정 로직을 검사할 수 있습니다. 실제 원격 입력과 화면 전환은 두 기기에서 별도로 확인해야 합니다.

```sh
cc -Wall -Werror Mac/Tests/router.c -o /tmp/rdpkeys-test && /tmp/rdpkeys-test
```
