from functools import lru_cache

@lru_cache(None)
def trees(n):
    if not n:
        return (None,)
    return tuple((l,r) for i in range(n) for l in trees(i) for r in trees(n-1-i))

@lru_cache(None)
def addresses(t):
    return () if t is None else ('',)+tuple(
        str(side)+x for side in (0,1) for x in addresses(t[side]))

def occurs(t, pat):
    v=addresses(t)
    for r in v:
        am=(r+'0',) if pat=='B' else tuple(x for x in v if x.startswith(r+'0'))
        cm=(r+'1',) if pat=='A' else tuple(x for x in v if x.startswith(r+'1'))
        if any(a in v and any(x.startswith(a+'1') for x in v) for a in am) and            any(c in v and any(x.startswith(c+'1') for x in v) for c in cm):
            return True
    return False

@lru_cache(None)
def typ(t):
    if t is None: return 0
    if t[1] is not None: return 2
    return int(typ(t[0])>0)

@lru_cache(None)
def swap(t, pat):
    if t is None: return None
    l,r=t
    pair=(2,1) if pat=='A' else (1,2)
    if (typ(l),typ(r))==pair:
        l,r=r,l
    return swap(l,pat),swap(r,pat)

def rights(t):
    return sum(a.endswith('1') for a in addresses(t))

total=0
counts=[]
for n in range(12):
    av={'A':0,'B':0}
    for t in trees(n):
        total+=1
        for pat,opp in [('A','B'),('B','A')]:
            if not occurs(t,pat):
                av[pat]+=1
                s=swap(t,pat)
                assert not occurs(s,opp) and swap(s,opp)==t
                assert rights(s)==rights(t) and typ(s)==typ(t)
                assert len(addresses(s))==n
    assert av['A']==av['B']
    counts.append(av['A'])
assert counts==[1,1,2,5,14,41,123,375,1158,3615,11393,36209]
print(total, 'trees checked; avoider counts:', counts)
