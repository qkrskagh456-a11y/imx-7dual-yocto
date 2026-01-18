#!/bin/bash

# 1. 기본 경로 설정
PROJECT_ROOT="/home/namoss/imx-yocto-bsp"
DEPLOY_DIR="$PROJECT_ROOT/build/tmp/deploy/images/imx7dsabresd"
TARGET_DIR="/media/sf_sharefolder/output"

# 2. 빌드 환경 진입
cd "$PROJECT_ROOT" || { echo "프로젝트 디렉토리를 찾을 수 없습니다."; exit 1; }
source setup-environment build/

# 3. 비트베이크 빌드 실행
echo "빌드를 시작합니다: core-image-minimal..."
bitbake core-image-minimal

# 4. 빌드 성공 시 파일 복사
if [ $? -eq 0 ]; then
    echo "빌드 성공! 파일을 복사합니다..."

    # 목적지 디렉토리가 없으면 생성
    mkdir -p "$TARGET_DIR"

    # 이미지 파일 복사
    cp -vp "$DEPLOY_DIR/core-image-minimal-imx7dsabresd.wic.zst" "$TARGET_DIR/"
    
    # U-Boot 파일 복사 (추가된 부분)
    cp -vp "$DEPLOY_DIR/u-boot-imx7dsabresd.imx-sd" "$TARGET_DIR/"

    echo "모든 파일이 $TARGET_DIR 로 복사되었습니다."
else
    echo "빌드 중 오류가 발생하여 복사를 진행하지 않습니다."
    exit 1
fi
