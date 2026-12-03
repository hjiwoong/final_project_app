# 통학이 — AI 통학버스 미하차 교차검증 · 안전관리 서비스 (앱)

통학이의 Flutter 앱입니다. 하나의 앱에서 로그인한 계정의 역할(JWT)에 따라 **기사 앱**과 **학부모 앱** 화면이 나뉩니다. 관리자 웹과 AI 판정은 서버 저장소에 있습니다.

- 서버(API·관리자 웹·AI): [hjiwoong/final_project_api](https://github.com/hjiwoong/final_project_api)
- 배포 서버 주소: https://afoot-handrail-pod.ngrok-free.dev (팀원 PC 서버 + ngrok)

기사는 운행 시작(승차 완료)과 종점 하차 때 헤드레스트 거치대에 단 휴대폰으로 차량 내부 사진을 찍습니다. 서버가 YOLO로 인원을 세어 승차 인원과 비교하고, 차 안에 사람이 남은 것으로 의심되면 기사·관리자·보호자에게 알림을 보냅니다. 기사가 차량 내부를 직접 확인하고 사유를 남겨야 운행이 끝납니다.

> AI 판정은 기사의 하차 확인 의무를 대신하지 않는 보조 수단입니다.

## 주요 화면

촬영은 헤드레스트에 고정한 휴대폰으로 합니다. 거치 방식과 촬영 각도는 [서버 README](https://github.com/hjiwoong/final_project_api#사람-검출-모델)에 있습니다.

### 기사 앱 (관리자 계정)

하단 탭: 홈 · 운행 기록 · 출결 확인 · 알림 · 설정

| 운행 시작 | 탑승 지도 | 정상 판정 |
|:---:|:---:|:---:|
| <img src="docs/images/driver-home.jpg" width="200" alt="운행 시작"> | <img src="docs/images/driver-boarding-map.jpg" width="200" alt="탑승 지도"> | <img src="docs/images/driver-result-normal.jpg" width="200" alt="정상 판정"> |

| 미하차 의심 | 사유 입력 후 종료 | 안전 확인 안내 |
|:---:|:---:|:---:|
| <img src="docs/images/driver-result-suspect.jpg" width="200" alt="미하차 의심"> | <img src="docs/images/driver-end-reason.jpg" width="200" alt="사유 입력 후 종료"> | <img src="docs/images/driver-alert-guide.jpg" width="200" alt="안전 확인 안내"> |

| 화면 | 내용 |
|---|---|
| 홈 | 배정된 버스와 오늘 출발 예정 시각(날짜별 출발 시각 관리), 오늘 탑승 예정 인원, 운행 시작 |
| 탑승 지도 | 배정 학생의 위치를 네이버 지도에 표시, 정류장에서 '승차 완료'를 누르면 승차 시각 기록 |
| 승차·종점 촬영 | 촬영 전 실내등 켜기 등 촬영 안내, 사진 업로드 → 인원 판정, 어두운 사진은 재촬영 권장 |
| 판정 결과 · 운행 종료 | 정상 / 확인 필요 / 미하차 의심 표시, 미하차 의심이면 차량 내부 확인과 사유 입력 후 종료 |
| 운행 기록 | 지난 운행과 승하차 사진·판정 결과 |
| 출결 확인 | 날짜별 결석 학생과 결석 사유·첨부 보기 |
| 알림 | 미하차 경고, 결석 신청, 미출발 알림과 AI 대응 안내 |
| 설정 | 계정 정보, 비밀번호 변경, 다크 모드, 로그아웃 |

### 학부모 앱

하단 탭: 홈 · 알림 · 설정

| 홈 | 버스 운행 현황 | 알림 |
|:---:|:---:|:---:|
| <img src="docs/images/parent-home.jpg" width="200" alt="홈"> | <img src="docs/images/parent-bus-status.jpg" width="200" alt="버스 운행 현황"> | <img src="docs/images/parent-alerts.jpg" width="200" alt="알림"> |

| 결석 신청 | AI 챗봇 |
|:---:|:---:|
| <img src="docs/images/parent-absence.jpg" width="200" alt="결석 신청"> | <img src="docs/images/parent-chatbot.jpg" width="200" alt="AI 챗봇"> |

| 화면 | 내용 |
|---|---|
| 홈 | 내 자녀(오늘 결석 신청, 날짜 골라 결석 신청), 버스 실시간 위치 띠, 오늘 승하차 시각, AI 챗봇 입력칸(누르면 채팅 화면으로 펼쳐짐) |
| 결석 신청 | 하루·기간 결석, 사유(질병·현장체험·가족 사유·기타)와 첨부(사진·PDF), 신청 즉시 반영. 주말은 선택 불가, 한 달 4번까지 |
| 승하차 기록 | 달력으로 날짜별 승차·하차 시각 확인 |
| 버스 운행 상태 | 운행 중 버스 위치와 진행 상황 (지도 보기) |
| 알림 | 미하차 긴급 경고, 운행 시작·종료, 미출발 알림. 경고 상세에서 판정 사진과 AI 대응 수칙 확인 |
| AI 챗봇 | 결석·알림·앱 사용법과 급한 상황 대응을 상황에 맞게 안내 (기관 연락처는 시연용 010-0000-0000) |
| 설정 | 자녀 연결 요청·해제, 자녀 통학 위치 등록, 알림 설정, 비밀번호 변경, 다크 모드, 계정 삭제(30일 유예) |

처음 가입하면 약관(쿠키·이용약관·개인정보) 동의를 거쳐야 하며, 자녀 연결은 관리자가 웹에서 승인해야 완료됩니다.

## 기술 스택

| 구분 | 사용 기술 |
|---|---|
| 앱 | Flutter (Dart SDK ^3.12), Material 3, 라이트·다크 모드 |
| 통신 | `dio` (JWT `Authorization: Bearer`), 토큰 저장 `flutter_secure_storage` |
| 로그인 | 이메일 로그인, Google 로그인(`google_sign_in`, `firebase_auth`) |
| 푸시 | Firebase Cloud Messaging(`firebase_messaging`), Android 알림 채널 `safety_alerts` |
| 지도·위치 | `flutter_naver_map`, `geolocator` |
| 사진·파일 | `image_picker`(촬영), `file_picker`(결석 첨부), `syncfusion_flutter_pdfviewer`(PDF 첨부 보기) |
| 기타 | `table_calendar`(출결·승하차 달력), `permission_handler`, `intl` |

## 폴더 구조

```
lib/
  main.dart              Firebase·네이버 지도·테마 초기화, 앱 시작
  core/
    config/env.dart      서버 주소(API_BASE_URL), Google 클라이언트 ID
    network/             dio API 클라이언트, 토큰 자동 첨부
    auth/                로그인 세션·토큰 저장, 진행 중 운행 저장
    notifications/       FCM 푸시 수신, 앱 안 알림 배너
    sync/                결석 변경 시 화면 자동 새로고침
    theme/, permissions/, maps/, errors/
  data/
    api/api_repository.dart   서버 API 호출 모음
    models/                   응답 모델 (출결, 판정 결과, 알림 등)
  features/
    auth/                로딩·로그인·가입·약관 동의·자녀 연결 요청
    driver/              기사 앱 (운행 시작, 탑승 지도, 촬영, 판정, 운행 종료, 기록, 출결 확인)
    parent/              학부모 앱 (홈, 결석, 알림, 경고 상세, 챗봇, 위치, 설정)
  widgets/               공통 위젯 (하단 탭, 버튼, 사진 전체 보기 등)
assets/icon/             앱 아이콘·로딩 화면 이미지 (노란 버스 캐릭터)
test/                    위젯·모델 테스트
```

## 실행 방법

1. Flutter SDK를 설치하고 패키지를 받습니다.
   ```
   flutter pub get
   ```
2. 서버 주소를 넣어 실행합니다. 주소를 넣지 않으면 `lib/core/config/env.dart`의 기본값(개발용 내부 IP)으로 접속합니다.
   ```
   # 배포 서버 (ngrok)
   flutter run --dart-define=API_BASE_URL=https://afoot-handrail-pod.ngrok-free.dev

   # 같은 와이파이의 서버 PC
   flutter run --dart-define=API_BASE_URL=http://<서버IP>:8000
   ```
   Android 에뮬레이터에서 내 PC의 서버에 붙을 때는 `http://10.0.2.2:8000`을 씁니다.
3. 배포용 APK를 만듭니다.
   ```
   flutter build apk --release --dart-define=API_BASE_URL=https://afoot-handrail-pod.ngrok-free.dev
   ```
   결과 파일은 `build/app/outputs/flutter-apk/app-release.apk`입니다.

### 테스트 계정

- 기사(관리자): 서버에서 `python seed_admin.py`로 만든 계정 또는 관리자 웹에서 등록한 기사 계정
- 학부모: 앱에서 회원가입 → 약관 동의 → 자녀 연결 요청 → 관리자 웹에서 승인

## 설정 메모

| 항목 | 위치 | 내용 |
|---|---|---|
| 서버 주소 | `--dart-define=API_BASE_URL` | 빌드할 때 넣음. 서버 주소가 바뀌면 다시 빌드해야 함 |
| Google 로그인 | `--dart-define=GOOGLE_SERVER_CLIENT_ID` | 기본값이 들어 있음. 서버의 `GOOGLE_CLIENT_ID`와 같아야 함 |
| Firebase | `android/app/google-services.json`, `lib/firebase_options.dart` | 서버의 Firebase 서비스 계정과 같은 프로젝트여야 푸시가 옴 |
| 네이버 지도 | `lib/main.dart`의 `clientId` | 네이버 클라우드 콘솔에 Dynamic Map 사용과 Android 패키지 이름(`com.example.final_project_app`) 등록 필요 |
| 앱 아이콘·로딩 화면 | `pubspec.yaml`의 `flutter_launcher_icons`, `flutter_native_splash` | 이미지를 바꾼 뒤 `dart run flutter_launcher_icons`, `dart run flutter_native_splash:create` 실행 |

- Android 13 이상에서는 알림 권한을, 촬영할 때는 카메라 권한을 허용해야 합니다.
- 시연은 Android 기준입니다. iOS는 Firebase iOS 설정 파일(`GoogleService-Info.plist`)과 APNs 키를 추가해야 푸시를 받을 수 있습니다.

## 팀

개발 기간: 2026.10.12 ~ 2026.11.30

| 이름 | 담당 |
|---|---|
| 전지웅 | 팀장, 서버·DB, AI 모델 학습·AI 연계, 앱·관리자 웹 최종 통합 |
| 김태환 | DB 설계, 관리자 웹 |
| 김지수 | AI 데이터, 기사 앱 |
| 김민지 | AI 데이터, 학부모 앱 |
