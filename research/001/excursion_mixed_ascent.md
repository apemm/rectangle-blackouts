# Mixed comparisons meeting the initial ascent

12 December 2026

Take \(H\asymp h^{1/100}\) and \(h^{1/4}\le A\le 2h^{1/4}\). The random letters are at negative columns \(X\) with rows \(2\le Y\le H\), and \(X+Y\) has parity opposite to \(A\). Begin the deterministic sequence at column zero with the ascent \(y=A+x\), through \(y=h\). Follow with descents to row one and ascents to row \(h\), repeating every turning height three times. The first middle peak is at \(x=h-A+1\). The sawtooth continues beyond reach of the random points. Every regular point, meaning every deterministic point other than middle copies, has \(x+y\equiv A\bmod2\).

**Proposition.** The following mixed comparisons are impossible.

1. One private point is random and the other three are deterministic.
2. One endpoint of each private chord is random and at least one deterministic endpoint is on the initial ascent, through its first peak copy.

In particular arbitrary exceptional-row exclusions from the random alphabets are permitted. The range of starts does not require further exclusions.

Write \(U\) for the private side vector and \(V\) for the private diameter vector. Their lengths agree, \(V\ne\pm U\), and the difference of the two sums of endpoints is nonzero and perpendicular to \(U\). The shared points are obtained by translating the private side to the diameter midpoint. Both must be in the board, so the sum of all four private points is even in both coordinates. This last condition will identify when a middle copy is required.

Use coordinates \(p=x+y,\ q=x-y\), a similarity. The deterministic points form a chain. Their original \(p\) is at least \(A\), and their original \(q\) is at least \(-A\). Any deterministic point after the initial ascent has original \(p\) at least \(2h-A+1\). In the proof we use a random point \((X,Y)\) as origin unless stated otherwise. In these translated coordinates every deterministic point satisfies
\[
                  p\ge A-H,\qquad q\ge-A,\qquad q\le p+2H .
\]
A point \((c,-d)\) with negative second coordinate satisfies \(0<d\le A\) and \(c-d=2(x-X)>0\). Whenever we show \(c=O(A)\), this point lies on the initial ascent.

## One random point, on the side

The other side endpoint is \(B=(u,v)\). Call the diameter endpoints \(C,D\) in column order. Their projections on the side lie strictly between its endpoints by equality of norms and exclusion of parallel vectors. Moreover
\[
                  (C-B)\cdot(D-B)>0 ,
\]
since this product is the squared distance between the two chord midpoints. Thus \(B\) cannot be between \(C,D\) in the chain. An odd number of the three deterministic points are middle copies by the parity condition.

Suppose first that \(B\) comes last. Write \(B-D=(a,b)\), \(D-C=(r,s)\) with nonnegative components. We have \(r<u\), so \(s>|v|\), whence \(C=(c,-d)\) with \(d>0\). Then \(r=u-a-c,\ s=v+d-b\), giving \(b<d\). Perpendicularity and equality of lengths become
\[
 \begin{split}
   u(c-a)&=v(d+b),\\
   2u(c+a)-2v(d-b)&=(c+a)^2+(d-b)^2.
 \end{split}                                                     \tag{1}
\]
If \(v\le0\), then \(a\ge c\), so \(s^2=v^2+(u-r)(u+r)\ge(c+a)^2\), impossible since \(s\le d<c\). Hence \(v>0,\ a<c\). Equations (1) imply
\[
                 4u(ad+bc)=((c+a)^2+(d-b)^2)(d+b).             \tag{2}
\]
We have \(v\le u+2H\), giving \(c-a\le 3A\). If \(c>20A\) then \(a>0.85c\). As \(ad+bc\ge a(d+b)\), (2) gives \(u\le(4c^2+A^2)/(4a)<1.2c\), contrary to \(u\ge c+a\). Thus \(C\) is on the initial ascent. Exactly one of \(B,D\) is a middle copy, making \(a,b\) positive odd integers. Also \(u\gg h\) as \(B\) comes last. But (2) now gives \(u=O(A^2)\), since \(ad+bc\ge d+b\). This is impossible.

Suppose \(B\) comes first. The strict projection of \(C\) implies \(B=(c,-d)\), \(d>0\). Put \((p_*,q_*)=C+D-B\), so
\[
                c p_*=d q_*,\qquad
                p_*\ge p_D\ge c,\qquad q_*\le 2p_*+4H+d .
\]
Consequently \(c=O(A)\) and \(B\) is on the initial ascent. Now one diameter endpoint is a middle copy, hence \(p_D\gg h\). The diameter length is \(O(A)\), so its endpoints are within \(O(A)\) of that extremum. It cannot be a peak. Indeed \(c(p_D-c)<d(q_D+d)\) by strict projection, so \(D\) is lower than \(B\), which has height \(O(A)\). Thus both diameter heights are \(O(A)\), and \(q_*-p_*=O(A)\). It follows that
\[
                       0<c-d=\frac{d(q_*-p_*)}{p_*}
                                     =O(A^2/h)<1 ,
\]
an integer contradiction.

## One random point, on the diameter

