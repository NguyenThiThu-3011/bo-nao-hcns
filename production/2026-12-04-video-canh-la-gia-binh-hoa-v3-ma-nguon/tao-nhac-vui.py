import numpy as np, wave
SR=44100; BPM=120; beat=60/BPM; DUR=22.0
N=int(SR*DUR); mix=np.zeros((N,2))
rng=np.random.default_rng(7)
def f(m): return 440*2**((m-69)/12)
def add(sig,t,pan=0.5,g=1.0):
    i=int(t*SR)
    if i>=N: return
    j=min(N,i+len(sig)); s=sig[:j-i]*g
    mix[i:j,0]+=s*(1-pan); mix[i:j,1]+=s*pan
def pluck(m,dur=1.6):
    fr=f(m); p=int(SR/fr); n=int(SR*dur)
    buf=rng.uniform(-1,1,p); out=np.zeros(n)
    for k in range(n):
        out[k]=buf[k%p]; buf[k%p]=0.5*(buf[k%p]+buf[(k+1)%p])*0.996
    return out*np.exp(-np.linspace(0,3,n))
def pad(ms,dur):
    n=int(SR*dur); t=np.arange(n)/SR; s=np.zeros(n)
    for m in ms:
        for d in (-0.08,0.08):
            s+=np.sin(2*np.pi*f(m)*(1+d/100)*t)
    env=np.minimum(1,t/0.8)*np.minimum(1,(dur-t)/0.8)
    return s*env/len(ms)/2
def kick():
    n=int(SR*0.35); t=np.arange(n)/SR
    return np.sin(2*np.pi*(50+70*np.exp(-t*25))*t)*np.exp(-t*12)
def shaker():
    n=int(SR*0.08); return rng.uniform(-1,1,n)*np.exp(-np.linspace(0,8,n))
def clap():
    n=int(SR*0.18); env=np.zeros(n)
    for o in (0,0.01,0.02): i=int(o*SR); env[i:]+=np.exp(-np.linspace(0,30,n-i))
    return rng.uniform(-1,1,n)*env*0.5
def bell(m):
    n=int(SR*2.5); t=np.arange(n)/SR
    return (np.sin(2*np.pi*f(m)*t)+0.4*np.sin(2*np.pi*f(m)*2.76*t))*np.exp(-t*2.2)
# chords D - Bm - G - A, 1 bar (4 beats) each
prog=[[62,66,69],[61,64,69],[62,66,71],[62,67,71]]
bass=[38,45,35,43]
bar=4*beat; nbars=int(DUR/bar)+1
for b in range(nbars):
    t0=b*bar; c=prog[b%4]
    add(pad(c,bar+0.6),t0,0.5,0.22)
    add(pluck(bass[b%4]+12,2.0),t0,0.5,0.35)
    for e in range(8):
        add(pluck(bass[b%4]+12+(12 if e%2 else 0),0.4),t0+e*beat/2,0.5,0.22)
    for q in range(4):
        add(kick(),t0+q*beat,0.5,0.45)
        if q%2==1: add(clap(),t0+q*beat,0.5,0.32)
        add(shaker(),t0+q*beat+beat/2,0.65,0.14)
    for e in range(16):
        add(shaker(),t0+e*beat/4,0.35,0.035)
# pentatonic melody (D E F# A B), gentle
mel=[(74,0),(78,0.5),(81,1),(78,1.5),(83,2),(81,2.5),(78,3),
     (76,4),(78,4.5),(81,5),(76,5.5),(74,6),(76,6.75),(78,7.5),
     (74,8),(78,8.5),(81,9),(83,9.5),(86,10),(83,10.5),(81,11),
     (83,12),(81,12.5),(78,13),(76,13.5),(78,14),(74,15)]
for b in range(0,nbars,4):
    for m,pos in mel:
        t=b*bar+pos*beat
        if t<DUR-1.5: add(pluck(m,0.9),t,0.35+0.3*rng.random(),0.55); add(bell(m+12)*0.15,t,0.6,0.6)
add(bell(86),0.05,0.6,0.25); add(bell(81),0.35,0.4,0.2)
# simple reverb-ish echo
d=int(SR*beat*0.75)
for k in range(1,4):
    mix[d*k:]+=mix[:-d*k]*(0.12/k)
t=np.arange(N)/SR
mix*=np.minimum(1,(DUR-t)/2.5)[:,None]*np.minimum(1,t/0.05)[:,None]
mix/=np.max(np.abs(mix))*1.12
w=wave.open('/tmp/claude-0/s/523158638110/scratchpad/music/nhac-vui.wav','wb')
w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR)
w.writeframes((mix*32767).astype('<i2').tobytes()); w.close()
print('ok')
