# REST API 설계

> 이 문서는 다음 세션의 AI가 맥락을 이해하기 위한 기술 기록이다.

## 결정

일반 기능(회원가입, 채팅방 관리)은 REST API로, 실시간 메시지 전달은 Socket.io로 분리한다.

## 이유

모든 통신을 실시간 연결로 처리하면 에러 처리와 캐싱이 복잡해진다. 채팅방 생성, 사용자 조회 같은 일반 기능은 REST API가 단순하고 안정적이다. 실시간이 필요한 메시지 송수신만 Socket.io로 처리한다.

| 대안 | 장점 | 단점 | 탈락 이유 |
|------|------|------|----------|
| 전부 Socket.io | 단일 방식 | 에러 처리 복잡 | 과도한 복잡도 |
| **REST + Socket.io** | **역할 분리 명확** | **두 방식 관리** | **채택** |

## 상세

### 인증 API

| Method | Path | 설명 |
|--------|------|------|
| POST | `/api/auth/signup` | 회원가입 |
| POST | `/api/auth/signin` | 로그인 |
| POST | `/api/auth/signout` | 로그아웃 |
| GET | `/api/auth/me` | 현재 로그인한 사용자 정보 |

### 채팅방 API

| Method | Path | 설명 |
|--------|------|------|
| GET | `/api/rooms` | 내 채팅방 목록 |
| POST | `/api/rooms` | 새 채팅방 만들기 |
| GET | `/api/rooms/:id` | 채팅방 정보 |
| GET | `/api/rooms/:id/messages` | 대화 기록 (페이지 단위) |

### 사용자 API

| Method | Path | 설명 |
|--------|------|------|
| GET | `/api/users/search?q=` | 사용자 검색 (채팅 상대 찾기) |
