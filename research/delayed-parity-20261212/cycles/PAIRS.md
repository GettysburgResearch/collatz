# All binary forms, including differences, on a square of dates

**Proposed conditional theorem.** We use the moving binary forms
theorem over number fields stated in the
[December 11 abc preprint](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L166-L201).
This is an external assumption. We use finite Diophantine type
for $\gamma=\log_2 3$, in the form
$$
             \|t\gamma\|\ge c_\mu t^{1-\mu}\quad(t\ge1)            \tag{1}
$$
for some fixed $\mu>1$. A finite exponent is classical by the
theorem on linear forms in logarithms, as in
[ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md#why-the-finite-hypothesis-holds-for-large-minima).
No Vojta or numerical irrationality hypothesis is needed for a
positive saving in the exponent.

Take two arbitrary positive odd trajectories with
$2^{a_i}x_{i+1}=3x_i+1$ and $2^{b_j}y_{j+1}=3y_j+1$.
They can be parts of a single path, including the very same segment.
Let $H=\log_2 s$ and take two intervals of $\lfloor H\rfloor$
consecutive dates, one in each path. Test all pairs $(i,j)$ in
the resulting square for which
$$
                         s\le x_i,y_j<4s .
$$
There is no condition on the untested dates. Logs are binary. Write R for the
radical of the absolute value, with $R(0)=0$.

**Theorem.** For each fixed $d\ge1,\ \delta>0$ there exists
$\lambda>0$ such that for all large s and **every** squarefree
integral homogeneous F of degree d and coefficient size at most
$s^\lambda$,
$$
 \boxed{\displaystyle
 \#\{\text{tested pairs}: R(F(x_i,y_j))\le s^{d-\delta}\}
       \ll_{d,\delta,\mu} H^{2-1/(\mu+1)} .}                      \tag{2}
$$
For forms with no positive rational root prime to six in the
sense of [NORMS](NORMS.md), the upper bound improves to $O(H)$.
F is fixed on each square. The count holds even for $F=U-V$,
or $U^d-V^d$ with d fixed. For a sequence of longer intervals
of lengths $M,N\ge H$ one has the same bounds on the *fraction
of the entire rectangle* by covering it with squares.

In particular, on any primitive cycle of minimum s and period p
with $o(p)$ odd states at or above $4s$, for each fixed d,
$$
             R(x_i^d-x_j^d)\ge s^{d-o(1)}
$$
for all but $o(p^2)$ ordered pairs. One can take $\mu$ arbitrarily
close to 3 from above under the additional unverified input of
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11),
giving a saving arbitrarily close to a quarter power of H in (2).
The square bound averages over shifts. It leaves room for unusual
behavior at a prescribed shift. For power sums the stronger
individual-shift result in NORMS uses further hypotheses.

## 1. A local bound on repetitions of a binary residue

For $1\le k\le H$ and **any** residue r modulo $2^k$, one
interval of length $\lfloor H\rfloor$ contains at most
$$
          O_\mu(H k^{-1/\mu})                                      \tag{3}
$$
dates j with $y_j\in[s,4s)$ and $y_j\equiv r\bmod 2^k$.
Only (1) is needed. Indeed partition into pieces of length at
most $k/8$, allowing bounded k by enlarging the constant.
In a piece containing at least two hits translate the first
to date zero, let T be the span of the hits and h the smallest
gap between successive hits. Write $B_t=\sum_{i<t} b_i$.
By the endpoint estimate in [NORMS §1](NORMS.md#1-freeze-the-relative-clock),
$B_T=\gamma T+O(1)<k$ for large k. The estimate follows
directly from $0\le y_T-3^T2^{-B_T}y_0\le(3/2)^T-1$.

The same word of T exponents therefore starts at **every** hit.
Indeed the common residue forces each successive exponent
exactly, consuming $b_i$ binary digits with at least one left.
One can extend the trajectories beyond the tested intervals.
Two hits separated by h show that this word has period h.
There is also a wrap condition. If their positions are $a,a+h$
then the T letters starting at a and at $a+h$ coincide with
the initial T letters, as do the T letters starting at T.
Thus the first $T+h$ letters starting at a have period h, and
they are part of the double copy of the initial word running
from 0 through $2T-1$. The circular word of length T is therefore
invariant under shift h. In particular its period divides
$g=\gcd(h,T)$. Consequently $B_T$ is a multiple of $T/g$, and
$$
       c_\mu g^{1-\mu}\le\|g\gamma\|\le O(g/T).
$$
So $h\ge g\gg_\mu T^{1/\mu}$ and the number of hits is at
most $1+T/h\ll_\mu k^{1-1/\mu}$. Sum over pieces to obtain (3).
The wrap is useful here because the states between two hits
may be far outside the test range.

For the cycle assertion after (2), (1) and the product over one
lap imply $p\gg s^{1/\mu}$, since the difference between the
mean exponent and $\gamma$ is positive and $O(1/s)$. Thus one
can apply the covering assertion to the full lap.

## 2. Remove common factors and small real values

Fix a small $\epsilon>0$. For any integer $x\in[s,4s)$ there
are only $O_\epsilon(1)$ tested j with $\gcd(x,y_j)\ge s^\epsilon$.
To see this, work in shorter intervals of $cH$ dates with c
sufficiently small. For two tested entries there, their gcd
divides the positive intercept E of the halving word between
them. As above $E\le 2^{O(1+cH)}$. If m entries all had the
specified large common divisor with x, then
$$
      s^{m\epsilon}
      \le\prod_{j}\gcd(x,y_j)
      \le x\prod_{j<j'}\gcd(y_j,y_{j'})
      \le 4s\,2^{O(m^2(1+cH))}.
