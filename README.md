# Linux Server Lab

Ubuntu Server 환경에서 Linux 서버 운영의 기초를 직접 실습하고 정리하는 프로젝트입니다. 계정과 권한, 프로세스와 서비스, 네트워크, 방화벽, 로그, 백업, 간단한 상태 점검 자동화를 다룹니다.

Nginx는 정적 파일을 응답하는 서버 서비스로 실습했습니다. 웹 애플리케이션 개발이 프로젝트의 목표는 아닙니다.

## 환경

- Host: Windows 10
- VM: Oracle VirtualBox, Ubuntu Server 26.04.1 LTS
- VM resources: 2 vCPU, 2 GB RAM, 30 GB disk
- Network: VirtualBox NAT
- SSH: Windows `127.0.0.1:2222` → Ubuntu `22`
- HTTP: Windows `127.0.0.1:8080` → Ubuntu `80`

## 실습 내용

1. **계정과 권한** — 사용자·그룹 관리, 소유권, `chmod`, `umask`
2. **프로세스와 서비스** — `ps`, 백그라운드 작업, `kill`, `systemctl`
3. **네트워크와 방화벽** — IP·라우팅·DNS 확인, UFW 규칙과 SSH 접속 점검
4. **Nginx 서비스** — 설치와 기동, 기본 사이트 설정 확인, HTTP 요청 응답 확인
5. **로그와 장애 확인** — systemd journal, Nginx access/error log 확인
6. **자동화·백업·모니터링** — Bash 상태 점검 스크립트, tar 백업, 반복 상태 확인

## 결과물

- [2페이지 운영 포트폴리오 초안](output/linux-server-portfolio-draft-v7.pptx)
- [`scripts/server-health.sh`](scripts/server-health.sh) — 호스트명, 가동 시간, Nginx 상태, 디스크와 메모리 확인
- [`nginx/index.html`](nginx/index.html) — Nginx의 정적 파일 응답 확인에 사용한 페이지

## 실습 기록

- [프로세스와 서비스 관리](docs/01-process-service-management.md)
- [네트워크와 방화벽](docs/02-network-firewall.md)
- [Nginx 서비스](docs/03-nginx.md)
- [로그와 기본 장애 확인](docs/04-logs-and-troubleshooting.md)
- [Shell 자동화](docs/05-shell-automation.md)
- [백업과 모니터링](docs/06-backup-and-monitoring.md)

## 상태 점검 스크립트 실행

실습에서는 스크립트를 Ubuntu Server의 `/tmp/server-health.sh`로 복사해 실행했습니다.

```bash
chmod +x /tmp/server-health.sh
/tmp/server-health.sh
```
