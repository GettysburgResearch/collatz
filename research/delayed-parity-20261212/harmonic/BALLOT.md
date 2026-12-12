# Two consecutive parity blocks with positive weights

**PROPOSED written theorem.** The first block has exactly its central
odd count. The second has strict odd majority at *all* dates, possibly with a margin.
A positive reciprocal sum over these starts has no baseline term for
the choices in (Z), (A) or (1). The open question is whether it becomes
arbitrarily small.

Use the shortcut map and notation of [PROFILE](PROFILE.md), in particular
\(q_n(x)\) for the number of odd inputs on the first n steps and
\(k=\lfloor n/2\rfloor,\ R=2^n/3^k\). Write
\[
 \rho=\log2/\log(10/3),\quad \alpha=\log2/\log3,\quad
 \nu=\log2-\tfrac12\log3 .
\]
For a block length l and threshold \(\beta\in(1/2,\rho)\), put
\[
 P_l(y)=\mathbf1_{\{q_h(y)>\beta h\ \text{for every}\ 1\le h\le l\}},
 \qquad
 A_n(l)=\sum_{\substack{1\le x\le2^n\\q_n(x)=k}}\frac{P_l(T^nx)}x .
\]

## A last zero followed by strict odd majority

For **even** n let \(d=\lceil n^{2/3}\rceil\),
\(R=(4/3)^{n/2}\) and \(r_j(x)=2q_j(x)-j\).
Then
\[
  \boxed{\displaystyle
   \lim_{\substack{n\to\infty\\2\mid n}}
     \sum_{\substack{R2^{-d}<x\le R2^d\\
              r_n(x)=0,\ r_{n+h}(x)>0\ (1\le h\le n)}}\frac1x
           =\nu d_E.}                                             \tag{Z}
\]
The part above \(2R\) tends to \(\nu d_\infty\). The remaining
part tends to \(\nu(d_E-d_\infty)\).
Here \(d_E,d_\infty\) are the logarithmic densities of starts never
reaching one and of escaping starts. Thus even a vanishing lower
limit of this positive mass would prove convergence. Every tested
input has binary length \((\nu/\log 2)n+O(n^{2/3})\).

The strict majority may be tested for **any** longer continuation,
even forever. For infinite continuation the tests at different n
are disjoint, since n is the last visit to zero by \(r_j(x)\).
For finite testing a strict majority through the next n steps already
gives the entire limiting mass. See §5.

## An exact positive limit

Allow the threshold to move. On the second block require
\[
        2(q_{n+h}(x)-q_n(x))-h > h/n^{1/10}
                         \qquad (1\le h\le n).
\]
Then with \(\beta_n=\tfrac12(1+n^{-1/10})\) in \(P_l\),
\[
 \boxed{\displaystyle
         \lim_n A_n(n)=\nu d_E=\nu-\lim_n\sum_{T^n x=4}1/x.}       \tag{A}
\]
Restricting to \(2R<x\le2^n\) gives exactly \(\nu d_\infty\).
The complementary low part gives \(\nu(d_E-d_\infty)\).
There is no baseline, no terminal sign and no test of the final height.
The integer version compares the tenth power of a positive excess
times n with \(h^{10}\).

The same limits hold for any second length \(l_n\) with
\(l_n/\sqrt n\to\infty\), testing the moving line through that
length. The exponent \(1/10\) may be replaced by any fixed exponent
strictly between 0 and \(1/8\). We first treat a fixed threshold
to allow still shorter tests. Section 4 proves (A).

## Fixed thresholds and shorter continuations

For example take \(\beta=9/16\), l=n. Then
\[
 \boxed{\displaystyle
 \nu d_E\frac{\rho-\beta}{(1-\beta)(2\rho-1)}
 \ \le\ \liminf_n A_n(n)
 \ \le\ \limsup_n A_n(n)\ \le\ \frac{\nu d_E}{2\rho-1}.}           \tag{1}
\]
By [TAO (2)](TAO.md) and [CURRENT §3](CURRENT.md), it is strictly
positive if even one such start exists. Thus full convergence is
equivalent to \(\liminf_n A_n(n)=0\), also along any prescribed
unbounded subsequence. Only two blocks of ordinary parity bits are
tested. No comparison of terminal magnitudes is required.

