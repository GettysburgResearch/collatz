# A normalized critical tail, uniqueness and a test for positivity

**Explore · PROPOSED.** Continue [CriticalTree](CriticalTree.md).
At the entropy boundary the multiplicative change of measure
has **zero** drift. We analyze the truncation error by taking one
more integral than in the positive-drift argument of
[PR 248, Green §§2–5][green]. We obtain a dichotomy, without
deciding which case holds.

## 1. Notation and conclusions

Use Haar probability $H$ on $\mathbb Z_3$, $I_g y=(2^g y-1)/3$,
and sum only over $g\ge1$ with integral ternary output. Put
$$
 \beta\log\beta-(\beta-1)\log(\beta-1)=\log3,\quad
 \lambda=\log\frac{\beta}{\beta-1},\quad
 p_g=\beta^{-1}(1-\beta^{-1})^{g-1},\qquad
 \delta_g=\lambda(g-\beta),\quad r_g=3p_g=e^{-\delta_g}.
$$
For $g$ chosen with law $p$ write $\delta=\delta_g$, centered
with variance $\sigma^2=\lambda^2\beta(\beta-1)$.
For a word $w$ write $V_j=\sum_{i=1}^j\delta_{g_i}$. It is admitted
at $y$ if all the successive inverse steps are integral at three.
Let $D$ denote the nonnegative, finite almost everywhere limit
$$
          D(y)=\lim_n\sum_{w\ \mathrm{admitted},\ |w|=n}
                              V_n e^{-V_n}.
$$
By [CriticalTree §3](CriticalTree.md) it solves
$$
                   f(y)=\sum_g r_g f(I_g y)                    \tag{1}
$$
almost everywhere. Values may be assigned arbitrarily on
exceptional Haar null sets. Either $D=0$ almost everywhere or
it is positive almost everywhere on the units.

We show the following.

* Every nonnegative finite almost everywhere solution of (1)
  with $\int\min(f,u)\,dH=O(\log u)$ as $u\to\infty$ is a scalar
  multiple of $D$.
* If $D$ is nonzero, then
  $$
                   \boxed{\lim_{u\to\infty}u H\{D>u\}=1.}        \tag{2}
  $$
  Let $P_y(g)=r_g D(I_g y)/D(y)$ where $D(y)>0$. Its Shannon
  entropy $\mathcal H$ with natural logs satisfies
  $$
                \int D(y)\mathcal H(P_y)\,dH(y)
                                      =\sigma^2/2.              \tag{3}
  $$
  Take the integrand as zero when $D=0$. Moreover the measures
  $u\mathbf1_{\{D>u\}}\,dH$ converge weakly to the trit address
  law of the independent gaps of probabilities $p_g$.
* Positivity of $D$ on almost all units is equivalent to
  absolute continuity of **one** of the trit laws obtained by
  conditioning the walk to remain above $-a$ forever via the
  harmonic function in §5. In the positive case all these laws
  are absolutely continuous. Otherwise all are singular.

## 2. A centered truncation argument

For any solution $f$ in the stated class define
$$
 V(t)=\int\min(f,e^t)\,dH,\qquad
 R(t)=\mathbb E_p V(t+\delta)-V(t).
$$
In particular $V(t)\le e^t$ and $V(t)=O(1+t)$ for $t>0$.
The function $R$ is nonnegative, by (1), subadditivity of
truncation and the fact that $I_g$ on its allowed cylinder of
mass $1/3$ takes conditional Haar to Haar. Put
$$
 A(t)=\int_{-\infty}^t R(x)\,dx
       =\mathbb E_p\int_0^\delta (V(t+x)-V(t))\,dx .              \tag{4}
$$
For the equality, integrability at the left follows by first
integrating $V$ up to $t+\delta$ and using at most quadratic
growth at the right. Translate the inner integral and use
$\mathbb E_p\delta=0$.

Thus $A$ is nondecreasing and nonnegative. It is also bounded.
For $T\ge1$, integrate (4) over $t\in[T,2T]$. For fixed $x$
between $0$ and $\delta$, the integral of $|V(t+x)-V(t)|$
is at most $|x| V(2T+|\delta|)$ by monotonicity and translation.
Hence $T A(T)\le\mathbb E_p[\delta^2 V(2T+|\delta|)]=O(T)$.
The positive part of the expectation in (4) restricted to
$\delta\ge2$ bounds a fixed positive multiple of $V(t+1)-V(t)$
from above, since either sign of $\delta$ gives a nonnegative
oriented integral. It follows that
$$
 \sup_t e^t H\{f>e^t\}<\infty ,
$$
by $V(t)-V(t-1)\ge(1-e^{-1})e^t H\{f>e^t\}$.
So $V$ is globally Lipschitz by the tail integral formula.
The same holds for $R$, which tends to zero at $+\infty$ by
its integrability.

