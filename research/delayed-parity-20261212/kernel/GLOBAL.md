# A single complex approximation for the whole Fourier spectrum

**PROPOSED written theorem.** Let $P=2^{n+1}$,
$E_n(x)=2(T^nx\bmod2)-1$ for the shortcut map, and
$Q_n$ the number of odd departures in the first n steps.
Use normalized finite Fourier coefficients with negative
exponents. Write every odd centered frequency as
$$
       -P/2\le h<P/2,\qquad h=3^d c,\qquad (c,6)=1,\qquad
                       m=\lfloor\log_2|c|\rfloor .
$$
For arbitrary complex $|b_q|\le1$ on **all integer q**, put
$F_{n,b}(x)=b_{Q_n(x)} E_n(x)$. With the joint stationary
character constants $B_s(c)$ of [SIGNED §1](../trace/SIGNED.md)
and $\pi_t(d)=2^{-t}\binom td$ extended by zero, we have
for every $\epsilon>0$,
$$
 \boxed{\displaystyle
 \sum_{h\ {\rm odd}}
   \left|\widehat F_{n,b}(h)+
     \pi_{n-m}(d)\sum_{r\in\mathbb Z} b_{d+r} B_{-r}(c)\right|^2
                          \ll_\epsilon n^{-1/4+\epsilon}.}         \tag{1}
$$
The sum is over **all** the centered odd frequencies, with
no additional cutoff. The implied constant is independent
of the grade weights. The left side is an error in the
complex coefficients themselves.

In particular taking all weights one gives
$$
       \widehat E_n(3^d c)\ \approx\ -\pi_{n-m}(d)\,G_c           \tag{2}
