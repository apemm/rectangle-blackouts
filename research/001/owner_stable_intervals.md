# A stable set of retained columns for a family of projections

13 December 2026

Consider the distant owner projections (1) of [the concentration theorem](owner_modulus_concentration.md). I give hypotheses under which an arbitrary number of rounds of enlargement is harmless. There are no restrictions on how the colors vary, on the signs of the projections, or on forced colors. I bound distinct projected rows **before** testing colors. The two arithmetic restrictions concern the moduli and the first heights of the larger groups. They have not been proved for general leading components.

## Statement

Fix \(0<\delta<.01\). Work on an interval of length \(O(h^2)\), with margins, and take at most \(h(\log h)^6\) points \(S\) with distinct columns in it. For an ordered pair from \(S\) with first point \((i,u)\), horizontal and vertical changes \(r,s\ne0\), put \(q=|s|/\gcd(|r|,|s|)\). As before, a projected row satisfies
\[
                  r(v-i)+s(y-u)=0,\qquad |v-i|\ge c h^{1.99},
                  \qquad y,y+s\in[1,h]\cap\mathbb Z ,
\]
with \(c>0\) fixed. Group all pairs capable of such a projection by \((q,i\bmod q)\). A group is large at size \(h^{.95}\). Put
\[
                    \epsilon=10^{-6},\qquad P=(\log h)^\epsilon .
\]
Suppose there are at most \(P\) distinct moduli among the large groups. In each large group suppose there are at most \(P\) different first heights \(u\). The number of different first residues at the same modulus is unrestricted.

**Theorem.** Start with any set \(K_0\) contained in intervals of length at least \(h\) and total length at most \(h^{2-\delta}\). There is a set \(K\supseteq K_0\) of length \(O(h^{2-\delta/4})\), a union of intervals of length at least \(h\), such that the following rule cannot leave \(K\).

* Count at a column \(v\) the distinct rows projected by pairs whose two source columns are already retained.
* If the count reaches \(h/P\), retain the column and its radius-\(h\) neighborhood.

More strongly, every \(v\) with at least \(h/P\) projected rows from the whole of \(S\) restricted to \(K\) has its radius-\(h\) neighborhood in \(K\). The same conclusion follows with any subset of the projections, including the incompatible ones for a changing color prescription. This result deals only with this operation on a fixed old list. It does not impose the other tests of a replacement proof.

## A rectangular multiplication estimate

I include the argument for the weak logarithmic saving needed here. Put \(L=\log\log h\). Let \(A,B\) be positive integers with \(AB\le 10h\) and \(\min(A,B)\ge\exp((\log h)^{.8})\). Then
\[
        \#\{ab:1\le a\le A,\ 1\le b\le B\}
                    \ll h\exp(-.00005 L).                       \tag{1}
\]
Set \(z=\exp(\sqrt{\log h})\). Choose an initial set of primes up to \(z\) whose reciprocal sum \(\mu\) lies in \([L/3,L/3+1]\). This is possible since the product of \((1-1/p)^{-1}\) for \(p\le z\) dominates \(\sum_{m\le z}1/m\). Taking logarithms, the terms of order two and higher in \(1/p\) have bounded sum, giving a reciprocal sum at least \(L/2-O(1)\).

Let \(\omega(m)\) count the chosen primes dividing \(m\), and \(k=\lfloor\mu/10^4\rfloor\). For uniform \(m\in[1,X]\), \(X=A,B,AB\), compare the \(2k\)-th moment of \(\omega-\mu\) with that of a sum of independent centered Bernoulli variables of parameters \(1/p\). Each ordered prime tuple has error at most \(2^{2k}/X\) on expanding the centered product, since the product of distinct primes in any subtuple divides \(m\) with probability within \(1/X\) of its reciprocal. The total error is at most \((2z)^{2k}/X=o(\exp(-L))\), by the lower bound on \(X\).

For the independent sum \(Z\), with \(t=.01\) we have
\[
         \mathbb E e^{\pm tZ}\le \exp(\mu t^2),\qquad
         \mathbb E Z^{2k}\le 2 (2k)!t^{-2k}\exp(\mu t^2).
\]
The first inequality uses \(e^{\pm t}-1\mp t\le t^2\), and the second follows from the even exponential series. Thus
\[
    \Pr(|\omega(m)-\mu|>\mu/8)
       \le 2\left(\frac{16k}{t\mu}\right)^{2k}\exp(\mu t^2)
             +o(e^{-L})\ll e^{-.00005 L}.
\]
Indeed the base is at most \(.16\), and \(2\log(.16)/10^4+.0001<-.00026\).

