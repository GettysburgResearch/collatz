# Fixed-slope growth for every odd multiplier

**Proposed proof.** [A. M. Silva, *Growth constants for Collatz iteration*, v1](https://hexagonmath.org/pdf/2612.10637v1)
asks in §8 whether (13) of Theorem 4.1 holds when the odd multiplier
has several distinct prime factors. We obtain that formula, including
Shannon entropy at each slope, and extend Lemma A.1 to every integer
radix. See [Multiplicity](Multiplicity.md) for large fibers and Rényi rates.

The issue with the argument for a prime power is real. A translation
that changes the first digit can preserve a whole prime component.
We use induction on sets of prime factors and charge entropy in the
changed component **conditional on all the other components**. We
adapt the [earlier prime argument in this repository](https://github.com/GettysburgResearch/collatz/blob/3c54fc2bad5aa579e2c429bcf6f1c08c6fd1a2c1/research/ordinary-descent-20261212/kepler/FLATTENING.md)
and include the details. Logs are natural, norms use counting measure.

## 1. An affine series lemma

Let $A\ge2$ be any integer. Work in the inverse limit of the rings
modulo $A^n$. Take independent letters with probabilities $w_i>0$,
finite or countable, with maps $F_i(x)=b_i+A u_i x$ for units $u_i$.
Write $F_v(x)=b_v+A^n u_v x$ for a word of length $n$, first letter
outermost. Let $\mu$ be the resulting infinite address law. Its first
$n$ low digits are determined by the first $n$ letters.

A divisor $d$ below is a product of a subset of the **full** prime
powers in $A$, with 1 allowed. Assume that for infinitely many $n$
one can retain words of length $n$ satisfying all of the following.

* The discarded probability is at most $A^{-2n}$.
* The retained words have $\exp(o(n))$ different multipliers $u_v$.
* For some fixed integer $C\ge2$, within each multiplier, the retained
  $b_v$ are pairwise distinct modulo $d^{Cn}$ for **each** $d>1$.

Write $\mu_{n,d}$ for reduction modulo $d^n$ and
$a_{n,d}=\|\mu_{n,d}\|_q$. Then for each real $1<q<\infty$

$$
 \rho_d=\lim_{n\to\infty}a_{n,d}^{1/n}
 =\max\{d^{1/q-1},D\},\qquad D=(\textstyle\sum_i w_i^q)^{1/q}. \tag{1}
$$
Fix the first $i$ base-$d$ digits $z$ of positive probability.
The next $\ell$ digits have a mixture law of affine copies of
$\mu_{\ell,d}$, since conditioning further on the word $v$ of length
$i$ gives intercept $(b_v-z)/d^i$ and unit multiplier $(A/d)^i u_v$
in the $d$ components. On reduction modulo $r^\ell$, $r\mid d$ a
product of full components, the same statement holds for $\mu_{\ell,r}$.
Thus the conditional norm after this reduction is at most $a_{\ell,r}$.
Taking $r=d$ gives $a_{i+\ell,d}\le a_{i,d}a_{\ell,d}$, proving
existence of the limit by subadditivity of the logs. The uniform
distribution and the sum of individual word weights to power $q$
give the two lower bounds.

Induct on the number of components, starting with $\rho_1=1$.
Suppose the upper bound fails for $d$. For each prime power
component $b$ of $d$ put $r=d/b$. By induction

$$
 \rho_d>\rho_r b^{1/q-1}. \tag{2}
$$

## 2. Entropy in one component forces a loss

We prove under (2) that, for every $\delta>0$, there is $c>0$
such that for large $N$ and any noise law $\nu$ modulo $d^N$ with
$\|\nu\|_\infty\le e^{-\delta N}$,

$$
 \|\mu_{N,d}*\nu\|_q\le e^{-cN}a_{N,d}. \tag{3}
$$

For laws $u,\nu$ on a finite group here set $u^{[q]}=u^q/\|u\|_q^q$.
For arbitrary joint laws of $X,Y$ and $Z=X+Y$ one has

$$
 \log\frac{\|u\|_q^q}{\|u*\nu\|_q^q}
 =\min_{X,Y}\big\{D_{\rm KL}(X\Vert u^{[q]})+
 qD_{\rm KL}(Y\Vert\nu)+I(X;Y)+(q-1)I(Z;Y)\big\}.
$$

Indeed the Gibbs formula on the sum and then on its fibers gives
$\log\|u*\nu\|_q^q$ as the maximum of
$qH(X,Y)-(q-1)H(Z)+q\mathbb E\log(u(X)\nu(Y))$.
Expand the divergences to obtain the identity.

If (3) fails, take a sequence with $u=\mu_{N,d}$ and loss $o(N)$.
For minimizing pairs each nonnegative term is $o(N)$. In particular

$$
 H(Y)\ge\delta N-o(N),\qquad
 H(X)+q\mathbb E\log u(X)=Nq\log\rho_d+o(N). \tag{4}
$$

Split digits low to high in consecutive blocks of length $\ell$,
allowing shorter ends, at each of the $\ell$ offsets separately.
For each block of length $j$, let $P$ be its $X$ law given the
preceding $X$ digits and $U$ the corresponding conditional law of
$u$ at the same past. The right-hand entropy calculation in (4)
sums expectations of $L(P,U)=H(P)+q\mathbb E_P\log U$. By Gibbs,
$L\le q\log a_{j,d}$. There is a second bound for every $b$ as in (2).
Decompose the block by the Chinese remainder theorem into the
components modulo $r^j$ and $b^j$, writing subscripts for projections.
Then

$$
 L(P,U)\le L(P_r,U_r)-(q-1)H_P(X_b\mid X_r)
 \le q\log a_{j,r}-(q-1)H_P(X_b\mid X_r). \tag{5}
$$

The first inequality discards a conditional relative entropy, and
the second uses the projected mixture bound even though the past
specified **all** components. By (2), for some $\epsilon,\gamma>0$,
all sufficiently large $\ell$, and every $b$, a full block with
$H_P(X_b\mid X_r)\ge\ell(\log b-\epsilon)$ loses at least $\gamma\ell$
against $q\log a_{\ell,d}$. By (4) the limsup of the expected
fraction of full blocks with any such event is at most

$$
 (q\ell^{-1}\log a_{\ell,d}-q\log\rho_d)/\gamma,
$$

which tends to zero with $\ell$. For fixed $\ell$ conditioning also
on the $Y$ past changes this conclusion only by $o(1)$ with
$\epsilon$ replaced by $\epsilon/2$. Indeed the sum of expected
relative entropies of the new block laws against the old ones is
bounded by $I(X;Y)=o(N)$ by the chain rule. Use Pinsker and continuity
on the fixed alphabet.

Given both pasts let the block variables be $X',Y',Z'$.
The sums over blocks of their conditional mutual informations
$I(X';Y'\mid\mathrm{pasts})$ and $I(Z';Y'\mid\mathrm{pasts})$
are at most $I(X;Y)$ and $I(Z;Y)$ respectively. Expand the joint
entropies by the chain rule and condition the individual terms
further. The pasts of $Z,Y$ determine those of $X,Y$ and conversely.
The carry into the block is known.

For a fixed past, if both informations vanish, the law of $X'$ is
invariant by differences of any two values in the support of $Y'$.
If the first base-$d$ digit of $Y'$ has positive entropy, some
difference is nonzero modulo some component $b=p^e$. Its generated
subgroup modulo $d^\ell$ contains a subgroup supported on the
$b$ coordinate alone of size at least $b^{\ell-1}$. Indeed multiply
by $r^\ell$ to kill the other coordinates without changing the
$p$ valuation, which is less than $e$. Invariance gives conditional
entropy at least $(\ell-1)\log b$ on this coordinate given the rest.
For sufficiently large $\ell$ this exceeds $\ell(\log b-\epsilon/2)$.

Thus by compactness, for fixed large $\ell$ and any $\eta>0$ the
sum of the two informations has a strictly positive lower bound
when the first $Y'$ digit has entropy at least $\eta$ and all the
conditional component entropies are at most their thresholds.
The two information sums are $o(N)$. Consequently the limsup
expected fraction of full blocks with first-digit entropy at least
$\eta$ tends to zero as $\ell$ grows. Summing over offsets counts
every position except at most $\ell$ final digits. Removing the $X$
past from these digit conditionings costs at most $I(X;Y)=o(N)$
in total. Bound exceptional entropies by $\log d$, take $N$ to
infinity first, then $\ell$, then $\eta$ to zero. This gives
$H(Y)=o(N)$, contradicting (4) and proving (3).

## 3. Separating words deeper down

Take the retained words of §1 and put $N=(C-1)n$. Group them
first by multiplier, then by $z=b_v\bmod d^n$. Inside each group
of mass $m$ the next $N$ digits have the law of a common unit
multiple of $\mu_{N,d}$ convolved with noise on
$(b_v-z)/d^n\bmod d^N$ weighted by the normalized word masses.
By separation these offsets are distinct. Choose $\tau>0$ with
$e^\tau D<\rho_d$.

If the largest noise atom exceeds $e^{-\tau n}$, then
$m^q\le e^{q\tau n}\sum_{v\text{ in group}} w_v^q$ with $w_v$ the
product weight. Otherwise apply (3) with $\delta=\tau/(C-1)$
after undoing the unit. For one multiplier, different $z$ have
disjoint supports and the sum of $m^q$ is at most $a_{n,d}^q$.
The discarded part has norm at most $A^{-2n}a_{N,d}$ by the
triangle inequality applied to its individual words. Summing over
multipliers yields

$$
 a_{Cn,d}\le a_{N,d}\left[A^{-2n}
 +e^{o(n)}\left((e^\tau D)^n+e^{-cN}a_{n,d}\right)\right].
$$

Since $a_{j,d}=\rho_d^j e^{o(j)}$ and $\rho_d\ge1/A$, this is
impossible. This proves (1).

**Block sums.** In Silva's Lemma A.1 use any integer $A\ge2$,
a positive $s$ coprime to it, maps $x\mapsto i+(A/s)x$ for a finite
nonempty set of integer digits, and uniform probabilities. Assume
all word sums at each length are distinct as rationals. Clearing
$s^n$ gives differences bounded by $\exp(O(n))$, proving separation
for every nonempty projection with one fixed $C$. By (1) the
Rényi entropies at all orders above one divided by $n$ tend to
the minimum of the logs of the radix and the alphabet size.
Shannon and log support have the same limit by squeezing.

## 4. Odd multipliers

Take odd $a\ge3$ and the shortcut map $T_a$ dividing evens by two
and sending odds to $(an+1)/2$. A binary parity word $w$ of length
$k$ and grade $h$ (ones at $0\le i_1<\cdots<i_h<k$) determines
exactly one $0\le r<2^k$. Indeed extending $r$ by one bit toggles
the next parity since the slope $a^h$ is odd. We have

$$
 T_a^k(2^k z+r)=a^h z+C_w,\qquad
 C_w=2^{-k}(a^h r+B_w),\quad
 B_w=\sum_{j=1}^h a^{h-j}2^{i_j}.
$$

Inductively $0\le C_w<a^h$ since adding the next input bit adds
either zero or $a^h$ before the next step. Hence $C_w$ is precisely
the least residue of $2^{-k}B_w$ modulo $a^h$. Let $m_{k,h}(z)$
count words giving constant $z$, and $M_{k,h}$ count occupied
constants at that grade.

For $0<p<1$, use (1) with $A=d=a$, maps
$F_g(x)=2^{-g}(1+a x)$ and weights $p(1-p)^{g-1}$, $g\ge1$.
The address at depth $n$ is $\sum_{j=1}^n a^{j-1}2^{-G_j}$ with
$G_j=g_1+\cdots+g_j$. Discard $G_n>Ln$ for large fixed $L$, at
cost at most $a^{-2n}$ by the exponential moment. At fixed $G_n$
we have one multiplier. After clearing $2^{G_n}$ the integers are
distinct. Subtract the known last term $a^{n-1}$, read the lowest
remaining power of two to recover $G_n-G_{n-1}$, and iterate,
using oddness of $a$. Their sizes are at most exponential, proving
all the required separations. Thus

$$
 \rho_a(q,p)=\max\left\{a^{1/q-1},
 \frac p{(1-(1-p)^q)^{1/q}}\right\}. \tag{6}
$$

Read $w$ in reverse as the first $k$ digits of an infinite iid
Bernoulli sequence of parameter $p$. The positions of its first
$h$ ones counted from 1 are $G_j=k-i_{h+1-j}$. Each such cylinder
lies in the address class $C_w$ at depth $h$, so disjointness gives

$$
 p^h(1-p)^{k-h}m_{k,h}(z)\le\mu_{h,a}(z). \tag{7}
$$

**Fixed-grade conclusion.** For every sequence $h/k\to x$,

$$
 \lim\frac1k\log M_{k,h}
 =\lim\frac1k H\left(m_{k,h}/\binom{k}{h}\right)
 =s_a(x):=\min\{H_2(x),x\log a\}, \tag{8}
$$

where $H_2(x)=-x\log x-(1-x)\log(1-x)$. Indeed the trivial support
bounds give the upper bound and cover the endpoints. Otherwise take
$p=x$ in (7). The binomial probability of $h$ is $e^{-o(k)}$.
For every fixed $q>1$, the liminf of normalized Shannon entropy
is at least that of normalized Rényi entropy, hence at least
$x\log\rho_a(q,x)/(1/q-1)$ by (7). Send $q$ down to one in (6).
The geometric law has entropy $H_2(x)/x$, giving (8).

For any fixed positive odd additive constant $b$ in place of 1,
(8) still holds for the resulting maps. By the intercept formula
each original class yields at most $1+b$ new constants (all lie
in $[0,(1+b)a^h)$ and agree modulo $a^h$), and each new constant
can meet at most $\gcd(b,a^h)\le b$ original classes. Thus both
entropies change by $O_b(1)$.

These estimates sample all starting residues. To apply them on
one orbit would require control of its choice of the next input
bits. In particular the large fibers do not rule out a single
exceptional starting value.

