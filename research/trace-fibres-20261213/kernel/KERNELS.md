# A commuting family of translates that reads individual positive trajectories

**PROPOSED written theorem, source-qualified.** We obtain an
explicit difference of two limits equal to the stationary mass
of failure. The limit along the diagonal has a simple composition
law. Iterating the pointwise limits generally gives a different
law. We do not justify exchanging those limits.

Write $T(x)=(3^e x+e)/2$ on the binary integers, where e denotes
parity. On $\mathbb Z[1/3]$ use the same formula. Each nonzero
denominator loses at least one power of three on every odd
departure and the intervening halvings are finite unless the
state is zero. Extend any invariant mark of positive integers
to positive numbers in $G=\mathbb Z[1/6]$ by clearing a dyadic
denominator and following T to a positive integer. Extra initial
halvings do not matter. Write F for the indicator of failure to
reach 1 on this positive domain.

Use base-two logs, $g=\log 3$, $\lambda=2-g$. At every n choose
$$
          j=\lfloor n^{2/3}\rfloor,\qquad
          L_n(r)=\lfloor 2n-j+D_n(r)\rfloor,
$$
where $0\le r\le1$, $\Phi$ denotes the standard normal distribution
function, and
$$
 D_n(r)=
 \begin{cases}
      -n^{7/12}& r=0,\\
      \sqrt{2n}\,\Phi^{-1}(r)&0<r<1,\\
      n^{7/12}&r=1.
 \end{cases}
$$
Let $A$ be uniform among the integers in
$[2^{L_n(r)},2^{L_n(r)+1})$. Form the positive shift and the
averaging operator
$$
          \eta_{n,r}=2^j A/3^n,\qquad
          K_{n,r}f(d)=\mathbb E f(d+\eta_{n,r}).
$$
The operators at **all** choices of n and r commute on functions
of positive arguments in G, using independent shifts.

## 1. Two tests

Let f be any bounded invariant mark with ordinary natural mean
$p_f$. Its stationary odd mean is $\beta_f=\pi(f)$ in
[LAW](../angle/LAW.md). For $x>0$ in G let $o(x)$ remove the
entire power of 2, leaving odd numerator over a power of three.
Use the odd map $S$ to define a finite test at nominal depth n,
$$
             C_n(x)=1_{\{S^n(o(x))\le 2^{n^{1/4}}\}}.
$$
For denominators dividing $3^n$ after removing powers of two
the tested value is an odd integer. Even if the state reaches
an integer earlier, take the full n odd steps.

**Theorem.** For any fixed $d>0$ in G, any fixed number of
independent shifts at depth n with parameters $r_1,\ldots,r_k$,
$k\ge1$, and $r=\max_i r_i$, one has
$$
 \begin{aligned}
   K_{n,r_1}\cdots K_{n,r_k}f(d)&\longrightarrow
        \beta_f+(p_f-\beta_f)\big(r+(1-r)F(d)\big),\\
   K_{n,r_1}\cdots K_{n,r_k}C_n(d)&\longrightarrow
                         (1-r)(1-F(d)).
 \end{aligned}                                                     \tag{1}
$$
In particular with $r=0$ the first formula reads an affine
function of the actual status, and the second reads its
complement with no density assumption on F. Any finite list
of positive rational offsets of the stated type is read
correctly **simultaneously** by the compact landing test at
$r=0$ using just one common draw of the sum of shifts, with
probability tending to one.

There is a signed form. At fixed $d\in G$ the large translated
arguments are positive. If d reaches a negative integer after
clearing a dyadic denominator and iterating T, the limits are
$p_f,0$. If it reaches zero the limits are $\beta_f,1$.
If it reaches a positive integer use (1) with the status of
that integer.

We use the unconditioned compact grid landing law of
[PR 233, REAL_TRACE](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/REAL_TRACE.md)
and the equal-start fusion of
[PR 212, COALESCING_GRADE_PATHS](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md),
with their stated inputs. The calculation below is an
all-numerator version of the crossing in
[PR 234, CROSSING](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/translates/CROSSING.md)
and [LIFTS](../angle/LIFTS.md). In the finite test one cannot
use invariance of the mark after arrival at an integer.

