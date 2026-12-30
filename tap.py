import re,subprocess as p,sys
A=lambda *a:p.run(['adb',*a],capture_output=True,text=True).stdout
A('shell','uiautomator','dump','/sdcard/u.xml');s=A('shell','cat','/sdcard/u.xml')
for n in re.findall(r'<node[^>]*>',s):
    if re.search(r'(?:text|content-desc)="(?:%s)'%sys.argv[1],n):
        a=list(map(int,re.findall(r'\d+',re.search(r'bounds="([^"]*)',n)[1])));print(sys.argv[1],a);A('shell','input','tap',str((a[0]+a[2])//2),str((a[1]+a[3])//2));break
else:print('TAPILMADI',sys.argv[1])
