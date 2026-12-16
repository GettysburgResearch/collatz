# Maximum incoming gain and the positive integer boundary

**PROPOSED.** See the [prior work comparison](PRIOR.md) for closely related stopping arguments and the distinction between the maximum and a density. An inverse statistic has a sharp weak-$L^2$ law for ternary Haar measure. Its extreme values along the positive integers encode the minimum corrected heights of all escaping components. No statistical model for ordinary integers is assumed. The remaining pointwise estimate is OPEN. Positive cycles require a separate argument.

## 1. Exact inverse domain

Use the positive integer shortcut $T(y)=(3^u y+u)/2$, $u=y\bmod 2$. Read a word $w$ of $n$ bits in **forward** order. For prefixes write
$$
q_i=\sum_{j<i}u_j,\qquad g_i=3^{q_i}2^{-i},\qquad
R_i=\sum_{j<i}\frac{u_j}{3g_j}.
$$
At the end abbreviate $q=q_n$, $g_w=g_n$, $R_w=R_n$ and $B_w=3^q R_w\in\mathbb Z$. The affine map and its endpoint domain are
$$
T_w(y)=g_w(y+R_w),\qquad
E_w=\{z\in\mathbb Z_3:2^n z=B_w\bmod 3^q\}.
$$
The two inverse steps are $2z$ and $(2z-1)/3$, with the latter allowed only for $z\equiv2\bmod 3$. Membership in $E_w$ suffices at **all** intermediate steps. The full inverse $(2^nz-B_w)/3^q$ is integral at three, and every forward affine step preserves this integrality. At a positive integer endpoint, the inverse steps then return positive integers of precisely the prescribed parities. With normalized Haar measure $\mu$, define
$$
D(z)=\sup_{w:z\in E_w}g_w,\qquad \mu(E_w)=3^{-q}.
$$
Include the empty word. In particular $1\le D(z)\le z$ on positive integers. At these endpoints the maximum is attained. Any witness of gain at least one starts at $y\le z$. From each such $y$ only the first visit to $z$ need be considered, since every nonempty positive loop has multiplier strictly below one by the affine identity.

## 2. A stopping line in reverse time

For $s>1$, let $\mathcal W_s$ consist of words with $g_w\ge s$ and every **proper suffix** of gain below $s$. Their union of domains contains $\{D>s\}$ and is contained in $\{D\ge s\}$, by taking the shortest crossing suffix. Then
$$
s\le g_w<3s/2,\qquad g_i>1\quad (1\le i\le n).
$$
The prefix condition follows by division by the gain of the complementary suffix. Generate independent bits backwards with probability $3/4$ of one. The product $G_k$ of the first $k$ reverse multipliers starts at 1 and hits $s$ at some finite time $\tau$ almost surely, by positive log drift. Each stopped word has probability
$$
\frac{3^q}{4^n}=g_w^2\mu(E_w).
$$
Consequently the sum of domain masses lies between $4/(9s^2)$ and $1/s^2$.

Substantial mass has small **real** displacement. Under this same law,
$$
R_w\le\frac{1}{3s}\sum_{k=1}^{\tau}G_k,\qquad
\mathbb E\sum_{k<\tau}G_k\le 6s.
$$
Indeed $1/g_i=G_{\tau-i}/G_\tau$. For the second bound telescope the conditional expected increments $G_k/4$ up to $\tau\wedge m$, where the final product is below $3s/2$, then use monotone convergence. Thus $\mathbb E R_w\le 5/2$. Retaining $R_w\le 6$ keeps more than half the probability and at least $2/(9s^2)$ of **summed** Haar mass.

## 3. Overlap at all trit depths

