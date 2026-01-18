SUMMARY = "Custom boot time startup script"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

# 1. 소스 파일명 확인
SRC_URI = "file://wifi-startup.sh"

inherit update-rc.d

INITSCRIPT_NAME = "wifi-startup.sh"
INITSCRIPT_PARAMS = "defaults 99"

do_install() {
    # 이미지 내의 /etc/init.d 폴더 생성
    install -d ${D}${sysconfdir}/init.d
    
    # 2. 여기서 WORKDIR에 있는 파일을 복사할 때 이름이 정확해야 합니다.
    install -m 0755 ${WORKDIR}/wifi-startup.sh ${D}${sysconfdir}/init.d/wifi-startup.sh
}

FILES:${PN} += "${sysconfdir}/init.d/wifi-startup.sh"