"""Compare the independent boundary search with the crop enumeration."""
from pathlib import Path
from hashlib import sha256
import re
import sys
masks=set()
vis=ct=0
data=Path(sys.argv[1]).read_text(encoding="utf-8-sig").splitlines()
assert len(data)==127
for i,line in enumerate(data,1):
    m=re.fullmatch(r"(\d+) solutions=(\d+) visits=(\d+) boards=([A-F0-9,]*)",line)
    assert int(m[1])==i
    vis+=int(m[3])
    raw=[int(w,16) for w in m[4].split(',') if w]
    assert int(m[2])==len(raw)
    ct+=len(raw)
    for x in raw:
        assert x.bit_count()==18 and x.bit_length()<=70
        cols=[x>>(7*j)&127 for j in range(10)]
        assert cols[0]==i
        for seq in (cols,[int(f'{y:07b}'[::-1],2) for y in cols]):
            masks.update((bytes(seq),bytes(seq[::-1])))
print('Raw masks, visits, labeled masks',ct,vis,len(masks))
assert (ct,vis,len(masks))==(2250,9695478252,8630)
d=sha256(b"".join(sorted(masks))).hexdigest()
print(d)
assert d=="dedfd3c84d9eb14bd93f9a41e426a21749c6301b5502fcc9ce61942b2c573df3"
