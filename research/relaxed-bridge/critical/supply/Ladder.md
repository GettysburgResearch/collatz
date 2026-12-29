# A first crossing and the critical trit measure

**Explore · PROPOSED.** A single inverse probability measure links
two different open questions.

* Its **largest cylinder** determines $C(a_*)$ of
  [BridgeEnvelope](BridgeEnvelope.md), the unknown exponential
  multiplicity at the entropy threshold. In fact the same worst
  exponent already occurs for just its **first** random block.
* Its **absolute continuity** is equivalent to positivity of the
  derivative limit in [CriticalTail](CriticalTail.md).

The same measure has full local dimension almost surely, with
an exponential deviation bound at each fixed tolerance. The
two stronger properties are left open. The dimension estimate
uses [Returns (2)][returns]. The upper bound connecting largest
cylinders to $C$ uses [BridgeEnvelope (3)][bridge].

## 1. The critical walk

Fix $\beta=a_*$, $\beta\log\beta-(\beta-1)\log(\beta-1)=\log3$.
Use natural logs and
$$
 \lambda=\log\frac{\beta}{\beta-1},\qquad
 p_g=\frac1\beta(1-1/\beta)^{g-1},\qquad
 \delta_g=\lambda(g-\beta),\qquad 3p_g=e^{-\delta_g}.
$$
The probabilities $p_g$ are for positive integer gaps. For a
word $w$ use
$$
 S_j=\sum_{i\le j}g_i,\qquad V_j=\lambda(S_j-\beta j),\qquad
 Z_j=\sum_{i\le j}3^{i-1}2^{-S_i}\quad\text{in }\mathbb Z_3 .
$$
A word of length $n$ and product probability
$p(w)=3^{-n}e^{-V_n}$ is admitted at $y$ if
$Z_n\equiv y\bmod3^n$. For a positive odd integer target $y$
these are precisely the integral inverse letters
$I_g y=(2^g y-1)/3$ in order, including possible nonunit
terminal states. Reversing gives ordinary forward odd returns
with the stated exact valuations, as each new inverse state
is positive odd. An infinite sequence gives a trit address
$Z_\infty$ by convergence.

Take independent gaps of law $p$. Then $V_j$ is a centered walk
with nonzero finite variance per step
$\sigma^2=\lambda^2\beta(\beta-1)$. Stop at
$$
                L=\min\{j\ge1:V_j>0\}
$$
and **reverse** the stopped word, calling the result $B$.
This is a probability law by oscillation of the centered walk,
also following from the reflected barrier estimate of
[CriticalTree (5)](CriticalTree.md). There are no ties because
$\beta$ is irrational, as in [CriticalTail §2](CriticalTail.md).
For a word $w$ of length $n$ the exact criterion and probability
are
$$
    \Pr(B=w)=p(w)\quad\text{if}\quad
                 V_j>V_n>0\quad(1\le j<n),\quad V_n>0,           \tag{1}
$$
and zero otherwise. Thus in ordinary forward order this block
goes first **strictly above** the cost line $\beta j$ at its
last letter. Write $b(B)=V_L$ for its terminal height.

Two elementary sizes are
$$
             \mathbb E L=\infty,\qquad 0<\mathbb E b(B)<\infty .
$$
Indeed finite mean length would give $\mathbb E V_L=0$ by
Wald's identity. The positive overshoot has an exponential tail,
since conditional on the position before the crossing and on
crossing, the terminal gap is a deterministic minimum plus a
geometric excess starting at zero. In particular
$$
         \mathbb E[-\log p(B)-L\log3]=\mathbb E b(B)>0           \tag{2}
$$
with the subtraction **inside** the expectation.

## 2. Independent blocks give the conditioned walk

Write $\nu$ for the trit law of a concatenation $B_1B_2\cdots$
of independent copies of $B$. We identify $\nu$ with the law
$\nu_0$ in [CriticalTail §5](CriticalTail.md). The calculation
is included to account for conditioning at a future minimum.

For $a\ge0$ let $\tau_a=\min\{j\ge1:a+V_j<0\}$ and
$h(a)=a-\mathbb E_p(a+V_{\tau_a})$. Set $h(a)=0$ for $a<0$.
As in that reference,
$$
       a<h(a)\le a+d_0,\qquad
       h(a)=\sum_g p_g h(a+\delta_g)\quad (a\ge0)
$$
with $d_0=\lambda(\beta-1)$. Under the conditioned walk started
at $a$, an initial word $w$ of length $n$ has probability
$$
       p(w)\mathbf1_{\{\tau_a>n\}}\, h(a+V_n)/h(a).              \tag{3}
$$
Under this law the probability of staying above or at the
**initial** height forever equals $h(0)/h(a)$. Indeed for
$n$ steps its numerator with denominator $h(a)$ is
$\mathbb E_p[\mathbf1_{\{\tau_0>n\}}h(a+V_n)]$. This differs
from $h(0)$ by at most $(a+d_0)\Pr_p(\tau_0>n)\to0$.

