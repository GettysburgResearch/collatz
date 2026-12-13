# A test using only the odd count modulo an arbitrarily slow modulus

**PROPOSED written theorem.** Use shortcut time for
$T(2x)=x,\ T(2x+1)=3x+2$, and let $Q_n(x)$ count odd departures
in the first n steps. For any modulus $m\ge2$ form a finite
vector indexed by residues r,
$$
 C_n(r)=\sum_{\substack{1\le x\le2^n\\Q_n(x)\equiv r\bmod m}}\frac1x,
 \qquad
 G_n(r)=C_{n+2}(r+1)-C_n(r).
$$
No terminal value, test of the next parity or fate of any input is
used. Take any $m=m_N\to\infty$, held fixed in the average through
N. It may grow arbitrarily slowly, or it may exceed $N+3$.
Then the rational statistic
$$
          A_N=\frac1N\sum_{n=1}^N\sum_{r\bmod m} |G_n(r)|^2
$$
is bounded, and
$$
 \boxed{\quad A_N\to0\ \text{if all starts reach one},\qquad
           \liminf A_N>0\ \text{if even one start misses one}.\quad}     \tag{1}
$$
One can replace the inner sum by $\max_r |G_n(r)|^2$.
There is also a Fourier version in §5. The estimate $A_N=o(1)$
even on a subsequence would settle convergence. We do not prove it.

The shift comes from [Pressure](../lichtman-orbit/PRESSURE.md).
Removing the endpoint invalidates the direct identification
of separate component energies there. Instead, the source
moves by at most one site per matched comparison. Its current
can be approximated uniformly by a bounded number of atoms.
A nonzero average drift therefore forces a detectable change
of the distribution even after projection to residues.

## 1. Inputs and uniform tails

Use natural logarithms. Set
$$
 b(x)=\frac{3\mathbf1_{x\equiv2\bmod3}}{2x-1}-\frac1{2x},
 \qquad \nu=\log2-\tfrac12\log3,\qquad
 D_n=\sum_{x\ge1} b(x)\delta_{Q_n(x)}
$$
with terms in increasing order. We use the same written inputs as
[Pressure §1](../lichtman-orbit/PRESSURE.md), namely the following.

* On any subinterval of $[2^j,2^{j+1})$, grouping b by
  $(Q_s,T^s)$ at $s=\lfloor j/4\rfloor$ gives $\ell^1$ norm
  $O_A((1+j)^{-A})$ for every fixed A.
* Grouping b by components gives mass $\nu d_C$ on each C,
  with $d_C>0$, where a component identifies two paths if they
  ever meet, possibly at different times.

See [PR 237, TAO](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md)
and [CURRENT §§2–3](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/CURRENT.md).
These use Tao's Proposition 7.3. The results here are conditional
on those written derivations.

We require a little more uniformity in the date of observation.
On each octave group b by $(Q_n,Q_{n+2}-Q_n)$ for any n. When
$n\ge s$ this is a grouping of the first input. For $n<s$ the
pair depends only on $x\bmod 2^{n+2}$ by the parity permutation.
Replace b by $(3\mathbf1_{x\equiv2\bmod3}-1)/(2x)$ at total
cost $O(2^{-j})$. Along each class modulo $2^{n+2}$ the numerator
has partial sums bounded by two. Partial summation and addition
over the classes give $O(2^{n+2-j})$. It follows that these
grouped sums have uniformly small $\ell^1$ tails as the input
cutoff grows. This holds before and after reduction modulo m.

## 2. The current cannot disappear

Write S for translation by one, $S\delta_k=\delta_{k+1}$.
Put $E_n=S^{-1}D_{n+2}-D_n$. For each x let
$q=Q_n(x)$ and $a=Q_{n+2}(x)-q-1\in\{-1,0,1\}$. Put $b(x)$
on edge q if $a=1$, put $-b(x)$ on edge $q-1$ if $a=-1$,
and put nothing if $a=0$. Edge r points from r to $r+1$.
Call the resulting signed edge vector $J_n$. Then
$$
                    E_n=(S-I)J_n .                              \tag{2}
$$
Uniformly in n and m its $\ell^1$ norm is at most a constant B.
For every $\eta>0$ it differs in $\ell^1$ by at most $\eta$
from a vector supported on at most $K_\eta$ sites. Both statements
follow from §1 by stopping at a fixed input cutoff.