Along any sequence $t\to\infty$, pass to a subsequence such that
$V(t+x)-V(t)$ converges locally uniformly to a Lipschitz function
$v(x)$ with $v(0)=0$. Dominated convergence gives
$v(x)=\mathbb E_p v(x+\delta)$. For fixed $b$, the increment
$h(x)=v(x+b)-v(x)$ is bounded and has the same harmonicity.
After $n$ iterations the shift is $\lambda(S_n-\beta n)$ where
$S_n$ is the sum of $n$ geometric gaps. Its negative binomial
law is unimodal with maximum atom $O(1/\sqrt n)$ by Stirling,
so the total variation distance from its unit translate tends
to zero. Comparing the iterated equations gives
$h(x+\lambda)=h(x)$. The single-step equation gives period
$\lambda\beta$ as well. The number $\beta$ is irrational. Indeed
if $\beta=p/q$ in lowest terms, then
$p^p=3^q q^q(p-q)^{p-q}$ forces $q=1$ while $1<\beta<2$.
Thus $h$ is constant, for each $b$. By continuity $v(x)=cx$.

Passing to the limit in (4) shows
$$
                A(+\infty)=c\sigma^2/2 .
$$
This fixes the same slope $c\ge0$ along every such subsequence.
Consequently
$$
       V(t+b)-V(t)\longrightarrow cb,\qquad
       V(t)/t\longrightarrow c,\qquad u H\{f>u\}\longrightarrow c .
                                                                 \tag{5}
$$
For the second limit sum the increments at spacing one. For
the last bound the decreasing tail at $u=e^t$ from below and
above by its averages on $[u,ue^b]$ and $[ue^{-b},u]$ for
$b>0$, then let $b\downarrow0$.

For the interpretation of $A(+\infty)$ put $X_g=r_g f(I_g y)$
on the allowed cylinder, zero elsewhere. Its integral expression
in (4) has integrand
$$
       \int\left(\sum_g\min(X_g,e^t)-\min(f,e^t)\right)dH .
$$
At $f>0$ subtract the second term proportionately to $X_g/f$.
Each resulting difference is nonnegative and its integral over
all $t$ is $X_g\log(f/X_g)$, zero for $X_g=0$. Indeed, integrating
up to $\log f$ gives this expression and the difference above
that point vanishes. Tonelli therefore yields
$$
            \int\sum_g X_g\log(f/X_g)\,dH=c\sigma^2/2 .          \tag{6}
$$

## 3. Normalization and uniqueness

Let $B_a$ be the event that $V_j\ge-a$ on every admitted word
at every date. By [CriticalTree §§2–3](CriticalTree.md),
$H(B_a^c)\le e^{-a}$ and, with $d_0=\lambda(\beta-1)$, the limits
$$
  D^a(y)=\lim_n D_n^a(y),\qquad
  D_n^a(y)=\sum_{\substack{|w|=n\ \mathrm{admitted}\\
                              \min_{j\le n} V_j\ge-a}}
                                     (V_n+a)e^{-V_n}
$$
exist almost surely for each $a\ge0$, have expectation at most
$a+d_0$, and $D^a=D$ on $B_a$ almost surely. Hence
$$
                \int\min(D,e^a)\,dH\le a+d_0+1.                 \tag{7}
$$
In particular $D$ belongs to the stated class.

For any $f$ in the class with constant $c$ from (5) we claim
$$
                              f\le cD                           \tag{8}
$$
almost everywhere. Fix $t$. Iterate (1) exactly $n$ times,
truncate at $e^t$ and condition on the first $n$ trits. On each
admitted cylinder the inverse word takes conditional Haar to Haar,
so subadditivity gives
$$
  \mathbb E_H[\min(f,e^t)\mid y\bmod 3^n]
       \le\sum_{|w|=n\ \mathrm{admitted}}e^{-V_n} V(t+V_n).
$$
No conditional independence of the summands is used. The left
side tends to $\min(f,e^t)$ almost surely. On almost every
source all $V_n$ are bounded below by some $-a$ and
$F_n=\sum_{|w|=n\ \mathrm{admitted}}e^{-V_n}\to0$.
For every $\epsilon>0$ one has
$V(t+x)\le(c+\epsilon)x+O_{a,t,\epsilon}(1)$ on $x\ge-a$
by (5). Taking limits, then $\epsilon\downarrow0$ and integer
$t\to+\infty$, proves (8).

If $D$ is nonzero, (8) applied to $D$ forces its constant to
be at least one, while (7) gives the reverse inequality.
This proves (2) and then (3) by (6).
For $f$ with $c>0$ the nonnegative difference $g=cD-f$ solves
(1), and
$$
         \int\min(g,u)\,dH
              \le\int\min(cD,2u)\,dH-\int\min(f,u)\,dH
              =o(\log u).
$$
Thus (8) applied to $g$ gives $g=0$. This proves uniqueness,
including the cases $c=0$ or $D=0$ directly by (8).

## 4. Where large values occur

