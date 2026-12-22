RDP Keys 1.1 | Windows 10/11 · AutoHotkey v2

1.1 변경점 — 첫 F6이 Alt 변환보다 먼저 도착해도 원본 LWin 눌림을 확인합니다.
Mac 유틸리티는 1.0 그대로 사용합니다. 설치 후 트레이 툴팁에서 1.1을 확인하세요.

1. 압축을 전부 풀고 원격으로 로그인할 Windows 계정에서 Install.cmd를 실행합니다.
   관리자 계정으로 전환하지 마세요. AutoHotkey v2가 표준 경로에 없으면 winget으로 설치를 시도합니다.
   winget이 없다면 https://www.autohotkey.com/ 에서 v2를 설치한 뒤 재실행합니다.
2. PC마다, 사용자 계정마다 한 번씩 설치합니다. 이전 패키지의 표준 경로는 자동으로 백업합니다.
   따로 복제하여 실행한 .ahk 파일 또는 다른 이름으로 등록한 시작 프로그램은 직접 종료해야 합니다.
   설치 파일과 같은 폴더에서 Keys.ahk를 따로 실행하지 마세요.
3. Mac에서 Windows App > Connections > Keyboard Mode > Scancode를 선택합니다.
   macOS의 Command/Option 교환은 유지하고 Ctrl과 Caps Lock은 기본값으로 둡니다.
   원격 Windows에서 한국어 Microsoft 입력기를 선택하고 메모장에서 확인합니다.

모든 RDP 클라이언트에 적용되며 로컬 콘솔에서는 매핑을 하지 않습니다.
물리 왼쪽 Alt와 Win이 반대로 들어오는 구성을 전제로 두 키를 다시 교환합니다.
Ctrl은 바꾸지 않습니다. RWin으로 전달되는 오른쪽 Alt는 한/영 전용입니다.
Windows에 도착한 Caps Lock도 한/영 전환입니다. 원래 Caps Lock 기능이 필요하면
트레이의 RDP Keys 아이콘을 우클릭해 CapsLock to Hangul을 해제하세요.

Mac 유틸리티를 함께 사용할 경우
Mac bridge가 켜져 있으면 원격 세션의 F8 단독 입력을 한/영으로, 왼쪽 Alt+F6을
Alt+Tab으로 사용합니다. Shift를 누르면 역방향입니다. F8과 Alt+F6의 기존 동작이
필요하면 Mac 도구를 일시 정지하고 트레이의 Mac bridge를 해제하세요.
두 옵션은 settings.ini에 저장됩니다. Mac 도구가 없으면 macOS가 가져가는 키는 복원되지 않습니다.
Mac을 거치지 않고 같은 컴퓨터에 다른 RDP 클라이언트로 접속할 때도 매핑되므로 주의하세요.

복원과 문제 해결
Restore.cmd는 직전 설치 상태를 복원합니다. 첫 설치 전 기록이 없었다면 이 도구의
실행 파일 연결과 시작 바로가기를 제거합니다. AutoHotkey 자체는 삭제하지 않습니다.
백업은 %LOCALAPPDATA%\WindowsApp-RDP-KeySwap\snapshot-* 에 남습니다.
설치 대상은 WindowsApp_RDP_AltWin_Swap.ahk이며 기존 키 설정과 병합하지 않고 교체합니다.
트레이 Show key history에서 Caps Lock 또는 F8, Alt를 누른 상태에서 F6이 도착하는지
확인하세요. 키 기록은 로컬 화면에서만 확인하고 민감한 내용이 포함된 기록은 공유하지 마세요.
