#!/bin/bash

set -e

# ===== 설정 =====
PROJECT_DIR="/Users/lenovo/iteyes-projects/gs-test/gs-py"
PYTHON_BIN="python3.11"
VENV_DIR="venv"
REQ_FILE="requirements.txt"
APP_FILE="app.py"

# ===== Python 버전 확인 =====
if ! command -v ${PYTHON_BIN} >/dev/null 2>&1; then
  echo "ERROR: ${PYTHON_BIN} 이 설치되어 있지 않습니다."
  exit 1
fi

# ===== 프로젝트 디렉토리 준비 =====
# mkdir -p "${PROJECT_DIR}"
# cd "${PROJECT_DIR}"

# ===== 가상환경 생성 =====
if [ ! -d "${VENV_DIR}" ]; then
  ${PYTHON_BIN} -m venv ${VENV_DIR}
fi

# ===== 가상환경 활성화 =====
source ${VENV_DIR}/bin/activate

# ===== pip 최신화 =====
pip install --upgrade pip

# ===== requirements.txt 처리 =====
if [ ! -f "${REQ_FILE}" ]; then
  touch ${REQ_FILE}
fi

# requirements.txt가 비어있지 않으면 설치
if [ -s "${REQ_FILE}" ]; then
  pip install -r ${REQ_FILE}
fi

# ===== app.py 준비 =====
if [ ! -f "${APP_FILE}" ]; then
  touch ${APP_FILE}
fi

# ===== 완료 =====
echo "Python 테스트 환경 준비 완료"
echo "경로: ${PROJECT_DIR}"
echo "가상환경: ${PROJECT_DIR}/${VENV_DIR}"
echo "대상 파일: ${APP_FILE}"