**Choice of lengths.** Let \(p_l\) be the probability of the same
strict test for l independent fair bits, and
\(\pi_n(k)=2^{-n}\binom nk\). For *any* integers \(l=l_n\ge2\),
(1) holds with \(A_n(n)\) replaced by
\[
          A_n(l_n)-\pi_n(k)\,k\log3\,p_{l_n}.                      \tag{2}
\]
In particular taking \(l_n\ge C_\beta\log n\) for a sufficiently
large constant deletes the elementary baseline, since
\(p_l\le e^{-2(\beta-1/2)^2 l}\). There is no upper bound on l.

**Separating failures.** Restrict (2) to \(2R<x\le2^n\), keeping
the same subtraction. Then (1) holds with \(d_E,\rho\) replaced by
the escape density \(d_\infty\) and \(\alpha\), respectively.
For \(l_n\to\infty\) the part \(x\le 2R\), without any subtraction,
has limit
\[
                     \nu\sum_{C\ {\rm extra\ cycle}} d_C e_C/m_C, \tag{3}
\]
where \(e_C\) is the fraction of phases on the cycle above the
strict line at every future date and \(m_C=2p_C-1\) with \(p_C\)
the odd fraction there. It suffices to check one full lap to
determine a phase since \(p_C>\beta\).

## 1. Transport and its estimates

Apply [PROFILE (6)](PROFILE.md) with
\(f_j(x)=P_l(T^jx)\) and hard cutoff \(B=3^k\) or \(B=2\).
These choices yield \(x\le2^n\) and \(x\le2R\), respectively.
The recursion requires only \(f_{j+1}=f_j\circ T\).
Here \(f_j=0\) when \(T^jx\le2\), since \(l\ge2\), so all the
kernel estimates of PROFILE §3 apply as written.

For the initial term we claim
\[
          \sum_{1\le x\le B}\frac{P_l(x)}x
                    =p_l\log B+O_\beta(1) \qquad (B\ge1).
\]
On an octave \([2^i,2^{i+1})\) with \(i\ge l\), periodicity and
the parity bijection give an error \(O(2^{l-i})\) even on a partial
octave by partial summation. When \(i<l\), a full octave contains
exactly one binary period at length i. Keeping only the requirement
\(q_i>\beta i\) for \(i>0\) bounds the weight by
\(e^{-2(\beta-1/2)^2 i}\), which is summable. The subtracted terms
there have total \(O(l p_l)=O_\beta(1)\). Multiplication by
\(\pi_n(k)\) yields the baseline in (2) at \(B=3^k\), and a
vanishing term at \(B=2\).

The tail estimate in PROFILE §3 for the double sum is also uniform
in l. On an octave of index i let \(r=\lfloor i/4\rfloor\).
For \(j\ge r\) use the same test at date r as there, since every
continuation after j can be read from \(T^r x\). For \(j<r\)
and \(l<r\), use period \(2^{j+l}\le2^{i/2}\) in the elementary
periodic argument. In the remaining case \(j<r\le l\), use the
necessary condition \(q_{j+r}(x)-q_j(x)>\beta r\). The whole
octave contains a fraction at most \(e^{-2(\beta-1/2)^2r}\)
of such starts by complete binary periods at time \(j+r\), for
\(r>0\). Taking absolute values therefore costs at most
\(O(e^{-c_\beta i}L_{ij})\) with \(L_{ij}\) as in PROFILE (8).
The edge estimate there is unchanged. This proves the asserted
uniformity.

## 2. The contribution of a fixed component

By these estimates we can first truncate x in the double sum. At
fixed x the term from the edge tends to zero for either B by the
same argument as in PROFILE §4, since for the large B the cutoff
is automatic for \(j\le D\sqrt n\), and the remaining dates have
vanishing cost as D grows. For \(B=2\), the main term includes
all sufficiently late j on an extra cycle component and excludes
all sufficiently late j on an escape component. Starts reaching one
give zero in the limit for either B. For the larger B, the
coefficient multiplying the discrepancy \(b(x)\) at fixed \(x\in E\)
can therefore be replaced, up to \(o(1)\), by
\[
       K_n(x)=\sum_{j\ge0}P_l(T^jx)\,
           \frac2{\sqrt n}\phi\!\left(\frac{2q_j(x)-j}{\sqrt n}\right).
                                                                    \tag{4}
\]
For \(B=2\) use (4) on extra cycle components, zero on the others.
Indeed on \(j\le D\sqrt n\) this follows by Stirling, as in
PROFILE §4. Beyond that interval both kernel tails vanish uniformly
as D increases, since \(q_j(x)\ge\rho j-O_x(1)\).

