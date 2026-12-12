# The growth rate of the number of synchronized starts

**PROPOSED, conditional on the entropy arguments specified below.**
Use the shortcut
\(T(2z)=z,\ T(2z+1)=3z+2\). Assume x is a fixed positive
integer with a nonrepeating trajectory. Fix \(x_t=T^t x\).
Use the actual synchronized sets
\[
       R_t=\{y\ge1:\ T^m y=x_{t+m}\text{ for some }m\ge0\}.
\]
One may allow any integer t by requiring \(t+m\ge0\).
These are the rows with signed clock \(-t\) of
[GRADES](GRADES.md). They are disjoint since x never repeats.

For an input y in any such row put
\[
  \xi(y)=y\prod_{\substack{i\ge0\\ T^i y\ \mathrm{odd}}}
                       (1+1/(3T^i y)),\qquad
  H_t=\min_{y\in R_t}\xi(y).
\]
The minimum exists and \(H_t\to\infty\) as \(t\to\infty\).
There are integers \(a_t\) such that
\[
      H_t=H_0 3^{a_t}2^{-t},\qquad
      a_0=0,\quad a_{t+1}-a_t\in\{0,1\}.
\]
Define
\[
   N_t(k)=\#\{y\in R_t:\xi(y)=H_t 3^k\},\qquad
   p=\liminf_{s\to\infty}a_s/s,\quad
   P=\limsup_{s\to\infty}a_s/s,\quad
   \alpha=\log_3 2 .
\]
We have \(\alpha\le p\le P\le1\). For
\(\alpha\le b\le1\) let \(v(b)\) be the unique solution in
\([1/2,1]\) of
\[
                          1+v=(3v)^b.                            \tag{1}
\]
Then for every fixed t the count grows at the following rate.
\[
 \boxed{\displaystyle
    3v(P)\ \le\ \liminf_{k\to\infty} N_t(k)^{1/k}
      \ \le\ \limsup_{k\to\infty} N_t(k)^{1/k}
       \ =\ 3v(p).}                                             \tag{2}
\]
For example if \(a_s/s\to1\), then
\(N_t(k)=(3/2)^{k+o(k)}\). If \(p=\alpha\), the limsup in
(2) is three. The minimum here is taken separately at each
date. Its successive representatives need not have been
obtained from one another by T. The odd frequency of x may
give only an **upper** bound for p.

In particular the series
\[
                 \sum_{k\ge0} \frac{N_t(k)}{H_t 3^k}v^{-k}         \tag{3}
\]
for \(v>0\) converges for \(v>v(p)\) and diverges for
\(v<v(p)\). This includes the signed-row series of GRADES
after multiplication by a constant and a fixed shift of
grade. At \(v=1/2\) it gives divergence unless \(p=1\).
We do not decide convergence at the boundary \(v=v(p)\).

The external inputs here are the proposed arguments of PR 231
at the following revision.

- [MULTIPLICITY §2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md)
  gives the uniform lower exponent at a prescribed unit and exact
  inverse clock. We use the range of mean gaps from two to three.
- [EXCURSIONS §§1–4](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/EXCURSIONS.md)
  gives the upper estimate by compressing return intervals.
  We verify in §3 the change needed for a moving endpoint of
  possibly exponential size.

## 1. The minimum of a synchronized row

The reciprocal sum along a nonrepeating trajectory is finite
by [CLOCK §3](../section/CLOCK.md) applied on dyadic octaves.
Thus \(\xi(y)\) is finite, with \(\xi(y)\ge y\). Every
\(R_t\) is nonempty, using \(x_t\) for \(t\ge0\), and an
even lift of x for negative t. This proves existence of the
minima by finiteness below any given bound. Since the rows
are disjoint, only finitely many have minimum below any fixed
bound.

We have the exact identities
\[
       \xi(Ty)=\tfrac{3^e}{2}\xi(y),\qquad e=y\bmod 2,
           \qquad R_t=T^{-1}R_{t+1}.                            \tag{4}
\]
Indeed the step at an odd y multiplies y by
\(\tfrac32(1+1/(3y))\). Any meeting with \(m=0\) can
equivalently be postponed by one step. Any two members of
\(R_t\) have equal images after a common number of steps,
so their \(\xi\)-ratio is an integer power of three. All
members therefore have the indicated height \(H_t3^k\) for
a unique integer \(k\ge0\).

Every member of \(R_{t+1}\) has its even predecessor in
\(R_t\). By (4) this gives
\[
             \tfrac23 H_{t+1}\le H_t\le2 H_{t+1}.
\]
Moreover \(H_t/(2H_{t+1})\) is an integer power of three,
so only the two endpoints occur. This gives the clock \(a_t\)
above, with its claimed bounds since \(H_t\to\infty\).
If \(a_{t+1}-a_t=1\), any minimum representative at t
must be odd and maps to a minimum at \(t+1\), necessarily
prime to three. The converse existence test is whether a
minimum at \(t+1\) is 2 modulo three.