## 2. A full-grid calculation

Let $l/n\to1$. Start from $x=m/3^l$ with m uniformly sampled
from $1\le m\le3^l Y$, where $W=\log Y=\lambda l+o(l)$.
Suppose
$$
              \frac{W-\lambda l}{\sqrt{2l}}\longrightarrow s
                                    \in[-\infty,\infty].
$$
Then
$$
 \begin{aligned}
  \mathbb E f(x)&\to \Phi(s)p_f+(1-\Phi(s))\beta_f,\\
  \Pr\{S^l(o(x))\le 2^{n^{1/4}}\}&\to1-\Phi(s).
 \end{aligned}                                                      \tag{2}
$$
This also holds on any subinterval of the above numerator range
of at least a fixed positive relative length, with its own uniform
probability. Use subtraction of initial intervals and drop a lower
end of vanishing relative length when necessary.

Here is a derivation. For each nonnegative remaining depth b use
one of the marks $f(x)$ and $1_{S^b(o(x))\le 2^{n^{1/4}}}$.
Use the normalized sum $D_{b,Z}$ over $m/3^b$ in $(0,Z]$
with divisor $3^b Z$. For $b>0$ and $Z\ge 2$,
$$
 D_{b,Z}=\tfrac12 D_{b,Z/2}+\tfrac12 D_{b-1,3Z/2}+O(1/Z).
$$
Indeed even numerators halve, while odd numerators
$2m+1$ become $m+(1+3^{b-1})/2$ at the lower depth, with
only an endpoint error of bounded physical size. The odd
test drops exactly one nominal step in the second case.

Iterate by reading fair bits. Write $Q_t$ for their count of
ones, $L_l$ for the time of the l-th one and $Z_t=t-gQ_t$.
Stop on reaching $L_l$ or on $Z_t\ge W-B$, where
$B=n^{1/8}$. The error is $O(l2^{-B})$ by the expected time
$2l$. The two stops cannot coincide. As in LIFTS §3, uniformly
through any prescribed odd clock $L_i$, the maximum of the
$Z_t$ differs from $Z_{L_i}$ by a variable with a uniform
exponential tail. In fact the maximum is at zero or just
before an odd departure, and $Z_{L_i}$ is a walk with iid
increments of positive mean $\lambda$ and an exponential
moment on both sides of zero. Sum the Chernoff bounds on
terminal negative increments over all suffix lengths.
The central limit theorem at $L_l$ gives probability $\Phi(s)+o(1)$
of the depth stop first. On that branch, except for vanishing
mass, the final physical log width $W-Z_{L_l}$ exceeds
$n^{1/3}$. This uses the continuous normal law if s is finite,
and tightness of the centered and scaled clock otherwise.
Thus the first mark has mean $p_f+o(1)$ there. The second
has mean $o(1)$, since the positive integers up to H with
odd part at most $2^{n^{1/4}}$ number at most
$(1+\log H)2^{n^{1/4}}$ for $H\ge1$.

At the physical width stop, except for vanishing mass, the
remaining depth $b$ is at least $n^{1/3}$. Otherwise the
maximum tests at $L_l$ and $L_{l-\lceil n^{1/3}\rceil}$
would differ, whose probability tends to zero by the same
comparison. The width is between $2^{B-1}$ and $2^B$.
Reduce each numerator modulo $3^b$ and choose the odd
representative $m_0$ in $(0,2\cdot3^b]$. The input is then
$m_0/3^b+k$ for an integer $|k|\le 2^B+2$.

For a fixed such k, the two paths at $m_0/3^b$ and
$m_0/3^b+k$ merge with equal grades by raw time
$\lfloor b/2\rfloor$ with probability $1-o(1)$, uniformly in
k under uniform choice of the canonical representative.
Indeed the binary residues through that depth are uniform on
the odd classes to exponentially small error. For Haar binary
input use the equal-initial-grade case of the fusion result
above, then restrict to odd input at cost at most two.
Uniformity follows by subsequences since
$\log(2+|k|)=o(b)$. At a merger both marks agree, including
the second because the remaining nominal depths agree.
Summing misses over all k retains the $o(1)$ bound under
the full normalized sum. The canonical representative is
asymptotically uniform by full periods, so its limiting
landing law $\pi$ gives $\beta_f$ and 1 for the two tests.
This proves (2).