Consequently, for a word $w$ satisfying (1), the conditioned
walk from zero starts with $w$ and stays at or above $V_n(w)$
thereafter with probability exactly $p(w)$. These events are
disjoint since their endpoints give the unique minimum over
positive dates, and they exhaust the probability by (1).
After such a block the increments have again the conditioned
law from zero. Indeed a specified next word with nonnegative
prefix heights incurs the harmonic ratio in (3), then the
probability of never falling below the preceding block endpoint.
For a current height $v$ above that endpoint $b$, the latter
factor is $h(v)/h(v+b)$ by the identical calculation starting
at height $v$ relative to the new floor. Thus the multiplicative
ratios cancel. Induction proves the identification.

In particular, relative to Haar probability $H$ on $\mathbb Z_3$,
the density on the first $n$ trits is
$$
    M_n(y)=3^n\nu(y+3^n\mathbb Z_3)
         =\sum_{\substack{w\ \mathrm{admitted},\ |w|=n\\
                         V_i\ge0\ (i\le n)}}
                        e^{-V_n} h(V_n)/h(0).                    \tag{4}
$$
By [CriticalTail §5](CriticalTail.md), either $\nu$ is singular
or it has density $D^0/h(0)$. The latter is equivalent to the
unrestricted derivative limit $D$ there being positive almost
everywhere on the units.

## 3. One block already detects the maximum

Let $N_n$ be the maximum, over all trit residues, of the number
of admitted words at that residue with $V_i\ge0$ and
$S_n=\lceil\beta n\rceil$. Put $C=\limsup n^{-1}\log N_n$.
For the first crossing let
$$
      R_n(y)=3^n\Pr(L=n,\ Z_n(B)\equiv y\bmod3^n).
$$
The following comparison has absolute positive constants
$c_1,c_2$ independent of $n$:
$$
 \boxed{\quad c_1 N_n\le\|R_{n+3}\|_\infty,\qquad
               \|R_n\|_\infty\le c_2 N_n,\qquad
               R_n\le M_n .\quad}                               \tag{5}
$$

For the second inequality group (1) by
$k=S_n-\lceil\beta n\rceil\ge0$. Subtract $k$ from the **first**
gap. All prefixes remain in the cone since their previous excesses
$S_i-\beta i$ were at least $S_n-\beta n\ge k$.
The new first gap is positive. The code is multiplied by $2^k$,
so at fixed $k$ all words formerly at one source are still at
one common source. This injection gives at most $N_n$ words.
Each contributes at most $e^{-\lambda k}$ to $R_n$, a summable
bound over $k$. The last inequality in (5) follows by inclusion
of events for the concatenation.

For the first inequality take a maximizing balanced family at
some source modulo $3^n$. **Append two gaps one**. Every word
chooses one of the nine source lifts modulo $3^{n+2}$, so retain
a common lift with at least $N_n/9$ words. Now **prepend a gap
three**. This still gives a common source by the coding map
$z\mapsto(1+3z)/8$. Write $r=\lceil\beta n\rceil-\beta n\in(0,1)$.
The new terminal excess in gap units is
$$
                           r+5-3\beta .
$$
It is positive and strictly below $3-\beta$ since
$3/2<\beta<5/3$. Every prefix through the end of the original
word has excess at least $3-\beta$, and the penultimate excess
is higher than the terminal one by $\beta-1$. Thus (1) applies,
each contribution bounded below by $e^{-\lambda(6-3\beta)}$.
This proves (5).

It follows that
$$
  \boxed{\quad C=\limsup_n\frac{\log\|R_n\|_\infty}{n}
               =\limsup_n\frac{\log\|M_n\|_\infty}{n} .\quad}    \tag{6}
$$
Only the upper bound for $M_n$ needs another input. Restrict
(4) to $S_n\le Kn$ with a fixed large $K$. Here $h(V_n)=O_K(n)$,
and the remaining weighted row has maximum exponent $C$ by
[BridgeEnvelope (3)][bridge] at $s=\lambda/\log2$. The omitted
part is bounded above by
$3^n\mathbb E_p[\mathbf1_{\{S_n>Kn\}}(d_0+\lambda S_n)]/h(0)$,
exponentially small for sufficiently large $K$ by a positive
exponential moment. This gives (6).

Equivalently the lower limiting min-entropy of the trit law,
per trit, is $\log3-C$. Also $C=0$ precisely when the positive
series $\sum_{n\ge1}z^n R_n$ is bounded on ternary sources for
every $0<z<1$, by the root test and (5).
If $\nu$ had a density in every finite $L^q$, Hölder on each
cylinder would give $\|M_n\|_\infty\le 3^{n/q}\|d\nu/dH\|_q$
for every $q>1$, hence $C=0$. No such integrability is assumed.

## 4. Typical cylinders at the same threshold