The sum of all entries of $J_n$ is independent of m. For any
failure we have
$$
 \liminf_N\frac1N\sum_{n=1}^N\sum_r J_n(r)
       \ \ge\ (2\rho-1)\nu\sum_{C\ \mathrm{missing\ one}} d_C>0,
        \qquad \rho=\log2/\log(10/3)>1/2.                         \tag{3}
$$
Indeed at a fixed x the average of a is
$2Q_N(x)/N-1+O(1/N)$ by telescoping. This is $o(1)$ if x
reaches 1, and at least $2\rho-1-o_x(1)$ otherwise by multiplying
the step bounds. Any two members of a component have their
averages differing by $o(1)$ since their paths eventually agree
up to a fixed shift.

To handle **signed** b, take a subsequence attaining the lower
limit and refine diagonally so every individual average converges.
The limits form a component function. Uniform tail control in §1
for the edge vector justifies passage from finite cutoffs to the
limit of total current. Grouping the resulting series by components
is valid with the same octave bound by the first input, since
a fixed component is determined by $T^s x$. The second input
now gives (3).

For $1\le l\le m$, compare any edge with its next l edges
including itself. By (2),
$$
     \|J_n\|_\infty\le B/l+l\|E_n\|_\infty,\qquad
     \|J_n\|_1\le\eta+K_\eta\|J_n\|_\infty .
$$
The second inequality uses the support of the finite approximation
and that the mass outside it is at most $\eta$. Fix $\eta$ small
and then l large compared with $K_\eta$. By (3) the average
of $\|E_n\|_\infty$ through N is bounded away from zero in case
of failure, for **every** $m_N\to\infty$.

## 3. Exact recursion and the complete period

Let $\pi=(\delta_0+\delta_1)/2$ and
$\pi_n=\pi^{*n}$ for $n\ge0$, zero for $n<0$.
Use the regularized harmonic vector
$$
 H_n=\lim_{X\to\infty}\sum_{1\le x\le X}
                   \frac{\delta_{Q_n(x)}-\pi_n}{x}.
$$
The centered numerator has mean zero on a period of length $2^n$
by the shortcut parity permutation. Prepending one step gives
$H_0=0$ and
$$
 H_{n+1}=\pi*H_n+ S D_n+\pi_n*c,
 \qquad c=-\tfrac12\log2\,\delta_0+\tfrac12\log(3/2)\,\delta_1. \tag{4}
$$
Indeed the even inputs contribute $1/(2y)$ through $y\le X/2$,
and odd inputs contribute $1/(2y)+b(y)$ with a shift of one
through $y\le(3X+1)/2$. Subtract the total harmonic main term
and take the limit. The two changes to the harmonic cutoff give c.

Write $H'_n=S^{-1}H_{n+2}-H_n$, and
$L_n=S^{-1}\pi_{n+2}-\pi_n$ with the zero convention above.
Uniformly in m,
$$
     \|\pi_n\|_2\ll (1+n)^{-1/4}+m^{-1/2},\quad
     \|L_n\|_2\ll (1+n)^{-5/4}\qquad(n\ge0).                    \tag{5}
$$
By Parseval on the m-th roots of unity the squared multipliers
are $\cos^{2n}(\theta/2)$ and
$\cos^{2n}(\theta/2)\sin^4(\theta/2)$ respectively.
Use $|\theta|\le\pi$ and the Gaussian upper bound.
The zero mode contributes only to the first. For the second,
bound $|\theta|^4 e^{-c n\theta^2}$ by
$C n^{-2} e^{-c n\theta^2/2}$ and sum nonzero modes, using the
integral of the decreasing Gaussian from zero.

Now
$$
 C_n=H_n+\left(\sum_{x=1}^{2^n}1/x\right)\pi_n+R_n,\qquad
                              |R_n(r)|\ll\pi_n(r).               \tag{6}
$$
For the tail beyond $2^n$, in period j starting at $j2^n+1$,
$j\ge1$, the absolute sum of the centered numerator at r is
at most $2^{n+1}\pi_n(r)$. Subtract the constant weight
$1/(j2^n)$ on that period and sum $O(\pi_n(r)/j^2)$. This proves
(6) without any uniformity assumption about large n. The shift
difference of the harmonic main terms is bounded in norm by
$O(n\|L_n\|_2+\|\pi_{n+2}\|_2)$. Hence
$$
                 \|G_n-H'_n\|_2\ll (1+n)^{-1/4}+m^{-1/2}.       \tag{7}
$$

## 4. Upper and lower bounds

Subtract shifted copies of (4) to get
$$
                  S E_n=H'_{n+1}-\pi*H'_n-c*L_n .              \tag{8}
