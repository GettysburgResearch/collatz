# Which additive frequencies can an affine record retain?

**PROPOSED written theorem, source-qualified.** We keep the Fourier
frequency in the **numerator** of a rational and allow the mark of
each final record to depend even on the entire initial binary
string used for the test. The finite convolution identity in §1
is elementary. For the analytic estimate we use a version of
[PR 232, REAL_PRESSURE (3)][P] with a translated starting cell,
explained in §2. No claim here is a review of that input.

Use the shortcut $T(2x)=x$, $T(2x+1)=3x+2$ on rationals with odd
denominator, by binary parity. Write $e(z)=\exp(2\pi i z)$. Fix
a constant $0<\delta<1/4$, large p, $1\le h\le p^{\delta/2}$, $b=p+h$, $L=3^b$ and
$t=1+8n$, where $n=\lfloor(p-1)/8\rfloor$. For an odd residue
$w\bmod 2^t$ start the L trajectories
$$
                        x_\ell=(w+2\ell)/L,\qquad 0\le\ell<L.
$$
Partition the indices by the number q of odd departures and
the value after t steps, distinguishing all such pairs. The
partition is independent of the representative w, as a change
by $2^t d$ adds $3^q d/L$ to that value. It can only coarsen
at later dates, with the higher binary digits supplied. Put
$$
  \mathcal M(v)=\mathbb E_w\sum_{\rm classes\ C}
           \left|L^{-1}\sum_{\ell\in C}e(v\ell/3^p)\right|
$$
using uniform odd w. For $3\nmid v$, $1\le v<3^p$, and any
fixed A we give a necessary arithmetic condition for
$\mathcal M(v)\ge p^{-A}$. It will be used for two lists
simultaneously in [RATIOS](RATIOS.md).

**Condition.** For a constant K depending only on A and $\delta$ there
are integers $z$, $a_0,\ldots,a_{n-1}$ and a nondecreasing
sequence of integers $R_i$, with
$$
 \begin{gathered}
 |z|\le p^K,\quad |a_i|\le 10^4,\quad
 \#\{i:a_i\ne0\}\le K\log p,\\
 R_0=0,\quad 0\le R_{i+1}-R_i\le8,\qquad
 R_i\ge i\quad(p^\delta\le i\le n),\\
 3^{h-1}v\equiv z+\sum_{i<l}2^{-8(i+1)}3^{R_i}a_i
                         \pmod{3^{R_l}}\qquad(1\le l\le n).       \tag{1}
 \end{gathered}
$$
The same condition works for a test using any future data *constant on each current class*, by the
triangle inequality. Neither the congruences nor the bound
on the number of summands assert that each v is exceptional
for only a bounded number of depths.

## 1. Turning a binary partition into a real convolution

Take a word W of length t with first bit one and grade q.
Write $T_W(x)=(3^q x+C_W)/2^t$ for its affine formula.
Then $C_W$ is odd. Use the record
$$
                 c=2\ell+3^{b-q}C_W .
$$
For each pair $(W,\ell)$ the unique permissible base
satisfies $w\equiv-c\bmod 2^t$. Indeed $q\le t\le b$ and
$2^t T_W(x_\ell)=3^{q-b}(w+c)$. Binary integrality at the
end of a prescribed word implies legality throughout: at a
first wrong bit the output has negative binary valuation
and each subsequent step decreases it. Thus the record
$(q,c)$ specifies w and is exactly the required partition
at that w. Conversely every term occurs once.

Use $H=1_{[0,2)}$ and a uniform W among words beginning with
one. Denote its affine constant simply by C and its grade by Q.
Then
$$
 \boxed{\displaystyle
 \mathcal M(v)=\sum_q\frac1L\sum_{c\ {\rm odd}}
   \left|\mathbb E\left[1_{Q=q}
       H(c/L-C/3^q)\ e(-3^h v C/(2\cdot3^q))\right]\right|.}       \tag{2}