For independent uniform \(a,b\) in the two input intervals,
\[
        \mathbb E 2^{\omega(\gcd(a,b))}
                 \le\prod_p(1+p^{-2})=O(1)
\]
by summing over squarefree products of the chosen primes. Outside a fraction \(O(e^{-.00005L})\) of the pairs, both inputs have at least \(7\mu/8\) chosen prime divisors and at most \(\mu/8\) are common. Then \(\omega(ab)\ge13\mu/8\). The same moment estimate at \(X=AB\) bounds the number of possible outputs this large in prime count. Adding one output for each excluded input pair proves (1).

## Two small exceptional sets

We use estimates on all pairs of the original \(S\), once and for all.

1. At most \(O(h^{.02})\) columns have at least \(h/(10P)\) projections from groups of size below \(h^{.95}\). This is the first Cauchy estimate in [the concentration proof](owner_modulus_concentration.md#finding-a-progression-containing-the-target), with \(N\le h^{1.01+o(1)}\), pairwise overlap at most \(h^{.95+o(1)}\), and threshold \(h/(10P)\).
2. At most \(O(h^{.06})\) columns have as many as \(h/(10P)\) repeated projections when counted by second point. More precisely, at \(v\) count the excess over one for each second point admitting any projection. For a fixed second point, two different first columns \(i,i'\) are at distance \(O(h^{.01})\). The number of targets shared by the two sources is at most \(1+O(h^2\gcd(q,q')/(qq'))\) when the residues are compatible, and then \(\gcd(q,q')\mid i-i'\). Since \(q,q'\gg h^{.99}\) this is \(O(h^{.03})\). There are \(O(h^{.02})\) pairs of first columns per second point. The total excess over all targets is therefore at most \(h^{1.05+o(1)}\), proving the assertion.

## Choosing a distance scale

Choose \(\alpha\in[\delta/4,\delta/2]\) at distance at least \(\delta/(10P)\) from all the numbers \(1-\log_h q\) for moduli of large groups. The excluded length is at most \(\delta/5\). Put
\[
                 D=h^{2-\alpha},\qquad D_-=D/(\log h)^{20}.
\]
Include in \(K\) the original interval cover, the radius-\(h\) neighborhoods of the two exceptional sets, and the radius-\(h\) neighborhoods of every \(v\) having at least \(h/(10P)\) points of \(S\) within distance \(2D_-\). This last union has length \(O(D_- P(\log h)^6)\), by selecting disjoint intervals of radius \(2D_-\) and covering the union by constant enlargements. Thus
\[
           |K|\ll h^{2-\delta}+h^{1.06}+D P/(\log h)^{14}.
                                                               \tag{2}
\]
All these choices precede the restriction to old points in \(K\).

Consider a \(v\) whose radius-\(h\) neighborhood is not contained in \(K\). For distances \(|v-i|<D_-\) the second point is within distance \(2D_-\). By the second exceptional set and the last inclusion in \(K\) these projections number less than \(2h/(10P)\). Over the remaining distances the small groups cost at most \(h/(10P)\). At any one target each remaining modulus has just one eligible first residue, so at most \(P^2\) pairs \((q,u)\) need be considered.

For \(|v-i|\ge D\), fix a modulus. There are \(O(|K|/q)\) possible first points by thickness. A first point contributes at most \(O(hq/D)\) distinct rows, since
\[
            |y-u|=\frac{|r|}{\gcd(|r|,|s|)}
                               \frac{|v-i|}{q}.
\]
Both factors are positive integers. Thus all large groups together contribute \(O(hP|K|/D)=o(h/P)\) by (2). This uses the actual height of each first point and needs no sum over heights.

For \(D_-\le |v-i|<D\), split into \(O(1+L)\) ranges \(D'\le |v-i|<2D'\) with \(D_-\le D'\le D\). For each \((q,u)\) the absolute displacement from \(u\) is a product in a box with bounds
\[
                    A=\lfloor hq/D'\rfloor,\qquad
                    B=\lfloor 2D'/q\rfloor .
\]
Their product is at most \(2h\). A modulus with \(1-\log_h q>\alpha\) has \(h q\le D h^{-\delta/(10P)}<D_-\) and contributes nothing. Otherwise \(A\ge\lfloor h^{\delta/(10P)}\rfloor\), while \(B\ge\lfloor 2D_-/h\rfloor\). Both satisfy the size condition of (1). Allowing both signs and summing over the dyadic ranges and the height choices gives
\[
                    O\big(h(1+L)P^2 e^{-.00005 L}\big)=o(h/P).
\]
Thus \(v\) cannot reach the threshold. This proves stability by monotonicity.

The [growth example](owner_projection_growth.md) has a single vertical step for its principal pairs and two source heights. The saving needed to prevent growth depends on where the cutoff is placed. A condition testing the loss of a fixed fraction of the rows falls within the present theorem. Even \(h^{1-1/\sqrt{\log\log h}}\) lost rows can behave differently.
