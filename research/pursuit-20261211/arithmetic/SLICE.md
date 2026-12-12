# A local limit at every individual word weight

**Proposed written theorem.** Use the interval and offset in
[Runs](RUNS.md), with \(n=128j\), and set
\[
       a_j(q)=|I_j|^{-1}\#\{w:\ |w|_1=q,\ D_w\in I_j\}.
\]
For odd positive y write \(E_j(y)\) for the time of j odd steps
to the next odd state and \(s_j(y)=2j-E_j(y)\). Put
\(b_m(k)=2^{-m}\binom mk\), zero outside its range.
Then
\[
   a_j(q)=
   \sum_{\substack{y\ {\rm odd}>0:\ \forall i,\ U^iy\ne1\\ E_j(y)\le 3j}}
             f(y)\, b_{n-E_j(y)}(q-j)+e_j(q),
   \qquad
   \sum_q|e_j(q)|+\sqrt j\sup_q|e_j(q)|\longrightarrow0 .          \tag{1}
\]
Thus every fixed counterexample y creates a peak centered at
\(64j+s_j(y)/2\) with binomial variance \((128j-E_j(y))/4\).
In particular for **each fixed K**, the height is at least
\(c_{K,y}/\sqrt j\) throughout K standard deviations of that
center, for all large j. The contributions of the other starts
are nonnegative. The most important missing estimate is an
independent upper bound smaller than this scale on
\([64.1j,64.6j]\) as in [Runs, (2)](RUNS.md).

The inputs are the [real density](DENSITY.md), the conditional
clock limit and sampling estimates of
[Sections, §§2–4](../symbolic/Symbolic63Singular.md), and the
[residual comparison](../symbolic/Symbolic63Residual.md).
We prove a conditional normal approximation for a rare real
interval, then use independent unused bits for the local limit.

## 1. Reduction to one real interval