By shifting the starting row, replacing \(a_s\) by
\(a_{t+s}-a_t\), the two rates p and P are unchanged.
It suffices to prove (2) at zero. For \(y\in R_0\) of grade k
put \(j_s=Q_s(y)\), the number of odd departures through s
shortcut steps. At time s its height is exactly
\[
           \xi(T^s y)=H_s3^{k_s},\qquad
                      k_s=k+j_s-a_s\ \ge0 .                    \tag{5}
\]

## 2. Optimizing the rate

With natural logs and \(0\log0=0\), put
\[
 \begin{split}
    h(u)&=-u\log u-(1-u)\log(1-u),\\
    f(u)&=h(u)-u\log3 ,\\
    g(u)&=\begin{cases}
             f(u),&0\le u\le1/2,\\
             \log2-u\log3,&1/2\le u\le\alpha .
           \end{cases}
 \end{split}
\]
The ratio \(\log(1+v)/\log(3v)\) is strictly decreasing
on \([1/2,1]\) from one to \(\alpha\). Its derivative has
the sign of \(v\log(3v)-(1+v)\log(1+v)\), negative there by
differentiation and evaluation at one. Thus (1) defines v.
For \(b\in[\alpha,1]\) take
\[
              u_b=v(b)/(1+v(b)),\qquad L_b=\log(3v(b)).
\]
We have \(1/3\le u_b\le1/2\). The tangent to f at
\(u_b\) has slope \(-L_b\) and value \((b-u_b)L_b\) there.
By concavity, including the linear continuation g at \(1/2\),
\[
                 g(u)\le (b-u)L_b\qquad(0\le u\le\alpha).         \tag{6}
\]
For \(b>\alpha\) equality holds only at \(u_b\).

## 3. Counting paths away from a moving minimum

For integers \(0\le j\le s\), allow any common positive
target z. Count length s shortcut words with j ones from
positive starts to z for which every inverse prefix of
length l and odd count i satisfies
\[
                                 2^l/3^i\ \ge1 .                 \tag{7}
\]
We claim uniformly in z, for \(u=j/s\le\alpha\),
\[
                   \#\text{words}\ \le\ \exp(s g(u)+o(s)).
                                                                    \tag{8}
\]
Take any sequence with \(s\to\infty,\ j/s\to u_0\).
For \(u_0=0\) the elementary bound \(\binom{s}{j}\) suffices.
Otherwise j tends to infinity and z must be prime to three
for the count to be nonzero, since a positive odd departure
has unit output and every subsequent step preserves this
property. Read the word backwards. Record the positive
gaps to its successive ones, leaving possible final zeros
in the reversed order. This gives j inverse gaps of total
clock at most s. The residual number of zeros follows from
the gaps and s. The last unit test may be dropped.
At every gap boundary the cumulative value of
\(S=l\log2-i\log3\) in EXCURSIONS is nonnegative by (7).

The proof of EXCURSIONS applies to this **restricted family**
with no upper bound on \(\log z\). In detail, the lower bound
on the clock in its §1, equation (3), at a return interval
beginning at zero holds here with no subtraction at all
because \(S\ge0\). At all other intervals the lower bound
is unchanged. The rank bound uses only that the starting
state of the interval is given, and counts integer endpoints
in an interval of length bounded by the number of gaps.
It is uniform in that starting state. The removed-cost
inequality (4) there therefore also has no subtraction. The
remaining argument in §§2–4 conditions on a common starting
root and uses that inequality, the rank bound and the clocks.
It only retains finitely many trits at a time in passing to
limits, so imposes no further size condition on z.
For the relaxed last unit one may use its deletion argument,
as the prefix after deletion still has \(S\ge0\) and the
deleted gap has at most s choices. This proves a log count
upper bound
\[
            jG(1/u_0)+o(j)=s g(u_0)+o(s)
\]
in the notation there. Continuity and the subsequence
argument give (8). This upper estimate is stronger than
using the largest unrestricted inverse trees, which can
spend a long initial interval below zero in S.

## 4. The upper exponent