Assume (2) holds. Fix a depth $n$ and write the iteration of
(1) as $D=\sum_{|w|=n} X_w$ with $X_w=e^{-V_n}D(I_w y)$ on
the admitted cylinder, zero elsewhere. Equation (2) and the
cylinder mass $3^{-n}$ give
$$
              u H\{X_w>u\}\longrightarrow p(w).
$$
For each pair of different words $w,w'$ of this depth,
$u H\{X_w>u,\ X_{w'}>u\}\to0$. Indeed (6) applies also to
the $n$-step equation, with drift still zero and variance
$n\sigma^2$, by the identical integral (4) and passage to its
limit using (5). Consequently
$\int\sum_{|w|=n}X_w\log(D/X_w)\,dH=n\sigma^2/2$.
This integrable sum dominates $(\log 2)\min(X_w,X_{w'})$
since the smaller of the two is at most $D/2$. Integrability
implies the asserted tail bound.

A finite list of words with common trit residue thus contributes
a lower limit at least the sum of its probabilities to
$uH\{D>u,\ y\bmod3^n\text{ equal to this residue}\}$.
Exhaust each list and sum over the finitely many residues.
The probabilities sum to one, already the global limit (2).
This gives equality on every cylinder and hence the claimed
weak convergence on the compact trit space.

## 5. Conditioning the walk to remain above a lower barrier

For $a\ge0$ put $\tau_a=\min\{j\ge1:a+V_j<0\}$ under the
independent gap law. As in [CriticalTree (5)](CriticalTree.md),
$\tau_a$ is finite almost surely and the overshoot is at most
$d_0$. Let
$$
   h(a)=a-\mathbb E_p[a+V_{\tau_a}],\qquad
                   a<h(a)\le a+d_0.
$$
Set $h(a)=0$ for $a<0$. First-step conditioning gives
$h(a)=\mathbb E_p h(a+\delta)$ for $a\ge0$.
Use the word law with transition, at height $v\ge0$,
$$
               g\ \text{with probability}\
                     p_g h(v+\delta_g)/h(v)
$$
and new height $v+\delta_g$. Start at $a$. The finite word
probabilities are
$p(w)\mathbf1_{\{\tau_a>n\}} h(a+V_n)/h(a)$.
The ternary trit law $\nu_a$ of this infinite code has density
on the first $n$ trits
$$
  \frac{M_n^a(y)}{h(a)}
      =\frac1{h(a)}
        \sum_{\substack{|w|=n\ \mathrm{admitted}\\\tau_a>n}}
                                  e^{-V_n}h(a+V_n).
$$
Here the trit code of a word is the residue of
$\sum_{i=1}^n3^{i-1}2^{-S_i}$ modulo $3^n$.
Since $0\le M_n^a-D_n^a\le d_0 F_n$, the nonnegative
martingale $M_n^a$ tends to $D^a$ almost surely.
If $D=0$ almost everywhere, $D^a=0$ almost everywhere as
well. Indeed $D_n^{a'}\ge D_n^a$ for $a'\ge a$ and on
$B_{a'}$ its limit is $D$. Take increasing integers $a'$.
Thus $\nu_a$ is singular, since the conditional densities
of any absolutely continuous part would be bounded by
$M_n^a/h(a)$.

Now assume $D$ nonzero. Set $m(a)=\int D^a\,dH$ for $a\ge0$,
zero for $a<0$. Then $0\le m(a)\le h(a)$ by Fatou and
$$
        m(a)\ge\int\min(D,e^a)\,dH-1=a+o(a)
$$
by $B_a$ and (5). Further,
$m(a)=\mathbb E_p m(a+\delta)$ on $a\ge0$. Indeed the
first-letter splitting in [CriticalTree §3](CriticalTree.md)
applies to each fixed $a$, as all of its descendant heights
are countable. The tail of that splitting after $g>K$ has
uniform integrated bound
$\sum_{g>K}p_g(a+|\delta_g|+d_0)$, which tends to zero.
Pass to the almost sure limits of the separate terms as there
and integrate.

The quotient $m/h$ is now bounded harmonic under the new
transition and tends to one at infinity. The new height after
$n$ steps tends to infinity in probability. Indeed for fixed
$C>0$ its probability of being at most $C$ is bounded by
$(C+d_0)\Pr_p(\tau_a>n)/h(a)$ from the word law.
Taking expectations of the harmonic quotient along this chain
gives $m(a)=h(a)$. Thus $M_n^a$ is uniformly integrable and
$\nu_a$ has density $D^a/h(a)$, as claimed.

## 6. Scope

The tail and entropy normalizations are conditional on positivity.
Section 5 reduces that question to retaining mass for the
conditioned trit code, with no positive entropy surplus per step.
Neither the weak limit in §4 nor the conditioning in §5 decides
whether a prescribed ordinary positive source admits an unusually
cheap branch.

[green]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/strike/GREEN.md
