# Hard first descent even with an unlimited clock for smaller starts

**Proposed proof, 20 December 2026.** Here the promise concerns the same inputs on which the complexity bound is proved. The objective is to test the idea that a difficult prediction might always disappear after excluding inputs admitting a reduction to a smaller launch at an early target state, even allowing the smaller start unlimited time.

## 1. A two-clock promise

Use the shortcut map $T(2a)=a$, $T(2a+1)=3a+2$ and write $\tau(X)=\inf\{i>0:T^i(X)<X\}$. Fix $0<\delta<1/4$ and $r=\lfloor(1-\delta)n\rfloor$. Call a canonical positive $n$-bit input a survivor if
$$
 \begin{aligned}
 T^i(X)&>X &&(1\le i\le r),\\
 T^i(X)&\ne T^j(Z) &&(0<Z<X,\quad 0\le i\le r,\quad j\ge0).
 \end{aligned}                                                     \tag{1}
$$
There is **no deadline** for the smaller partner and no distance restriction on its starting value. The second line is equivalent to requiring $X$ to be the smallest positive integer in the entire inverse tree of $T^r(X)$. Indeed append the common path from any meeting at an earlier target state up to that endpoint.

**Claim.** For some $c=c(\delta)>0$ and every sufficiently large $n$, distinguishing
$$
                \tau(X)\le n-cn\qquad\text{from}\qquad\tau(X)>n+cn
$$
on survivors requires $\Omega_\delta(n)$ bits of bounded-error randomized communication, or qubits even with prior entanglement, across a suitable contiguous cut. There is an interval of $\Omega_\delta(n)$ such cuts. In particular this applies to deciding first descent by the binary length.

* Under [the sequential conventions](STREAM.md), $P$ passes with $S$ work bits require $P(S+1)=\Omega_\delta(n)$. For one two-way sequential input head, $T_{\rm run}(S+1)=\Omega_\delta(n^2)$.
* Real polynomial approximation of the sign with any fixed error below one needs degree $\Omega_\delta(n)$, even allowing arbitrary behavior off the promise. Classical and quantum random-access algorithms with error at most $1/3$ on every promised input need $\Omega_\delta(n)$ bit queries.