Keep the infinite stationary version of the event in Residual,
(10). Its indicator and the event \(D_w\in I_j\) on the n
outer bits differ with probability \(O(\rho^j)\) for some
\(\rho<1/4\), by [Runs, §2](RUNS.md). The normalization from
probability to \(a_j\) is \(4^j/j\). Thus even the sum error is
exponentially small. For one fixed odd y avoiding 1, take the
prescribed outer gaps reversing its j-step path, of total
\(E=E_j(y)\). The resulting event has probability
\[
               2^{-E}\Pr\{y+h\le R'<y+2h\},
                    \qquad h=j2^{-s_j(y)}.                        \tag{2}
\]
Here \(R'\) is the real series from the independent remaining
bits. By [Shells, (6)](SHELLS.md), \(j/4-\log_2 y\le s_j(y)\le j\).
After normalization the mass in (2) tends to \(f(y)\) since
the interval probability is asymptotic to \(h f(y)\).

Write \(N=n-E\). Under the conditioning on \(R'\) in (2) we
claim the count Q of ones in the next N bits satisfies
\[
                   (Q-N/2)/\sqrt N\ \Rightarrow\ N(0,1/4).         \tag{3}
\]
Here and below the N inside the limit law denotes the normal
distribution. The initial E bits contribute exactly j ones.

## 2. Stopping in the section at y

Use outer-to-inner geometric gaps, with \(S_l\) the time of
the l-th one in this new series. Put
\[
         \gamma=\log_2 3,\quad \kappa=2-\gamma,\quad
         L=\lfloor \log_2(1/h)/\kappa\rfloor,\quad
         a=\lceil j^{3/4}\rceil,\qquad b=j^{1/4}.
\]
In the canonical real section at y choose the first l in
\([L-a,L+a]\) for which
\[
               S_l-\gamma l\ge\log_2(1/h)-b .
\]
With probability tending to one, this occurs after \(L-a\)
with overshoot at most \(b/2\), and
\[
              S_l-2l=S_L-2L+o_{\Pr}(\sqrt j).                     \tag{4}
\]
Here \(L\asymp j\). To justify this, take \(r=L+a\) and use
the section numerator at depth r. Its probability at p is
bounded by \(1/(2f(y))\) times the reference probability
\(2f(p/3^r)/3^r\). The last \(2a\) reverse gaps read backwards
are the first \(2a\) forward gaps from \(p/3^r\).
Through \(\lfloor r/2\rfloor\) raw digits the binary parity law
is bounded by a constant times fair bits conditioned on an initial
one, by the residue calculation of Sections, §2. Having fewer
than \(2a+1\) ones there costs exponentially little. For fair
bits the corresponding gaps are independent geometric variables.
Their maximum is at most \(b/2\) with probability tending to one,
and the maximum of their centered partial sums is
\(o_{\Pr}(\sqrt j)\) by the variance maximal inequality since
\(a=o(j)\). This comparison controls the full short window.
Finally \(S_L-2L=O_{\Pr}(\sqrt j)\) by Sections, (11), so the
two ends straddle the threshold. This proves (4).

The stopped prefix distribution is unchanged up to \(o(1)\)
in total variation when sampling from the interval in (2).
Indeed retain the stopping indices and totals with overshoot
in \([0,b/2]\). For a given such prefix with positive preimage
\(v=p/3^l\) at y, put \(d=2^{S_l}3^{-l}h\).
Then \(2^{-b}\le d\le2^{-b/2}\). The prefix mass times \(f(y)\)
in the section and the prefix mass divided by h in the interval
experiment are respectively
\[
                  3^{-l} f(v),\qquad
                  3^{-l}\frac1d\int_d^{2d} f(v+t)\,dt .
\]
For fixed l and total the numerators are distinct. The sum of
absolute differences is \(O_A(j^{-A})\) for each A, by the full
mesh bound [Sections, (14)](../symbolic/Symbolic63Singular.md)
on both shifted meshes, followed by the integrated translation
estimate [Octave, (6)](OCTAVE.md) at scale \(2^{-b/2+1}\).
The latter gives every power of \(1/b\), hence every power of
\(1/j\). There are only polynomially many pairs of l and total.
The retained prefixes are disjoint because the rule is a stopping
rule. Their mass in the first experiment tends to \(f(y)\)
before normalization. The full second mass has this same limit,
so all other prefixes together are negligible in that experiment.

After any retained prefix it suffices to use another
\(m=\lceil Cb\rceil\) bits to test the interval at the preimage
with total normalized error \(o(1)\). Here is a detail needed
when summing many preimages. First restrict \(v\le j^4\).
The discarded mass is \(o(1)\), for instance by (9) of Sections
and a union bound over l, then the preceding comparison.
The test on the independent remaining real series is membership
in \([v+d,v+2d)\). Truncation at m bits costs \(O(2^{-2b})\)
per prefix by the bounded density, a tolerance \(2^{-2b}\)
and the half-moment bound
\(O(2^b((1+\sqrt3)/(2\sqrt2))^m)\) with C sufficiently large.
After division by h each prefix costs \(O(3^{-l}2^{-b})\)
since \(d\ge2^{-b}\). At each l and total there are at most
\(j^4 3^l\) relevant numerators. The summed error tends to zero.

## 3. The count and its local approximation

Under the truncated test the unexamined \(N-S_l-m\) bits are
independent fair bits conditional on all examined data. The
m extra bits cost \(o(\sqrt j)\) even in the worst case.
The first \(S_l\) bits have centered count
\[
                    l-S_l/2=-(S_L-2L)/2+o_{\Pr}(\sqrt j)
\]
in distribution by (4) and the stopped-prefix comparison.
In this statement \(S_L\) may be taken on the original section
under a coupling of stopped prefixes. By Sections, (11), this
term divided by \(\sqrt{2L}\) tends to the centered normal law
of variance \(1/4\). Also \(S_l=2L+o_{\Pr}(j)\).
Along any subsequence on which \(2L/N\to p\), the two centered
contributions divided by \(\sqrt N\) therefore have limiting
variances \(p/4,(1-p)/4\), with independent normal limits.
Indeed the conditional characteristic function of the unexamined
bits converges in probability to a deterministic Gaussian one
and is bounded by one. Here \(L<3j\) and \(N\ge125j\)
eventually, so there are always enough bits on the retained
prefixes. This proves (3) on every subsequence.

For the local conclusion evaluate the stationary event on the
outer \(112j\) bits alone as in Runs, §2. For fixed y this
also keeps the prescribed E bits in (2). The total error after
normalization is exponentially small. Thus the law of Q, up to
this error after conditioning, has an independent fair binomial
summand of size \(16j\). The characteristic function of its
centered, \(\sqrt N\)-scaled version on
\([-\pi\sqrt N,\pi\sqrt N]\) is bounded by
\[
                |\cos(t/(2\sqrt N))|^{16j}\le e^{-c t^2}.
\]
Use (3) and Fourier inversion on this interval, comparing
with the fair binomial of size N, which has the same Gaussian
bound and limiting characteristic function. Dominated convergence
yields a uniform \(o(1/\sqrt j)\) point probability error. Tightness
and summation on intervals of fixed width in the scaled variable
give the sum norm conclusion as well.

Finally for any finite set of bad y the prescribed prefixes select
disjoint pieces of the stationary event, with the integer x in
Residual, (10) uniquely specified. To bound the remainder,
remove exactly these pieces in the \(112j\)-bit experiment. Each piece prescribes both the outer E bits and the corresponding target \(x=U^j y\) in the real interval test.
By [Residual, (2)](../symbolic/Symbolic63Residual.md), its
normalized mass tends to the sum of f over the omitted bad y.
Its maximum point mass is at most the normalized mass times
\(O(j^{-1/2})\) by the still independent \(16j\) bits.
The binomials retained on the right of (1) have the same bound
per unit mass, and every fixed bad y eventually meets the cutoff
\(E_j(y)\le3j\). Let the finite sets increase to obtain (1).

This local limit is a written argument. Its finite arithmetic
is shared with [Residual](../symbolic/Symbolic63Residual.lean)
and [Runs](Runs.lean). It does not exclude the proposed peaks.
