#!/bin/sh
### BEGIN INIT INFO
# Provides:          my-start
# Required-Start:    $all
# Required-Stop:     
# Default-Start:     2 3 4 5
# Default-Stop:      0 1 6
# Short-Description: My Custom Boot Script
### END INIT INFO

case "$1" in
    start)
        # 1. 화면에 진행 상황 표시 (선택 사항)
        echo "Starting WiFi Configuration..." > /dev/console

        # 2. 여기에 실제 명령어를 넣으세요!
        # 예: 와이파이 인터페이스 올리기
        # /sbin/ifconfig wlan0 up
        
        # 예: 특정 프로그램 실행 (뒤에 &를 붙여야 부팅이 멈추지 않고 계속 진행됩니다)
        # /usr/bin/my_custom_app & 

        # 3. 아까 확인했던 로그 기록도 남겨두면 나중에 편합니다.
        echo "Success at $(date)" > /tmp/wifi_success.log
        ;;
    stop)
        # 종료할 때 처리할 내용 (없으면 비워둬도 됨)
        ;;
esac

exit 0
