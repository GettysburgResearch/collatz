# A single autonomous sparse change with P-complete first descent

**PROPOSED.** Strengthening of the counter construction in [Weighted sums](Collatz-Weighted-Sums.md). The map here is one function of the current positive integer. It has no launch parameter, input word, counter or clock. Its **simpler version** changes one odd residue class for each bit length, with an addition depending only on that length. Its **thin version** restricts the change further. Both have P-complete strict first descent by the input bit length under deterministic logspace many-one reductions. The ordinary $3x+1$ problem remains open.

For any fixed integer $p\ge4$ the new addition takes $O(n^{3/p})$ bits on $n$-bit states. In the thin version only $2^{O(n^{3/p})}$ integers of each length can be changed. Thus the exponents can be arbitrarily small fixed positive constants. Each single step is computable by uniform constant-depth threshold circuits. The construction uses the same [Neary–Woods theorem](https://mural.maynoothuniversity.ie/id/eprint/15737/) and [uniform arithmetic](https://doi.org/10.1016/S0022-0000(02)00025-9) as Weighted sums.

## 1. The simpler map

Keep the slot layout, six rows and $t,r,B,V,{\cal D},g,o,q,K$ of Weighted sums §§1–2. Here $t$ ranges over powers of two, including one. In particular $r=t+8$, $B=r+4$, $V=3^r$, $g=324t^2+648t+434$, $q=rg$, $K=Bg$. The thirteen delays and no input data are used to set
$$
 A=2^{15}t^p,\qquad s=2q,\qquad
 d=\left[3\sum_{\delta\in{\cal D}} 2^{B\delta}V^{-\delta}\right]_{2^s}.
$$
Brackets mean the least nonnegative residue. The smallest delay 10 occurs once, so $v_2(d)=10B$. At a current state $x$ choose $t$ by
$$
                A\le\ell(x)<2^p A.
$$
Use the ordinary shortcut below the first such interval. In an interval use the ordinary shortcut except when
$$
                    2^B\mid 81x+543.                              \tag{1}
$$
Then use $(3x+1+d)/2$. The condition implies $x\equiv17\bmod32$. The addition is even and positive. Since $q\le13500t^3$, we have $s<A-1$ and $d<x$. Heights grow by at most a factor two per step. A polynomial horizon is therefore simulable in polynomial time. All size computations, the fixed number of modular powers, and the inverses of powers of three are uniform threshold arithmetic as in Weighted sums §4.

The reason for (1) is the parity word $10100101$ followed by $r-4$ ones. Its first eight ordinary steps give $(81x+287)/256$. The remaining ones require this to be $-1$ modulo $2^{r-4}$. Equivalently one has (1), by the parity bijection. On any interval of the calculation with the same parameters, adding $d$ cannot change the first $B$ parities, since $2^B\mid d$. Thus the ordinary word test works there too.

In the six rows with their long runs of ones, $10100$ occurs exactly at the beginning of a **live** slot with $z=2$. To check overlaps one only needs the four ones preceding the eight variable positions and four following them. At that slot the full word of (1) is present. This encodes the complement of the gate value in the position of an **ordinary** congruence test.

## 2. A source-only encoder

Write $k_j$ for the number of **live** slots $j-\delta$ with $\delta\in{\cal D}$. This differs from the count in Weighted sums. Put
$$
 C=\sum_{j=0}^{g-1}V^{g-1-j}2^{Bj}\left(L(f_j)+V(b_j+k_j)\right).
$$
All inputs to this formula are fixed by the layout and the input bits. Define the desired body residue by $Z_0\equiv-3^{-q}C\bmod 2^s$.

For the formal $K$-step body use the canonical positions of the six rows. Add $d$ only to the first odd numerator in a live slot with $z=2$. For such a slot $i$, its extra contribution to the final numerator modulo $2^s$ is
$$
  2^{Bi}3^{q-ri-1}d
     \equiv\sum_{\delta\in{\cal D}}2^{B(i+\delta)} V^{g-i-\delta}.
$$
All denominators here are odd. At slot $j<g$ the incoming sum contributes $V(k_j-\sum y_{j-\delta})$ in local units since it comes only from live slots with output zero. Adding $Vz_j$ gives $V(k_j+b_j)$. The only live slot able to reach $g$ or beyond is $o=g-\max{\cal D}$ by the longest delay, reaching exactly $g$. Thus for $Z\equiv Z_0$ the full prospective numerator satisfies
$$
              N\equiv (1-y_o)2^K\bmod2^s.                        \tag{2}
$$
Since $K<s$, final integrality forces legality of every prescribed parity with those scheduled additions, by the odd-multiplier argument in Weighted sums §4. The resulting body output is $1-y_o$ modulo $2^{s-K}$.

## 3. Positive launches and a fixed scale

Choose the first $a$ from $A,\ldots,A+4$ with
$$
 k=\ell(3^{a+q}),\qquad 7/10\le R=3^{a+q}/2^k\le19/20.
$$
Weighted sums §4 gives existence. Set $b=k-a-s$ and choose $0<u<2^{b+s}$ by
$$
          3^a u\equiv1+2^b Z_0\pmod{2^{b+s}},\qquad
          X=2^a(2^{b+s}+u)-1 .
$$
The residue is odd. We have $b\ge5$, $n=\ell(X)=k+1$, $k>A$ and $2n<2^pA$, directly from $q\le13500t^3$, $A\ge32768t^4$ and $1.58<\log_2 3<1.59$. Through the first drop or the deadline, the same scale is used, since each height before then is at least $X$ and each step at most doubles.

The prefix gives $a$ odd steps then at least $b$ halvings. No occurrence of $10100$ starts in that prefix, including the boundary with the body. Its output is
$$
       Z=3^a2^s+(3^a u-1)/2^b\equiv Z_0\pmod{2^s}.
$$
A direct way to verify the rule is to freeze the scale first, prescribe the whole prefix, body and the required part of the tail, then check every actual branch. At the end of the body only the last $B-1$ positions lack a full body window. They lie in the final idle row. Its last five positions are ones. For a yes run the subsequent halvings cannot create $10100$ there. For a no run the first tail departure is odd by (2), so no such marker straddles that boundary either. On a yes run at least $B$ tail positions are available. A no run needs just the first odd tail step. These checks show that the formal computation follows the autonomous rule for as long as needed.

The end-of-prefix multiplier is $R2^s/3^q>2^B$. Each $B$-step body block multiplies by $V/2^B>2$, with partial loss at most a factor $2^B$. Hence there is no drop in the prefix or body. On a yes run all $s-K$ scheduled tail steps halve. The multiplier before the last is at least $2R$, and at date $k$ the actual ratio to launch is at most
$$
                     R\exp(k2^{s-k}/3)<1 .
$$
Indeed the odd additions are at most $2^s$ and all earlier inputs are at least $2^k$. Here $s<k/2$ by the size bounds. On a no run there is an extra odd departure immediately, so the multiplier during the tail through $n$ is at least $3R/2>1$. This proves the same first-drop distinction as before.

To use powers of two for $t$, simply do the reduction for the next dyadic size with the **actual** cone occupying only its first $t_0$ rows of updates and width $2t_0+1$ inside the wider grid. Place its final cell at column $t$ of row $t$ by translating both coordinates by $t-t_0$. Mark its first row as initial slots with bias from the given input. All slots outside this smaller cone are idle. The delays, last output, pair test and arithmetic are unchanged. Thus there is no need to assume that continuing Rule 110 past the desired date preserves the answer. The launch is logspace computable and of polynomial length for every fixed $p$.

## 4. Thinning the exceptional set

Keep (1) but make the change only if some $0\le i<g$ passes **both** tests below. Write $M=3^a$, $w=V^i$, $j=Bi$, with parameters determined by the current length.
$$
        Mw2^s\le 2^j x<\tfrac94 Mw2^s,\qquad
              [2^j x+w2^{-b}]_M < 2^{6q}.                         \tag{3}
$$
Consecutive size intervals are disjoint since $V/2^B>9/4$. The additional inverse is explicit, since $2^{-1}\bmod M=(M+1)/2$. For an intended marker at the beginning of slot $i$, $2^j x=wZ+C'_j$ with $0\le C'_j<2^s3^j$ by the all-odd bound on the intercept. This gives the residue test since $s+2K<6q$. It gives the size test as well. Indeed $M2^s\le Z<2M2^s$, while $3^j\le 3^K < M/4$ from $K\le(13/9)q<a-2$. Thus the map agrees with the simpler rule on the required orbit segments. In particular both strict-descent languages are P-complete.

For each $i$ the residue test accepts at most $2^{6q}$ classes modulo $M$, because $2^j$ is invertible. The size test confines $x$ below $3M2^{4q}$ since $V^g=3^q<2^{2q}$. Summing gives at most $4g2^{10q}=2^{O(n^{3/p})}$ exceptional states of length $n$.

**Trajectory comparison.** Write $\varphi=(1+\sqrt5)/2$. At most
$$
                 \varphi^n 2^{O(n^{3/p})}
$$
$n$-bit launches can encounter any disagreement between the thin rule and the ordinary shortcut through the first $n$ steps. Indeed the first changed state is reached by an ordinary path, has length at most $2n$, and has at most $F_{j+2}$ incoming ordinary paths of length $j$, where $F_1=F_2=1$. A target has predecessor $2y$ and possibly $(2y-1)/3$. In the two-predecessor case $y\equiv2\bmod3$ so $2y$ has only one predecessor. This proves the Fibonacci bound by induction. Summing over exceptional states and dates proves the claim. The reduction concentrates on rare launches, so this agreement estimate gives no transfer of hardness to the unmodified rule.

## 5. Replay

Run **python3 -B sparse_rule.py --long**. It checks all 256 low bytes, all six padded rows, all eight one-update cones and two two-update cones. The first eight iterate the actual integer from the launch. The last two batch just the initial run of ones and the following run of zeros, checking the required gap. At every possible change during the direct iterations the two rules are compared. The encoder takes dyadic times in the script. The shifted-cone argument for arbitrary times above is separate.