$$
The middle bound follows prime by prime by charging the largest
valuation to x. Choose $m\epsilon>2$ and then c small. This
proves the assertion after a bounded number of subdivisions.

Also $|F(x,y_j)|\ge s^{d-\epsilon}$ apart from $O_d(1)$ tested
j for each x. In fact dehomogenize as $F(1,V)$. A failure
requires $y_j/x$ within $s^{-\epsilon/d}$ of one of its at most
d roots, by the integer leading coefficient. If two tests in
a short interval belong to the same root then their ratio is
$1+O(s^{-\epsilon/d})$. At gap t the same endpoint estimate
gives $\|t\gamma\|\ll s^{-\epsilon/d}+s^{-1}(3/2)^t$, impossible
by (1) when $t\le H/4$. The case of a nonzero constant after
dehomogenizing is immediate. These two removals cost $O(H)$ pairs.

## 3. A repeated affine translate gives a congruence

Work on a diagonal $j-i=\text{constant}$. Keep the factorization,
short subdivisions and notation of [NORMS §§1–3](NORMS.md),
with these two paths synchronized along the diagonal. There
are a bounded number of subdivisions, each of length at most
$cH$ and beginning at a tested pair. Within one subdivision
fix the relative clock $D=A_t-B_t$. As there, D has only a
bounded number of possibilities.

Use $\epsilon$ so small that $(d+1)\epsilon<\delta/2$. For any
remaining bad pair, writing $g=\gcd(x_i,y_j)$, we have
$$
 \log \frac{|F(x_i,y_j)|}{R(g)^d R(F(x_i/g,y_j/g))}
                         \ \ge\ \tfrac12\delta H.                  \tag{4}
$$
Choose $m\delta/2>2d$, then c and $\lambda$ small as in
NORMS (7). There cannot be m such pairs on this subdivision
and D with all the translates $W_t/3^t$ **distinct within each
factor**. That argument only used the root restriction for
nonvanishing and distinctness. Here nonvanishing is already
ensured by §2.

Take a maximal such sublist of bad pairs of size less than m.
For each of its members and each irreducible factor, collect
all bad pairs sharing its translate in that factor. These
$O_d(m)$ classes cover all bad pairs under consideration.
A class containing two or more dates is possible only for
a rational linear factor $L(U,V)=aU-bV$ with coprime positive
a,b both prime to six. Indeed equal translates at offsets
$t<t'$ imply $a C_{t,t'}=b E_{t,t'}$ for the positive
intercepts on that interval, which are both prime to six.
This is exactly the distinctness calculation in NORMS §2.
In particular when there is no such root the bound is
$O(1)$ per diagonal.

For any two dates of this class at distance r, denote the
first by $(i,j)$. Their two intervening clock sums agree,
say both are A, and the intercepts cancel. Hence
$$
       2^A(a x_{i+r}-b y_{j+r})=3^r(a x_i-b y_j).
$$
In particular if $r\ge k$ then $a x_i\equiv b y_j\bmod 2^k$.

## 4. Count the pairs

For each class drop its last k dates in the sense of the
calendar, namely all its members at distance less than k from
its last member. Over all diagonals this costs $O(Hk)$ pairs.
The surviving members satisfy the congruence above. For each
fixed i and factor it prescribes a single residue of $y_j$
modulo $2^k$, because b is odd. By (3) these pairs cost
$O(H^2 k^{-1/\mu})$ altogether. Use
$k=\lceil H^{\mu/(\mu+1)}\rceil$ to prove (2).
