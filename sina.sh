set -x; mkdir -p s; P=io.github.iksiriazam
adb shell cmd connectivity airplane-mode enable || { adb shell svc wifi disable; adb shell svc data disable; }
adb install iksiri-azam.apk; adb logcat -c
S(){ sleep ${2:-3}; adb exec-out screencap -p > s/$1.png; }
D(){ adb shell uiautomator dump /sdcard/u.xml >/dev/null; adb shell cat /sdcard/u.xml > s/$1.xml; }
adb shell am start -W -n $P/.Ana; S 1 15; D 1
W=$(adb shell wm size | grep -oE '[0-9]+x[0-9]+' | tail -1); X=$((${W%x*}/2)); Y=$((${W#*x}/2))
python3 tap.py 'RU'; sleep 2; python3 tap.py 'Лист|Листья|Leaf'; S 2 3
python3 tap.py 'Start|Başla|Начать'; S 3 3
for i in 1 2 3 4; do adb shell input tap $X $Y; sleep 1; done; S 4 2
adb shell input keyevent 4; S 5 3; D 5
adb shell am force-stop $P; adb shell am start -W -n $P/.Ana; S 6 10; D 6
adb shell settings put system accelerometer_rotation 0; adb shell settings put system user_rotation 1; S 7 5; adb shell settings put system user_rotation 0; sleep 3
adb shell input keyevent 4; sleep 3; adb shell dumpsys activity activities | grep -m1 -E 'ResumedActivity' > s/son.txt
adb logcat -d | grep -E 'CONSOLE|FATAL|AndroidRuntime|iksiriazam.*(crash|died)' > s/log.txt; adb shell dumpsys package $P | grep -E 'versionName|targetSdk|permission' > s/paket.txt; adb shell dumpsys webviewupdate | grep Current >> s/paket.txt; true