$$
in the global squared norm (1). The $G_c$ are the profile
constants of [Wren and Weaver, Paper 95 v2](https://rstation.ai/problems/collatz/papers/95/v2),
with the minus sign from our odd-positive convention.
The **length** of the binomial law here is reduced by the
binary order of the cofactor. The fixed-c result of Paper 95,
the uniform inverse result of [TERMINAL](../trace/TERMINAL.md)
and the approximation (1) address different errors.
The present error would not by itself control even a single
coefficient on the scale $n^{-1/2}$. It bounds
the total absolute discrepancy between the squared masses
and those of the model by $O_\epsilon(n^{-1/8+\epsilon})$
by Cauchy–Schwarz. It also gives approximation in normalized
quadratic mean on a full period by Fourier inversion.

The proof uses [OCTAVES](OCTAVES.md), [SPLIT](SPLIT.md),
[TRANSLATES](TRANSLATES.md), [FUSION](../probe/FUSION.md)
and their stated inputs. In particular it uses one-trit
comparison, the stationary real density and its grade
estimates. It does not require the moving-grid clock in
TRANSFER or an asymptotic for the total profile energy.
The remaining upper bound for the interval starting at
one is pointwise in the translation. It does not follow
from (1).

For stronger rates using the full expansion see
[SHARP](SHARP.md).

## 1. High frequencies and small exponents

Take $D=\lceil\sqrt n\rceil$ and $X=2^{2D}$. The squared
energy of $F_{n,b}$ at $|h|\ge P/(4X)$ is $O(n^{-1/4})$.
In fact, translating the input by any integer
$0\le r\le16X$ changes its squared-mean **difference**
by at most four times the probability that Haar starts
$x,x+r$ have failed to fuse by n, since both grade and
state agree at fusion. This probability is
$O(\sqrt{1+\log(2+r)}/\sqrt n)$ here. To see the required
capacity bound in FUSION (3), run for $l=C\log(2+r)$
steps rounded up, with C sufficiently large. The normalized
offset then has bounded half moment by FUSION §1, so the
expected number of further tie visits before fusion is
bounded. The expected absolute count gap at l is
$O(\sqrt l)$ by the martingale second moment with increments
bounded by one. The capacity is at most this plus the
expected further tie visits. Thus FUSION (3) applies,
with the identical pair treated directly. Average the
shifted square over r. The Fourier multiplier
$\operatorname{avg}_r |1-e(hr/P)|^2$ is bounded below
in the stated range by the geometric sum.

At $|h|<P/(4X)$ the squared energy with $d<D$ is smaller
than every inverse power of n. Use SPLIT (1) at $k=D$
on every translated interval of length X. Parseval in
the translation gives the assertion since the modulus
of the interval multiplier is bounded below here.
This proves that dropping $d<D$ costs $O(n^{-1/4})$ on
the actual side in squared norm.

For the model side use OCTAVES (1) with the weights
$r\mapsto b_{d+r}$. The cost after dropping $d<D$ is
at most a constant times
$$
      \sum_{m=0}^n(1+m)^{-1/2+\epsilon}
                             \sum_{0\le d<D}\pi_{n-m}(d)^2
                                \ll_\epsilon n^{-1/4+\epsilon}.
$$
For $n-m>4D$ use the binomial tail. Otherwise the sum
of squares is $O((1+n-m)^{-1/2})$, so summation over
those lengths costs $O(\sqrt D)$ before the m weight.

## 2. A stationary smoothing that costs little in total

On the circle of period two use
$$
           Z(u)=\sum_{x\in\mathbb Z} F_{n,b}(x) f(x-2^nu)
$$
where f is the stationary density and
$\psi(\xi)=\mathbb E e(\xi R)$ its real transform.
The normalized Fourier coefficient at integer h is
$\widehat F_{n,b}(h)\psi(h/P)$, by integrating on a period
and grouping x by its residue. On $|h|<P/(4X)$ the multiplier
differs from one by $O(X^{-1/2})$ using the half moment.
On the remaining centered range use §1 and boundedness.
Thus we may use this function at cost $O(n^{-1/4})$ in
squared norm. No bound is needed on the noncentered
aliases of this smoothed function.

Let $Lg(u)=\tfrac13\sum_{i=0}^2g((u+2i)/3)$ and write
$b^{(d)}_r=b_{d+r}$. In the notation of OCTAVES,
$$
  L^d Z(u)=
     \sum_{q=0}^d b_q U_{d-q}(f_{n,q})(u)
       +\sum_{j=1}^n H_j^{b^{(d)}}(f_{n-j,d})(u).                \tag{3}
$$
Indeed the preimages give all integer numerators p at
assigned denominator $3^d$, with masses
$3^{-d}f((p-2^n u)/3^d)$ by the substitution
$p=3^d x-2^{n+1}i$. Read parity by reduction on this mesh.
For grade $q\le d$ the final numerator z has inverse
$p=2^n z-3^{d-q} B_w$ on a word w of grade q.
This gives the first sum by GRIDS (1). At higher grades
stop just before odd departure $d+1$, at date $n-j$,
so the inverse numerator is $2^{n-j}x-B_w$ with x odd.
The total grade is $d+Q_j(x)$. This gives the other sum
as in FILTER §1. The c-th coefficient of (3) is the
$3^dc$-th coefficient of Z.

The first sum in (3) has squared norm, summed over all d,
$O(n^{-1/2})$. For $s=d-q$, use
$$
  \|U_s(f_{n,q})\|_\infty\ll_A
                 (1+s)^{-A}(1+q)^{-1/2},\qquad
  \|U_s(f_{n,q})\|_1\le\pi_n(q).
$$
These follow from TRANSLATES (4) and integration. Thus
for fixed s the squared norms sum over q to
$O_A(n^{-1/2}(1+s)^{-A})$, and we may sum the norms
in s by the triangle inequality. Restriction to the
required Fourier coefficients cannot increase this cost.
The corresponding terms of the proposed model are the
first sum of OCTAVES (4) multiplied on each band by
$\pi_{n-m}(d)$. Their total squared norm is also
$O(n^{-1/2})$ by OCTAVES (3) and
$\sum_d\pi_{n-m}(d)^2\ll(1+n-m)^{-1/2}$ at $m\le n$.

## 3. Removing the mark in the real density

We use the norm of arrays indexed by $d\ge D$ and
all $c$ prime to six, summing the squared absolute values.
We may restrict to the centered subset after taking
upper bounds in this larger norm. For $t=n-j$ and
$r=m-j$, we claim
$$
 \left(\sum_{d\ge D}\left\|
       H_j^{b^{(d)}}(f_{t,d}-\pi_t(d) f)
                          \right\|_{[m]}^2\right)^{1/2}
      \ll_A (1+|r|)^{-A} (1+t)^{-3/4} \quad(t\ge D).              \tag{4}
$$
For $t<D$ there is no such contribution. Indeed the
input difference is
$$
     \sum_{s=0}^{t-1}\sum_{h=0}^{s+1}
      \big(\pi_{t-s-1}(d-h)-\pi_{t-s-1}(d)\big) a_{s,h}
$$
by MARKS §3 and $\sum_h a_{s,h}=0$. For fixed $s<t/2$
the scalar coefficient in parentheses has squared-sum
norm over d at most $C h(1+t)^{-3/4}$. A single binomial
difference has this bound with $h=1$ by its maximum
$O(1/t)$ and absolute sum $O(1/\sqrt t)$, and we telescope.
For $s\ge t/2$ the trivial bound two suffices.
Apply the second estimate of OCTAVES (2) and sum in
s and h by the triangle inequality to obtain (4).

Keep r fixed. Distinct j then correspond to disjoint
bands m, so the squared costs in (4) add, giving at most
$$
     C_A(1+|r|)^{-2A}
          \sum_{t\ge D}(1+t)^{-3/2}
                        \ll_A(1+|r|)^{-2A} D^{-1/2}.
$$
Sum the square roots over r. This proves that the second
sum of (3) can use $\pi_{n-j}(d)f$ in place of the marked
density at total squared cost $O(D^{-1/2})$.

## 4. Freezing the binomial law at the band

We are left with the coefficients of
$\pi_{n-j}(d)H_j^{b^{(d)}}(f)$ summed over $j\ge1$,
using zero at negative binomial lengths. On band m
replace $\pi_{n-j}(d)$ by $\pi_{n-m}(d)$. For $m-j=r$
the sum of squares of these scalar differences over all
j and $d\ge D$ is $O(r^2 D^{-1/2})$. Indeed one change
of length of the binomial law costs half of a first
difference in grade by the recursion. Squaring and summing
this over all lengths, using only $d\ge D$, costs
$O(\sum_{t\ge D-1}(1+t)^{-3/2})$. Lengths below $D-1$
give zero. Telescope $|r|$ changes in the norm on the
whole array, allowing arbitrary integer lengths with zero
extension. This proves the assertion.

By the first bound of OCTAVES (2), the cost in norm for
that r is $O_A((1+|r|)^{-A}|r| D^{-1/4})$, again because
the bands are disjoint as j varies. Summing in r gives
$O(D^{-1/2})$ in squared norm. The result after freezing
is precisely the second sum of OCTAVES (4) multiplied by
$\pi_{n-m}(d)$. Combining all the estimates and taking
$D=\lceil\sqrt n\rceil$ proves (1).
