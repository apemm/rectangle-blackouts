# Iterating a projection cutoff can reach the whole width scale

13 December 2026

The [modulus concentration theorem](owner_modulus_concentration.md) bounds one enlargement of a set of columns. Here I show why its conclusion for a fixed number of rounds cannot simply be extended to arbitrary iteration. The example uses a legal bi-infinite singleton word, a quadratic cut with no exceptional rows, and \(o(h)\) disagreements with a single time phase in every block of length \(O(h^2)\).

## Which rule fails

Use \(Q(n)=\binom n2\bmod 2\) for both the cut and the phase. Take a specified sublist \(S\) of the word in an interval of length \(O(h^2)\). From a set \(K\) of columns, use only ordered pairs \(A=(i,u),B=(i+r,u+s)\) of \(S\) with both columns in \(K\). Count a row \(y\) at \(v\) if
\[
 \begin{gathered}
       |v-i|\ge h^{1.99},\quad rs\ne0,\quad
       r(v-i)+s(y-u)=0,\quad 1\le y,y+s\le h,\\
                Q(y)=Q(v),\qquad Q(y+s)\ne Q(v+r).
 \end{gathered}                                                \tag{1}
\]
These are the distant owner bans against the proposed pure phase. Adjoin to \(K\) each column with at least \(h^{1-\eta}\) distinct such rows. One may also adjoin its radius-\(h\) neighborhood. For the version without neighborhoods, continue to test columns outside \(S\), using only \(S\) for the sources.

**Proposition.** Fix \(0<\delta<.01\). At arbitrarily large heights there are examples with \(|S|=o(h)\) for which \(K\) starts as an interval of length \(O(h^{2-\delta})\). After iteration, even without neighborhoods, \(K\) contains \(\gg h\) columns mutually separated by more than \(h\). With neighborhoods its length is \(\gg h^2\). This holds for any fixed \(0<\eta<\delta\), and also for \(\eta=(\log\log h)^{-1/2}\) at sufficiently large \(h\). In the latter case the threshold is \(h^{1-o(1)}\).