If \(p=\alpha\) the inequality \(N_0(k)\le H_0 3^k\) suffices.
Suppose now \(p>\alpha\). There are constants \(c,C>0\)
with \(H_s\ge C e^{cs}\) for every \(s\ge0\).
For each \(y\in R_0\) at grade k choose a date s minimizing
\(\xi(T^s y)\) over all nonnegative dates. Such a date exists
and satisfies
\[
                   C e^{cs}\le \xi(T^s y)\le H_0 3^k .
\]
In particular \(s=O(k+1)\), uniformly in y. Write
\(z=T^s y\), \(j=Q_s(y)\). By minimality every inverse prefix
from z back towards y has multiplier at least one by (4),
so (7) holds. For fixed s,j the value \(\xi(z)\) is fixed
by (5). Moreover
\[
 0\le\xi(z)-z
       =\tfrac13\sum_{\substack{i\ge0\\T^i z\ {\rm odd}}}
                     \frac{\xi(z)}{\xi(T^i z)}
       \ \le\ O(k+1).                                            \tag{9}
\]
For the equality telescope the successive ratios
\(T^i z/\xi(T^i z)\) using (4). Their limit is one since
the remaining product tends to one. Each summand is at
most one by minimality. The bound
\(H_0 3^k/(C e^{c(s+i)})\) makes the tail beyond a
sufficiently large fixed multiple of \(k+1\) uniformly
bounded. Thus **only \(O(k+1)\) ordinary targets** z are
possible for a given s,j, even if \(\xi(z)\) is exponentially
large.

Now sum over these polynomially many triples \(s,j,z\).
When \(s=0\) each z gives only one y. For \(s>0\), by
(8), (6) and (5) the log count at a triple is at most
\[
       s\,g(j/s)+o(k)
        \ \le\ (ps-j)L_p+o(k)
        \ \le\ k L_p+o(k).
\]
Here \(a_s\ge ps-o(k)\) uniformly for \(0\le s\ll k+1\)
by the definition of p. All the sublinear errors can be
taken uniform on this range by separating bounded s first.
The polynomial factor can be absorbed in \(e^{o(k)}\).
This proves the upper bound for the limsup in (2).

## 5. The lower exponents

At any date s with \(a_s-a_{s-1}=1\) choose a unit minimum
representative \(z_s\in R_s\) as in §1. For fixed
\(1/3\le u\le1/2\) and large s, apply MULTIPLICITY §2 at
\(z_s\) with \(j=\lfloor us\rfloor\) inverse gaps of exact
total length s. This is the version with an integer clock
whose ratio to j tends to \(1/u\). Indeed in its proof the
prefix has linear slack in this clock, and only the final
two gaps need adjust to the exact value. There are at least
\[
                           \exp(s f(u)-o(s))
\]
distinct positive starts. Each is in \(R_0\) and has grade
\[
                             k=a_s-\lfloor us\rfloor             \tag{10}
\]
by (5). Distinct gap lists give distinct starts by determinism.

For the limsup take \(u=u_p\). There are arbitrarily large
rising dates s with \(a_s/s\to p\) along them. Indeed after
any date approaching the liminf take the next rise, which
increases the numerator by just one. Along these dates
\(k/s\to p-u_p>0\), giving the claimed limsup lower bound
by equality in (6).

For the liminf take \(u=u_P\). The right side of (10) tends
to infinity with increments of at most one. The first visit
to each sufficiently large integer k is therefore at a
rising date. On those visits \(k/s\le P-u_P+o(1)\), which
gives the lower bound \(L_P\) on the log rate, again by
equality in (6). This completes (2).

## 6. The remaining issue

For the actual root x, write \(\xi(x)=H_0 3^{k_0}\).
Equation (5) gives \(a_s\le k_0+Q_s(x)\). Thus the hypothesis
\(p=1\) requires **every** member of a fixed row to have
limiting odd frequency one. We have no converse forcing
the minima to follow one of these trajectories. Neither
the growth profile in (2) nor (3) by itself contradicts a
nonrepeating orbit. In particular a proof excluding the
boundary case cannot use a strict exponential improvement
on just one side of (2) without further input.

## 7. Formal finite statements

[Minimum.lean](Minimum.lean) builds after
[EvenSquare.lean](EvenSquare.lean) with
**lean -DwarningAsError=true Minimum.lean**.
It checks the following arithmetic for the ordinary integer map.

- At any fixed target the maximum possible number of odd
  departures changes by zero or one as the available length
  increases by one. In the rise case a maximizing input at
  the shorter length is 2 modulo three. This is the finite
  inverse-time version of the change of \(a_s\) in §1.
- At a minimum of \(3^{Q_s(y)}/2^s\) every earlier inverse
  prefix satisfies (7), and every subsequent forward multiplier
  from the minimum is at least one.
- If two candidate states at such a minimum meet after n more
  steps with the same odd count, and both have all forward
  multipliers at least one and those at \(b+i\) at least
  \(r^{-i}\) for \(0<r<1\), then their distance is at most
  \(b+1/(1-r)\), independently of n. These are precisely
  the growth comparisons in §4 with \(b=O(k+1)\). This form
  of the diameter estimate uses only the finite meeting
  formula and bounds on the multipliers.

The infinite products, empirical entropy inputs, asymptotic
optimization and the full conclusion (2) are written proofs.
