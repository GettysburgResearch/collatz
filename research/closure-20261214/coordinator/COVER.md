# Uniform length of the neighborhoods of all first-hit corrections

**Alternative argument for a theorem already in PR 229.** The closed set of real marks at a positive odd target has neighborhoods of order $1/\sqrt{\log(1/r)}$ as $r\downarrow0$ when the target is a trit unit. The upper bound is uniform in the target after dividing the real intercept by the target, and includes first hits at **all** depths. No estimate on how long ordinary first hits take is assumed.

[PR 229, SHARP](https://github.com/GettysburgResearch/collatz/blob/46657d97a124a06125db19a9890f46edc367a3a3/research/pursuit-20261211/arithmetic/SHARP.md) already establishes this order and an upper bound uniform over arbitrary stopping sets. Its bounding method uses a comparison of parity against a joint trit and grade, together with a separate large-drop argument. [PR 230, COVER](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/COVER.md) obtains a localized estimate using surviving labels, and contains the reference to SHARP that identified this overlap after this argument was written. We keep the proof here to give the group-maxima estimate (2) directly from the pair bound and elementary counting. [The finite check](cover_check.py) exercises the group, replacement and path identities.

Two parts of the argument remove losses. Grouping short prefixes with the same exact grade and endpoint makes the small terms of a logarithmic telescope summable with no depth factor. At the poles, a separate argument along a single path uses typical binary digits at just those sources that carry a large term. This permits a fixed cap instead of a cap growing with the precision.

## Setting and sources

Use $T(x)=x/2$ on evens, $(3x+1)/2$ on odds, $Q_n(x)$ the number of odd departures in the first $n$ shortcuts, and $S$ the next-odd map. Throughout this note logarithms are base two. For a positive odd integer $a$, take all positive odd $x$ reaching $a$, stopped at their first visit. If the visit takes $n$ odd steps and $t$ shortcuts, set
$$
 A=3^n2^{-t},\qquad h=A/a,\qquad R=1-hx .
$$
Include the empty visit. Let $K_a$ be the closure of these $R$ in $[0,1]$ and $V_r(K)$ its open $r$-neighborhood on the real line. For $0<r<1/4$ we obtain
$$
              |V_r(K_a)|\ \ll\ (\log(1/r))^{-1/2}                  \tag{1}
$$
with an absolute constant. Under the separate joint atom input in [BLOCKS](BLOCKS.md), for fixed $3\nmid a$ the reverse bound holds with a positive constant depending on $a$. If $3\mid a$, then $K_a=\{0\}$. By simple-path packing, $R\le1-c_*$ for an absolute $c_*>0$. Consequently the same upper bound applies to $-\log(1-R)$ and its reduction modulo one.

The shape of the telescope, adjacent merging and interval containment are due to [Weaver, paper 175, §§2–4](https://rstation.ai/problems/collatz/papers/175). For context, [PR 226, (3)](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/PRODUCTS_ON_TWO_FIXED_RAYS_REQUIRE_CLOCK_SEPARATION.md) obtains an upper bound with numerator $1+\log(2N)+\log(2J)$ for depths bounded by $N$ and $J=\log(1/r)$. Qualitative closed-set nullity, including earlier repository credit, is discussed in [PR 221](https://github.com/GettysburgResearch/collatz/blob/eaa4ecb79f44e35d3258530e13f746b5cce1d2f6/research/astra-nine-hour-resolution-20261128/arithmetic/CLOSED_NULL_CORRECTION_SETS.md). The only imported inequality in the upper bound below is the pair estimate of Leen as reproduced in [PR 242, PAIR](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/PAIR.md).

## 1. Large seed intervals at all depths

For $Q\ge2$, $L\ge1$, let $U_n(L,Q)$ be the union of
$$
                  [R,R+Lh]\cap[0,1]
$$
over all first-hit words of odd depth $n$ with $x\le Q$. We claim that for some absolute $\theta>0$,
$$
             \sum_{n\ge1}|U_n(L,Q)|
                  \ll L^{1-\theta}\sqrt{\log(2Q)}.                \tag{2}
$$
The saving in $L$ will be important even if $Q$ is much larger than $L$.

For a point of this union at fixed $n$, choose a covering word with least $t$. Divide these representatives by source octave $X\le x<2X$, $X=2^b$. Bounded $b$ cost $O(1)$ in total, because each source has at most one first visit. For large $b$ put
$$
      m=\lfloor b/3\rfloor,\qquad
      d=\min(\lfloor\log L\rfloor,\lfloor m/2\rfloor).
$$
At most $2^{m+1}$ possible sources hit $a$ before time $m$ by inverse branching. Their contribution in this octave is $O(2^m\min(1,L/X))$. Consider the other representatives, with $t\ge m$.

**Grouping.** For the first $d$ shortcuts, group integers with the same count $q$ and the same terminal integer. Let $x^*$ be the largest in the group of $x$, allowing arbitrary signed integers with the shortcut rule. The group is finite. All its members are within $2^d$ of one another, since the offset divided by slope is a sum of distinct powers of two with coefficients at most $1/3$. Its maxima form a union of residue classes modulo $2^d$, of density
$$
  \ll 2^{-c d}\quad\text{for some }c>0.                             \tag{3}
$$
Indeed raising the input by $2^d$ preserves $q$ and raises the output by $3^q$. For each pair $(q,y\bmod3^q)$ admitting an input, every parity word realizing that pair supplies one input at each exact output in the class, since translating the input by $2^d$ changes the output by $3^q$. The largest input chooses a single word, independent of the lift. Thus there are at most $\sum_q\min\{\binom dq,3^q\}$ maximal classes. Below $q\le3d/5$ sum a geometric series. Above that cutoff use $\sum_q 2^q\binom dq=3^d$. Both resulting bases are below 2. When $d=0$ take $x^*=x$.

In particular $x\le x^*$ and $D=x^*+1-x\le2^d\le L$, using the integer width bound. For a given $x^*$ at this octave, all representatives reaching $a$ at or after $m$ have the same $n,t$ since they coincide from time $d$ with equal counts. Their intervals together cost $\ll\min(1,L/X)$.

We want to strip powers of two from a nearby integer. If $x^*$ is even, use $v=x^*$, for which $1\le v-x\le L$ since $x$ is odd. Otherwise use $v=x^*+1$. Discard maxima for which either $x^*$ or $x^*+1$ hits $a$ strictly before $m$ at cost $O(2^m\min(1,L/X))$. If $x^*$ and $v$ synchronize in both state and count by time $m$, then $v$ first hits $a$ at time $t$ with count $n$. Put $e=v_2(v)\ge1$. The odd source $v/2^e$ has the same odd count, clock $t-e$, and is at most $x$ since $v-x\le2^d\le X$. Its new interval before clipping is
$$
       [R-h(v-x), R+h(2^e L-(v-x))],
$$
which covers the old one. This contradicts the chosen minimality. Thus a remaining maximum is odd and the pair $x^*,x^*+1$ fails to synchronize by $m$.
**The two savings multiply.** With a uniform binary input $z$, condition on its first $d$ low bits. For $z,z+1$ after $d$ steps, orient by lower count. Write the states as $W,3^s W+E$, where $s$ is the count difference, $0\le s\le d$. The low-count state $W$ still has fair unread bits since its slope in the remaining input is odd. The pair estimate gives conditional probability of failure by $m$ at most
$$
                 C(1+d+\sqrt{|E|/3^s})/\sqrt m .
$$
One may continue the input by uniform bits since the event depends only on its first $m$ bits. If the pair has already met, the failure probability is zero. The variables $|E|/3^s$ have uniformly bounded moments of order $3/4$. Indeed this absolute value is at most the sum of the two offsets and the lower-count slope, by subtracting the two affine equations and using the initial difference one. For either input the slope has moment of order $p=3/4$ equal to $\xi^d$ where $\xi=(1+3^p)/2^{1+p}<1$. For its offset, expansion over suffixes and subadditivity bound that moment by $2^{-p}\sum_{i\ge0}\xi^i$. Neither estimate uses independence of the two words.

The maximal-class event in (3) is determined by the conditioning bits. Hölder's inequality with exponents $3/2,3$ applied to the square root times its indicator now gives an unconditional probability
$$
                \ll 2^{-c' d}/\sqrt m
$$
for maximality and failure together, for an absolute $c'>0$. We count maxima in $[X,3X)$, a union of full periods modulo $2^m$. Adding the early hits, their total interval cost for this octave is
$$
 \ll (2^m+X2^{-c'd}/\sqrt m)\min(1,L/X)
 \ll \min(L,X)^{1-\theta}/\sqrt b
$$
for sufficiently small $\theta>0$. Summing over $b\le\log Q$ proves (2). All the estimates used the first visit convention, so no constant depends on a period or on the size of $a$.

## 2. The telescope with a fixed cap

Read the odd first-hit path backwards from $a$, with successive states $X_0=a,X_1,\ldots,X_n=x$, gaps $e_i=v_2(3X_i+1)$ and associated $R_i,h_i$ as above. Thus
$$
             R_0=0,\qquad R_i-R_{i-1}=h_i/3,\qquad
             c_*/X_i\le h_i\le 1/X_i .                           \tag{4}
$$
The last bounds follow since $h_iX_i$ is the product of $3v/(3v+1)$ along odd departures on a simple path. Use [elementary packing](ENVELOPE.md#elementary-packing), which also gives
$$
                  \sum_{i:X_i>Q}h_i\ll Q^{-\delta}                \tag{5}
$$
for an absolute $\delta>0$. For a test point $R_n<u<1$ let
$$
 z_i=-\log(u-R_{i-1}),\quad
 \ell_i=\log\left(1+\frac{h_i}{3(u-R_i)}\right).
$$
The intervals $[z_i,z_i+\ell_i]$ are consecutive. Their total length is $\log(u/(u-R_n))$. For the strict envelope $\psi_{i,Q}(u)$ take the supremum of $\ell_i$ over first-hit words of odd depth $i$ with $X_i\le Q$ and $R_i<u$, or zero if absent. For **any fixed constant** $B>1$, (2) yields
$$
             \int_0^1\sum_{i\ge1}\min(B,\psi_{i,Q}(u))\,du
                           \ll_B\sqrt{\log(2Q)} .                \tag{6}
$$
In fact the strict superlevel at $v>0$ is covered by $U_i(\max(1,1/(3(2^v-1))),Q)$. Integrate (2) over $0<v<B$ using $v^{-1+\theta}$ near zero.

## 3. Large steps on a single telescope

We prove that a fixed cap in (6) is enough. Take $J=\log(1/r)$ large, $Q=2^{2J/\delta}$, and test $u\in[R_n+r,R_n+2r]$, which lies below 1 for all words when $r$ is sufficiently small. The sum of terms with $X_i>Q$ is $O(r)$ by (5). We will show that except on a set of $u$ of length $\ll \exp(-c\sqrt J)$, **simultaneously for every first-hit word** in this test,
$$
                     \sum_{i:\ell_i>B}\ell_i<J/8                 \tag{7}
$$
for some absolute $B$. The exceptions may depend on the root, with constants independent of it.

By (4) there is an absolute $C_0$ with
$$
 z_i\le\log X_i+C_0\quad\text{always},\qquad
 \log X_i\le z_i\le\log X_i+C_0\quad(\ell_i>1).                  \tag{8}
$$
For the second assertion use $u-R_i<h_i/3$ and $u-R_{i-1}<2h_i/3$. Also
$$
                        \ell_i\le e_{i+1}\qquad (i<n)             \tag{9}
$$
since $u-R_i\ge h_{i+1}/3$ and $h_{i+1}/h_i=3/2^{e_{i+1}}$.

Here is the binary estimate used at an individual state $v\in[2^b,2^{b+1})$. Put $m=\lfloor b/2\rfloor$. For every fixed sufficiently small $\epsilon>0$, one can choose an integer $B$ so that all but $O(2^{(1-c_\epsilon)b})$ values in this octave satisfy
$$
  T^m v\le 2^{(1-2\eta)b},
  \qquad
  \text{sum of the lengths of complete odd gaps exceeding } B
       \text{ within the first }m\text{ departures}\ \le\epsilon b. \tag{10}
$$
Here $\eta>0$ is absolute and independent of $\epsilon$. For the first assertion, $Q_m(v)\le3m/5$ except on an exponentially small fraction of parity words. Then
$T^m v\le2^{b+1}(3^{3/5}/2)^m+(3/2)^m$, which works for suitably small $\eta$. For the second assertion take $B=2d+2$ with $d$ large. An odd gap of length $e>B$ has $e-d\ge e/2$ positions ending a string of $d$ zeros, within this gap. These positions are disjoint across complete gaps. The count of strings ending in any one residue class of positions modulo $d$ is binomial with success probability $2^{-d}$ by disjointness. For $2^{-d}$ sufficiently small compared to $\epsilon$, a union bound and the binomial exponential bound give (10). The parity dictionary applies on full octaves.
Choose $0<\epsilon<\eta/100$ and use the corresponding $B$. Let $F=\sqrt J$. Discard the test points for which either of these conditions holds at some index of some tested word.

* $\ell_i>B$, $z_i\ge F$ and $X_i$ fails (10).
* $\ell_i>B$ and $\ell_i>\epsilon\max(F,z_i)$.

Each state $X_i$ gives only one $R_i,h_i$ over all words, since its path to $a$ is a first visit. For the first discard, (8) forces $b\ge F-O(1)$, and each exceptional state costs an interval of length at most $1/X_i$. Summing (10) is exponentially small in $F$. For the second discard, the length at a state in octave $b$ is $\ll2^{-b}2^{-\epsilon\max(F,b)}$, since $z_i\ge b$. Summing over the states gives the same type of bound, with a possibly smaller exponential constant.

For a remaining test point and word, call a step large if $\ell_i>B$. Those starting at $z_i<F$ cost in total at most $(1+\epsilon)F$ by disjointness of the interiors of the telescope intervals. Take any large step at $z_i\ge F$, with $X_i$ in octave $b$. Look **forward** from $X_i$ for the $m$ shortcuts of (10).

If the segment counts all $i$ odd departures by then, it contains all the complete gaps $e_2,\ldots,e_i$ needed below, even if it stops partway through $e_1$. Otherwise $T^m X_i$ is a power of two times $X_k$, where $k=i-Q_m(X_i)\ge1$. The possible last partially completed gap leads to $X_k$. By (8) and (10),
$$
          z_k\le\log X_k+C_0\le(1-2\eta)b+C_0
                        \le(1-\eta)z_i .
$$
Thus every earlier large step $j<i$ with $z_j>(1-\eta)z_i$ has its gap $e_{j+1}$ **completely** inside the observed segment. This is true also when $a$ was reached. By (9) these gaps exceed $B$, and their total is at most $\epsilon b$. The chosen large step itself costs at most $\epsilon z_i$. Consequently the large steps starting in $((1-\eta)z_i,z_i]$ cost at most $2\epsilon z_i$.

Starting at the last large step above $F$, use this bound and continue at the last remaining one, stopping below $F$. The selected starting levels decrease by a factor at most $1-\eta$. The largest is at most $J$. The total large cost is at most $(1+\epsilon)F+2\epsilon J/\eta$, proving (7).

## 4. Completion and size of the estimate

If $R_n\ge\sqrt r$ then $\log(u/(u-R_n))\ge J/2-1$. Off the discarded set, (5) and (7) force the integrand of (6) to be at least $J/4$. Thus the union of $[R_n+r,R_n+2r]$ over **all** finite first hits has length $O(J^{-1/2})$ by (6), including the part near zero. Two translates cover the open $r$-neighborhood of the finite marks. The same open neighborhood is obtained on taking their closure. This proves (1).

For the lower bound at fixed $3\nmid a$, choose a positive odd unit $z\ne a$ with $S z=a$. Such a predecessor exists by varying the gap in steps of two, which runs through all ternary residues at the preceding state. If $a$ is periodic choose $z$ off its cycle. In either case a path ending at $z$ cannot have previously visited $a$, since $S z=a$. Take all exact $k$-gap words at $z$ with total $2k$. The joint atom input of [BLOCKS](BLOCKS.md) gives $\gg(4/3)^k/\sqrt k$ different sources. Appending $z\to a$ gives first hits, whose normalized marks have spacing at least $c_a(3/4)^k$ by distinct integral sources. Choose $k$ so that this spacing bound is between $2r$ and $3r$. The disjoint neighborhoods give the stated lower bound. This part alone uses the outside atom estimate.

## Scope

The bound concerns the closure of **all** first-hit marks, including paths with very large odd gaps and paths with exceptionally long first-hit times relative to their source. It does not imply that every trajectory visits the given root. A positive-density basin can have corrections on a null set, since the ordinary sampling distribution on the marks can be singular.