For fixed $A\ge6$ let $M_{s,A}(z)$ count stopped words with $R_w\le A$ and $z\in E_w$. Set $\alpha=\log_3 2$, $\theta=h_2(\alpha)<1$, with $h_2$ binary entropy in bits. For each retained $w'$ of depth $q'$ and each $d\ge0$,
$$
\sum_{\substack{w\ {\rm retained},\ q=q'+d\\E_w\cap E_{w'}\ne\varnothing}}
\mu(E_w)\ \ll_A\ 3^{-(1-\theta)d}\mu(E_{w'}).                 \tag{1}
$$

To prove this, each depth $q$ permits at most one length $n$, since
$0\le q\log_2 3-n-\log_2 s<\log_2(3/2)<1$.
Put $\ell=n-n'\ge0$. Then $2^\ell/3^d\in(2/3,3/2)$.
Intersection forces $B_w\equiv 2^\ell B_{w'}\pmod{3^{q'}}$. Fix the first $\ell$ bits $v$ of $w$. Concatenation gives
$B_w\equiv 3^{q-q_\ell}B_v\bmod 2^\ell$.
The two moduli are coprime, and $0\le B_w\le A3^q$, leaving $O_A(1)$ possible intercepts per prefix. For fixed $n,q$, an intercept identifies the word. In fact its launch class is $-B_w3^{-q}\bmod 2^n$ and this fixes all $n$ parities. To see that the class realizes the word, the integrality of the final affine value forces each intermediate value to be integral, since odd numerators cannot cancel a denominator which is a power of two in later steps. Each departure parity is then forced. For $\ell>0$ the prefix gain condition implies $q_\ell>\alpha\ell$, giving at most $2^{\theta\ell}$ prefixes by the binomial bound. For $\ell=0$ there is one prefix. Multiplication by $3^{-d}$ proves (1).

All intersecting cylinders are nested. Summing (1) over $d$ bounds the total mass of retained descendants of each cylinder, including duplicates, by $K_A$ times its mass. Order tuples by nondecreasing depth, sum the deepest entry first, and iterate. For every integer $k\ge1$,
$$
\int M_{s,A}^k\,d\mu\le k! K_A^{k-1}s^{-2}.
$$
This works first for finite cutoffs and then by monotone convergence. Cauchy–Schwarz with the first two moments gives $\mu(M_{s,6}>0)\gg s^{-2}$. The full union upper bound from §2 and a change of threshold now give
$$
\boxed{\ \mu(D>s)\asymp s^{-2}\quad (s>1).\ }
$$
For instance apply the lower bound at $2s$. Thus $D$ has finite positive moments exactly for orders below two, and the retained multiplicity has an exponential tail on the scale of the crossing set. Counting total mass without (1) would only give the upper bound for $D$.

## 4. The extreme values at positive integers

On an escaping positive orbit the corrected height $H(y)=\lim_n(y+R_n)$ is finite, by [EDGE §2](../rigid/EDGE.md), which gives an elementary proof using distinctness. In particular $H(T_w y)=g_w H(y)$ for an actual segment, $H(y)\ge y$, and $g_n\to\infty$. Group escaping starts by whether their forward paths eventually meet. Each such component $C$ has a minimum
$$
h_C=\min_{y\in C}H(y)
$$
since there are finitely many candidates below any finite bound. Choose a minimizer $y_C$. **Every date** $z=T^n y_C$ has
$$
D(z)=g_n(y_C)=H(z)/h_C.
$$
Every positive predecessor of $z$ belongs to $C$, so its gain is at most this ratio and the path from $y_C$ realizes it. Thus $D(z)/z\to1/h_C$ along this tail. Every other orbit in the component eventually joins it.

Conversely, if $z_j\to\infty$ and $D(z_j)/z_j\ge\delta>0$, choose maximizing paths. Their launches are bounded by $1/\delta$. Along a subsequence a **single** launch sees infinitely many distinct endpoints and hence escapes. This proves that the positive cluster values of $D(z)/z$ are precisely the $1/h_C$, finitely many above every positive threshold. In particular
$$
\boxed{\ \text{no positive escape}\iff D(z)=o(z)\quad(z\in\mathbb Z_{>0},\ z\to\infty).\ }
$$
No uniqueness of a minimizing launch is required.

## 5. A finite frequency test of the outstanding inequality

Fix a positive integer $C\ge6$. Use only $\mathcal W_s$ with $R_w\le C$ and $n\le\lceil Cs\rceil$. Define
$$
N_C(s)=\sum_{1\le z\le Cs}\ \sum_{w}
3^{-q}\sum_{k\bmod 3^q}e^{2\pi i k(2^n z-B_w)/3^q}.
$$
This is a nonnegative integer. At positive integer endpoints $\le Cs$, any stopped word automatically has $R_w\le C$. In an escape, choose $C>3H(y)/2$ and the first forward crossing of $g_n\ge s$ from this fixed launch. All states through the crossing are below $Cs$ by the affine identity and the overshoot bound. Distinctness gives the length cutoff. A shortest crossing suffix witnesses $N_C(s)\ge1$ **at every scale** $s>1$. Conversely, hits at arbitrarily large scales for a fixed $C$ imply escape by §4. For these implications the length cutoff may even be reduced to $\lceil s^{.96}\rceil$ for all sufficiently large $s$ using [CRITICAL (1)](../renewal/CRITICAL.md) on the distinct segment.

By §2 the $k=0$ terms contribute at most $C/s$. Thus absence of escape is equivalent to the following estimate for the remaining signed sum $N_C^\circ$: for every fixed $C\ge6$,
$$
\liminf_{j\to\infty} N_C^\circ(2^j)<1.
$$
The full Haar tail does **not** give this bound. A cylinder carrying less than $1/(Cs)$ of Haar mass can still contain a positive representative below $Cs$. This is the first unsupported step. No conclusion on nontrivial cycles follows from this test.