We use the proposed [post-horizon estimate](../growth/TRANSITION.md#2-a-variable-length-prefix-before-the-two-digit-contributions), [terminal-record lemma](../growth/RECORDS.md#1-endpoint-histories-and-records), the counting strategy of [Two clocks](../growth/TWO_CLOCKS.md), and [the contiguous-cut construction](CUT.md). The post-horizon estimate and the cut construction use the $p$-adic Subspace Theorem, making the threshold ineffective. Section 7 gives an alternative for queries without this Diophantine ingredient when the smaller partner is allowed through step $r$. The result concerns finite decisions. It does not imply that the trajectory must be followed sequentially, or assert hardness on a positive fraction of survivors. The constants in the lower bounds can be very small. A promised algorithm receives just the binary input. It need not decide whether the promise holds.

## 2. Notation and parameters

For a parity word $w$ of length $i$ with $q$ ones write
$$
 \alpha=\log_2 3,\qquad S(w)=\alpha q-i,\qquad
 2^i T^i(X)=3^q X+D(w),\qquad I(w)=D(w)/3^q .
$$
Use $S_i(X)$ and $Q_i(X)$ for the score and odd count at step $i$. Thus $T^i(X)=2^{S_i(X)}(X+I(w))$. The empty word has score and intercept zero. The $a$th odd step, with departure index $l_a$ starting at zero, contributes $2^{l_a}/3^a$ to $I$. Hence $I<2^{i-q}$ by $l_a\le i-q+a-1$. If every nonempty prefix has positive score, then $I\le i/3$, since each contribution equals $2^{-S_{l_a}}/3$.

Let $H$ be binary entropy and set
$$
 p_0=1/\alpha,\qquad H_0=H(p_0),\qquad
 \kappa=-H'(p_0)/\alpha,\qquad \mu=1-\alpha/2.
$$
Here $.94<H_0<.951$, $.4<\kappa<.6$, $.207<\mu<.208$. Choose a sufficiently small **constant** $B>0$ depending on $\delta$, with $B<\delta/100$. Use
$$
 \begin{gathered}
 b=\lfloor Bn\rfloor,\qquad t=n-b,\qquad K=\lfloor .99b/\alpha\rfloor,\\
 .001b\le h\le .002b,\qquad k=t-h,\qquad
 d=\lfloor 10^{-10}b\rfloor,\qquad m=13d,\qquad P=h-59m .
 \end{gathered}                                                     \tag{2}
$$
Here $h$ is any integer in the given interval. Alice will hold the low $k$ bits and Bob the remaining $h+b$. The $h$ steps following step $k$ will run $m$ program letters and give $P$ signal steps, with $P>.0009 b$. Let $D$ be the largest even integer at most $(1-10^{-9})h$ and $L=k-D$. The number $s$ of odd steps up to $k$ is fixed by rounding to the nearest integer in
$$
                s\simeq (t+\mu b-\alpha P/2)/\alpha-34m.
$$
Force $s-D/2$ ones in the first $L$ positions and exactly $D/2$ in the next $D$. Then
$$
 S_k=\mu b-\alpha P/2+h-34\alpha m+O(1),\qquad S_L=S_k+\mu D .
$$
In particular $.20 b<S_L<.211 b$ and $S_L-D-h>.20 b$ for all large $n$. Thus even the worst sequence of $D+h$ steps after $L$ keeps every score above $.20 b$.

## 3. Many initial words leave room for the program

At an endpoint $y$ call a word $v$ of length $j$ and count $u$ eligible if $2^j y\equiv D(v)\pmod{3^u}$. Prefer higher score, then larger $D(v)$ on ties. Equality of scores requires equality of lengths and counts. Every actual history is eligible.

We recall exactly the part of [the terminal-record lemma](../growth/RECORDS.md) used here. For fixed $p>p_0$ sufficiently close to $p_0$, take $r$ independent Bernoulli-$p$ bits $w$ with count $q$ and independently a Haar-uniform ternary launch $z$. With probability bounded below independently of $r$, the word $w$ wins among all finite eligible histories at $y=(3^q z+D(w))/2^r$. The lemma requires $(3p)^{p_0}(1-p)^{1-p_0}>1$, true by continuity since at $p_0$ it is $2^{1-H_0}>1$.

In our use compare only with words of length at most $n$ and count at most $q+K$. This comparison depends solely on $z\bmod 3^K$ once $w$ is given. Call a residue **good** for $w$ if this restricted comparison succeeds. If $w$ has a good residue, each nonempty prefix has strictly positive score. Deleting a negative-score prefix leaves a better eligible suffix, and a zero score is impossible by unique factorization.

Take $\Delta=2B/\delta$ and $p=(1+\Delta)/\alpha$. Choose $B$ sufficiently small for the lemma. There is a constant $a>0$ independent of $n$ so that a set of Bernoulli mass at least $a$ consists of words $w$ with at least $a3^K$ good residues and
$$
                      |S_i-\Delta i|\le n^{2/3}\qquad(0\le i\le r).
$$
Indeed the lemma bounds the mean good fraction below by a positive constant, and the simultaneous score bounds cost $o(1)$ by Hoeffding's inequality and a union bound. There are at least $2^{H(p)r-o(n)}$ such words by their individual masses. Each has $S_i\ge2b-o(n)$ for $n-r\le i\le r$.

Append a word of length $L-r$ with exactly $s-D/2-q$ ones and every partial count at least the corresponding proportional fraction of that number. Its density $p'$ satisfies $p'=p_0+O_\delta(B)+o(1)$ uniformly, since $L-r\ge\delta n/2$ and its score difference is $S_L-S_r=O_\delta(Bn)+o(n)$. The count is therefore feasible. At least a $1/(L-r)$ fraction of words with the required total qualify by rotating at a minimum of the count discrepancy. All scores on this appended segment are at least $\min(S_L,S_r)$ by linear interpolation.

Let $\mathcal A$ be the resulting collection of length-$L$ words. For any extension of any of these words,
$$
 S_i>0\quad(1\le i\le t),\qquad
 S_i\ge .20 b\quad(n-r\le i\le t).                                \tag{3}
$$
Also
$$
 \log_2 |\mathcal A|\ge H_0 L-\kappa S_L-.001 b-o(n).                \tag{4}
$$
Indeed the binomial count gives a lower bound $H(p)r+H(p')(L-r)-o(n)$ using the least second entropy over the permitted words. Taylor expansion at $p_0$ gives the first two terms of (4), since $\Delta r+S_L-S_r=S_L+o(n)$. The quadratic loss is $O_\delta(B^2 n)+o(n)$. Fix $B$ sufficiently small to absorb this in $.001 b+o(n)$. This choice is uniform over the allowed $h$.

## 4. Count all mergers left after the ternary test

Consider any canonical $X$ satisfying (3) with $X\bmod 3^K$ good for its first $r$ departures. We show that **among all such integers** at most
$$
                       2^{H_0 n-\kappa\cdot .19 b+o(n)}             \tag{5}
$$
have a smaller partner in (1). This strengthened exponent pays for specifying the program. A plain $2^{H_0 n+o(n)}$ estimate would not suffice.

### 4a. Bounded arrival times and delays

For a meeting write $u=j-i$ and $e=Q_j(Z)-Q_i(X)$. First suppose $u\le r$ **and** $j\le n$. If $u\le b$ and $e\le K$, append the actual common tail of length $r-i$. The competitor then has length $r+u\le n$ and odd count $Q_r(X)+e$. The restricted comparison excludes a higher competitor score and also equal score, since in that case the smaller launch would force a larger intercept. Appending preserves the score difference and the intercept ordering on ties.

A lower competitor score is impossible as well, by [the integral gap argument](../growth/TWO_CLOCKS.md#3-from-scores-to-actual-smaller-starts). For clarity put $A=2^{S_i(X)}$, $A'=2^{S_j(Z)}<A$. If $Q_j(Z)=0$, the competitor intercept is zero. Otherwise, for $j\le i$ we have $A/A'-1\ge 2^{-(i-j)}$ by integrality of $3^{-e}$, as $e<0$. Its normalized intercept is at most $2^{j-1}\le X2^{-(i-j)}$. For $j>i$, $1-A'/A\ge2^{-u}$ by integrality of $3^e$ if $e\ge0$, and directly otherwise. Its normalized intercept is at most $2^{j-1}\le X2^{-u}$ since $j+u\le r+2b\le n$. Both cases give $T^j(Z)<AX$.

It remains to count two kinds of exceptions.

* For $u>b$ extend the competitor to length $l=n$ and the target to $i'=n-u\in[n-r,t)$. The common endpoint is at least $2^{n-1+.20 b}$ by (3). Since $T^n(Z)<2\cdot3^{Q_n(Z)}$, we have $S_n(Z)\ge .20 b-2$.
* For $u\le b$ and $e>K$ extend the target to $i'=t$ and the competitor to $l=t+u\le n$. The count difference is unchanged. Thus
$$
            S_l(Z)=S_t(X)+\alpha e-u>.19 b+(n-l).
$$

In either case $S_l(Z)\ge .19 b+(n-l)-2$. For fixed $l$, the parity bijection up to length $l$ gives $2^{n-l}\binom lz$ choices of $0\le Z<2^n$ with count $z$. Concavity gives $lH(z/l)\le H_0l-\kappa(\alpha z-l)$. Therefore each possible count contributes at most
$$
       2^{H_0 n-\kappa\cdot .19 b+(1-H_0-\kappa)(n-l)+O(1)}.
$$
The extra coefficient is negative. Given $Z,l,i'$ and $Q_{i'}(X)$, the endpoint fixes $X$ up to an interval of width $n/3$ by (3) and the bound on $I$. Summing the polynomially many choices proves (5) for these meetings.

### 4b. A smaller partner with unlimited time

Let $l_*=\lfloor\delta n/2\rfloor$ and $N_*=n+l_*$. We use a slightly relaxed form of [Transition §2](../growth/TRANSITION.md#2-a-variable-length-prefix-before-the-two-digit-contributions). The number of $2^{n-2}\le Y<2^n$ satisfying
$$
                T^v(Y)\ge Y/2\qquad(0\le v\le N_*)
$$
is at most $2^{H_0 n-.02l_*+o(n)}$. Indeed the product of the odd corrections is bounded by $\exp(2N_*/(3Y))$, so $Q_v(Y)\ge p_0 v-O(1)$. In that proof replace the $o(1)$ count allowances by $O(1)$ at the initial prefix, the first block and the terminal time. The spacing proof still has $\alpha(q-a)\ge l_*-O(1)$, the last-block parity sum loses $O(1)$, and the prefix entropy tangent costs at most an extra $O(1)$. Thus the exponent is at most $H_0n-2(H_0-.9386)l_*+o(n)$ using the first [XOR](../growth/XOR.md) estimate. Here $2(H_0-.9386)>.02$.

Suppose $X$ has any meeting, but none covered in §4a. On the smaller partner's path take $W$ to be the **last** value strictly below $X$ before meeting $T^i(X)$. Such a value exists since the partner starts below $X$ and $T^i(X)\ge X$. Restart the partner at $W$ and denote its new clock by $j$, with $u=j-i$. Since $T(W)\ge X$ we have $X/2\le W<X$. Also $j>n$ or $u>r$, else this would be a meeting in §4a. Both imply $u\ge\delta n$. The restarted trajectory satisfies
$$
               T^v(W)\ge X\qquad(1\le v\le t+u).
$$
Before the meeting this follows by the choice of $W$, and after it by (3). Since $t+u\ge N_*$, the preceding estimate bounds the number of possible $W$.

Choose one such witness for each $X$. For a fixed $W$ let $u_*$ be the largest assigned delay. It exists since there are only finitely many $X$ at each $n$. Two possibilities suffice.

* If $u+N_*\le t+u_*$, then $T^v(X)\ge X/2$ through $N_*$. Up to $i$ use (3). After $i$ use $T^v(X)=T^{v+u}(W)$ and the trajectory guaranteed by the witness of delay $u_*$. It stays at least $W\ge X/2$. Count all these $X$ directly by the same post-horizon estimate, with no factor for the number of $W$.
* The remaining delays lie in an interval of length $N_*-t=O(n)$ per $W$, regardless of how large $u_*$ is. Given $W,u,i,Q_i(X)$ the endpoint $T^{i+u}(W)$ fixes $X$ to within an interval of width $n/3$ as before.

This bounds all additional losses by $2^{H_0 n-.02l_*+o(n)}$, which is smaller than (5) since $B<\delta/100$. No bound on a single waiting time, and no convergence assumption, enters this argument.

## 5. A common ternary residue on Bob's side

For each $A\in\mathcal A$, append any length-$D$ balanced word $v$ having at least as many ones as zeros in each prefix. There are $V\ge2^D/(D+1)^2$ choices. Write $a_v\in[0,2^k)$ for the unique low digits realizing $Av$, and $R_v=T^k(a_v)$. For each fixed $A$, the $R_v$ are distinct modulo $2^h$ for all sufficiently large $n$.

Indeed [CUT §§1–2](CUT.md) apply unchanged to an arbitrary fixed initial word. The last $D$ steps have $0<D(v)<2^D$, and a collision implies
$$
                 2^{D+h}\mid 3^s z+C,\qquad
        0<|z|\le2^D,\quad 0<|C|\le2^{D+1}.
$$
Here the coefficient $s$ counts all odd steps through $k$. The two constants in CUT can be varied. We have $2h\le s\alpha\le M_\delta h$ for a constant $M_\delta$ since $h=\Theta_\delta(n)$. The product of absolute values in that proof is at most $2^{1-10^{-9}h}$ and the point norm at most $2^{(M_\delta+2)h}$. The same Subspace Theorem applies with a sufficiently small fixed positive exponent. The coordinate ratio tends to infinity as before.

Use the [controlled program](IP.md#2-a-controlled-involution) with $d$ inner-product pairs $x,y$, the final anchor set to $-1\bmod2^P$ as in [CUT §3](CUT.md#3-put-an-inner-product-across-the-cut). There are injective local maps $f(x),g(y)\bmod 2^h$ such that starting at step $k$ in class $f(x)+g(y)$ forces $34m$ odd steps in $59m$ departures, ending in class $-1+\mathrm{IP}_d(x,y)\bmod 2^P$. Thus the next $P$ departures are all even for IP one and all odd for IP zero. The respective scores at $t$ are
$$
                   S_t=\mu b\mp\alpha P/2+O(1).                    \tag{6}
$$

The common parameters of a matrix will be $A$, a translation $c_2\bmod2^h$, a residue $c_3\bmod3^K$ and an interval index $J$. Put $M=2^h3^K$. Divide $[2^{h+b-1},2^{h+b})$ from the left into $U=\lfloor2^{h+b-1}/M\rfloor$ complete integer intervals of length $M$, discarding the remainder. For column $y$ take the unique $q_y$ in interval $J$ with
$$
         q_y\equiv 3^{-s}(g(y)-c_2)\pmod{2^h},\qquad
         q_y\equiv c_3\pmod{3^K}.
$$
For row $x$, require $R_v\equiv f(x)+c_2\pmod{2^h}$, which selects at most one $v$. Then
$$
          X=a_v+2^k q_y,\qquad T^k(X)=R_v+3^s q_y .
$$
The program runs as intended, and whether $X\bmod3^K$ is good depends only on the row. This is the role of the congruence shared by every column.

Fix $x$. Count candidate tuples $(A,v,c_3,J)$, taking $c_2=R_v-f(x)\bmod 2^h$. At least
$$
          a\,|\mathcal A| V 3^K U
               \ \ge\ 2^{H_0 L-\kappa S_L-.001b+D+b-o(n)}           \tag{7}
$$
tuples pass the good-residue test by §3, since $2^k$ is invertible modulo $3^K$ and $3^KU\ge2^{b-2}$. For each fixed $x,y$ the map from tuples to $X$ is injective. The first $k$ parities recover $A,v$, and the upper digits recover $c_3,J$. Using $L=n-b-h-D$, $S_L<.211 b$, $h+D\le .004 b$ and the numerical bounds in §2, the exponent in (7) exceeds that of (5) by at least $.03 b$ for large $n$. Indeed
$$
          1-H_0-.004-.001-\kappa(.211-.19)>.03 .
$$
Thus even after summing over all $2^d$ columns, a vanishing fraction of good tuples can lose (1) to a smaller partner.

## 6. Readout and averaging

For fixed $x,y,A,v$, all choices of $(c_3,J)$ give distinct lifts of the same residue $X\bmod2^t$. Over **all** $2^b$ lifts in $[0,2^n)$ the next $b$ parities are independent fair bits by the parity bijection. Hence by Hoeffding and a union bound, at most
$$
                  2^b\cdot 2b\exp(-.0009^2 b/32)
$$
lifts violate
$$
          |Q_{t+j}(X)-Q_t(X)-j/2|\le P/8\qquad(0\le j\le b).
$$
The good tuples per $A,v$ number at least $a2^{b-2}$. This estimate still excludes a vanishing fraction after summing over all $2^d$ columns. No conditional fairness of the restricted lifts is needed.

For IP zero, (6) gives every score from $t$ to $n$ at least $3\alpha P/8-O(1)$. Even uninterrupted halving preserves positive score through $n+\lfloor P/8\rfloor$. For IP one the score at $n-\lfloor P/8\rfloor$ is at most $-(3\alpha-\mu)P/8+O(1)$. If there had been no descent by this date $j$, multiplying the exact step ratios would give
$$
        1\le T^j(X)/X\le 2^{S_j(X)}\exp(j/(3X)),
$$
a contradiction. This proves the two readouts with a common $c(\delta)>0$.

Finally sum the surviving tuple count over all $2^d$ rows, then average over the $|\mathcal A|2^h3^K U$ choices of common parameters. The surviving rows in a single matrix number at least
$$
                   (a/2)2^d V/2^h\ge 2^{d-10^{-9}h-O(\log h)}.
$$
Here we used injectivity of $v\mapsto R_v\bmod2^h$ at fixed $A$. Fix the top $\lfloor d/4\rfloor$ digits of Alice's side by pigeonhole to form a common spacer. Since $10^{-9}h\le d/8$ for large $n$, there remain at least $2^{d/2}$ rows and all $2^d$ columns. The signs on these survivors are distinct orthogonal rows of the inner-product matrix. The rank, correlation, quantum and sequential bounds of [CUT §5](CUT.md#5-the-rank-and-communication-bounds) apply directly. This proves the claim.

## 7. An elementary variant for bit probes with both clocks bounded

For the promise with $j\le r$ in (1), one can obtain the query and globally bounded degree lower bounds without invoking the Subspace Theorem or using a variable balanced word. Omit §4b entirely and take $D=0$ and $L=k$ throughout §§2–4a. For each $A$ let $a_A$ be its low digits and $R_A=T^k(a_A)$. Use the same intervals and common $c_3$, and determine the upper quotient $q$ by
$$
         q\equiv 3^{-s}(f(x)+g(y)-R_A)\pmod{2^h},\qquad
         q\equiv c_3\pmod{3^K}.
$$
Now $q$ depends on both parties. For fixed $x,y$, the same injective count (7) holds with $V=1$. The tail bound and (5) permit a union bound even over all $2^{2d}$ pairs. Thus a common $A,c_3,J$ works for all pairs.

The launch has fixed low digits and $q=H_J+v$, where $H_J$ is the interval start and $v$ is a sum of two local shares modulo $M$ by the Chinese remainder theorem. A polynomial of degree $E\ge1$ bounded by two on the full cube restricts to a polynomial on the $h+b$ binary digits of $q$ with cyclic Fourier norm at most $2^{O(E\log(en/E))}$ by [LATEGAP §2](LATEGAP.md#2-a-degree-bound-for-addition-of-locally-supplied-residues). Restricting to $q=H_J+v$ and taking the cyclic Fourier norm modulo $M$ costs at most a further $O(1+\log M)$ factor. Indeed each old character restricts to a constant phase times $e^{2\pi i\theta v}$, whose normalized Fourier coefficients modulo $M$ are bounded by $\min(1,1/(2M\|\theta-j/M\|))$ by the geometric series, using one at zero distance. Sum by distance on the circle.

Correlation with the inner-product matrix forces norm at least $(1-\epsilon)2^{d/2}$ for error $\epsilon<1$, as in [LATEGAP §3](LATEGAP.md#3-apply-the-inner-product-correlation). Hence $E=\Omega_\delta(n)$. This includes quantum query algorithms, whose expected signs are bounded everywhere even when their success guarantee is confined to promised inputs. This alternative alone provides no contiguous communication bound.