$$
Indeed $c/L-C/3^q=2\ell/L$, with $\ell$ integral by oddness.
In the phase we removed the common factor $e(vc/(2\cdot3^p))$.
The number of words in the expectation is the number of w.

Condition the $8n$ free letters on the n successive counts
in blocks of eight, in chronological order. We may upper
bound (2) by the expectation of its conditional version.
The grade is then fixed. With $\omega$ this clock string put
$$
       g_\omega(x)=\mathbb E_\omega
          H(x-C/3^q)e(-3^h v C/(2\cdot3^q)).
$$
The variation is at most two, so the conditional discrete
sum is $\frac12\|g_\omega\|_1+O(1/L)$ by the rectangle
rule. Its continuous norm is always at most two. This is
why we need a pressure estimate for a **typical** clock,
without paying a second copy of its probability.

## 2. The translated cell estimate

Use $M=256,\ Q_i=3^{r_i}$ with $r_i$ the chronological
block counts and $R_i=\sum_{k<i}r_k$. The random digits of
the affine blocks at those counts have the same lists as
in [SIGNED §1](SIGNED.md), without the masks. Write $m_i$
for their characteristic functions in the e convention.
Use
$$
 u_i=M^i3^{-R_i}u,\quad N_i=\lfloor u_i+1/2\rfloor,\quad
 a_i=M N_i-Q_i N_{i+1},\quad
 f_i=|m_i(u_i/Q_i)|^2 .
$$
For each specified starting cell $N_0=N$, $M^{c n}\le
N\le M^{C n}$ with fixed $0<c<C$, restrict for now to
$u_i\ge1$ at every date. Let Z sum the suprema of
$\prod f_i$ over feasible label strings in that cell
with **at least** $K_0\log n$ jumps. We use
$$
                   \mathbb E Z^{1/q_0}\ll_D n^{-D}                \tag{3}
$$
for some fixed $q_0$ and sufficiently large $K_0=K_0(D)$.
In fact we need the same estimate for smaller N. The
following reduction avoids any lower restriction on N,
including for the intermediate $u_i$.

For a prescribed integer N shift the entire cell by a
fixed positive integer multiple of $3^{8n}$ so that its
center is in $[3^{8n},3\cdot 3^{8n}]$. At all dates the
change of $u_i$ is integral and for $i<n$ divisible by $Q_i$.
The phases, digit weights and labels are unchanged, while
all new $u_i$ are positive and at least one. The new
initial integer is fixed, with log height $O(n)$.

For clarity, (3) uses **only the large jump part** of the
pressure proof. In [REAL_COST][C] the bounds on the entropy
and log lengths hold unchanged with $1\le N_i\le\exp(O(n))$.
The height bound there is used for $v_3(N_i)=O(n)$ at
horizon terms, including §§2, 5 and 6. The recurrences
and the disjoint scan estimates otherwise use only the
current data. In [REAL_MARKS][M] §1, differences are taken
between phases with a common current integer. Thus the
height estimate on the difference does not use the size of
that integer. In §3 giving the initial integer costs zero
here. The minimum jump assertion of §2 is **not used**.
The stationary limits use only the residue coordinates of
the integers. Consequently [REAL_PRESSURE §§1–3][P] give
its (3) with the same contradiction argument: divergent
ratios of expected jumps to $\log(n+1)$ force a strict
linear entropy loss, uniformly over the specified centers.
This is the extension of the written input being used.
The unmasked block alphabet meets its digit assumptions:
its average log list size is at least that of a single mask,
the digits at fixed count are distinct modulo M by the
binary dictionary, and count one includes two digits
differing by one. Alternatively one may use a single
independent mask and bound the other factors by one.

Apply the finite variational identity of [REAL_PRESSURE §4][P]
to the strings counted in Z. The expected number of jumps is
at least $K_0\log n$, so the strict loss gives (3) after
choosing $K_0$ large. There is no assertion of decay when
the few-jump contribution is included. For example an
initial integer divisible by $3^{8n}$ gives an all-zero
label string of weight one.

## 3. Necessity of (1)

