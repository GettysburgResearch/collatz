# Tilted inverse rows and the size of a single odd lag

**Proposed written result.** The fair row from [Cycles §3](../signed/CYCLES.md) controls a family of biased rows to **every algebraic order** in the bias. The new step is a positive renewal at a variable length. It propagates an estimate at depths comparable with the reciprocal bias to arbitrarily large depths. The argument needs the rapid fair defect and the uniform positive floor in Cycles, but no regularity theorem for a biased 3-adic law.

Sections 4–5 sharpen this to the **exact exponential rate at fixed bias** for every sufficiently small $|t|$. The upper bound uses a convolution argument on ternary digits. The lower bound adds the supplied-state transfer described in §5. Together they give the exact equation (20) for the counting exponent at small positive speeds.

**Independent of earlier row estimates**, §§4 and 6 give (21), an upper bound on the number of ordinary inverse words at all fixed mean gap lengths $a\ge2$, together with (23), the exact trit $L^q$ exponents of unrestricted geometric gaps for every parameter. Readers interested only in those bounds can start with the notation in §1, the offset and spacing argument before (5), then §§4 and 6.

This gives a quantitative constraint on every possible escape, including ones whose growth varies along the orbit. A single set of starts merging with the reference at equal odd times detects the least forward sizes in the whole component. Nothing here rules out the existence of such a component.

## 1. The uniform estimate

Use odd positive integers, the odd return $\Phi x=(3x+1)/2^{g(x)}$, $g(x)=v_2(3x+1)$, and
$$
  \gamma=\log_2 3,\qquad B=2-\gamma,\qquad \sigma=20/11.
$$
A unit means prime to three. Run inverse steps $v\mapsto(2^a v-1)/3$ from an odd unit $y$, retaining integral paths only. Write $S_i$ for the sum of the first $i$ inverse gaps. The cone condition is $D_i=S_i-\sigma i>0$ at every nonempty prefix. Put
$$
 b(t)=2^{1-t}-1,\quad p_t(a)=b(t)2^{(t-1)a}\quad (a\ge1),\qquad
 M_d(t,y)=3^d\sum_{\substack{\text{integral paths of length }d\\
                               \text{in the cone}}}\prod_{i=1}^d p_t(a_i).
$$
The depth-zero value is one. An inverse path may finish at a nonunit. No path of positive length can start at a nonunit.

For every integer $N\ge1$, uniformly in the unit $y$, depth $d\ge0$ and sufficiently small $|t|$,
$$
  \boxed{\quad c\,2^{-C_N |t|^N d}\le M_d(t,y)
                         \le C\,2^{C_N |t|^N d}.\quad}                \tag{1}
$$
For example, give each such path weight $(3^d2^{-S_d})^{1-t}$. Its total weight has base-two log
$$
   d\,\psi(t)+O(1)+O_N(d|t|^N),\qquad
   \psi(t)=-\gamma t-\log_2 b(t)=Bt+(\log 2)t^2+O(t^3).              \tag{2}
$$
Here $\log$ is natural. The estimate (1) by itself permits a small residual exponential rate at fixed bias. With (13) and (17) the error in (2) is $o(d)$ uniformly in the unit target for each fixed sufficiently small $|t|$.

### The finite depth comparison

Let $V_{u,j}$ be the fair shortcut row $A_{u,j}(y)$ of Cycles (2) and $E_{u,j}$ its signed defect, including $E_{0,0}=1$. Recall the inputs
$$
 V_{u,j}=\sum_{i\le u,r} E_{i,r}2^{-(u-i)}\binom{u-i}{j-r},
 \qquad \sum_r|E_{i,r}|\ll_K(1+i)^{-K},\qquad
 \sum_{i,r} E_{i,r}\gg1 .
$$
All constants are uniform. Deleting one initial even step shows that the part starting odd is $U_d(u,y)=V_{u,d}-V_{u-1,d}/2$, with negative indices zero. Indeed prepending an even step preserves every strict suffix test. Among nonempty suffixes with a given positive odd count the shortest starts at an odd departure. Thus the test on odd starts is exactly our inverse cone test. In particular $U_d$ counts the indicated words of total $u$ with weight $3^d2^{-u}$.

Summation in $u$ gives the exact identity
$$
 M_d(t,y)=b(t)^d\sum_u 2^{tu} U_d(u,y)
         =\sum_{i\ge0}\sum_{r\le d} E_{i,r}\, 2^{ti} b(t)^r .        \tag{3}
$$
Indeed at $q=2^{t-1}$ the binomial series for grade $d-r$ is $b(t)^{r-d}/(1-q)$ and the odd restriction cancels $1/(1-q)$. Absolute convergence at fixed $d$ follows from $V_{i,r}\le 3^r2^{-i}\binom ir$. More quantitatively, weighted terms of grade $r\le d$ and length $i>8d$ have exponentially small sum in $d$, uniformly for small $|t|$. To see this replace $q^i$ by $(3/4)^i$ in the series, paying $(4q/3)^{8d}$ outside. Summing grades through $d$ costs $O((9b(t))^d)$, and $9(2/3)^8<1$. The shifts defining the defect change only the constant.

At zero (3) gives a uniform upper bound and, for large $d$, a uniform positive lower bound. For bounded $d$ one can always take gaps in $[2,7]$ preserving a unit at each step, since $2$ generates the units modulo nine. Now let $0<|t|\ll1$ and $L=\lfloor1/|t|\rfloor$. Then
$$
 \begin{split}
    M_d(t,y)&\asymp1 &&(0\le d\le 2L),\\
    M_d(t,y)&=M_L(t,y)+O_K(L^{-K}) &&(L/2\le d\le2L).              \tag{4}
 \end{split}
