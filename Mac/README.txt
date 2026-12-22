RDP Keys 1.1 | Mac 소스 빌드용 · macOS 13 이상 권장

먼저 Windows PC마다 Windows용 ZIP의 Install.cmd를 실행하세요. 트레이의 Mac bridge를 켜 둡니다.
Mac에서 압축을 풀고 Install.command를 실행합니다. 실행 권한이 사라진 경우 터미널에서
bash 한 칸 뒤에 Install.command를 끌어 넣어 실행합니다. Apple Command Line Tools 설치 창이
나오면 설치가 끝난 다음 다시 실행합니다. Mac에서 컴파일하고 로컬 서명하며 외부 패키지는 없습니다.
설정 > 개인정보 보호 및 보안 > 손쉬운 사용에서 ~/Applications/RDPKeys.app을 허용합니다.
메뉴 막대 RDP !에서 연결 다시 시도를 선택하거나 앱을 다시 엽니다. macOS 13 이상에서는 첫 실행 시 로그인 항목 등록을 시도합니다.
메뉴에서 ‘로그인 시 자동 실행 끄기’가 보이면 등록된 상태입니다. ‘로그인 항목 승인하기’가
표시되면 시스템 설정에서 승인하세요. 자동 실행을 꺼 두면 다음에 앱을 열어도 유지됩니다.
기존 설치는 먼저 메뉴에서 종료한 뒤 업데이트하세요. 손쉬운 사용 권한을 다시 허용해야 할 수 있습니다.
 삭제할 때는 앱 종료 후 권한을 빼고 앱을 휴지통에 넣으세요.

Windows App에서 Scancode를 사용합니다. Command/Option만 서로 교환한 환경입니다.
Windows App이 앞에 있을 때 macOS가 인식하는 Cmd+Tab을 Cmd+F6으로 전달합니다.
왼쪽 물리 Alt를 누른 채 Tab을 여러 번 누르고 Shift로 역방향 전환도 확인합니다.
Caps Lock 단독은 F8로 보냅니다. 오른쪽 Alt, Ctrl, Win+Tab은 기존 Windows 설정에 맡깁니다.
다른 앱에서 원래 Mac 앱 전환이 되는지 확인하세요. Windows App 자체의 PC 목록이나 설정 창에도
규칙이 적용됩니다. 전환이 필요하면 메뉴 막대에서 일시 정지를 누르세요.
기본 대상 ID는 com.microsoft.rdc.macos 및 com.microsoft.rdc.macos.beta입니다.
메뉴의 Tab/Caps Lock 카운터는 앱이 변환을 시도한 횟수입니다. 키 입력 내용은 저장하지 않습니다.
Caps Lock이 macOS 입력기에서 먼저 처리되거나 동시에 처리될 수 있습니다. 이 경우 메뉴에서
Caps Lock 연동만 끄고 기존 오른쪽 Alt를 사용하세요. Mac의 한/영 설정은 변경하지 않습니다.
보안 입력을 사용하는 앱, OS 버전, 클라이언트별 키 전달 방식에 따라 테스트가 필요합니다.
Tests/router.c는 macOS 없이도 cc Tests/router.c -o /tmp/rdp-test && /tmp/rdp-test 로 검사합니다.
