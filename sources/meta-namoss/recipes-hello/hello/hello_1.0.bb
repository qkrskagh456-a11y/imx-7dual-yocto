SUMMARY = "Namoss Hello World Application"
SECTION = "examples"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

# 가져올 소스 파일 (files 폴더에 있는 hello.c를 참조함)
SRC_URI = "file://hello.c"

# 작업 디렉토리 설정
S = "${WORKDIR}"

# 컴파일 단계: $CC(크로스 컴파일러)를 사용하여 실행파일 생성
do_compile() {
    ${CC} hello.c ${LDFLAGS} -o hello
}

# 설치 단계: 타겟 보드의 /usr/bin 폴더에 실행파일 복사
do_install() {
    install -d ${D}${bindir}
    install -m 0755 hello ${D}${bindir}
}