$$
The first line uses bounded changes of the positive weights through $u\le8d$ and the exponential tail, with bounded depths handled directly. For the second line, the difference in (3) only uses grades $r\ge L/2$, hence $i\ge L/2$. Through $i\le16L$ the multipliers are bounded and rapid decay applies. Beyond this use the same exponential tail.

### Propagation to all depths

For $j\ge L$ take the cone prefixes of length $j$ with
$$
                      D_j\le D_i\qquad (L\le i\le j).
$$
Let $K_j$ sum their normalized tilted weights as in $M_j$, evaluating a function at the inverse endpoint and retaining only unit endpoints. Let $e_j$ be the omitted nonunit weight. Uniformly for $j>3L/2$,
$$
                      \|K_j1+e_j\|_\infty\ll e^{-cj}.                \tag{5}
$$
Here is the elementary spacing argument behind (5), related to the prefix bound in [Transfer (5)][transfer]. Put $\ell=\lfloor j/16\rfloor,\ p=j-\ell$. The last $\ell$ inverse gaps have total at most $\sigma\ell$. For a fixed initial total $u=S_p$, set
$$
 Z_p=\sum_{i=1}^p 3^{i-1}2^{-S_i},\qquad
 v=2^u(y-Z_p)/3^p .
$$
In the cone $0<Z_p\le(2^\sigma-3)^{-1}$. The integers $2^u Z_p$ are distinct at fixed $u$, since their lowest binary places have odd coefficients and can be stripped successively from the last summand. A prescribed residue of $v$ modulo $3^\ell$ fixes $2^u Z_p$ modulo $3^j$. Its normalized **fair** prefix mass is at most
$$
         3^p2^{-u}(1+O(2^u/3^j))\ll3^{-\ell},
$$
using $u>\sigma p\ge\gamma j$. Each fresh word of length $\ell$ requires just one such residue. Consequently its factor $3^\ell$ cancels, leaving the ordinary fair probability of a total at most $\sigma\ell$, exponentially small by the geometric lower tail. For $S_j\le8j$ there are $O(j)$ prefix totals, and changing to $p_t$ costs at most $\exp(O(|t|j))$. The part $S_j>8j$ has exponentially small weight even without integrality, by the geometric series bound above. This proves (5).

For $d\ge L$ cut at the **last minimum** of $D_i$ on $[L,d]$. The suffix is strictly in its own cone and the prefix satisfies the weak inequality defining $K_j$. Conversely these conditions give the chosen cut uniquely. As a vector on odd units this gives
$$
                    M_d=\sum_{j=L}^d K_j M_{d-j}+e_d .               \tag{6}
$$
Take $f=M_L$. Insert $d=2L$. For $j\le3L/2$ replace $M_{2L-j}$ by $f$ using (4), at cost $O_K(L^{-K})$ after summation since $\|K_j1\|_\infty=O(1)$ there. Bound larger $j$ by (5). Thus, for $\epsilon=C_N L^{-N}$,
$$
        (1-\epsilon)f\le \sum_{L\le j\le3L/2}K_j f
                          \le\sum_{j\ge L}K_j f\le(1+\epsilon)f .
$$
For $d>2L$ divide (6) by $f$. Its lower bound is $(1-\epsilon)$ times the preceding running infimum of $M_i/f$, by keeping $j\le3L/2$. Its upper bound is $(1+\epsilon)$ times the preceding running supremum plus $O(e^{-cd})$. Both extrema run over units and $0\le i<d$. Iteration from (4) proves (1).

## 2. Counting one lag on a putative escape

Fix an escaping odd reference $z$. Its component consists of the odd positive integers $x$ with $\Phi^i x=\Phi^j z$ for some $i,j\ge0$. Their lag $k(x)=j-i$ is unique by nonrepetition. Put
$$
 N_k=\{x:k(x)=k\},\qquad m_k=\min N_k,\qquad
 \lambda=\liminf_{j\to\infty}\frac{\log_2 m_j}{j}.
$$
All lags exist. The map $x\mapsto4x+1$ preserves lag since $\Phi(4x+1)=\Phi x$. It sends multiples of three to units, and every odd unit has an odd predecessor. The forward ray gives $0\le\lambda\le\gamma-1$ by $\Phi x+1\le(3/2)(x+1)$.

