# MariaDB 10.11.14 Docker 실행 가이드

이 문서는 **MariaDB 10.11.14**를 Docker 환경에서 구동하고, 정상 동작 여부를 확인하는 방법을 설명합니다.  
콜레이션은 `utf8mb4_uca1400_ai_ci`를 적용하여 호환성 문제를 방지합니다.

---

## 1. 사전 준비

### 필수 소프트웨어
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (Windows 11은 WSL2 백엔드 권장)
- `docker compose` (Docker Desktop에 포함됨)
- (선택) [Visual Studio Code](https://code.visualstudio.com/) + 확장:
  - Docker
  - YAML

### 권장 환경
- OS: Windows 11 + WSL2 / macOS / Linux
- 네트워크 포트 **3306** 비워두기  
  (이미 MySQL이 구동 중이면 `3307:3306`으로 매핑 변경)

### 폴더 구조
```text
your-solution/
├─ docker/
│  ├─ initdb/
│  │  └─ 01_schema.sql
│  │  └─ 02_seed.sql
│  ├─ compose.yml
│  ├─ .env
└─ config/
   └─ mariadb/my.cnf
```

---

## 2. 구동 방법

### 2.1 컨테이너 시작

```bash
cd your-solution/docker
docker compose up -d
```

### 2.2 상태 확인

```bash
docker compose ps
docker logs -f mariadb
```

### 2.3 MariaDB 접속

```bash
docker exec -it mariadb mariadb -uroot -p
```

> 비밀번호는 `.env`에 지정한 `MARIADB_ROOT_PASSWORD` 사용

---

## 3. 확인 방법

MariaDB 쉘에서 다음 명령으로 확인합니다.

### 3.1 버전

```sql
SELECT VERSION();
```

### 3.2 문자셋/콜레이션

```sql
SHOW VARIABLES LIKE 'character_set_server';
SHOW VARIABLES LIKE 'collation_server';
```

* 기대값

  * `character_set_server` → `utf8mb4`
  * `collation_server` → `utf8mb4_uca1400_ai_ci`

### 3.3 데이터베이스 확인

```sql
SHOW DATABASES;
```

### 3.4 사용자 확인

```sql
SELECT user, host FROM mysql.user;
```

---

## 4. 트러블슈팅

* **컨테이너 재시작 루프**

  * `docker logs -f mariadb`로 원인 확인
  * `Unknown collation 'utf8mb4_0900_ai_ci'` → `utf8mb4_uca1400_ai_ci`로 교체
* **DB 초기화 다시 필요**

  ```bash
  docker compose down -v   # 데이터 볼륨 삭제
  docker compose up -d
  ```
* **포트 충돌**

  * `ports: ["3307:3306"]`처럼 호스트 포트 변경

---

## 5. 요약

1. `.env`, `my.cnf`, `compose.yml` 준비
2. `docker compose up -d`로 컨테이너 실행
3. `docker exec -it mariadb mariadb -uroot -p`로 접속
4. 버전/콜레이션/DB/사용자 확인
5. 문제 발생 시 로그와 볼륨 초기화로 해결


