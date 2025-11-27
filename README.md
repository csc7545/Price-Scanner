# 🏷️ 최저가 바코드 스캐너 (Price Scanner)

![Price Scanner Banner](/Users/unduck/.gemini/antigravity/brain/36b0229f-22ab-4efb-96d4-bf00b6b912f0/price_scanner_banner_1764212759280.png)

**최저가 바코드 스캐너**는 오프라인 매장에서 상품의 바코드를 스캔하고, 가격을 기록하여 최저가를 비교할 수 있는 스마트한 유틸리티 앱입니다. Flutter와 최신 기술 스택을 활용하여 빠르고 안정적인 사용자 경험을 제공합니다.

---

## ✨ 주요 기능

*   **📷 바코드 스캔**: 카메라를 이용해 상품의 바코드를 즉시 스캔합니다.
*   **💾 로컬 저장소**: 스캔한 상품 정보와 가격을 기기에 안전하게 저장합니다.
*   **💰 가격 비교**: 동일 상품에 대한 매장별 가격을 한눈에 비교하여 최저가를 찾습니다.
*   **📝 히스토리**: 최근 스캔한 상품 목록을 확인합니다.
*   **❤️ 위시리스트**: 자주 찾는 상품을 즐겨찾기에 등록합니다.
*   **🌓 다크 모드**: 눈이 편안한 다크 모드를 지원합니다.

---

## 🛠️ 기술 스택

이 프로젝트는 유지보수성과 확장성을 고려하여 **Clean Architecture**와 **MVVM** 패턴을 기반으로 설계되었습니다.

| 분류 | 기술 | 설명 |
| :--- | :--- | :--- |
| **Framework** | ![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white) | 크로스 플랫폼 앱 개발 프레임워크 |
| **Language** | ![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white) | Flutter의 주 언어 (Dart 3.x) |
| **State Management** | **Riverpod 3.x** | 안전하고 효율적인 상태 관리 (Notifier / AsyncNotifier) |
| **Database** | **Drift** | 강력한 타입 안정성을 제공하는 로컬 SQLite 데이터베이스 |
| **Architecture** | **Clean Architecture** | 계층화된 아키텍처 (Presentation, Domain, Data) |
| **DI** | **Riverpod** | 의존성 주입 관리 |

---

## 📂 폴더 구조

```
lib/
├── core/           # 공통 유틸리티, 에러 핸들링, 테마
├── data/           # 데이터 계층 (DB, API, Repository 구현)
│   ├── datasources/ # 로컬/원격 데이터 소스
│   ├── mappers/     # Entity <-> Model 변환기
│   ├── models/      # Drift 테이블 및 데이터 모델
│   └── repositories/# Repository 구현체
├── domain/         # 도메인 계층 (Entity, Repository 인터페이스)
└── presentation/   # UI 계층 (화면, ViewModel)
    ├── scan/       # 스캔 기능
    ├── history/    # 히스토리 기능
    ├── wishlist/   # 위시리스트 기능
    └── settings/   # 설정 기능
```

---

## 🚀 시작하기

### 필수 조건
*   Flutter SDK 3.24 이상
*   Dart SDK 3.x

### 설치 및 실행

1.  **저장소 클론**
    ```bash
    git clone https://github.com/unduck/price_scanner.git
    cd price_scanner
    ```

2.  **의존성 설치**
    ```bash
    flutter pub get
    ```

3.  **코드 생성 (Drift & Riverpod)**
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```

4.  **앱 실행**
    ```bash
    flutter run
    ```

---

## 📝 라이선스

This project is licensed under the MIT License.