$$
Thus (5), (7) and §2 give the positive lower bound in case of
failure, even using just the largest coordinate in absolute
value and then Cauchy–Schwarz. Endpoint terms of the average
are harmless by the uniform bounds just below.

Iteration of (4) gives
$$
 H'_n=c*((n+2)L_{n-1}+2\pi_{n-1})
                 +\sum_{j=0}^{n+1} L_{n-1-j}* S D_j .           \tag{9}
$$
All convolution kernels here have uniformly summable $\ell^2$
norms in the sum by (5), including the two negative indices.
Since $D_j$ is bounded in $\ell^1$, this proves uniform boundedness.
If every x reaches 1 then $\|E_j\|_1\to0$ uniformly in m, by
finite cutoff and the fact that $Q_{j+2}=Q_j+1$ eventually at
each fixed x. We need a summable estimate to use this in (9).

Keep just $s=n-1-j\le A$ for a fixed positive A. This costs
$O((1+A)^{-1/4})$ in norm for the discarded sum. For fixed A
replace $D_{n-1-s}$ by the two alternating translates obtained
by imposing $D_{j+2}=S D_j$ starting at $j=n-1-A$.
The error tends to zero, uniformly in m, by the preceding bound
on $E_j$. The truncated sum telescopes in steps of two. Only
$S^{-1}\pi_{A+1}$ and $S^{-1}\pi_{A+2}$ times translated source
vectors remain, since the two initial negative-index $\pi$ vanish.
Their norm is $O(A^{-1/4}+m^{-1/2})$. First let n and m grow,
then A. Together with (5) and (7) this proves (1).

## 5. A restricted set of frequencies suffices

Fix **any** complex number z on the unit circle that is not
a root of unity. One can take $z=(3+4i)/5$, so all squared
magnitudes below are rational. This z has infinite order since
$z+1/z=6/5$ is not an algebraic integer. For $n\ge1$ set
$$
             W_n(w)=\sum_{x=1}^{n2^n}\frac{w^{Q_n(x)}}x .
$$
If every start reaches 1 then
$W_{n+2}(z^r)-z^r W_n(z^r)\to0$ for every positive integer r.
If some start fails there is a **fixed finite** R with
$$
 \liminf_N\frac1N \sum_{n=1}^N\sum_{r=1}^R
                |W_{n+2}(z^r)-z^r W_n(z^r)|^2>0.                \tag{10}
$$
Hence even a common subsequence of vanishing mean squares for
all the positive powers of one such z suffices for convergence.

Indeed on writing $w=z^r$ the recursion (4) holds for scalar
evaluations on unreduced grades, with $\pi$ replaced by
$(1+w)/2$ of modulus strictly below one. The cutoff difference
between $H_n(w)$ and $W_n(w)$ tends to zero. The harmonic main
term is exponentially small times $O(n+\log n)$, and summing
the full-period errors in (6) from period n onwards gives $O(1/n)$.
At each fixed w all the shifted differences remain bounded by
(4) and §1. The convergent case now follows directly from (8),
since $E_n(w)\to0$ and the scalar recursion contracts.

For the other direction, send the real signed edge vector
$J_n$ on the integers to the circle by $l\mapsto z^l$,
preserving the total mass. Its r-th moment is $J_n(z^r)$.
Its weak closure is compact and consists only of atomic measures.
Indeed total variation is bounded by B, and for every $\eta>0$
each member is within $\eta$ in variation of a measure on at
most $K_\eta$ points with variation at most $B+\eta$.
This property persists under weak convergence by compactness of
the finite lists of weights and positions and lower semicontinuity
of total variation. Taking $\eta\to0$ proves atomicity by using
the countable union of approximating supports.

The zero measure is the only member of this closure with all
positive moments zero. Negative moments are their conjugates,
so such a measure is a scalar multiple of Haar by uniqueness of
Fourier coefficients, and atomicity forces the scalar to vanish.
For any fixed $\delta>0$, compactness now gives a finite R and
a positive lower bound on the sum of squares of the first R
moments whenever the total mass has magnitude at least $\delta$.
By (3) this happens at a positive lower fraction of dates for
some fixed $\delta$ in case of failure. Since $E_n(w)=(w-1)J_n(w)$
and none of these finitely many multipliers vanishes,
(8) and the scalar cutoff estimate give (10).

## 6. Scope

This argument does not claim a bound on R independent of the
hypothetical exceptional set. Neither a single preassigned
frequency nor the zero-frequency value tests the signed drift
by this proof. At $w=1$ the matched difference for the finite
sums tends to $2\log 2$ in either case.
