from math import cos, sin, pi
from itertools import product
subtitle='Mixed tree-pattern avoidance'
title='Swapping the two children'
formula='A change of type (2,1) to (1,2)'
alt='Compare the two roots. Each has two children. One child has a right child; the other has a right edge deeper down. Swapping these two subtrees preserves all three right edges.'
notes=['Compare the two roots. Each has two children.', 'One child has a right child; the other has a', 'right edge deeper down. Swapping these two', 'subtrees preserves all three right edges.']
lines=[]
dots=[]
labels=[]
for side in (-1,1):
    root=(.82*side,0,1.)
    l=(root[0]-.31,-.19,.36)
    r=(root[0]+.31,.19,.36)
    for a,b in [(root,l),(root,r)]:lines.append(('curve',[a,b]))
    A,B=(l,r) if side==-1 else (r,l)
    ar=(A[0]+.15,A[1]+.18,-.24)
    bl=(B[0]-.22,B[1]-.18,-.24)
    br=(bl[0]+.15,bl[1]+.18,-.83)
    for a,b in [(A,ar),(B,bl),(bl,br)]:lines.append(('tangent',[a,b]))
    for v in [root,l,r,ar,bl,br]:dots.append(('open',v))
