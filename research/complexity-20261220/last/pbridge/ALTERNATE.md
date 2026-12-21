# A two-query test of a candidate state and the exact first failure of the alternating guard

**Proposed with one finite exhaustion.** Use the ordinary positive shortcut $T(2x)=x$, $T(2x+1)=3x+2$, with $Q_t$ counting odd departures in the first $t$ steps. The oracle $G(X)$ says whether $X$ has strictly descended by its own binary length. This is about checking the exact output of a computation, even a computation with arbitrary intermediate behavior. It leaves open the P-hardness of both prediction and descent.

Given positive $x,y$, unary $t\ge1$ and $0\le q\le t$, put
$$
                 B=y-3^q x/2^t .
$$
Check $(Q_t(x),T^t x)=(q,y)$ by the following number of deterministic ordinary $G$ queries, all asked simultaneously, with AND postprocessing. The arithmetic is uniform $\mathrm{TC}^0$ as in [Records](../../oracle/RECORDS.md).

* If $B<1$, one query suffices. If $B<3^{26}-2^{26}$, **two** suffice. These bounds impose no condition on earlier powers of growth or the size of $x$ or $y$.
* Two suffice also on the promise $q-Q_t(x)\le25$, with no restriction on $B$. For unrestricted input with $B\ge1$, at most $1+\lceil\ell(\lfloor B\rfloor)/25\rceil$ suffice, where $\ell$ denotes binary length.
* The alternating test used in the second bullet **fails at discrepancy 26**, even with a single positive input and an arbitrarily long alternating continuation. This is a sharp limit for that test at shift zero. It is not a lower bound against other reductions.

The two-query result uses one ordinary length-deadline first-descent query to reject underestimates and one to disambiguate. The counterexample exhibits a spurious match even when both thresholds are converted into exact zero tests without numerical loss.

## 1. Exact implementation of a suffix test

Use rationals of odd denominator with parity by reduction modulo two for auxiliary calculations. One query will check a marker $v$ that reaches zero with $h$ odd steps. Use either $v=0,h=0$ or
$$
            v_i=2^i(1-(4/3)^m),\qquad h=m,\qquad
            m=10(t+\ell(x)+\ell(y)+1).
$$
Here $0\le i\le\ell(y)$. Indeed $1-(4/3)^m$ has $m$ copies of the word $10$ and then zero, by direct substitution. Write $Q=Q_t(x)$, $Y=T^t x$ and $d=q-Q$.

The exact statement implemented by the query is
$$
       D=d+h\ge0,\qquad
       W=Y+(v-y)/3^d\ \text{reaches zero in at most }D\text{ odd steps}.
                                                                    \tag{1}
$$
Here are the parameter details extending [Records §§1–2](../../oracle/RECORDS.md). Set $N=10(m+t+\ell(x)+\ell(y)+1)$ and choose $100N^2\le a\le100N^2+4$ with $b=\ell(3^a)$ and $7/10\le H=3^a/2^b\le19/20$ by the rotation there. Set $r=a-q-h$, $L=b-r-t$. Take $1\le u\le 2^t$ such that $3^r u\equiv x+1\bmod 2^t$. Use
$$
 X=2^r(u+2^t K)-1,\quad J=(3^r u-1-x)/2^t+3^r K,\quad
       y+3^q J\equiv v\bmod2^L,\qquad 2^L\le K<2^{L+1}.
$$
The congruence has one solution since its slope is odd. This $X$ has $b+1$ bits and first takes $r$ odd steps, arriving at $x+2^tJ$, then copies the $t$ steps from $x$. These stages stay above the launch since $(3/2)^r2^{-t}>1$. At the suffix start its residue is that of $W$ through $L$ bits. After $j\le L+1$ suffix steps with $p$ odd departures the multiplier from $X$ is $H\,2^{L-j}3^{p-D}$. A strict drop requires $p\le D$ and $j\ge L-2D-1$.

For $D\ge0$ the integer numerator $Z=3^D W$ has $|Z|<2^N$ since $Y\le 2^t x$, and $D<N$. As long as the odd budget holds, update $Z$ by halving when even, or replacing it by $(Z+3^{D-p-1})/2$ at the next odd step, where $p$ counts previous ones. Its magnitude after $N+1$ steps is at most $3^D$ and stays so. A nonzero such numerator cannot sustain $2N+1$ consecutive even steps. Thus any prefix of at least $L-2D-1$ steps within budget forces a zero by then, since $L>40N^2$ and there are at most $N$ odds. This argument uses at most $L$ copied parities even for a last-step drop. Conversely (1) guarantees at most $D$ odds through $L$ suffix steps. If there had been no drop by then, the actual ratio to the start would be at most $H(1+1/(3X))^b<1$, a contradiction. This proves (1).

## 2. The ambiguity left by zero

Prefilter negative $B$ or $q>0$ with $3\mid y$ as false, and check $q=0$ directly by $2^t y=x$. These tests are necessary since an odd step gives a unit at three, and all further steps preserve that property. A true pair passes all markers by (1).

Use $v=0$. A false pair passing this test has $d>0$ because a nonzero integer cannot reach zero. With $\delta=y-3^dY$ it satisfies
$$
    0<\delta\le B,\qquad
    \delta=\sum_{j=1}^d 2^{a_j}3^{d-j},\qquad
                        0\le a_1<\cdots<a_d.                       \tag{2}