For every fixed $k$ the upper counting exponent
$$
        \delta=\limsup_{X\to\infty}
           \frac{\log\#(N_k\cap[1,X])}{\log X}
$$
is the same. It satisfies, with absolute constants,
$$
 \boxed{\quad \frac B{B+\lambda}\le\delta\le 1-c\lambda,\qquad
           \psi(1-\delta)=\delta\lambda+O_N(\lambda^N)
                     \quad(\lambda\downarrow0)\quad}               \tag{7}
$$
for every $N$. In particular $\delta=1$ iff $\lambda=0$, and for small positive $\lambda$,
$$
          1-\delta=\frac{\lambda}{B}
                   -\frac{B+\log 2}{B^3}\lambda^2+O(\lambda^3).
$$
The small-rate assertions are uniform implications for any components with such rates. They presume no examples.

### Corrected sizes and records

By partial summation $\delta$ is the abscissa for $F_k(s)=\sum_{x\in N_k}x^{-s}$. For $s>0$, adjacent sums are comparable with constants depending on $s$. From each $y\in N_{k+1}$ all odd predecessors together contribute $O_s(y^{-s})$ by the geometric bound on $(2^a y-1)/3$. In the other direction send $y$ to itself if a unit, otherwise to $4y+1$. This costs at most a factor five in size, with multiplicity at most two, and each unit has a predecessor of size at most twice its own. This proves independence of $k$.

Use the convergent products and heights
$$
 w(x)=\prod_{i\ge0}(1+1/(3\Phi^i x)),\qquad H(x)=x w(x).
$$
The uniform bound $1\le w(x)\ll1$ follows from [Gap (3)](../signed/GAP.md) for distinct paths. Then $H(\Phi x)=3\cdot2^{-g(x)}H(x)$. In particular
$$
                H(x)\in 3^{k(x)} H(z)\,2^{\mathbb Z}.               \tag{8}
$$
Write $A_i(x)$ for the first $i$ forward gaps' sum. Define $\mathcal R$ by $A_i(y)\le\sigma i$ for all $i\ge1$. Every $x$ has a **first global maximum** at a finite $d$ of $A_i(x)-\sigma i$, including $i=0$, since $A_i(x)\le\gamma i+\log_2 H(x)$. Then $y=\Phi^d x\in\mathcal R$ and the inverse word is strictly in the cone. Conversely each such pair gives precisely this first maximum. This is the record decomposition, as in [Slices (7)][slices], here with the strict test on the inverse side.

On any interval of length $W\ge1$ there are $O(W^{1-\eta})$ elements of $\mathcal R$, with $\eta=1-h_2(1/\sigma)>0$ and $h_2$ binary entropy. Indeed the first $\lfloor\log_2W\rfloor$ shortcut bits have at least $\lfloor\lfloor\log_2W\rfloor/\sigma\rfloor$ odd departures. Each word occurs at most a bounded number of times by the parity bijection, and the binomial tail gives the bound.

When $r_j=\sum_{i\ge j}1/m_i$ is finite and small, (8) improves this to
$$
           \sum_{y\in\mathcal R\cap N_j} y^{-s}\ll_s r_j^s
                                  \qquad(s>1-\eta).                \tag{9}
$$
In fact $w(y)-1=O(r_j)$ since each forward lag occurs once. In each octave $H(y)\in[Y,2Y)$ the value of $H(y)$ is fixed, so all $y$ lie in one interval of length $O(Yr_j)$. A nonempty octave has $2Y\ge m_j\ge 1/r_j$. Hence the octave contributes $O(Y^{-s}(Yr_j)^{1-\eta})$. Sum the geometric series. Without any condition on $r_j$, the reciprocal mass of **all** records is finite by the preceding interval estimate on dyadic shells.

### Proof of (7)

For $s=1-t>0$ the contribution of inverse cone words of length $d$ at an odd unit $y$, weighted by $x^{-s}$ at the start, is comparable to
$$
                         y^{-s}2^{\psi(t)d} M_d(t,y)               \tag{10}
$$
by the height identity and bounded correction. For a lower bound on $F_k(s)$ we may choose any unit $y\in N_{k+d}$ of size at most $5m_{k+d}$, without a record test. Even just the fair mass at $|S_d-2d|\le\sqrt d$ is $\gg1$, by Cycles (2) and $U_d=V_{u,d}-V_{u-1,d}/2$, whose leading term is $A(y)2^{-u}\binom{u-1}{d-1}$. For $0<s<1$ this yields
$$
              F_k(s)\gg_s m_{k+d}^{-s}2^{(1-s)(Bd-\sqrt d)}.
$$
Take a liminf subsequence for $m_{k+d}$ to get the lower bound on $\delta$.

For $\lambda>0$ and $0<t<\eta/2$ sufficiently small, (1), (9) and (10) give
$$
 \begin{array}{ll}
   F_k(1-t)=\infty &\text{if }\psi(t)-C_N t^N>(1-t)\lambda,\\
   F_k(1-t)<\infty &\text{if }\psi(t)+C_N t^N<(1-t)\lambda .
 \end{array}                                                       \tag{11}
$$
The first line again takes one unit per depth. For the second use the disjoint record decomposition, summing first at each $d$ over $y\in\mathcal R\cap N_{k+d}$. Nonunits occur only at $d=0$. For every $0<a<\lambda$ one has $r_j\ll_a2^{-aj}$ for $j\to\infty$, so choosing $a$ close enough to $\lambda$ gives geometric convergence. Taking $N=2$ and $t=c\lambda$ small proves the upper bound in (7). For small $\lambda$, $0<1-\delta\le\lambda/B$, so letting $t$ approach $1-\delta$ from both sides in (11) proves the all-orders assertion. The expansion follows from (2).

## 3. Slower growth

For $0<\beta\le1$ put $L_\beta=\liminf_{j\to\infty}j^{-\beta}\log_2m_j$ and $D(j)=F_j(1)$. Then
$$
 \liminf_{j\to\infty}\frac{-\log_2 D(j)}{j^\beta}=L_\beta,
 \qquad
 \sup\left\{a\ge0:\sum_{x\in N_k}\frac{2^{a(\log_2 x)^\beta}}x
                 <\infty\right\}=\frac{L_\beta}{B^\beta}
                          \quad (0<\beta<1).                       \tag{12}
$$
The first formula includes $\beta=1$. Infinite values are allowed. Indeed $1/m_j\le D(j)$, and (10) at zero bias bounds $D(j)$ by a constant times the total reciprocal mass of records at lags $\ge j$, in particular a finite quantity. For any $0<a<L_\beta$, $r_j\ll_a 2^{-aj^\beta}$ by first choosing a slightly larger exponent. Use (9) at $s=1$ and sum, losing an arbitrarily small amount in $a$. This proves the first formula including the zero case.

For the second formula the central band at a unit $y\le5m_{k+d}$ gives the upper bound on the supremum because $\log_2 x\ge Bd-O(\sqrt d)$ there. For the lower bound fix $a>0$ with $aB^\beta<L_\beta$. Tangency of $v^\beta$ at $Bd$ gives
$$
   a(\log_2 x)^\beta\le a(Bd)^\beta+t_d(\log_2 x-Bd),
                      \qquad t_d=a\beta(Bd)^{\beta-1}.
$$
Use (10) with $t=t_d$ at large record depths, followed by (1) with $N=2$ and (9). The contribution at $d$ is at most
$$
          C\,2^{a(Bd)^\beta+O(t_d^2 d)}r_{k+d}^{1-t_d}.
$$
Here $t_d^2 d=o(d^\beta)$ and the constants in (9) are bounded near $s=1$. The series converges. Each fixed depth costs finitely by bounding the extra factor by $O(x^{\eta/2})$ and using the geometric gap tails and the record count. This proves (12).

An escape would obstruct the [balanced-word lower bound](../signed/BRIDGE.md), and that bound must also exclude other positive cycles. The estimates concern inverse words with a strict cone and one fixed odd lag. The alternatives in (7) still allow both slow and fast escape.

[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[slices]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/SLICES.md

## 4. Sharpening the upper bound by convolution on the trit tree

In fact, for every **fixed** sufficiently small $|t|$,
$$
               \boxed{\displaystyle\lim_{d\to\infty}
                   \frac1d\log_3\sup_y M_d(t,y)=0.}                \tag{13}
$$
The supremum is over odd units. Thus the convergence line of (11) holds with the term $+C_Nt^N$ deleted. The complementary infimum estimate is proved separately in §5.

We give the details since uniformity in the highest-mass residue is essential. The argument uses the general idea of inverse estimates for convolution in [Shmerkin][shmerkin]. All trit-tree estimates used here are proved below. Norms on finite groups use counting measure. A length-$n$ trit vector is a residue modulo $3^n$, read from the least significant digit.

### Independent blocks

Fix a sufficiently large $L$, now independent of $t$. A block of length $j\ge L$ consists of all gap words satisfying the cone and $D_j\le D_i$ for $L\le i\le j$. Use the product weights $p_t$ without renormalizing the restriction. There is no integrality filter at this stage. A list $\mathbf j$ of blocks gives a subprobability measure $\mu_{\mathbf j}$ on trit vectors of length $n=\sum j_i$, by concatenating independently and taking $Z_n\bmod3^n$. For a block or concatenation the residue test $Z_n\equiv y$ is exactly integrality from $y$, by successive reduction modulo three. The normalized mass $3^j\|\mu_{(j)}\|_\infty$ is therefore $O(e^{-cj})$ for $j>3L/2$ by (5).

Fix any real $q>1$ and set
$$
    E(\mathbf j)=\|\mu_{\mathbf j}\|_q^q,\qquad
    P=\limsup_{n\to\infty}\frac1n\log_3
                  \sup_{\sum j_i=n} E(\mathbf j).
$$
We prove $P\le1-q$. At concatenation the offset identity is $Z_{d+m}=Z_d+3^d2^{-S_d}Z'_m$. Thus
$$
     E(\mathbf a\mathbf b)\le E(\mathbf a)E(\mathbf b).             \tag{14}
$$
Indeed, fix a first residue $a$ of length $d$ and expose each word in the first list that gives that residue. After division by $\mu_{\mathbf a}(a)$, the remaining measure is a probability mixture of translates and unit multiples of $\mu_{\mathbf b}$. Each component keeps the full suffix subprobability mass. The triangle inequality followed by summing over disjoint $a$ gives (14).

Suppose $P>1-q$ and take lists with $n\to\infty$, $\log_3E=Pn+o(n)$. For each $\xi>0$ all lists of total length $s$ satisfy $E\le C_\xi 3^{(P+\xi)s}$. The total length in blocks larger than $M$, as a proportion of $n$, has limsup tending to zero as $M\to\infty$. Indeed each such block costs at most $3^{(1-q)j}$ by (5) for $M$ large enough. Split at all those blocks, using (14) and the $C_\xi$ bound on at most $1+n/M$ remaining lists. If their removed length is $b$, then
$$
     Pn+o(n)\le (1-q)b+(P+\xi)(n-b)+(1+n/M)\log_3 C_\xi .
$$
First let $M$ grow and then $\xi$ decrease. In particular the longest block is $o(n)$. Every cut at a block boundary with the two lengths comparable to $n$ has both sublists attaining $P$ up to $o(n)$ in the log, again by (14).

### Convolution estimate on a maximizing sequence

Let $\mu$ be the measure of any such maximizing sequence, with length written $m$. For fixed $\alpha>0$ and every probability $\nu$ on $\mathbb Z/3^m$ with $\|\nu\|_\infty\le 3^{-\alpha m}$ we claim
$$
                    \|\mu*\nu\|_q\le e^{-cm}\|\mu\|_q              \tag{15}
$$
for all sufficiently large $m$. The constant is uniform in $\nu$. The same holds after multiplying $\mu$ by a unit, by changing coordinates. We may assume $0<\alpha\le1$.

Take the probability $Q(x)=\mu(x)^q/E$ where $E=\|\mu\|_q^q$. Use windows of a fixed length $h$, at any one offset modulo $h$, with short initial and final windows as necessary. At each node (a specified preceding prefix of positive mass), let $p$ and $r$ be the conditional distributions for the next window under $\mu$ and $Q$. Call a full window flat if $\max r\le2\cdot3^{-h}$. We first show that for every fixed $\rho>0$, with $h$ chosen sufficiently large, the $Q$-probability of at least $\rho m/h$ flat windows at **any one offset** is exponentially small.

At prefix $z$ write $R(z)=\mu[z]/Q[z]^{1/q}$ using cylinder masses. At one window the conditional expectation under $Q$ of the ratio of the new $R$ to the old is
$$
       \sum_u r(u)^{1-1/q}p(u)\le\|p\|_q .
$$
If the full original blocks lying inside the window have total length $\ell$, we have a conditional norm bound from the definition of $P$. Expose the full gap words in all blocks beginning before the left endpoint, including the one straddling it if present. They determine the specified prefix. The complete blocks inside the window are independent of these data. Projection through the last such complete block gives a translate of their normalized law scaled by a power of three and a unit. This scaling embeds the $\ell$ trits injectively in the projected window. Projection can only increase the norm, and averaging over the exposed words cannot exceed the largest component norm. Thus, if the interior list has total mass $a$,
$$
                  \|p\|_q\le C_\xi^{1/q}3^{(P+\xi)\ell/q}/a .
$$
For $\ell=0$ use $a=1$ and the trivial norm bound. On a flat window the stronger bound $2\cdot3^{-h(1-1/q)}$ follows from the displayed expectation directly. Relative to the preceding upper bound this saves a factor at most $3^{-\kappa h}$ for large $h$, where $\kappa=(P+q-1)/(2q)>0$.

The $R$ ratios telescope from $R(\varnothing)=\|\mu\|_1$ to $R(x)=E^{1/q}$. Moreover $\prod a\ge\|\mu\|_1$ because only disjoint whole blocks are included. Thus if $G$ is the flat count at the chosen offset and $b$ the number of windows, iterating the conditional estimates gives
$$
 E^{1/q}\,\mathbb E_Q 3^{\kappa hG}
        \le C_\xi^{b/q}3^{(P+\xi)\sum\ell/q}.                       \tag{16}
$$
The length omitted from $\sum\ell$ is at most $2Mb$ plus the total length of blocks larger than $M$. Choose $\xi$ small, then $M$ large, then $h$ large compared with $M$ and $\log C_\xi$. Since $\log_3 E=Pm+o(m)$, the right side divided by $E^{1/q}$ is then at most $3^{\kappa\rho m/2}$ for large $m$. This proves the desired exception estimate by Markov's inequality, summed over the $h$ offsets.

For $\nu$, call a digit split when its conditional probabilities have maximum $\le1-\epsilon$. Except for exponentially small $\nu$-mass there are at least $\alpha m/4$ splits, for sufficiently small fixed $\epsilon>0$. Indeed the conditional expectation of the reciprocal square root of the probability of the digit drawn is at most $\sqrt3$ at a split and $1+\sqrt{2\epsilon}$ otherwise. Divide each reciprocal square root by the corresponding bound. Their product has expectation at most one, while on the exceptional event it is at least $3^{\alpha m/2}3^{-\alpha m/8}(1+\sqrt{2\epsilon})^{-m}$, proving the assertion.

Remove both exceptional sets, taking $\rho=\alpha/16$ in (16). The loss in the convolution norm is exponentially small relative to $\|\mu\|_q$, by the triangle inequality and the definition of $Q$. Partition the remaining $\nu$ paths among the $h$ offsets so that at their assigned offset at least $\alpha m/(8h)$ full windows start at a split. For each group **every pair** of retained paths has at least $\alpha m/(16h)$ windows which start at a split and are nonflat on the $Q$ side.

For clarity, at a pair of prefix nodes use the original conditional probabilities $r$ of $Q$ and $v$ of $\nu$ in the next window. The one-window norm
$$
                        \|r^{1/q}*v\|_q
$$
is at most one. At a split and nonflat window it is at most a constant $\theta<1$ depending only on $h,q,\epsilon$. Indeed equality by strict convexity would require invariance of $r$ under the difference between two support digits of $v$ distinct modulo three. This difference generates the cyclic group modulo $3^h$, forcing $r$ uniform. Compactness with $\max r\ge2\cdot3^{-h}$ gives a uniform gap.

These bounds multiply along paths. At each pair of nodes take the norm of the convolution of the remaining conditional $Q^{1/q}$ and $\nu$, restricted to retained leaves **without renormalization**. Group by the next output window. For each pair of input windows the carry simply translates the remaining output. Explicitly, writing $T$ for the node norm, $T_{u,w}$ for child-pair norms and $s$ for the window length, the triangle inequality gives
$$
 T\le \left(\sum_{c\bmod3^s}
        \left(\sum_{u+w\equiv c\bmod3^s} r(u)^{1/q}v(w)T_{u,w}\right)^q
       \right)^{1/q}
   \le \|r^{1/q}*v\|_q\max_{u,w} T_{u,w}.
$$
Empty or zero-probability nodes have norm zero and leaf norms are at most one. Following a maximizing child at every step therefore costs at most $\theta^{\alpha m/(16h)}$. At the root $Q^{1/q}=\mu/\|\mu\|_q$. Sum over the fixed $h$ groups to prove (15).

### Separating the prefix, and summing the cuts

Return to the maximizing lists of length $n$. Cut at a block boundary with $n/32\le d\le n/16$ and put $m=n-d$. For the prefix and suffix write $E_1,E_2$ for their energies. Both logs are $P$ times their respective lengths up to $o(n)$. Prefix totals $u>8d$ have total mass $O(3^{-d}e^{-cd})$ by the same geometric bound as in §1. Their contribution in norm is at most that mass times $E_2^{1/q}$ by the triangle inequality.

Fix $u\le8d$. Group the prefix by its residue $a$ modulo $3^d$, with group mass $p_{a,u}$. Within each nonempty group define $\nu_{a,u}$ as the probability distribution of $(Z_d-a)/3^d\bmod3^m$. Different words in a group give distinct points, since $2^u Z_d$ are distinct integers bounded by $2^u/(2^\sigma-3)$, less than $3^n$ for large $n$. The suffix therefore forms a convolution with this distribution, with unit multiplier $2^{-u}$. All groups with $\|\nu_{a,u}\|_\infty\le 3^{-\alpha m}$ together cost in $q$th power of the norm at most $e^{-cqm}E_1 E_2$ at this $u$, by (15) and disjoint first residues.

For the other groups, since each word atom is distinct,
$$
 \sum_{\text{other }a}p_{a,u}^q
 \le 3^{q\alpha m}\sum_{w\text{ prefix}}p_t(w)^q
 \le 3^{q\alpha m-(1+\zeta)(q-1)d}.
$$
Here $p_t(w)$ denotes the product weight. Some $\zeta>0$ works since $S_d>\sigma d$ gives $p_t(w)\le(b(t)2^{-(1-t)\sigma})^d\le3^{-(1+\zeta)d}$ at small $|t|$. Choose $\alpha>0$ small enough that this bound is exponentially smaller than $E_1$. The trivial convolution bound costs just the additional factor $E_2$ in $q$th power. Summing the norms over $O(n)$ totals now gives $\log_3 E\le Pn-cn+o(n)$ for some $c>0$, a contradiction.

Hence $P\le1-q$ for every $q>1$. The maximum atom of each list is at most its $q$-norm, giving at most $3^{-n+o(n)}$ uniformly in lists for fixed $L$, by letting $q$ grow. Finally every cone word of length $d$ decomposes by repeatedly cutting at the last minimum after $L$, with a final remainder shorter than $L$. Ignoring cut compatibility only increases the count. The number of lists is at most $\sum_{k\le d/L}\binom dk$, by marking cut positions, and the normalized cost of the final remainder is at most $3^L$. Thus the upper exponential rate in (13) is at most a quantity tending to zero as $L\to\infty$. The reverse bound for the supremum follows by averaging over all residues. The average equals the ordinary cone probability, bounded below since the iid $p_t$ gaps have mean greater than $\sigma$ (take a sufficiently large first gap and sum exponential lower tails for later prefixes). This proves (13).

[shmerkin]: https://arxiv.org/abs/1609.07802

## 5. Matching lower bound by entropy transfer

We prove, for every fixed sufficiently small $|t|$,
$$
          \boxed{\displaystyle
           \lim_{d\to\infty}\frac1d\log_3\inf_y M_d(t,y)=0.}        \tag{17}
$$
The additional written input is the supplied-state construction in [Tilted entropy transfer][tilt] through its formula (4) and the uniform word-information law immediately following it, using [Weaver, Theorem 5][weaver]. We verify its absolute-continuity assumption directly near the fair parameter, following the idea of [Leen][leen] to keep track of the carry entropy.

### A trit entropy bound

For a 3-adic random variable $X$ let $h_j(X)$ be $\log3$ minus the conditional entropy of trit $j$ given the previous trits, numbering from one. All entropies in this section use natural logs. For a law $P$ on one trit let $D(P)=\log3-H(P)$ and $z(P)=\sum P(a)e^{2\pi i a/3}$. We use, for independent trits of laws $P,Q$,
$$
                   D(P*Q)\le 8 D(P)D(Q).                            \tag{18}
$$
Indeed $\tfrac12|z(P)|^2\le D(P)\le2|z(P)|^2$ by Pinsker and the chi-squared bound, and the Fourier coefficients multiply. Conditional on the separate lower trits of independent summands, the carry is known, so this inequality bounds the entropy deficit in their sum from above. Translations and multiplication by a 3-adic unit preserve each conditional entropy since they permute trit cylinders.

### Absolute continuity near the fair parameter

Let $Y=\sum_{i\ge1}3^{i-1}2^{-S_i}$ in $\mathbb Z_3$ for unrestricted iid $p_t$ gaps. Write $a$ and $H$ for the mean and entropy of a gap. At zero bias $a=2$ and $H=2\log2$. The numbers $h_j=h_j(Y)$ are nonincreasing, by conditioning on the first gap in $Y=2^{-G}(1+3Y')$ with $Y'$ an independent copy.

Choose a small fixed $\xi>0$ and let $m=\lceil(a/\gamma-1+\xi)d\rceil$. Condition on the prefix total $u=S_d$ and residue $r=Z_d\bmod3^d$, using a fixed integer representative. Then
$$
       (Y-r)/3^d=2^{-u}(C+Y'),\qquad
       C=(2^u Z_d-2^u r)/3^d,
$$
with $Y'$ independent of all prefix data. The carry $C$ is an integer, and
$$
           H(C\bmod3^m\mid u,r)\ge d(H-\log3)-o(d).                \tag{19}
$$
Indeed $2^uZ_d<3^{d+m}$ with probability tending to one, since $S_d/d\to a$ and the real $Z_d$ are almost surely bounded along the infinite word by $a>\gamma$ and the strong law. On this event $(u,r,C\bmod3^m)$ recovers the whole word by distinctness at fixed total. The exceptional part costs $o(d)$ entropy. Its contribution to the sum of word informations is $o(d)$ by Cauchy–Schwarz since the sum of iid gap informations has second moment $O(d^2)$, and the event indicator costs at most $\log2$. Also $H(u)=O(\log d)$ by the geometric entropy bound at fixed mean, and $H(r)\le d\log3$.

Let $e_j$ be the conditional trit deficits of $C$ given $(u,r)$, averaged over these variables. By (19), $\sum_{j\le m} e_j\le m\log3-d(H-\log3)+o(d)$. For any small enough fixed $\epsilon>0$ this is at most $\epsilon m$ for large $d$ by taking $\xi$ and then $|t|$ sufficiently small. This uses precisely the equality $H=a\log2$ at $t=0$. Conditional independence and (18) give $h_{d+j}\le8 e_j h_j$. Average over the upper half of $1\le j\le m$ to obtain
$$
                 h_{d+m}\le16\epsilon h_{\lfloor m/2\rfloor}.
$$
For large $d$ and the indicated parameters $m/2>(d+m)/20$. Consecutive $d+m$ have bounded gaps. Thus $h_N\le16\epsilon h_{\lfloor N/25\rfloor}$ for all sufficiently large $N$. Choose $\epsilon$ so small that $16\epsilon<25^{-2}$. Iteration gives $\sum_jh_j<\infty$. These partial sums are exactly the relative entropies of the finite projections against Haar. Hence the cylinder density martingale is uniformly integrable and $Y$ has an absolutely continuous law.

### Keeping the cone while prescribing the target

Here $p_t$ is geometric with parameter $1-2^{t-1}$, $a>\sigma$, and $H>\log3$ near zero. Use the supplied-state result just specified. In the notation above it gives the following. For every $\epsilon>0$ and sufficiently large $k$, **each** odd positive unit has at least $\exp(k(H-\log3-\epsilon))$ integral inverse words of length $k$ ending in a unit with $|S_k/k-a|<\epsilon$. Indeed the rule of that result has mean gap within any prescribed tolerance of $a$ and conditional choice entropy at least $H-\log3$ minus any prescribed tolerance. Its uniform law gives the count by retaining words of typical information and clock, using tolerances smaller than $\epsilon$. We do not need an exact total.

Fix such a $k$ and $\epsilon<a-\sigma$. As $\log p_t(w)=k\log b(t)+(t-1)S_k\log2$ and $H=-\log b(t)-(t-1)a\log2$, these words have combined normalized weight at least $\exp(-C\epsilon k)$. Start at the prescribed $y$ and first take a legal gap greater than $\sigma(k+1)$ and at most $\sigma(k+1)+6$ ending in a unit. Repeat the $k$-blocks, then finish with fewer than $k$ legal gaps in $[2,7]$ preserving units. The first gap pays for every within-block deficit, since each completed block has positive excess. The extreme pieces have normalized weight bounded below by a positive constant depending on $k,t$ only. Summing the block weights gives
$$
                     M_d(t,y)\gg_{k,t}\exp(-C\epsilon d).
$$
Let $\epsilon$ decrease. This proves the lower direction of (17). The upper direction follows by averaging over all residues, since the mean of $M_d$ is at most one and all nonunit entries vanish at positive depth.

### Exact small-speed law

In (11) the errors $C_Nt^N$ can now be deleted on both lines for fixed sufficiently small $t>0$, by (13) and (17). In fact the fixed-bias estimates suffice for convergence and divergence since the inequalities are strict. By (7), $1-\delta\to0$ as $\lambda\to0$, so by continuity for all sufficiently small $\lambda\ge0$ we obtain
$$
   \boxed{\quad -\gamma(1-\delta)-\log_2(2^\delta-1)
                                =\lambda\delta .\quad}             \tag{20}
$$
The left side decreases strictly in $\delta\in(0,1]$, determining $\delta$ uniquely there. The all-orders bound (7) and the slower-rate formulas (12) were derived without this supplied-state input.

[weaver]: https://rstation.ai/problems/collatz/papers/127
[leen]: https://doi.org/10.5281/zenodo.23268832
[tilt]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase4/TILTED_ENTROPY_TRANSFER.md

## 6. Every positive bias and ordinary inverse counts

There is a stronger application of §4. Write $N_d(u,y)$ for the number of **all** integral inverse words from $y$ of length $d$ and total $u$, with no cone test. Uniformly for $u/d\to a$ finite and $a\ge2$ and for odd targets with $\log y=o(d)$,
$$
       \boxed{\displaystyle
       N_d(u,y)\le 2^{[a h_2(1/a)-\gamma]d+o(d)}.}                 \tag{21}
$$
Near $a=2$ on this side, the fixed-total lower bound of [Tilted entropy transfer (1)][tilt] matches this exponent under its stated inputs. For larger $a$ this is an upper bound only. The proof of (21) uses neither the supplied-state theorem nor the fair row expansion.

### Exact unrestricted trit exponents at every parameter

First, uniformly in **all** unit residues $y$ and $d\le u\le C d$ for fixed $C$, we have
$$
                 N_d(u,y)\le 2^{r(u-d)+o(d)},\qquad r=\gamma-1.    \tag{22}
$$
In fact let $\mu_d^\theta$ denote the residue law of $Z_d$ for unrestricted iid geometric gaps of **any** parameter $0<\theta<1$, with $p(a)=\theta(1-\theta)^{a-1}$. Then for every real $q>1$,
$$
   \boxed{\displaystyle
     \lim_{d\to\infty}\frac1d\log_3\sum_z\mu_d^\theta(z)^q
       =\max\left(1-q,\log_3\frac{\theta^q}{1-(1-\theta)^q}\right).} \tag{23}
$$
The first lower bound is the minimum over $3^d$ atoms. The second follows because merging word atoms only increases the sum of $q$th powers. This is an exponential-rate assertion. Equality with the first term does not imply bounded $L^q$ density norms.

For the upper bound apply §4 with one unrestricted gap per block. In (14) there is just one list at each length. Suppose the limsup $P$ exceeds both displayed terms. All blocks have length one, so the large-block estimate is unnecessary and the proof through (16) is unchanged. For the last cut choose $K$ large enough that the probability of a prefix total $>Kd$ is $O(3^{-d}e^{-cd})$ by the geometric tail. Choose $d=\lfloor\epsilon n\rfloor$ with fixed $\epsilon>0$ so small that $(K+1)\epsilon<\gamma$. Since $Z_d\le(3/2)^d$, the words in each group of total $u\le Kd$ are still distinguished modulo $3^n$. For the exceptional groups use
$$
         \sum_{\text{other }a}p_{a,u}^q
           \le 3^{q\alpha(n-d)}\left(\sum_{e\ge1}p(e)^q\right)^d.
$$
By the strict supposition on $P$ this is exponentially smaller than $E_1$ if $\alpha>0$ is sufficiently small. The same contradiction as in §4 proves (23).

For $\theta<1/3$, $\sum p(e)^q\le\theta^{q-1}<3^{1-q}$. Letting $q$ grow in (23) gives a maximum trit mass $3^{-d+o(d)}$. Every word of total $u$ has weight $\theta^d(1-\theta)^{u-d}$. Divide by it and let $\theta\uparrow1/3$ to get (22), uniformly on bounded ranges of $u/d$.

### The critical cone

Replace $\sigma$ in the inverse cone by $\gamma$ and write $M_d^\gamma$ for this row. For **every** fixed $0<t<1$,
$$
                  \sup_y M_d^\gamma(t,y)=2^{o(d)}.                \tag{24}
$$
To apply §4 again, use the same last-minimum blocks, now with $D_i=S_i-\gamma i$. The maximum word probability bound holds because $\log_2 b(t)\le-2t$ by concavity, so $b(t)2^{-(1-t)\gamma}<1/3$. For the separation step use the cutoff $K$ and the small cut proportion just used for (22).

It remains to bound single blocks of length $j$ tending to infinity at fixed $L$. Discard $S_j>Kj$ at exponentially small normalized cost. For a fixed remaining total $u$, put $v=u/j$. First, $Z_j\le j/3$ in the critical cone. By spacing in one residue the count is at most $1+(j/3)2^u/3^j$. Second, in these blocks $S_j-S_L\le\gamma(j-L)$ by the last-minimum condition. There are $O_{K,L}(j^L)$ choices through $L$. Each legal choice determines a target for its suffix, so by (22) the full count is at most $2^{r^2 j+o(j)}$. Combining both bounds, the normalized log weight in base two per gap is at most
$$
       \gamma+\log_2 b(t)-(1-t)v+\min(v-\gamma,r^2)+o(1)
           \le \log_2 b(t)+t(\gamma+r^2)+o(1)<0
$$
for large $j$, since $v\ge\gamma$ and $\gamma+r^2<2$. This gives exactly the large-block estimate needed for (14)–(16), even with a threshold depending on $L$. Sum the lists as before to obtain (24). The lower bound on the supremum again follows by averaging.

### Removing the cone

For a legal word from $y$ all intermediate states are positive, whence $0\le Z_i<y$ and $S_i>\gamma(i-1)-\log_2 y$. Choose an integer $R>2\gamma+\log_2 y$ with $R=O(1+\log y)$. Prepend that gap to every word, using any odd positive representative of $(1+3y)2^{-R}$ modulo $3^{d+1}$ as the new target. After the first inversion the target agrees with $y$ modulo $3^d$, so all the appended words are legal. They now satisfy the critical cone. By (24),
$$
          N_d(u,y)\,3^{d+1} b(t)^{d+1}2^{-(1-t)(u+R)}
                        \le 2^{o(d)} .
$$
For $a>2$ choose $1-2^{t-1}=1/a$, and for $a=2$ let $t\downarrow0$ after taking the upper limit. This gives (21). The result controls exponential rates. At the balanced clock $a=2$ it does not supply the multiplicative constant needed in the [bridge sum](../signed/BRIDGE.md).

### Consequence for primitive multiplicative characters

For $0<\theta\le1/2$ the second moment in (23) is $3^{-d+o(d)}$. Consequently every primitive Dirichlet character $\chi$ modulo $3^n$ satisfies
$$
        |\mathbb E_\theta\chi(Z_n)|\le3^{-n/4+o(n)},\qquad
        |\mathbb E(\chi(Z_n)\mid S_n=u)|\le3^{-n/4+o(n)}
                                  \quad(u/n\to a\ge2,\ a<\infty).    \tag{25}
$$
The conditional law is uniform over compositions of $u$. This gives the exponential rate discussed in [Dirichlet coefficients §8][dirichlet] for every geometric ratio $1-\theta\ge1/2$. Boundedness of the normalized second moments is a separate question. The fair-parameter spectrum itself was already known, as discussed [here][renyi].

For completeness use the half-word split from [Dirichlet coefficients][dirichlet]. Take $m=\lceil n/2\rceil$, $d=n-m$. On $1+3^m z$ the character is $e^{2\pi i b z/3^d}$ for a unit $b$, by the product formula modulo $3^n$ and primitivity. Thus
$$
           \chi(Z_n)=\chi(Z_m)\exp(2\pi i b\,2^{-S_m}Z_m^{-1} Z'_d/3^d).
$$
At fixed prefix total the map $Z_m\mapsto b\,2^{-S_m}Z_m^{-1}$ permutes units modulo $3^d$. The complex prefix masses grouped by this frequency have $\ell^2$ norm at most $\|\mu_d^\theta\|_2$, since the unrestricted projection of $Z_m$ is precisely $\mu_d^\theta$. The suffix masses have the same bound, even with a total test imposed. Cauchy–Schwarz and Parseval cost at most $3^{d/2}\|\mu_d^\theta\|_2^2$ per prefix total. For the unconditional estimate sum through $O_\theta(n)$ totals with cutoff large enough for an exponentially smaller remainder. For the conditional estimate take $\theta=1/a$, sum through $u$ with the matching suffix total, and divide by $\Pr_\theta(S_n=u)=3^{-o(n)}$ by Stirling. This proves (25).

[dirichlet]: https://rstation.ai/problems/collatz/papers/336
[renyi]: https://rstation.ai/r/collatz/posts/202
