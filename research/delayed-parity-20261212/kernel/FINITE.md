# The Fourier transform of a finite real intercept below the full grid

**PROPOSED written theorem.** Let $R^{(s)}$ denote the real
offset of s independent fair affine bits, started from zero,
and $Q_s$ the number of ones, as in [MARKS](MARKS.md).
Set
$$
    P_{s,q}(t)=\mathbb E\big[
             \mathbf1_{Q_s=q}\,e(tR^{(s)})\big],
        \qquad e(y)=\exp(2\pi i y).
$$
There is **no infinite random tail** in this definition.
For every fixed $0<\epsilon<1$ and $A>0$,
$$
  \boxed{\displaystyle
   \sum_q |P_{s,q}(t)|\ll_{\epsilon,A}
                  (1+\log |t|)^{-A},
              \qquad 2\le |t|\le 2^{(1-\epsilon)s}.}              \tag{1}
$$
This includes the region well above the scale at which the
expected logarithmic contraction of the real maps would
allow approximation by the stationary series. At $t=2^s$
the left side is one. With $\gamma=\log_2 3$ set
$\beta=1/(1+\gamma/2)$. A consequence in squared integral
is, for every fixed $0<\delta<\beta$ and integer
$1\le l\le(\beta-\delta)s$,
$$
  \boxed{\displaystyle
    \int_{2^l}^{2^{l+1}}\left(\sum_q |P_{s,q}(t)|\right)^2 dt
                              \ll_{\delta,A} l^{-A}.}             \tag{2}
$$
See [NARROW](NARROW.md) for the application to the actual
sample of integers on a sparse grid.

We use [SEPARATION §§1–4](../trace/SEPARATION.md) with the
classical S-adic Subspace Theorem in the form
[SEPARATED (4)](../slopes/SEPARATED.md). The onset is
ineffective. The step below uses the possible frequency
height as the budget for the outside-prime factors, then
applies the same theorem at three **after** the term with
that budget is removed.

## 1. Reduction to a fixed fraction of the length

Write $B_w=2^s R^{(s)}(w)$ for the integral offset of a word.
It suffices to prove (1) on
$$
                    2^{\eta s}\le |t|\le2^{(1-\eta)s}             \tag{3}
$$
for any fixed $0<\eta<1/2$. Indeed we may shorten to the
outermost $s'=\min(s,\lceil 2\log_2 |t|\rceil)$ bits. The
remaining Fourier factor in each outer grade has sum norm
at most one by independence and the affine identity. Thus
the original sum is bounded by the shorter sum, and (3)
applies for $\eta$ sufficiently small in terms of $\epsilon$.
Use conjugation to take t positive.

Suppose (1) fails on (3). On a sequence with $s\to\infty$
one can then find $q=s/2+O(s^{2/3})$ with
$|P_{s,q}(t)|\ge s^{-A_0}$ for a fixed $A_0$, by the
binomial tails and the polynomial number of grades.
Approximate t by $T/2^l$ with T a positive integer and
$l=\lceil C\log_2 s\rceil$ for sufficiently large C.
The error in the sum norm is $O(2^{-l/2})$ because
$\mathbb E\sqrt{R^{(s)}}$ is uniformly bounded, as in
MARKS §2. The large grade term at the new frequency
therefore still exceeds a fixed inverse power.

Write $T=2^v T_0$ with $T_0$ odd, and put
$$
             M=s+l-v,\qquad h=3^q T_0 .
$$
Then $M\ge\eta s$, $M\le s+O(\log s)$, and
$T_0\le2^{M-\eta s+O(1)}$. The character here is
$e(T_0 B_w/2^M)$.

## 2. The short description with variable denominator

We record why the short description in SEPARATION (7)–(8)
applies to h despite the change of length and the absence
of a terminal sign. Read the bits in **chronological** order.
For the pair starting at chronological position $2i$ let
$A_i$ be the number of ones before it. Swapping a mixed
pair changes the intercept by
$\pm2^{2i}3^{q-A_i-1}$, so the phase change modulo one is
$$
      \pm [h3^{-A_i-1}]_{2^{M-2i}}/2^{M-2i}.
