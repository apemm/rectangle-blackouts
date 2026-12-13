# Mixed comparisons at the excursion, by parity and projection

12 December 2026

Use the [three-copy excursion](excursion_three.md), including both the parity of \(v+Y\) and the prescribed lift of \(v-Y\bmod8\). In particular \(H\asymp h^{1/100}\) and \(A\asymp h^{0.56}\). Call the part in columns \(0,\ldots,A-1\) the initial descent. A regular deterministic point has \(x+y\equiv A\bmod2\). Only the middle point at each turn is extra, and its parity is opposite to that of a regular point.

The following cases of a mixed comparison have total load \(O(H^{-1+o(1)})\) per random site.

* Three of the four private points are random.
* Two are random, both on one chord.
* Two are random, one on each chord, and both deterministic points are **after** the initial descent.

The first and last cases are impossible. The unary case and the crossed case with exactly one deterministic point on the initial descent are separate. This leaves the crossed case with both deterministic points on that descent.

## Geometry

Write \(U\) for the vector of the private side and \(V\) for that of the private diameter. Let \(J\) be the sum of the endpoints of \(V\) minus the sum of the endpoints of \(U\). Thus
\[
       |U|=|V|,\qquad U\cdot J=0,\qquad J\ne0,\qquad V\ne\pm U.
\]
The actual common chord is the side translated by \(J/2\), so \(J\) has even coordinates and \(U,V\) agree in each coordinate modulo two. The two diameter endpoints project strictly between the side endpoints since their midpoint projects to the side midpoint and \(|U\cdot V|<|U|^2\).

I use the coordinates \(S=x+y,\ T=x-y\), which preserve perpendicularity and scale both lengths equally. The deterministic points form a chain in these coordinates. Every deterministic column \(x\ge A\) has \(S,T\ge A-1\), and a point of the initial descent with \(x\ge A-o(A)\) has both coordinates at least \(A-o(A)\). Random points have \(S,T\le H\).

## Three random points

If both diameter endpoints are random, the common chord has midpoint height at most \(H\), so \(|U_y|\le 2H\). The unique deterministic side endpoint is therefore at height at most \(3H\), in a column at least \(A-3H\). Then \(|U_x|\gg A\) and \(|J_y|=O(H)\), so \(|J_x|=O(H^2/A)<1\). This forces \(J_x=0\), then \(U_y=0\). Since \(|V_y|\le H\), equality of lengths implies \(\big||U_x|-|V_x|\big|=O(H^2/A)<1\), giving parallel chords.

Otherwise the random side ends at the later point \((r,Y)\) with \(r<0\), and its vector is \((d,\delta)\), \(d>0,\ |\delta|\le H\). Write \((x,B)\) for the deterministic diameter endpoint. Projection gives
\[
              d(x-r)\le H|B-Y|\le H(d+2H),
\]
using \(|V|\le d+H\). Thus \(x=O(H^2)\), \(B=A-O(H^2)\), \(d\gg A\), and \(|J_x|\ll HA/d\ll H\). From the midpoint formula, the horizontal diameter length is \(d+2(x-r)-J_x\ge d-O(H)\). Equality of lengths now gives \(A^2\ll Hd\), hence \(|J_x|\ll H^2/A<1\). Again the side would be horizontal, impossible by projection of the deterministic point.

## Two random points on one chord

The deterministic endpoints have the same parity of \(x+y\) by the even coordinate sum of the support. They cannot both be extra if their horizontal distance is \(o(h)\), since those positions are separated by \(h+1\).

First consider a deterministic chord contained in one regular unit-slope branch. Write its absolute horizontal length as \(u\), and orient the random chord as \((d,\delta)\) with \(d>0\). Then
\[
       d^2+\delta^2=2u^2,\qquad
       m=(d+\delta)/2,\qquad n=(d-\delta)/2,\qquad m^2+n^2=u^2 .
\]
If \(d\) is odd, then \(u,\delta\) are odd and \(d-\delta\equiv4\bmod8\) by the lift at opposite column parities. Thus \(n\equiv2\bmod4\) and \(m\) is odd, impossible modulo eight.

For even \(d\) all of \(u,m,n\) are even, using \(4\mid d-\delta\). In \(S,T\) the two midpoint displacements are odd. Indeed each random coordinate has parity opposite to \(A\), each regular deterministic coordinate has parity \(A\), and the two half-vectors are \((m,n)\) and either \((0,\pm u)\) or \((\pm u,0)\). If the deterministic chord is the side, perpendicularity cannot hold because its one nonzero coordinate would multiply an odd displacement. If the random chord is the side, then \(m,n\) are both nonzero and must have equal 2-adic valuation. Dividing that power of two out of \(m^2+n^2=u^2\) gives an impossibility modulo four.