Here is the passage from (2) to the few-jump condition.
All polynomial choices in this paragraph are made for a given A.
Scale the output variable in (2) by $a=3^q/2^t$. In this variable
the translate is $C/2^t$, the image of zero under the
affine word. Its unconditional square-root moment is bounded
by the strict contraction factor $(1+\sqrt3)/(2\sqrt2)$
after the first step. The same holds for $\sqrt a$ in
expectation. Thus restricting $a x$ to $[-p^B,p^B]$ costs
$O(p^{-B/2})$ in expected integral norm for $g_\omega$.
Choose $B>2A+10$.

Replace H in the continuous convolution by its smoothing
with a Schwartz kernel of mass one and Fourier support at
$|\xi|\le p^{B'}$, scaled from one fixed kernel. This
costs $O(p^{-B'})$ in integral norm by bounded variation.
Take $B'>A+5$. For the scaled density $g_\omega(x/a)/a$
the resulting characteristic function at frequency $\zeta$
(using the negative sign) has modulus at most a constant
times
$$
        \prod_{i<n}|m_i(u_i/Q_i)|,\qquad
        u=3^{h-1}v+\tfrac23 a\zeta,\qquad |a\zeta|\le p^{B'} .
$$
It is zero outside the indicated range. Indeed the digit
contribution of block i to $C/3^q$ is
$2 M^i D_i/(3^{1+R_i}Q_i)$, where $D_i$ is the block's
affine constant. The initial forced one changes only the
phase. Crucially $d u_n/d\zeta=1$ since
$a=3^{1+R_n}/(2M^n)$. A starting cell and a label string
fix the last rounded integer, accounting for at most unit
length in the integral over $\zeta$.

Except with rapidly small probability $R_i\ge i$ for
$p^\delta\le i\le n$, by binomial tails. If (1) fails with
K large, every feasible string for the indicated frequencies
on these clocks has at least $K_0\log n$ jumps. Indeed the
recurrence gives
$$
 N_0=2^{-8l}3^{R_l}N_l+
                 \sum_{i<l}2^{-8(i+1)}3^{R_i}a_i .
$$
Take $z=3^{h-1}v-N_0$, with modulus at most $1+p^{B'}$.
The bound on $a_i$ follows from its phase formula and
$Q_i\le 3^8$. Apply (3) with an arbitrarily large power
and sum over the $O(1+p^{B'})$ candidate initial cells.
For the integral of the **absolute** characteristic function
one needs first powers of the factors. To do this, condition
also on the independent masks of SIGNED §1. Apply the same
(3) to each masked alphabet, which is allowed by its stated
entropy and digit hypotheses. The product of the two mask
factors is the original product. Cauchy–Schwarz in $\zeta$
bounds its integral by the geometric mean of the two sums
of squared-product bounds. This uses the same labels and
jump count for both.

By Markov's inequality, after choosing D and then K large,
outside probability $O(p^{-A-3})$ both sums are
$O(p^{-B-A-3})$. Fourier inversion on the restricted spatial
interval now gives $\mathcal M(v)<p^{-A}$, using the
unconditional tail bound and charging the exceptional
clocks by the original norm bound. This proves necessity.
We can always enlarge K to account for the bounded initial
range of p.

[P]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_PRESSURE.md
[C]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_COST.md
[M]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_MARKS.md

## Finite checks

[Records.lean](Records.lean) imports [Landing](../edge/Landing.lean).
It verifies the record congruence in both directions for a
word represented by an ordinary shortcut start, the exact
endpoint and grade on the corresponding rational starts,
the phase identity with denominators cleared, and the
telescoping integer recurrence of §3. All four declarations
were checked with warnings as errors and the reported
axioms were among propext, Classical.choice and Quot.sound.

[check_records.py](check_records.py) reconstructed the entire
partition and all its index lists in two ways, using 332,643
starts in 117,546 records at $1\le t\le b\le7$. Equality
of lists implies equality at every additive frequency.
No analytic bound is tested by these checks.