$$
In fact $W=-\delta/3^d$ has reduced denominator $3^d$, hence uses exactly $d$ odds before reaching zero. Its word gives (2) by the affine formula, and $Y\ge3^Qx/2^t$ gives the upper bound. In particular $\delta\ge3^d-2^d$. Conversely (2) suffices for this zero test, since an integer endpoint of the affine formula on an odd-denominator input forces each intervening parity. A wrong branch creates a power of two in the denominator which can never cancel.

## 3. What could fool an alternating marker?

First consider shift zero. For $d\ge1$ and $\delta$ as in (2), put
$$
       z=(1-\delta)/3^d,\qquad
       W=z-2^{2m}3^{-m-d}.
$$
The first $2m$ departures coincide. If the test passes, write $p=Q_{2m}(z)\le m+d$. Then
$$
             T^{2m}W=T^{2m}z-3^{p-m-d}\le0 .                     \tag{3}
$$
Positive states cannot hit zero. If $T^{2m}z$ is negative then every earlier state of $z$ is negative and the upper bound on its magnitude is
$$
                  |T^{2m}z|\le(\delta-1)(3/4)^m<3^{-d}.
$$
This contradicts the denominator. If $T^{2m}z=0$, the count $p$ is at most $d$, since after $d$ odds it is integral and a nonzero integer cannot reach zero. In this case (3) is $-1/3^e$ with $e\ge m$, whose next iterate is positive. Hence $T^{2m}z>0$. It cannot have $p<d$ by the lower bound $3^{p-d}$ on its positive magnitude, compared with (3). It must therefore be a positive integer. Equation (3) forces
$$
                     T^{2m}z=1,\qquad p=m+d.                      \tag{4}
$$

The positive crossing of a **negative rational** is essential. It can occur before all denominator factors have been consumed. To classify it, let $j$ be the date just after the $d$th odd step of $z$. Its state $a$ is a positive integer as otherwise it could never reach 1. Let $w$ be the first $j$ bits and $C_w$ their affine numerator as in (2). Then
$$
   2^j a=1-\delta+C_w,\qquad
    1\le a\le \lfloor(3/2)^d\rfloor,\qquad j>d.                     \tag{5}
$$
The bound follows from $C_w\le 2^{j-d}(3^d-2^d)$ by placing all ones last. If $j=d$, the right side is at most one, impossible. Write $\Delta(a)$ for twice the odd count minus elapsed time on the walk from $a$ to its first visit to 1, only when that visit exists. Every later return to 1 adds zero excess. From (4) the remaining $2m-j$ steps have exactly $m$ odd departures. Therefore
$$
                             \Delta(a)=j .                         \tag{6}
$$
Conversely any data satisfying (2), (5)–(6) with a word $w$ ending in a one and of weight $d$ give a spurious match for all sufficiently large $m$. The denominator argument forces the word. Equation (6) allows filling to time $2m$ by entire laps at 1, giving (4), and then (3) gives zero.

## 4. Finite boundary and unrestricted queries

[The checker](check_alternate.py) exhausts (5)–(6) for $d\le25$. It iterates every positive candidate $a\le\lfloor(3/2)^d\rfloor$ to 1 with a finite cap and a hard failure if any does not arrive. For $j=\Delta(a)>d$ enumerate the words ending odd, from the highest position downward. If the sum with all outstanding ones in the highest remaining places is below $2^j a+3^d-2^d-1$, prune that subtree by (2) and (5). At a leaf test (2) by repeatedly taking the least surviving binary place for the next term. There are no matches. At $d=26$ one has
$$
 j=32,\quad a=35497,\quad C_w=162675118045760,\quad
                    \delta=10216663939649 .
$$
Use $x=2^{26},t=q=26,y=3^{26}+\delta$. Its actual pair is $(0,1)$ and both unshifted probes accept. The checker also tests two **ordinary** launches with the same markers, using the shorter ascent search starting at $N$ instead of $100N^2$. For this explicit false match one only needs the forward calculation giving a drop, with no converse length bound.

The first example can of course be discarded separately by testing $q=t$. Even the ordinary minimum and maximum intercept bounds at fixed weight need not remove this obstruction. For $s=100$, choose $1\le u\le 2^{d+2}$ with $3^s u\equiv1\bmod 2^{d+2}$, and put
$$
 x=2^s u-1,\quad t=s+d+2,\quad q=s+d,\quad
 Y=(3^s u-1)/2^{d+2},\quad y=3^d Y+\delta .
$$
There are $s$ odds then $d+2$ halvings. The same $d,\delta$ give the same false matches. Here
$$
 B=\delta+\tfrac14(3/2)^d((3/2)^s-1)
$$
lies strictly between $((3/2)^q-1)/4$ and $(3/2)^q-1$. The example concerns the specified probes alone.

Finally suppose the last one in (2) is at $s=a_d$. Set $i=25\lfloor s/25\rfloor$. The marker $v_i$ leaves the first $i$ bits of $-\delta/3^d$ unchanged. If they consume $d-e$ ones, the remaining $e$ satisfy $1\le e\le25$. At date $i$ the marker arm is precisely
$$
                  (1-\delta'-(4/3)^m)/3^e ,
$$
where $\delta'$ has the form (2) on the remaining positions shifted down by $i$. Its remaining odd budget is $m+e$ and $\delta'\le\delta\le y$. Thus §3 with $d=e$ rules out acceptance. Since $2^s\le\delta\le B$, testing all multiples of 25 below $\ell(\lfloor B\rfloor)$ suffices. This gives the claimed unrestricted AND. For $d\le25$ use just shift zero regardless of the position $s$.

The first unresolved transfer is a single query working at arbitrary discrepancy and offset. The example blocks one proposed way to combine the tests. The enumeration addresses the verifier only, with no simulation of a general Boolean circuit by ordinary Collatz.