It remains to justify the reduction to a single branch and count the exceptions.

If both diameter endpoints are random, \(|U_y|\le2H\). The horizontal difference between chord endpoint sums has absolute value at least \(|U_x|\), so \(|U_x|^2\le4Hh\) by perpendicularity. Thus \(|U_x|=o(A)\). Unless both deterministic points lie on the initial descent, they have both \(S,T\) coordinates larger than those of all random points. The deterministic side is comparable in those coordinates, which contradicts strict projection. The initial descent case is covered above.

If both side endpoints are random, again put \(U=(d,\delta)\), \(d>0\). The same argument gives \(d^2\le 2Hh\), hence \(|V_x|=o(A)\). Both diameter endpoints are regular. Unless both lie on the initial descent, their \(S,T\) coordinates are larger than those of both side endpoints. In this case \(d\ge|\delta|\) would give a comparable side, contradicting strict projection. So \(d<|\delta|\le H\), \(|V|<2H\). Different branches can occur only on opposite sides of one turn. At a valley the diameter heights are \(O(H)\), hence \(|J_x|\ll H^2\), impossible.

At the peak centered at \(X_i=A+h+1+iP\), \(P=2(h+1)\), write the two regular positions as \(X_i-l,X_i+r\) with \(l,r\ge1\). Fix a column \(v\) of either required random point. Then
\[
       d(X_i-v)+\delta h=O(H^2),\qquad
       2(l^2+r^2)=d^2+\delta^2 .
\]
The ratio \(d/(-\delta)\) is within \(O(H^2/h)\) of \(h/(X_i-v)\), so at most one reduced ratio is possible at \(i\). Also \(d\ll H/(i+1)\). Summation over \(i\) gives \(O(H\log H)\) choices of \(i,d,\delta\). There are \(h^{o(1)}\) choices of \(l,r\) by the sum of two squares bound. For each orientation the equation \(U\cdot J=0\) fixes the height at \(v\), since \(\delta\ne0\). Multiplying by \(O(H^{-2})\) gives the claimed load.

## One random point per chord, both deterministic points after the initial descent

Orient both chords from random to deterministic. Write \(U=(u,p)\), \(V=(u',p')\), \(D=(d,s)\) for the displacement from the random side endpoint to the random diameter endpoint, and \(E=(e,t)\) for the corresponding displacement at the deterministic endpoints. Thus
\[
 J=D+E,\quad Z=V-U=E-D,\quad z=|Z|>0,\qquad
            4U\cdot D=z^2,\quad 4U\cdot E=-z^2 .                 \tag{1}
\]
Here \(|s|\le H\), \(|t|\le |e|\) and the chord slopes satisfy
\[
  u-|p|\ge A-O(H),\qquad u'-|p'|\ge A-O(H).
\]
These follow from \(x\ge A\) and \(a(x)\le x-A+1\) on the deterministic part in question. In particular (1) forces \(e<0\).

Set \(l=-e\), \(c=\max(|p|/u,|p'|/u')<1\). Perpendicularity gives
\[
               d=l-(p/u)(s+t)\ge l-c(l+H).
\]
Equality of lengths gives
\[
        |l+d|=|u-u'|=\frac{|p+p'|}{u+u'}|t-s|\le c(l+H).
\]
Together these show \(l\le c(l+H)\) and \(|d|+z=O(l+H)\). If \(l\le H^4\), then
\[
      |\det(D,Z)|\le
       \frac{|D|\,|U\cdot Z|+|Z|\,|U\cdot D|}{|U|}
                 \ll H^{12}/A<1 .
\]
The determinant vanishes. But \(U\cdot Z=-z^2/2\) and \(U\cdot D=z^2/4\), so \(D=-Z/2\), forcing \(J=0\).

Suppose now \(l>H^4\). Then \(1-c\le H/l\), so the chord attaining \(c\) has horizontal length \(u_0\ll h\) and \(l\ll Hu_0/A\). Since \(|u-u'|=O(l)\), we have \(u\asymp u_0\), \(l\ll Hu/A\), and
\[
       z^2/u\ll H^2 h/A^2=o(1).
\]
The two signed slopes differ by \(O(l/u)=O(H/A)\), and the one of absolute value \(c\) is positive since both vertical changes are bounded below by \(-H\). Thus \(1-p/u=O(H/l+H/A)=o(1/H)\). It follows from (1) that
\[
          d+s=\frac{z^2}{4u}+(1-p/u)s=o(1),
\]
so \(d+s=0\). Now \(J_x=d-l<0\) and \(J_x+J_y=t-l\le0\). Since \(u>p>0\), this gives \(U\cdot J=(u-p)J_x+p(J_x+J_y)<0\), the last contradiction.