For each component C the \(K_n(x)\) on it differ by \(o(1)\) for
any two fixed starts. Once their paths have met, the tests agree
exactly after a fixed time shift, and the arguments of the two normal
densities differ by \(O(1/\sqrt n)\). Truncate at \(D\sqrt n\) as
before. Hence from any subsequence one can extract simultaneous
limits \(K_C\) by a diagonal argument, using boundedness at each
fixed x. By the uniform discrepancy tails in §1 and the component
grouping in PROFILE §3, the limit of (2) on that subsequence is
\[
                        \nu\sum_{C\subset E} d_C K_C.               \tag{5}
\]
The lower cutoff retains just the cycle components. If \(l_n\to\infty\)
then on such a component the periodic average of \(P_{l_n}\) equals
\(e_C\) eventually. Evaluating the normal integral in (4) gives
\(K_C=e_C/m_C\), proving (3).

## 3. Strict future minima give the lower bound

Take \(\gamma=\rho\) on E, or \(\gamma=\alpha\) on an escaping path.
Then \(q_j(x)\ge\gamma j-O_x(1)\) by [CURRENT §4](CURRENT.md).
It follows from (4) that \(K_C\le 1/(2\gamma-1)\), by integrating
the normal upper envelope with slope \(2\gamma-1\).

For the other direction put
\[
       v_j=q_j(x)-\beta j,\qquad M_j=\min_{i\ge j} v_i .
\]
The minimum exists, \(M_j\ge(\gamma-\beta)j-O_x(1)\), and
\(0\le M_{j+1}-M_j\le1-\beta\). A positive increment requires
\(v_j=M_j\) and \(v_i>v_j\) for every later i. Hence
\(P_l(T^jx)=1\) for **every** l at that date. When \(M_j\ge0\)
and the increment is positive we have
\[
       0\le 2q_j(x)-j=2M_j+(2\beta-1)j
             \le \frac{2\gamma-1}{\gamma-\beta} M_j+O_x(1).
\]
Writing \(a=(2\gamma-1)/(\gamma-\beta)\), monotonicity of \(\phi\)
on the positive axis bounds (4) from below by
\[
 \frac{2}{1-\beta}
   \sum_{M_j\ge0}\frac{M_{j+1}-M_j}{\sqrt n}\,
          \phi\!\left(\frac{aM_j+C_x}{\sqrt n}\right)
\]
with \(C_x\ge0\) sufficiently large. This is a left-endpoint
sum for a decreasing integrand on a half-line, starting at
\(O_x(1/\sqrt n)\), with zero-length intervals harmless.
Its lower limit is at least
\(2\int_0^\infty\phi(at)\,dt/(1-\beta)=1/(a(1-\beta))\).
The component bounds and (5) prove all the assertions.

## 4. The exact height count

We thank the parallel [record-cones investigation](../cones/README.md)
for the upper bound by distinct future-minimum heights used here.