Write \(B_1,B_2\) for the side endpoints in column order and \(D\) for the other diameter endpoint. By projection of the random point, \(B_1=(c,-d)\) with \(d>0\). The point \(D\) must be between \(B_1,B_2\) by projection and the chain condition. Write \(B_2-B_1=(u,v)\) and \(B_2-D=(a,b)\), with nonnegative entries. The equations are
\[
       u(c+a)=v(d-b),\qquad
       u^2+v^2=(c+u-a)^2+(v-d-b)^2.                           \tag{3}
\]
Thus \(v>0,\ b\le d,\ u<v\). Also \(v-u\le c+d+2H\), by the bound on the coordinates of \(B_2\). If \(c>20A\), then \(u\le v A/c\), hence \(v<1.2c,\ u<1.2A\). But \(u^2\ge c^2-4vA\) by (3) and \(a\le u\), impossible. Therefore \(B_1\) is on the initial ascent. Exactly one of \(D,B_2\) is a middle copy, so \(a,b\) are positive odd and \(v>u\gg h\).

For completeness, (3) gives
\[
 \begin{split}
   4u(ad+bc)&=((c-a)^2+(d+b)^2)(d-b),\\
   4v(ad+bc)&=((c-a)^2+(d+b)^2)(c+a).
 \end{split}
\]
If \(a\ge 2c\) the first would imply \(4a^2d\le(a^2+4c^2)d\), impossible. Thus \(a<2c\) and the second gives \(v=O(A^2)\) using \(ad+bc\ge c\), again impossible.

## Two random points on different chords

Let the random side endpoint be \((X,Y)\) and the random diameter endpoint \((X+d,Y+s)\) in the original coordinates. Then \(|s|\le H\), and in translated coordinates the latter point is
\[
                 Q=(2m,2n)=(d+s,d-s)
\]
with \(m,n\) integers by parity. Orient both vectors from random to deterministic. If the deterministic side endpoint is \(U\) and the deterministic diameter endpoint \(U+R\), then
\[
       V=U+R-Q,\quad U\cdot(R+Q)=0,\quad
                      |R-Q|^2=4U\cdot Q=-4U\cdot R>0 .         \tag{4}
\]
The translated common point at the random end is \((R+Q)/2\).

### Both deterministic points on the initial ascent

Write \(U=(a,b)=(2x+A-X-Y,-A-X+Y)\), where \(x\) is the deterministic side column, and write the other deterministic column as \(x-l\), so \(R=(-2l,0)\). From (4),
\[
              a(l-m)=bn,\qquad 2al=n^2+(l+m)^2>0 .             \tag{5}
\]
The common height \(Y+(s-l)/2\) is positive, so \(1\le l\le 2H\). Since \(a\ge A-H\) and \(m=n+s\), we get \(|n|\gg\sqrt A\gg H^3\). The first equation gives \(n\mid a(l-s)\), and the second gives
\[
                       n\mid(l+s)^2(l-s).
\]
The integer on the right is \(O(H^3)\), so \(l=\pm s\). If \(l=s\), (5) gives \(a+b=0\), contrary to \(a+b=2(x-X)>0\). If \(l=-s\), then \(al=n^2\) and \((a+b)n=2al\). Hence \(x-X=n>0\), whereas \(d=2n-l>n\). The other random column is then positive, impossible.

### One deterministic point beyond the initial ascent

Denote the point on the initial ascent by \((a,b)\) as in (5), and the later point by \((a+e,b+f)\). Both \(e,f\ge1\) since the first middle peak already increases both coordinates relative to the first peak copy.

If the side ends on the initial ascent, \(U=(a,b)\), \(R=(e,f)\). Then \(ae+bf<0\), so \(b=-b_0<0,\ b_0\le A\), \(a>b_0\), and \(e<f\). Positivity of the common height \(Y+(s+(e-f)/2)/2\) gives \(f-e\le4H\). Thus
\[
              2(x-X)e=(a-b_0)e<b_0(f-e)\le 4AH .
\]
In particular \(a=O(AH)\), \(e\gg h\) since \(a+e\gg h\), and \(x-X=O(AH)\). But (4) gives
\[
                |R-Q|^2=4(b_0f-ae)\le 16AH .
\]
Hence \(d\ge e-O(H+\sqrt{AH})\gg h\), contradicting \(X+d<0\).

Finally let the side end at the later point. Put
\[
               U=(u,v)=(a+e,b+f),\qquad R=(-e,-f).
\]
Here \(u\gg h\) and
\[
     u(d+s-e)+v(d-s-f)=0,\qquad V=(a-d-s,b-d+s).
\]
The first component of \(V\) is positive and the second exceeds \(-A\) by the unshifted coordinates of the initial ascent and the random point.

If \(v\le 3A\) then \(-X,|b|,f=O(A)\) and \(d\le -X\). Also \(d\ge-O(A)\), since a larger negative magnitude gives \(|d+s-e|\ge |d|/2\), whereas \(|v(d-s-f)|=O(A|d|)\) would contradict \(u\gg h\). Both second components are \(O(A)\), so the positive first components must agree by equality of norms and \(A^2=o(h)\). The second components must then be negatives. This forces \(d+s=-e,\ d-s=2b+f\), giving \(ue=vb=O(A^2)\), impossible.

If \(v>3A\), either \(V_p>u\) or \(V_q>v\), since \(V_p>0,\ V_q>-A\), the norms agree and \(V\ne U\). In the first case \(d+s<-e\) and perpendicularity forces \(d-s>f\). In the second \(d-s<-f\) and \(d+s>e\). In either case \(|d|\le H,\ e,f\le 2H\). By (4), both \(U\cdot R\) and \(U\cdot Q\) are \(O(H^2)\). Projecting onto \(U\) gives
\[
           |\det(R,Q)|\le
           \frac{|R|\,|U\cdot Q|+|Q|\,|U\cdot R|}{|U|}
                              \ll H^3/h<1 .
\]
The determinant is integral, so it vanishes. Equation (4) now forces \(R=-Q\), contradicting the nonzero displacement of the midpoints. This finishes the proof.