$$
Here the power of three is interpreted by inversion. This
is precisely the phase in SEPARATION with denominator
exponent M. Swapping preserves the grade test. Use just
the first
$$
         J=\min(\lfloor s/2\rfloor,\lfloor(M-1)/2\rfloor)
$$
pairs, so there are always $1\le M-2J\ll1+\log s$
bits left in the denominator. The absolute expectation
on the grade is bounded by the same product of mixed-pair
discounts, after dropping the grade restriction outside
that product on the now nonnegative bound.

For precision about this slight truncation, the predictable
white-site estimate there gives a path of squared discount
mean bounded below by an inverse power, in the sense of
SEPARATION (4) with the left side replaced by the squared
grade term. Use the stopping and run-count argument in its
§§2–4 with this J, $d_i=M-2i$, and the same cutoffs at
scale M. All tested count and side exits have their full
following observation window **before J**. The run lengths
and count thresholds are $O(M)$, and the unchanged
small-phase conditions use $M$ in place of $m+1$.
The terminal term in the final telescoping sum now has
centered numerator at most $2^{M-2J}$, polynomial in s.
Thus the grouping of short intervals and the bound
$|A_i-i|\le M^{2/3}$ there give
$$
 \begin{split}
     h&\equiv\sum_{i=1}^r 2^{b_i}3^{p_i} c_i\pmod{2^M},\\
     r&=O(1),\qquad 0\le b_i,p_i\le M+1,\qquad
     0<|c_i|\le 2^{o(s)},\qquad p_i=(M-b_i)/2+o(s).
 \end{split}                                                       \tag{4}
$$
Integer $c_i$ suffice, dropping zero terms. In particular
the denominator shortened by v does not change the count
q in h, while the descriptions on the right are controlled
by M.

## 3. A height gap at two and a divisibility gap at three

Consider the list consisting of h and the negatives of
the terms on the right of (4). Its sum is zero modulo
$2^M$. Every logarithmic height is $O(s)$ and the product
of the parts away from two and three is at most
$T_0 2^{o(s)}$. If no zero subsum contains h, delete
all other zero subsums until none remain. The remaining
list contains an odd element h. By SEPARATED (4) at two
its sum has 2-order at most
$$
                \log_2 T_0+o(s)\le M-\eta s+o(s),
$$
a contradiction. So there is a minimal vanishing subsum
containing h. Its other terms have no vanishing subsum and
sum to $-h$, with 3-order **at least q**. This time the
outside parts have product only $2^{o(s)}$ since h has
been removed. By SEPARATED (4) at three, those terms all
have $p_i\ge q-o(s)$. Since $q=s/2+o(s)$, (4) implies
$v=o(s)$ and $b_i=o(s)$ throughout that subsum.
Also every $p_i\le q+o(s)$. Taking ordinary absolute
values gives $h\le 3^q 2^{o(s)}$, hence $T=2^{o(s)}$.
This contradicts (3), proving (1).

## 4. An octave estimate

Cut at l outermost bits. For each outer grade a,
$$
      P_{s,q}(t)=\sum_a P_{l,a}(t)
                            P_{s-l,q-a}(3^a2^{-l}t).
$$
The squared integrals of $P_{l,a}$ on this octave sum
to one by distinctness of the offsets at a common grade,
as in MARKS §1. For $|a-l/2|>\delta' l$ they sum to
$O(e^{-c_{\delta'}l})$ by the binomial bound. For the
remaining grades
$$
          3^{(1/2-\delta')l}\le 3^a 2^{-l}t
                   \le 2\,3^{(1/2+\delta')l}
                   \le 2^{(1-\epsilon')(s-l)}
$$
for large l and some $\delta',\epsilon'>0$ depending
only on $\delta<\beta$ in the stated range of l.
Apply (1) to the second factor, sum over q and use the
triangle inequality and Cauchy–Schwarz in a. Arbitrary
powers absorb all polynomial losses. This proves (2).