For \(l_n/\sqrt n\to\infty\) the upper bound on every \(K_C\) in
§3 improves to **one**, even if \(\beta_n>1/2\) varies. In fact put
\(R_j'=2q_j(x)-j\) at a fixed \(x\in E\). For each fixed D and
all large n, any date \(j\le D\sqrt n\) counted in (4) satisfies
\[
                    R_{j+h}'>R_j'\qquad(h\ge1).
\]
For \(h\le l_n\) this is part of the test. For \(h>l_n\) it
follows from \(R_{j+h}'\ge(2\rho-1)(j+h)-O_x(1)\) and
\(R_j'\le D\sqrt n\). Consequently the counted \(R_j'\) are
**distinct integers**, all bounded below by a constant depending
only on x. The corresponding sum of normal masses in (4) is at
most \(1+o(1)\), by comparison with the full half-line. Let D
grow to discard the tail as in §2. On the other hand for
\(\beta_n\downarrow1/2\), comparison from below with each fixed
\(\beta\in(1/2,\rho)\) in §3 gives lower limit at least
\[
             \lim_{\beta\downarrow1/2}
                 \frac{\rho-\beta}{(1-\beta)(2\rho-1)}=1 .
\]
Thus \(K_n(x)\to1\) on E.

It remains to ensure that §1 holds with vanishing errors for
\(\beta_n=\tfrac12(1+n^{-a})\), \(0<a<1/8\). The initial sum at
\(B=3^k\) before multiplication by \(\pi_n(k)\) is
\[
          O\left(\sum_{i\ge0}e^{-i n^{-2a}/2}
                  + n e^{-l_n n^{-2a}/2}\right)=o(\sqrt n)
\]
by the same octave comparison, using whole periods when \(i\ge l_n\).
In the double sum only the case \(j<r\le l_n\) in §1 needs a new
bound. There \(L_{ij}\ll n^{-1/2}\) whenever the octave contributes.
Indeed on the support of either cutoff or its edge we have
\(x\le3^k 2^j+1\) for large n, so \(i\le k\log_2 3+j+1\)
and \(j<i/4\) give \(j<n/2\).
The cost of these terms on **all** octaves together is
\[
       O\left(\frac1{\sqrt n}
             \sum_{i\ge0}(1+i)e^{-c i n^{-2a}}\right)
                         = O(n^{4a-1/2})=o(1).
\]
The edge itself still has the uniform geometric estimate of PROFILE.
Thus the uniform truncation used in §2 is valid in the successive
limits \(n\to\infty,\ X\to\infty\). Formula (5) proves (A) and both
restrictions, using [CURRENT §3](CURRENT.md) for the identity at 4.

## 5. A thinner range and no margin

To prove (Z) use \(P_l\) with \(\beta=1/2\) and \(n\le l\le\infty\).
Apply the transport formula separately at the three cutoffs
\(B=2^d,\ 2,\ 2^{-d}\). On any binary octave of index i,
the probability of strict survival through the first
\(u\le i\) steps is \(O(1/\sqrt{u+1})\), by the ballot formula
for a full binary period. The same bound holds for u steps
after any j with \(j+u\le i\). To recall the elementary proof,
reflect the walk after its initial positive step at the first
subsequent zero. At endpoint \(b>0\) the strict mass is
\(b\,\Pr(r_u=b)/u\), from the difference of two binomial masses.
Sum over b and use the second moment u.

At \(B\le2^d\) this gives an initial term
\(O(\sqrt{1+d}/\sqrt n)=o(1)\) in PROFILE (6).
Again the only issue for uniform truncation in §1 concerns
\(j<r=\lfloor i/4\rfloor\). The support of the cutoff or its
edge has \(i\le d+j+1\), so \(i=O(d)\) in this range, \(r<n\),
and \(L_{ij}\ll n^{-1/2}\).
For \(j<n^{1/12}\) bound the whole octave by the necessary
condition of survival for r steps after j. Summing absolute
values costs
\[
       O\left(n^{-1/2} n^{1/12}\!
                \sum_{i=0}^{O(d)}(1+i)^{-1/2}\right)=o(1).
\]
For \(n^{1/12}\le j<r\), use [TAO (1)](TAO.md) at date j
on each interval of length \(2^j\) within the octave. The test
of grade and future, including the binomial multiplier, is a
function of \((q_j,T^j x)\) bounded by \(O(n^{-1/2})\).
As in PROFILE §3, the cutoff only splits off one partial grade.
Thus on any subinterval the cost with \(b(x)\) is
\(O_A(n^{-1/2}(j^{-A}+2^{j-i}))\) by partial summation, including
a leftover interval of length below \(2^j\). This sums to \(o(1)\)
over the indicated i,j for large fixed A. The edge itself has
the unchanged bound of PROFILE §3.

Now at each fixed x and \(j\le D\sqrt n\) the cutoff \(2^d\)
is automatic and \(2^{-d}\) excludes all terms, even at the
edge. This follows from \(2^{-j}\le\lambda_j\le(3/2)^j\)
in PROFILE (6). The middle cutoff is handled by §2. On E the
argument of §4 gives \(K_n(x)\to1\) without a margin, since
every fixed stricter line is still a lower comparison. This
proves (Z) and the spatial split, uniformly over the choice of
length. Infinite tests are allowed because every post-j condition
remains a bounded function of the state at j.

[Finite controls](check_ballot.py) check the parity counts, suffix
conditions and minimum increments on finite words. They do not
establish any asymptotic estimate.