For $u<1$ let
$\Lambda(u)=\log\mathbb E_p e^{u\delta_g}$.
For $t>0$ define
$$
        G(t)=\inf_{0\le s\le t,\ s<1}
                          \max\{\Lambda(s-t),\Lambda(s)\}.
$$
At the unique crossing of the two values the maximum is
minimized, by strict convexity, $\Lambda'(0)=0$ and divergence
at $1$. As $t\downarrow0$ the crossing occurs at
$s=t/2+O(t^2)$ by the Taylor expansion at zero, so that
$G(t)=\sigma^2 t^2/8+O(t^3)$.

We have
$$
 \boxed{\qquad
       \limsup_n n^{-1}\log\int M_n^{1+t}\,dH \le G(t).
       \qquad}                                                   \tag{7}
$$
Use an integer block length $\ell$ unrelated to the first
crossing, and the reference weights
$q(w)=\min(3^{-\ell},p(w))$ on words of length $\ell$.
They meet [Returns (1)][returns], since $p$ has a positive
exponential moment in the gap total. For $n$ a multiple of
$\ell$ the weight of all admitted words at each source, using
$3^n$ times product $q$ weights over the consecutive blocks,
is bounded by $e^{o(n)}$ by [Returns (2)][returns].
Write $\Delta_i$ for the increment of $V$ on block $i$.
The ratio from product $q$ to the desired word probability
in (3) at height zero is
$$
          \mathbf1_{\{\tau_0>n\}}\frac{h(V_n)}{h(0)}
                        \exp\left(\sum_i(-\Delta_i)_+\right).
$$
Apply the power-mean inequality to (4) with those reference
weights, at each source. Integration cancels each factor
$3^n$ against the Haar mass of the admitted cylinder. Removing
one power of the ratio to restore the independent gap law gives
$$
 \int M_n^{1+t}\,dH
    \le e^{o(n)}
       \mathbb E_p\left[
         \mathbf1_{\{\tau_0>n\}}
          (h(V_n)/h(0))^{1+t}
          \exp\left(t\sum_i(-\Delta_i)_+\right)\right].
$$
For $s>0$ as in the infimum,
$(h(V_n)/h(0))^{1+t}\le C_{s,t}e^{sV_n}$ on the retained
paths by the linear growth bound on $h$. Use this inequality,
then drop the restriction. Each block gives a factor at most
$$
         \mathbb E_p e^{s\Delta_i}
           +\mathbb E_p e^{(s-t)\Delta_i}
                   =e^{\ell\Lambda(s)}+e^{\ell\Lambda(s-t)}.
$$
The bound extends to all $n$ by monotonicity of the moments
of the nonnegative density martingale, taking the next multiple
of $\ell$. Send $\ell\to\infty$ and then minimize over $s$.
This proves (7). In particular for $c>0$,
$$
 \limsup_n n^{-1}\log \nu\{M_n\ge e^{cn}\}
               \le-\sup_{t>0}(ct-G(t))<0.
$$
The lower tail $\nu\{M_n\le e^{-cn}\}\le e^{-cn}$ is immediate
by integration on trit cylinders. Hence almost surely under
$\nu$, $-\log\nu(y+3^n\mathbb Z_3)/n\to\log3$ by
Borel–Cantelli. In the trit metric this is full local dimension.
It does not settle (6) at $C=0$, since an exponentially rare
cylinder may carry exponentially high density.

## 5. An entropy test on the first block

If $\nu$ has a density then
$$
                   \mathcal H(B_1\mid Z_\infty)=\mathbb E b(B)   \tag{8}
$$
with finite right side, although the unconditional entropy of a
block is infinite. Indeed write $f=d\nu/dH$, $Y=Z_\infty$ and
$Y'$ for the address of the independent remaining blocks.
Given $B_1=w$ of length $n$,
$Y=Z_n(w)+3^n2^{-S_n}Y'$. By change of variables and (1),
the conditional probability of the realized first block given
$Y$ is
$$
                        e^{-b(B_1)} f(Y')/f(Y).
$$
Its negative logarithm is nonnegative. The difference
$\log f(Y)-\log f(Y')$ has negative part bounded by $b(B_1)$.
It therefore has mean zero even without assuming finite
integrals of the separate logarithms. Truncate both variables
to $[-K,K]$, use equality of their distributions and monotone
convergence of both positive and negative parts of the
difference. Taking expectations proves (8).

## 6. What remains

The crossing test in §3 is a simultaneous count over all
**launches** at a given target. An exceptional single ordinary
launch may remain below the slope for a long time without ever
supplying an exponentially large family. In particular neither
a proof of $C=0$ nor a decision of the absolute continuity issue
alone would show convergence of every positive integer.

Run [check_ladder.py](check_ladder.py) with Python 3 for finite
checks of the two injections in (5) and the factorization at
the first future minimum for finite words. These checks have
no bearing on the unknown signs or rates.

[bridge]: BridgeEnvelope.md
[returns]: ../../exceptions/Returns.md