## 3. The prescribed initial bits

Fix $d\in G$ and take a fixed integer $u\ge0$ with
$d'=2^u d\in\mathbb Z[1/3]$. Write A for the sum of the
sampled numerators of all k shifts. Clearing this dyadic
denominator and applying $j+u$ shortcut steps gives
$$
       T^{j+u}(d'+2^{j+u} A/3^n)
          =T^{j+u}(d')+A/3^{n-q},\qquad q=Q_{j+u}(d').
                                                                    \tag{3}
$$
Here Q counts actual odd departures. The parity prefix is
fixed by $d'$ and the two nominal marks pass to depth
$l=n-q$. For large n the additive term $T^{j+u}(d')$
is an integer of log size $O_d(j+1)$, since each raw step
increases the absolute value by at most a factor two on
integers. Its effect on the law of the test is negligible.
Indeed condition on all summands except one of maximum
length $L_n(r)$. The remaining uniform interval has length
$2^{L_n(r)}$ and the numerator translation has size
at most $2^{g(n-q)+O_d(j+1)}=o(2^{L_n(r)})$.
The unshifted interval is contained in the initial interval
of length $2k\,2^{L_n(r)}$, so the subinterval version of
(2) applies uniformly. Its normalized transition location is
$$
      \frac{L_n(r)-2(n-q)+O_k(1)}{\sqrt{2(n-q)}}
       =\frac{D_n(r)+2q-j+O_k(1)}{\sqrt{2(n-q)}} .                \tag{4}
$$

On a path reaching 1 the numerator correction $2q-j$ is
bounded. On a path reaching zero q is bounded. On a positive
failed path one has $2q-j\gg j$, since after the fixed
integer entrance every odd state is at least three. In t
steps from an integer y there, positivity at the end gives
$1\le y(10/3)^{Q_t(y)}2^{-t}$. On a negative integer path
the analogous bound uses $|y|3^{Q_t(y)}2^{-t}$ since
negative integers remain nonzero and negative. The three
values of (4) therefore have Gaussian probabilities r, zero,
and one respectively, proving (1) and the signed versions.

## 4. Two different compositions

For each $r\in[0,1]$ let $U_r$ be the first pointwise limit
in (1) on the positive domain for a single shift. If F has
ordinary density p, use $\beta=\pi(F)$ and $a=p-\beta$.
Then on the span of 1 and F,
$$
                 U_r 1=1,\qquad U_r F=\beta+a r+a(1-r)F.
$$
For $r,s\in[0,1]$,
$$
          (U_r U_s-U_s U_r)F=a(1-p)(s-r)\,1.                      \tag{5}
$$
These compositions are the two **iterated** limits of the
same commuting finite convolutions. For a fixed outer index
the inner limit can be taken at each of finitely many points.
The common-index limit instead uses $U_{\max(r,s)}$, by (1).
The commutator may vanish when $p=\beta$.

There is a test requiring no density assumption and detecting
**every** failure. At offset 1 use just $r=0$ and abbreviate
$K_n=K_{n,0}$. Then
$$
 \boxed{\displaystyle
    \lim_{n\to\infty}K_n K_n C_n(1)
     - \lim_{m\to\infty}\lim_{n\to\infty} K_m K_n C_n(1)
                  = \pi(F) .}                                    \tag{6}
$$
Indeed the diagonal tends to one. At fixed m the inner limit
averages $1-F$ by (1), so the second term tends to $1-\pi(F)$.
For this use of (1) with F at a successful offset and $r=0$,
the entire mass in (2) is on the stationary branch and no
ordinary mean is required. Every odd positive integer has
positive $\pi$ mass by the stationary landing input, and
each even failure has an odd part that fails. Thus equality
of the two limits in (6) is equivalent to universal positive
convergence. This gives a specific exchange that would suffice.
The pointwise bounds do not give the needed estimate on varying
outer offsets.
