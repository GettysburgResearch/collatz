# Encoding logspace in the first hit of 1

20 December 2026. **Proposed proof, pending independent review.** The observations here combine the [switch and height reduction](../programs/REDUCTION.md) with the [common first-hit block](../programs/RESET.md#3-a-common-first-hit-of-1-conditional-on-inverse-routing). The key step is to choose an **input-dependent** member of that block by one modular calculation. [Section 7](#7-separating-first-descent-and-the-first-hit-of-1-simultaneously) gives the strongest statement on the same input. The congruence costs at most $O(K)$ bits for a program of physical length $K$, independently of how long we make the delay separating the answers.

## 1. Result and dependencies

Use $T(2z)=z$, $T(2z+1)=3z+2$, and let $U$ be the ordinary map with $3z+1$ on odd positive integers. Write $\tau_F(X)$ for the first time $F$ hits 1, including time zero and allowing infinity. The binary length is $n=\ell(X)$, with no leading zeros.

**Theorem conditional on the inputs below.** Under nonuniform TC⁰ many-one reductions, the following promise problem is L-hard. The same ordinary integer $X$ works for both clocks.

| Source | Shortcut | Ordinary |
|---|---|---|
| YES | $\tau_T(X)\le9n/8$ | $\tau_U(X)\le9n/8$ |
| NO | $\tau_T(X)>3n/2$ | $\tau_U(X)>2n$ |

On NO, **all states** through those deadlines remain above $2^{n/8}$. This also gives hardness for detecting a drop to that scale by the stated deadlines.

[Section 6](#6-a-long-run-of-opposite-parities) strengthens this. For any fixed $\alpha>0$, the YES clocks can both be at most $n+n^\alpha$. The NO clocks can exceed any fixed factors below $1+\log_2 3$ and $2+\log_2 3$ respectively, with a linear-length interval of entirely opposite parities. Hardness for reaching **size** at most $2^{n^\alpha}$ needs no fast-convergence or synchronization input.

The bit length is fixed at each source length. Both first-hit times on YES instances are fixed at that source length too. Hence the problem with a unary deadline asking whether the **exact** first-hit time equals the deadline is also hard, as is the problem asking whether 1 has been reached by that deadline. The ordinary and shortcut deadlines for equality can differ.

The two inputs to the proof are as follows.

1. The proposed polynomial-width switch construction in [PHYSICAL](../programs/PHYSICAL.md) and the reversible encoding of logspace in [REDUCTION §§1–2](../programs/REDUCTION.md#1-a-reversible-program-with-only-literal-controls). The weaker NC¹ statement uses only [the three verified instruction rows of the constant-width simulation](../descent/Collatz_first_descent.md) and its branching-program input.
2. For $t$ sufficiently large, an aligned interval $[A,A+2^t)$ of $N$-bit integers all having common first-hit times $q$ and $q_U$ under $T$ and $U$. All three parameters $N,q,q_U$ need only be polynomial in $t$. The block is advice independent of the Boolean input. The argument just below gives two ways to obtain it.

Both the L and NC¹ statements use input 2. Section 5 gives an alternative for hitting an advice-specified integer.

### 1a. Why a suitable block exists

**Polynomial length via positive density.** Take $N=t^3$. [RESET §2](../programs/RESET.md#2-a-typical-upper-part-of-the-input-erases-every-possible-program) shows that a $1-o(1)$ fraction of aligned blocks of $2^t$ consecutive $N$-bit numbers synchronize at $k=\lfloor N/2\rfloor$ shortcuts, with common odd count. This uses the proposed pair bound in that proof.

For an independent analytic input use [Mazur's positive-density theorem in the AxiomMath formulation](https://github.com/AxiomMath/CollatzPositiveDensity#main-results) ([background and attribution](https://axiommath.ai/research/collatz-the-long-way-home/)). We need only that some fixed $\rho>0$ works for all sufficiently large $N$, so at least $\rho 2^N$ starts below $2^N$ hit 1 in at most $10.46\log x$ ordinary steps, with the natural logarithm. We rely on the stated result and have not rebuilt its formal certificate.

Discard $x<\rho 2^N/2$ and multiply each remaining $x$ by the least power of two giving $N$ bits. The power's exponent is bounded in terms of $\rho$, so multiplicities are bounded as well. This supplies a fixed positive proportion of $N$-bit starts with first hit in at most $9N$ ordinary steps. Hence some such start belongs to a synchronized block. Every member stays at least $2^{N-1-k}$ through shortcut time $k$, so none can have visited 1 by then. All remaining trajectories and both elapsed clocks agree from there. This supplies input 2. The same reasoning works for the first hit of any **fixed positive odd target prime to 3** by the corresponding fixed-target assertion of that source. An ordinary intermediate value skipped by a shortcut is even.

This argument also gives a randomized polynomial-time way to sample block advice with error tending to zero. Sample independent uniform $N$-bit starts, checking the $9N$ deadline, until success or $t$ trials. Return the block of the first successful sample. The failure probability for finding a sample tends to zero. Conditional on success its law is uniform among the fast starts, a set of density bounded below, so the chance of returning an unsynchronized block is $o(1)$ as well. The test does not certify synchronization, and the positive density constant can be extremely small. This is an asymptotic observation about this one piece of advice.

**Linear length via inverse routing.** Alternatively [RESET §3](../programs/RESET.md#3-a-common-first-hit-of-1-conditional-on-inverse-routing), using [PR 242, LINEAR](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/LINEAR.md) and [Weaver and Wren, rStation 48, Theorem 8](https://rstation.ai/problems/collatz/papers/48), gives $N,q,q_U=O(t)$ for the target 1. Either route suffices. In particular the result requires no algorithm to construct inverse paths to a prescribed ternary residue.

## 2. Make the formal accepting branch integral

Use the encoding in input 1 with designated outputs 0 for acceptance and 1 for rejection. For $B\in\mathbb Z[1/3]$ computed from the source instance and a free parameter $H\in\mathbb Z[1/3]$, the actual output $e$ determines
$$
     T^K(B+2^K H)=b_e+3^{s_e}H,\qquad Q_K=s_e,
      \qquad 0\le s_0\le s_1\le K.
$$
Here $Q_K$ counts odd departures, $b_i\in\mathbb Z[1/3]$ are fixed, $d=s_1-s_0$, and
$$
                  \delta=b_1-3^d b_0\in\mathbb Z,\quad
                  |\delta|\le3^K,\quad (d,\delta)\ne(0,0).
$$
All choices except $B$ are length advice. Residues of $B$ modulo powers of two use the inverse of its odd denominator.

We need the stronger bookkeeping identity
$$
                  E_0=2^K b_0-3^{s_0}B\in\mathbb Z,\qquad
                  0\le E_0\le 16\cdot 3^K .                       \tag{1}
$$
This must hold **even on a rejecting instance**. Indeed for the same physical switch settings, some initial label $i$ reaches slot 0. Its initial seed is $3^{iD}B$ at $H=0$, with $s_0=iD+u$ where $u$ is its actual odd count. Hence $2^K b_0=3^{s_0}B+G$ with $G$ the nonnegative additive numerator at clock $K$. One has $G\le3^K-2^K$ by induction from $G'=3^\epsilon G+\epsilon2^j$ at time $j$ with departure parity $\epsilon$.

For the constant-width variant use the exact rational backward anchor with terminal anchor zero. Each row with input and output anchors $r,w$ takes anchor $r+2^{59}h$ to $w+3^{34}h$, carrying the label by its permutation. Solving backward in $\mathbb Z[1/3]$ gives $B$, $b_0=0,b_1=1$ and $s_0=s_1=34$ times the number of instructions. An incoming label with displacement $d_i\le10$ reaches slot 0. Thus (1) holds with $E_0=3^{s_0}d_i+G$.

There is no need to calculate the incoming label. Formula (1) is computable in nonuniform TC⁰. One can reduce the right side modulo $2^{2K+6}$ using precomputed inverses and take the least nonnegative representative. The bound in (1) makes this exact. In particular it suffices to have the polynomial-precision modular encodings of the switch proof.

For any integer $X\equiv B\bmod 2^K$ put
$$
              Y_0=\frac{3^{s_0}X+E_0}{2^K},\qquad
              Y_1=3^dY_0+\delta.
$$
The numerator of $Y_0$ vanishes modulo $2^K$ by (1). Both are integers and the actual endpoint is $Y_e$. We can therefore prescribe a congruence on $Y_0$ without evaluating the source program.

## 3. Selecting the ordinary integer

If $\delta\ne0$ set $\epsilon=0$, $E=E_0$, $\Delta=\delta$. If $\delta=0$ then $d>0$ and we set
$$
              \epsilon=1,\qquad E=3E_0+2^K,\qquad
              \Delta=(1-3^d)/2.
$$
Put $m=K+\epsilon$, $s=s_0+\epsilon$. In either case $0<|\Delta|\le3^K$ and $0\le E\le 17\cdot3^m$.

The $\epsilon=1$ convention maintains the general readout of [REDUCTION](../programs/REDUCTION.md). In the simultaneous integral-record setting a reachable rejection already rules out $\delta=0$. Otherwise $d>0$ and $Y_1$ would be divisible by 3, impossible after $s_1\ge1$ odd steps. The last odd step yields a unit modulo 3 and the halvings preserve it.

Choose $t=2K+8$, increasing it by a fixed amount if needed, and take input 2 at that $t$. Define
$$
                R=m+N+q+q_U+10,\qquad p=64R .
$$
Choose $v$ in the common first-hit block by
$$
                 v\equiv 2^{-m-p}E\pmod{3^s},\qquad
                 X=\frac{2^{m+p}v-E}{3^s}.                         \tag{2}
$$
For $s=0$ there is no congruence. Every interval of $3^s$ consecutive integers inside the block admits exactly one choice of $v$. In particular the answer is obtained by subtracting the interval start from the required residue, taking the least nonnegative remainder, and adding back the start.

We can use a **single fixed subinterval** of that length on which the bit length of $X$ is independent of $E$. Indeed the binary length boundaries in the variable $v$ are
$$
                    3^s 2^{j-m-p} + E/2^{m+p}\quad (j\in\mathbb Z).
$$
The second term is in $[0,1)$. The first terms double, so at most two can affect the $N$-bit range. Delete the integers within one of each relevant boundary before translation. One remaining interval contains at least $(2^t-6)/3$ integers, more than $3^s$. Hardwire its start. All arithmetic in (2) is multiplication, addition, shifts and integer division on polynomially many bits, in nonuniform TC⁰. The inverse of $2^{m+p}$ is a length constant.

The resulting $X$ is a positive integer with
$$
                    p-2R\le n\le p+R.                              \tag{3}
$$
Indeed $2^{m+p}v-E\ge2^{m+p-1}$, $3^s\le2^{2m}$ and $v<2^N$. Reducing the equation $3^s X+E=2^{m+p}v$ modulo $2^K$ gives $X\equiv B$ there by (1). If $\epsilon=0$ then $Y_0=2^p v$. If $\epsilon=1$ then $3Y_0+1=2^{p+1}v$, so $Y_0$ and $Y_1=3^dY_0$ are both odd. Thus after exactly $m$ steps
$$
     T^m X=
     \begin{cases}
       2^p v & \text{on YES},\\
       3^d 2^p v+\Delta & \text{on NO}.
     \end{cases}                                                  \tag{4}
$$

## 4. The two stopping times

On YES the next $p$ steps halve. The large checkpoint in (4) rules out any earlier hit, as the shortcut orbit from 1 stays in $\{1,2\}$. Thus
$$
             \tau_T(X)=m+p+q,\qquad
             \tau_U(X)=m+s+p+q_U .
$$
The second formula counts the extra standard step at each odd departure. Its intermediate value is at least 4. Both deadlines are at most $p+2R\le9n/8$ by (3).

On NO the next $p$ parity bits are those of the nonzero signed integer $\Delta$. If $j$ are odd, no nonzero integer maps to zero and every odd step increases absolute value by at most a factor two. Consequently
$$
           1\le |T^p\Delta|\le2^{2j-p}|\Delta|,\qquad
           j\ge(p-2K)/2\ge31R .
$$
The positive trajectory's additive numerator is nonnegative, so
$$
                T^{m+p}X\ge 3^j(3^d v+2^{-p}\Delta)>3^j .
$$
The last inequality uses $v\ge2$. No visit to 1 is possible through this checkpoint. Since $3^2>2^3$, more than $3j/2$ further steps are required even under pure halving. Thus
$$
             \tau_T(X)>p+3j/2>3n/2,\qquad
             \tau_U(X)>p+5j/2>2n .
$$
In fact all earlier states also stay large. The first $m$ shortcut steps have values at least $X/2^m\ge2^{p-3R-1}$. After $u$ of the next $p$ steps write $h=p-u$. At least $\max(0,j-h)$ of the $j$ odd departures have already happened. By (4) the state exceeds
$$
                    2^h 3^{\max(0,j-h)}\ge 2^j .
$$
At the checkpoint its value exceeds $2^{3j/2}$. At most $3n/2-p\le33.5R$ further shortcut steps or $2n-p-j\le35R$ further ordinary steps remain before the respective deadlines. Standard intermediate odd images are larger than their sources. Even after $35R$ halvings the state would exceed $2^{11R}>2^{n/8}$. Thus the entire NO trajectory obeys the claimed floor through each deadline. This also justifies the fixed odd target variant of Section 1a, with the same early high values on YES up to the start of the common block trajectory. $\square$

The delay $p$ can be increased further with no change to the size of the common block. The proof only gives a lower bound on the NO first-hit time. It does not imply a divergent orbit, and the language of eventual convergence could still be constant.

## 5. A version with an advice-specified common target

If the target is supplied in binary rather than fixed to 1, one may use just [RESET §2](../programs/RESET.md#2-a-typical-upper-part-of-the-input-erases-every-possible-program). This paragraph explains exactly which task this yields. Take a synchronized aligned block of $N=t^3$ bits with common value $z$ at $k=\lfloor N/2\rfloor$, and common odd count $a$. Use $q=k,q_U=k+a$ to choose the scales in Section 3. On YES, $T^{m+p+k}X=z$ and $U^{m+s+p+k+a}X=z$. On NO the entire trajectory through both deadlines stays above $2^{n/8}$ by Section 4. But $z\le2^{N+k}$ and $N+k<n/8$. This proves hardness of equality to a supplied common target **at a specified time** and also of reaching that target **by** the specified time, for both clocks without using inverse routing or predecessor density. It makes no assertion that the common target was never visited earlier on YES.

## 6. A long run of opposite parities

Here is a stronger readout. It requires the same switch and common-block inputs as Section 1 for the first hit of 1. We can remove **all** common-block assumptions when testing a fall to small size.

**Theorem.** Fix $0<\alpha<1$ and constants $1<c_T<1+\log_2 3$, $1<c_U<2+\log_2 3$. The encoding can be chosen to satisfy

- on YES, $\tau_T,\tau_U\le n+n^\alpha$,
- on NO, every state through $c_Tn$ shortcuts or $c_U n$ ordinary steps exceeds $2^{\beta n}$, for some $\beta>0$ depending only on $c_T,c_U$.

Moreover after $o(n)$ initial shortcut steps there is a prescribed interval of $n-o(n)$ steps which consists entirely of halvings on YES and entirely of odd departures on NO. The fraction of the first $n$ shortcut positions covered by this interval tends to one. To require the interval strictly shorter than $n$, we may truncate it by $o(n)$.

**Variant without any common-block input.** Use only the switch construction or only the three fixed instructions for the respective L or NC¹ statements. Replace the YES condition by reaching $[1,2^{n^\alpha}]$ by time $n+n^\alpha$ under both clocks. Keep all NO and opposite-parity conclusions. This is a decision about a fall to subexponential size.

### 6a. Two output records one unit apart

We first normalize the output records using a fixed word of extra control digits. This step combines the nonzero tie construction of [Lean Assurance Lab, rStation 225, “Steering the two odd counts”](https://rstation.ai/problems/collatz/papers/225/v1) with the gap reduction of [Gettysburg PR 130](https://github.com/GettysburgResearch/collatz/blob/53cf9b53bd568b1ab67601b00e789b464198e42b/research/paired-comparison/universal-finite-synchronization/PROOF.md#L59-L201). We give details to bound its cost.

Start with the two records $(x,3^d x+\delta)$, $x=b_0+3^{s_0}H$. Any fixed number $l$ of low digits of $x$ may be prescribed by choosing $H$ modulo $2^l$, since its slope is odd. After each step and substitution $H=z+2H'$ with $z$ the chosen digit, every record again has slope a power of three in the remaining parameter. All choices depend only on the record formulas.

Write the current pair as $(x,3^h x+c)$ with $h\ge0$ and integer $c$.

1. For $h>0$ and $c=0$, choose $x$ odd, giving the nonzero offset $(1-3^h)/2$. For an even nonzero offset, choose $x$ even and halve the offset, repeating until it is odd. These operations preserve $h$.
2. With $h>0$ and $c$ odd, choose $x$ odd, so the other record is even. The new parameters are $(h-1,(c-3^{h-1})/2)$. The only way to reach a zero offset at the very first tie would be from $(1,1)$. At this exceptional pair choose lower-record parities even, even, odd, odd. The parameter sequence is $(2,2),(2,1),(1,-1),(0,-1)$.
3. At a tie keep the record order by value, with positive integer distance $g$. If $g=1$ stop. If $g$ is even, choose both even, halving the distance. If $g>1$ is 1 or 3 modulo 4, choose the smaller record to be 1 or 2 modulo 4 respectively. Two steps with one odd departure on each record leave distance $(3g+1)/4$ or $(3g-1)/4$. The two slopes remain equal. Repeat to distance 1.

Starting with $h\le K$ and $|c|\le3^K$, the ordinary reductions never increase the absolute offset above $3^K$. The exceptional four-step case has offsets bounded by two. Each decrease of $h$ therefore costs $O(K+1)$ steps at most. The final distance reduction costs $O(K+1)$ steps since for $g\ge3$ the larger odd reduction is at most $5g/6$. The whole fixed extension costs $O((K+1)^2)$ bits and steps.

Designate the larger final record as YES. In the polynomial-width compiler include one final optional exchange of slots 0 and 1 before generating any advice. Its bit can be fixed afterwards since the two slot formulas, and hence the extension, are independent of all switch settings. The choice only determines which of the two output labels gets the larger endpoint. In the constant-width simulation simply use output label 1 for YES and 0 for NO, by computing the complement in the binary-output construction if necessary. Their displacements are already 1 and 0.

Let the extension use $l$ steps and write its substitution as $H=z+2^l H'$. It replaces $B$ by $B+2^Kz$ and $K$ by $K+l$. The new record constants and slopes are again independent of the Boolean input. Each terminal record still arises from an incoming label in the simultaneous construction, so (1) still holds at the enlarged clock. Each effective exponent is at most that enlarged clock since both original exponents were at most $K$. From here write $K$ for the enlarged clock. The readout of Section 3 now has $d=0$, $\delta=-1$, $\epsilon=0$.

### 6b. Choosing the scale

Use (2) with this normalized readout and the same common-block advice as before. In place of $p=64R$, choose $p=(64R)^b$ for a fixed integer $b>\max(1,1/\alpha)$. This is still polynomial. Then $n=p+O(R)$, $R=o(n^\alpha)$ and (4) becomes
$$
 \begin{aligned}
 T^K X &=2^p v &&\text{on YES},\\
 T^K X &=2^p v-1 &&\text{on NO}.
 \end{aligned}
$$
For $0\le h\le p$ the next states are $2^{p-h}v$ and $3^h 2^{p-h}v-1$ respectively. These are exact identities. In particular the YES clocks are at most $p+2R\le n+n^\alpha$ for large lengths. The NO trajectory stays at least $2^{p-O(R)}$ through the initial computation and all $p$ odd shortcuts. It reaches $3^p v-1\ge 3^p$ after $K+p$ shortcuts, or $K+s+2p$ ordinary steps. A subsequent step can lose at most one binary digit in logarithmic height. Any
$$
 0<\beta<\min(1,\ 1+\log_2 3-c_T,\ 2+\log_2 3-c_U)
$$
therefore works at large lengths. One may enlarge the fixed padding for finitely many shorter lengths.

For the variant, take any aligned interval with $N=t+2$ and put $q=q_U=0$ merely to choose the scale. No assertion about first hits from $v$ is used. On YES the state $v$ itself has $N=O(R)=o(n^\alpha)$ bits and is reached by both deadlines. The NO proof is unchanged. $\square$

This normalization transfers a decision into a trajectory whose two possible behaviors are easy to distinguish *after* the initial computation. It does not require simulating each step of the long constant-parity interval, and gives no lower bound on the sequential time needed for that interval.

## 7. Separating first descent and the first hit of 1 simultaneously

The same construction can protect the starting height throughout the computation. This adds a second observation on the **same input**. Let
$$
           D_F(X)=\min\{i\ge1:F^i X<X\}
$$
with infinity allowed.

**Theorem.** Fix $0<\alpha<1$ and $0<\lambda<\log_2 3-1$. Under the same inputs as Section 6 there is a nonuniform TC⁰ reduction with the following simultaneous promises for all sufficiently large lengths.

| Clock | YES first descent | NO first descent | YES first hit of 1 | NO first hit of 1 |
|---|---|---|---|---|
| Shortcut | $\le n^\alpha$ | $>(\log_2 3-\lambda)n$ | $\le n+n^\alpha$ | $>(1+\log_2 3-\lambda)n$ |
| Ordinary | $\le n^\alpha$ | $>(1+\log_2 3-\lambda)n$ | $\le n+n^\alpha$ | $>(2+\log_2 3-\lambda)n$ |

The two first-descent columns by themselves require **only the switch compiler** for L-hardness, or only the three-instruction construction for NC¹-hardness. They do not use a predecessor density or common-block theorem. With these same weaker inputs one can also retain the NO first-hit estimates and guarantee that YES reaches a state below $2^{n^\alpha}$ by $n+n^\alpha$.

**Proof.** Take the consecutive records of Section 6, with clock $K$, common odd count $s$, and accepting numerator $E$. Put $r=2K$. We will enter the program after $r$ odd steps, at an integer $Y$ with $Y+1$ divisible by $3^r$. Enlarge the block parameter to $t=2(K+r)+8$ and use the Section 6 choice of $p$ with $R$ enlarged to include $r$. Choose
$$
       v\equiv (E-3^s)2^{-K-p}\pmod{3^{s+r}},\qquad
       Y=\frac{2^{K+p}v-E}{3^s},\qquad
       X=2^r\frac{Y+1}{3^r}-1 .
$$
All displayed values are integers by the congruence. In fact
$$
       X=\frac{2^{r+K+p}v-E'}{3^{s+r}},\qquad
       E'=2^r(E-3^s)+3^{s+r},\qquad 0<E'\le17\cdot 3^{r+K}.
$$
The length selection in Section 3 therefore applies with $m=K+r$ and exponent $s+r$. This leaves a fixed interval of at least $3^{s+r}$ choices before imposing the congruence. As before $n=p+O(R)$ with $R=o(n^\alpha)$. No additional Boolean computation is required.

From $X$ the first $r$ odd steps strictly increase to $Y$. The following $K$ steps cannot return to the height of $X$, since
$$
               2^{-K}Y>(3^r/2^{r+K})X>X
$$
by $9^K>8^K$. Ordinary intermediate odd images are larger than their sources. Then, exactly as in Section 6,
$$
     T^{r+K+h}X=
        \begin{cases}
            2^{p-h}v & \text{on YES},\\
            3^h2^{p-h}v-1 & \text{on NO}
        \end{cases}\qquad(0\le h\le p).
$$

On YES the first shortcut descent occurs at the **exact** clock
$$
                      d_*=\lfloor(r+s)\log_2 3\rfloor+1 .
$$
Indeed $h_*=d_*-r-K$ is positive and $O(K)$. For $0\le h<h_*$ we have $2^{r+K+h}<3^{r+s}$, giving $2^{p-h}v>X$. At $h=h_*$ the positive integer difference $2^{r+K+h_*}-3^{r+s}$ is at least one. Multiplying it by $2^{p-h_*}v$ gives a value larger than $E'$ for large lengths, hence strict descent. The ordinary clock adds $r+s$. Both clocks are $O(K)=o(n^\alpha)$. The first hits from the common block have the same bounds as before since $r=O(R)$.

On NO the trajectory increases over this entire last run. At its end the value is $3^p v-1>3^p$, reached after $r+K+p$ shortcuts and $2r+K+s+2p$ ordinary steps. To get below the initial $X<2^n$ from there needs more than $p\log_2 3-n$ further steps on either clock. To hit 1 needs more than $p\log_2 3$ further steps. Substituting $p=n+o(n)$ gives all four NO bounds. As in Section 6, dispensing with the common block requires only an arbitrary aligned interval with $t+2$ bits for $v$, and retains the stated size bound. $\square$

All the lower bounds here concern finite questions. Even the two widely separated NO deadlines leave open what happens to that trajectory later.

## 8. Decoding on the promised encodings

For the polynomial-width construction the [spacing argument of REDUCTION §6](../programs/REDUCTION.md#6-recovering-a-program-without-executing-its-trajectory) continues to apply. Here one must remove **only** the initial $r$ odd steps of Section 7, taking $Y=3^r((X+1)/2^r)-1$. In Section 6 without this ascent take $Y=X$. Reduce $Y$ modulo $2^{K_0}$ where $K_0$ is the compiler clock before Section 6a's fixed extension. This recovers the residue of the original instruction encoding $B$. The extension changed that encoding by a multiple of $2^{K_0}$. The common-block choice and final padding are invisible in this residue.

In more detail, the compiler writes $B=B_*+\sum_j z_j 2^{t_j}3^{-a_j}$ with $z_j$ a control bit or its complement and all other quantities known from advice. The position and exponent spacings give $2^{t_{j+1}-t_j}\ge16\cdot3^{a_{j+1}-a_j}$ with nondecreasing $a_j$. Bit $t_j$ of $3^{a_j}(Y-B_*)$ recovers $z_j$. The earlier contributions are nonnegative integers totaling less than $2^{t_j}$ and later contributions vanish modulo $2^{t_j+1}$. The extra optional output exchange has known orientation as well.

The stated TC⁰ arithmetic can be evaluated with logarithmic work space and polynomial advice. One can then follow the swaps using a label and instruction counter. To keep source lengths distinguishable, enlarge the polynomial $p$ so that its increments dominate a polynomial bound for all length errors $|n-p|=O(R)$ at consecutive source lengths. This does not affect the congruence selection or asymptotic inequalities. Thus on the promise of **valid encodings of one fixed complete logspace source problem**, the two answers in Section 7 are also in L/poly under the compiler and spacing assumptions. The upper bound does not apply to arbitrary integers even when they satisfy the numerical promises.

## 9. At the input-length checkpoint the two heights approach opposite extremes

For every canonical $n$-bit input, write $Q_n$ for the first $n$ shortcut odd departures counted with multiplicity. The shift formula gives
$$
      3^{Q_n}/2\le T^n X<\tfrac43\,3^{Q_n},\qquad
      1\le T^n X\le 3^n-1.
$$
Indeed the multiplicative term is $3^{Q_n} X/2^n$. Dividing the additive correction by $3^{Q_n}$ gives a sum of terms $2^{j-n}3^{-Q_{j+1}}$ over odd positions $j<n$, totaling less than $1/3$. For the second upper bound use $T(z)+1\le(3/2)(z+1)$ and $X+1\le2^n$.

The protected encoding in Section 7 has $n=p+O(R)$ and $R=o(n^\alpha)$. All but $O(R)$ of the first $n$ shortcut positions are in its constant-parity interval. Consequently for all sufficiently large lengths it also gives the promises

| Answer | Odd departures | Height at the bit-length clock |
|---|---|---|
| YES | $Q_n\le n^\alpha$ | $\log_2 T^n X\le n^\alpha$ |
| NO | $Q_n\ge n-n^\alpha$ | $\log_2 T^n X\ge n\log_2 3-n^\alpha$ |

These bounds require only the compiler and padding, with no fast common block. They locate the role of the first $n$ bits in the long survival proof. Even the maximum possible height $3^n-1$ at this checkpoint could certify at most about $n\log_2 3$ further steps before a hit of 1 using only the factor-of-two decrease bound. Section 7 approaches this limit of that particular argument. No bound on the true maximum stopping time follows.