The [last section](#using-the-original-colors-at-both-columns) proves the same growth with the actual old colors at both columns. For now (1) uses the proposed phase at the missing corner, even if the old letter there is marked. It does not require that every newly adjoined site be compatible with that phase as an old letter. It does not test for fewer than \(h^{1-b}\) **surviving** rows as in [the local color test](component_color_test.md). The distinction is substantial here.

## The word

Take arbitrarily large primes \(p\equiv1\bmod4\) and put
\[
    N=101,\quad h=Np+1,\quad T_0=h^{1-\delta},\quad
    H=h^{1-\eta/2},\quad c=10^{-3}.
\]
Such primes are unbounded by taking odd prime divisors of \(4(p_1\cdots p_k)^2+1\). The cut is balanced since \(h\equiv2\bmod4\), and the extreme rows have opposite colors. Fix an integer \(M>100N^2\) with \(M\equiv2\bmod4\).

Call \(t\in\mathbb Z\) active if its residue modulo \(p\) is represented by a multiple \(t_*\) of \(M\) in \([T_0/4,cH/20]\). The representative is unique and these active indices, including across periods, are at least \(M\) apart. Put \(R_t=\lfloor cH/t_*\rfloor\). At every active \(t\), for \(0\le j\le R_t\), specify
\[
       (tp+4j,Y_0),\qquad (tp+4j+1,Y_1),
                 \quad Y_0=1+50p,\quad Y_1=1+51p .
\]
All offsets are less than \(p\) for large \(p\), so each column residue modulo \(p\) has at most one possible specified height. At every other column within horizontal distance \(10N^2p\) of a specified point **in its own residue modulo \(p\)** use the farther extreme from that point, at vertical distance \(51p\). Elsewhere use the extreme of color \(Q(x)\).

Thus in one column residue modulo \(p^2\) either all letters have the same specified height or they are all extreme. The choices between extremes need not be periodic modulo \(p^2\). In any interval of length \(O(h^2)\) there are \(O_N(1)\) copies of the list of indices modulo \(p\), with constants also depending on the interval factor. The number of specified letters per copy is \(O(H\log h)=o(h)\) by the harmonic sum. Each changes the filler rule at \(O_N(1)\) additional columns. This proves the disagreement bound.

## Legality with all remote owners

I check the singleton tests as in [the two-sided example](owner_two_sided_example.md). All heights are \(1\bmod p\).

**Tilted triples.** At the turn the product of the horizontal changes is divisible by \(p^2\). If one change is divisible by \(p^2\), its leg joins equal heights or opposite extremes. The former is untilted, and in the latter case the other nonhorizontal leg sends the fourth corner out of the strip. Otherwise both changes are divisible by \(p\). Each has absolute value at most \(N^2p\), since the product is at most \(N^2p^2\). The three columns are in one residue modulo \(p\), within \(2N^2p\) of each other. Either only extremes occur or there is a single specified point and both other points use the farther extreme. Nonzero vertical changes at the turn must then have the same sign and magnitude at least \(51p\). The fourth corner is again outside. This excludes hidden rectangles, tilted owner triples and six-point comparisons.

**Vertical rivals.** An extreme endpoint rules out a vertical alternative inside the strip. A chord joining the two specified levels has vertical difference \(p\) and positive horizontal length \(d\) prime to \(p\). An integral length \(l\le Np\) would require \((l-d)(l+d)=p^2\), impossible since one factor must be divisible by \(p^2\) and both are smaller. Equal specified heights at horizontal distance at most \(Np\) belong to one active \(t\), so their gap is divisible by four. A vertical alternative has endpoints differing by this gap, hence of equal \(Q\)-color.

**Mixed comparisons.** For a private side \(AB\) and a private diameter \(CD\) let
\[
             U=B-A,\qquad V=D-C,\qquad J=C+D-A-B .
\]
We would need \(|U|=|V|\), \(U\cdot J=0\), \(J\ne0\), \(V\ne\pm U\), with both components of \(J\) even and \(U_x,V_x\ne0\).

If \(p\nmid U_x\), orient \(V\) so that \(U_x\equiv V_x\bmod p\). Equality of norms gives \(p^2\mid U_x-V_x\), since \(U_x+V_x\) is prime to \(p\). Perpendicularity gives \(p^2\mid J_x\) since \(p\) divides \(U_y,J_y\). Hence \(A,C\) match in column modulo \(p^2\), as do \(B,D\). Each matched pair has equal heights or two opposite extremes. Since \(Np\) is odd and \(J_y\) even, either both pairs have equal heights or both switch extremes. In the first case \(V_y=U_y\), then \(V_x=U_x\), giving parallel chords. In the other case \(V_y=-U_y\), again \(V_x=U_x\). Zero vertical change gives parallel chords. Otherwise both chords span the extremes and \(J_y=0\), forcing \(J_x=0\).

Suppose \(p\mid U_x\). Write \(U=p(a,u), V=p(b,w)\), possible by the norm equality. Each chord stays in one column residue modulo \(p\). If \(|u|\ne |w|\), then \(0<|(a-b)(a+b)|\le N^2\), so \(|a|,|b|\le N^2\). From \(aJ_x+uJ_y=0\) we get \(p\mid J_x\) and \(|J_x|\le2N^2p\). Both chord residues agree modulo \(p\), as \(p\) is odd. All four points are within \(3N^2p\) horizontally, by taking sums and differences. With only extremes the unequal magnitudes are \(0,N\). With a specified point there is only one and the other three heights are the farther extreme, giving \(0,51\). Both contradict \(u\equiv w\bmod2\), which follows from \(J_y\) even.

If \(|u|=|w|\), zero gives parallel chords and \(N\) gives equal midpoint heights, so \(J_y=J_x=0\) in the latter case. Otherwise the magnitude is 50 or 51. Each chord joins a specified point to an extreme. In particular \(p\nmid a\), as a horizontal change divisible by \(p^2\) preserves specified status. Thus \(p\mid J_x\) and the two chords are in the same residue modulo \(p\). There is only one possible specified height there. The magnitude determines the extreme uniquely. The midpoint heights are equal, again impossible.

This verifies all the tests. No randomness or assumption of typical behavior was used.

## Growth with just the new columns

Use the specified points in \([0,p^2)\) as \(S\). Start with \(K=[0,(\lceil T_0\rceil+1)p]\) in that interval. For each positive even integer \(T\le ch/100\), consider the two target columns
\[
        Tp+4j,\quad Tp+4j+1,\qquad 0\le j\le\lfloor cH/T\rfloor .
\]
For \(T\le T_0\) these lie in the initial interval for large \(h\), since \(4cH+1<p\). In particular all active source columns up to that index are included.

For \(T_0<T\le ch/100\) put \(U_*=\max(T_0,T h^{-\eta/2})\). Take multiples \(t\) of \(M\) in \([U_*/4,U_*/3]\), restricting to \(t\equiv2\bmod4\) for the first target and \(t\equiv0\bmod4\) for the second. Both choices give \(\gg_M U_*\) indices. They are active since \(U_*\le cH/100\) for large \(h\). For \(1\le k\le\lfloor cH/U_*\rfloor\) we have \(j+k\le R_t\). In each case take the first point of the ordered pair at the same offset as the target but at index \(t\), and the second at the other level with index \(j+k\) in that same group. This gives
\[
\begin{array}{c|ccc}
 v&r&s& y\\ \hline
 Tp+4j&4k+1&p&Y_0-(4k+1)(T-t)\\
 Tp+4j+1&4k-1&-p&Y_1+(4k-1)(T-t).
\end{array}
\]
Both projected rows stay in the strip since \((4k+1)T\le4ch+T\) and the initial levels are central. The horizontal translation \(p(T-t)\gg h^{2-\delta}\) passes the cutoff. In fact it passes \(h^{2-d}\) for any fixed \(d>\delta\).

At both target offsets \(Q(v)=Q(v+r)=T/2\bmod2\), because \(p\equiv1\bmod4\) and \(T\) is even. We have \(Q(Y_0)=1,Q(Y_1)=0\). Translation by an even integer \(z\) changes \(Q\) by \(z/2\bmod2\). Both projected heights change by the same even integer from the two source heights. Its half has parity \((T-t)/2\). The choices of \(t\bmod4\) therefore give precisely (1).

There are \(\gg_M H\) choices counted with multiplicity. Each positive product \((4k\pm1)(T-t)\) determines both indices up to its divisor count. The maximum divisor count through \(O(h)\) is \(\exp(O(\log h/\log\log h))\). For instance, for primes above \(\sqrt{\log h}\) bound each exponent factor \(b+1\) by \(2^b\) and use the total exponent bound \(O(\log h/\log\log h)\). The smaller primes contribute at most \((1+O(\log h))^{\sqrt{\log h}}\). Hence there are more than \(h^{1-\eta}\) distinct rows for either choice of \(\eta\).

If all indicated target columns up to index \(R\ge T_0\) are in \(K\), the sources needed through \(\min(R h^{\eta/2},ch/100)\) have indices \(t\le R\) and are already in \(K\). This proves the induction with real bounds \(R\) on integer indices. After \(O(1+\delta/\eta)\) rounds every indicated target is included. The columns \(Tp\) with \(T\) even have spacing \(2p<h\) and span \(\gg h^2\). A fixed positive fraction may be taken at spacing greater than \(h\). With neighborhoods the whole intervening interval is covered.

## Using the original colors at both columns

There is a version of the same example for which the conclusion also holds with both time bits \(Q(v),Q(v+r)\) in (1) replaced by the original singleton colors \(\Gamma_v,\Gamma_{v+r}\). I give the modifications because a partner which is itself specified can otherwise make the projection harmless.

Keep the specified points exactly as before. At each canonical active \(T\) in \([T_0/4,cH/20]\) put \(K_T=cH/T\ge20\). For all integers \(l\) with
\[
                  1.2K_T\le l\le 2.4K_T
\]
use the extreme of color 1 at \(Tp+4l+1\) and the extreme of color 0 at \(Tp+4l\). These are default filler sites. They are beyond the specified offsets at \(T\), their offsets are less than \(p\), and any other active index is at least \(M>10N^2\) steps away. Thus the rule for the farther extreme is unchanged. This modifies \(O(H\log h)\) sites. The legality proof allowed either extreme at every default filler site. In particular one need not repeat these modifications at translates by \(p^2\), since only the specified status and height need this periodicity. The pure-phase assertion is unchanged.

For the original-color test we need intermediate targets only at active \(T\). Use
\[
                  U_*=\max(T_0,T h^{-\eta/4})
\]
in the induction. For active \(T>T_0\) use multiples of \(M\) with \(t\equiv T\bmod4\) in \([U_*/4,U_*/3]\), now for both offsets. Take
\[
                  1.2K_T\le k\le1.4K_T .
\]
There are \(\gg K_T\) choices even allowing for rounding. Then \(1.2K_T\le j+k\le2.4K_T\), and \(j+k\le R_t\) because \(t\le T/3\). The two rows in the table are translated by multiples of four, as \(4\mid T-t\). In the first line their colors are 1 and 0. The actual target has color 1 and the modified partner has color 1 as well. In the second line the rows have colors 0 and 1 while both columns have color 0. Both lines give genuine bans at the original colors. The translation has magnitude at most \((5.6K_T+1)T<h/10\).

At each target this gives at least a constant times
\[
              U_* K_T \ \gg\ H h^{-\eta/4}=h^{1-3\eta/4}
\]
pairs. The same divisor estimate gives more than \(h^{1-\eta}\) distinct bans, also for the stated varying \(\eta\). Iterating with growth factor \(h^{\eta/4}\) therefore includes every specified point in the working interval.

Finally take all even \(T\) in \([ch/200,ch/100]\), at \(j=0\). Since \(H=o(h)\), all these columns and their translated partners are far from any active group, including those of neighboring periods. Their actual colors agree with the pure phase. Use the original pure-phase calculation, with its original \(U_*\), \(k\) and choice of \(t\bmod4\). The needed specified points have just been included. This gives the same separated count and quadratic width with neighborhoods.

The argument applies to a rule testing too many **lost** rows. Even the final number of source points is \(o(h)\). Requiring a fixed positive fraction of all rows to be lost is a different condition. I do not obtain a missing label in a leading component.

## Finite check

The [arithmetic check](check_owner_growth.py) uses a prime with a short order certificate. It checks 306 projections in both directions, including the choice of actual filler colors for the intermediate and final targets. The index ranges use rescaled parameters to give nonempty samples at this prime. This is a check of the integer identities and endpoint cases only. The growth and the legality of the infinite word are proved above.
