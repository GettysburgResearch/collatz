# Joint character decay at every subcritical bias

**Explore · PROPOSED.** Use the joint affine series \(\Pi(W)\)
of [Boundary §1](Boundary.md) with independent bits of bias
\(0<p<1/\log_2 3\). The result here is self-contained.
It gives an alternative proof of [Smoothing (2)](Smoothing.md)
**without any synchronization input** and hence removes that
dependency from the convolution-square result there. The proof
also treats non-fair bits. The series is a random law and no
convergence of individual Collatz orbits follows.

Let \(\gamma=\log_2 3\). Write the character of
\(E=\mathbb R\times\mathbb Z_3\) as
\[
       \psi(x,z)=\exp(2\pi\mathrm i(\xi x+kz/3^b)),
\]
where \(b\ge0\), the second argument is reduced modulo \(3^b\),
and \(k/3^b\) has exact conductor \(3^b\). Put
\[
 N=\log_2\max(1,|\xi|),\quad R=1+N+b,\quad
 \Delta=|p(N+\gamma b)-b|,\qquad
 \Phi(\xi,k/3^b)=\mathbb E\psi(\Pi(W)).
\]

**Proposed bounds.** For constants \(C,c>0\) depending only on p,
\[
 |\Phi(\xi,k/3^b)|\le C\left(
 R^{-1/2} e^{-c\Delta^2/R}
    +\exp[-c(\log(2+R))^{3/2}]\right).                    \tag{1}
\]
In particular each separate marginal has the second rate. Here the
parameter R itself is logarithmic in the frequency magnitude.
For the purely ternary law strong estimates are already available,
for instance [rStation 50][prior] gives a stronger rate for the
biases in its range. The arguments below use an adjacent swap and a
congruence ruling out consecutive long intervals of nearly integral
phases. No prior bound is used.

## 1. Reducing to separate marginals

Suppose we have the second rate in (1) for both pure characters.
Condition on the first \(n=\lfloor N+\gamma b\rfloor\) bits with
count q. The remaining affine multiplier is \(3^q/2^n\).
If \(q\ge b\), the ternary character on the tail is trivial.
For \(|\xi|\ge1\) its real frequency is at least \(3^{q-b}\).
For \(N=0\), \(q\ge b\) has probability \(O(e^{-cR})\)
for large R by the strict bias condition, so use the bound one
throughout this event.

For \(q<b\) the real frequency is at most \(2\cdot3^{q-b}\)
and the ternary conductor is exactly \(3^{b-q}\).
Omitting the real phase costs \(O(3^{\theta(q-b)})\) for some
\(0<\theta<1\). Indeed the real series has a finite moment
of order \(\theta\) by subadditivity and
\(\mathbb E(3^{W_1}/2)^\theta<1\), the latter by the negative
logarithmic drift.

We have reduced to averaging
\(w(q-b)=\exp[-c(\log(2+|q-b|))^{3/2}]\) against binomial
probabilities. These are \(O(R^{-1/2}\exp[-c(q-np)^2/R])\)
by Stirling on the central range and Hoeffding outside it.
For \(|q-b|\le R^{1/3}\), sum the weights w using
\((q-np)^2\ge\Delta^2/2-O(R^{2/3})\). Else just bound w by
the second rate in (1) with a smaller c. This proves the reduction.

## 2. Pair factors for a pure character

Take either a pure real character with
\(S=\log_2|\xi|\) large, or a pure ternary character with
\(S=b\) large. Group the outer letters into consecutive pairs.
At pair positions \(j=0,1,\ldots\), write \(q_j\) for the
number of ones among the first \(2j\) letters and put
\[
               d_j=3^{q_j}/4^{j+1},\qquad
               \exp(2\pi\mathrm i v_j)=\psi(d_j,d_j).
\]
Take \(v_j\in[-1/2,1/2)\). If the next pair contains one 1,
either ordering is equally likely conditional on its count.
The translations of the two branches differ by \(d_j\), and
their slopes coincide. Conditional on the counts in m successive
pairs, the independent choices of order therefore give the bound
\[
 |\Phi|\le
 \mathbb E\left[
 \prod_{j<m}|\cos(\pi v_j)|^{\mathbf1_{q_{j+1}-q_j=1}}
                       \cdot |\Phi_{\rm tail}|\right],            \tag{2}
\]
where the pure tail character uses multiplier
\(3^{q_m}/4^m\). The \(v_j\)'s depend only on previous counts.

Take \(\delta=1/40\), call position j good if
\(|v_j|\le\delta\), and let B count all other positions
in \([0,m)\). For
\(\lambda=1-2p(1-p)(1-\cos(\pi\delta))<1\), the expected
product in (2) without the tail, restricted to \(B>M\), is
at most \(\lambda^M\). Indeed multiply each factor by
\(\lambda^{-\mathbf1_{|v_j|>\delta}}\). The conditional
expectation of each modified factor given the past is at most
one. It remains to bound the probability of very few bad positions.

## 3. The length of an interval of good positions

Choose a constant a and put \(m=\lfloor aS\rfloor\), where
\[
 \begin{array}{ll}
 1/2<a<1/(2(1-\gamma p)) &\text{in the real case},\\
 \gamma/2<a<1/(2p) &\text{in the ternary case}.
 \end{array}
\]
Write \(a_0\) for the left endpoint. Fix sufficiently small
\(\epsilon>0\) depending on p and a. Except on an event of
probability \(O(S^{-10})\), simultaneously

* \(|q_j-2pj|\le\epsilon S\) for \(0\le j\le m\),
* \(3^{q_t-q_s}/4^{t-s}\le 2^{-(1-\gamma p)(t-s)}\) for all
  \(0\le s<t\le m\) with \(t-s\ge C_p\log S\).

These follow by Hoeffding and summation, taking \(C_p\) large.
On this typical event the tail parameter \(S'\) satisfies
\(\eta S\le S'\le(1-\eta)S\) for some \(\eta>0\). Indeed it
is \(S+\gamma q_m-2m\) or \(S-q_m\), respectively.

Set \(x_j=\xi d_j\) in the real case and \(x_j=0\) in the
ternary case, and put \(u_j=x_j-v_j\).
On the typical event \(u_j\) is a nonzero integer in the real
case since \(|x_j|\) stays exponentially large. In the ternary
case it is a nonzero rational with exact denominator
\(3^{b-q_j}\), because \(q_j<b\). In both cases
\[
     4u_{j+1}-3^{q_{j+1}-q_j}u_j\in\mathbb Z .
\]
This follows directly from the character relation for \(d_j\).
If j and \(j+1\) are good this integer is zero, since
\((4+9)\delta<1\). Consequently on a good interval starting
at s, the number of steps to its last position is at most
\(\lfloor v_2(u_s)/2\rfloor\), where \(v_2\) is the binary
valuation on rationals. In the real case this is at most
\((1+\gamma\epsilon)S/2+O(1)\), and in the ternary case at most
\(\gamma S/2\) by the numerator size. Thus every such interval
has length at most \((a_0+(a-a_0)/4)S\) for large S.

Moreover if the interval ends at t before the end of the block,
and \(t-s\ge C_p\log S\), then
\[
                      t=s+\lfloor v_2(u_s)/2\rfloor .             \tag{3}
\]
To check this, the real error \(v_t=v_s3^{q_t-q_s}/4^{t-s}\)
is exponentially small in \(t-s\). If \(4\mid u_t\) in the
sense \(v_2(u_t)\ge2\), the congruence
\(u_{t+1}\equiv3^{q_{t+1}-q_t}u_t/4\pmod1\) holds:
the difference is an integer divided by four with odd reduced
denominator, hence integral. It would give
\(|v_{t+1}|\le9|v_t|/4<\delta\), a contradiction. This proves
(3). In particular from any early position s of a long interval
its endpoint is forced by the past.

## 4. Two long intervals force a rare count

Write \(L=\sqrt{\log S}\) with natural log and
\(M=\lfloor L\rfloor\). Suppose the typical event holds and
\(B\le M\). There are at most \(M+1\) maximal intervals of good
positions. At least two have length at least \(cS/(M+1)\)
for a fixed \(c>0\), since no single interval can cover all
but \(o(S)\) positions by §3. Call these intervals long.
Among the \(M+2\) disjoint length bands
\[
    [T_{i+1},T_i),\qquad T_i=S^{1/3} e^{-iL/10},
              \qquad 0\le i\le M+1,
\]
at least one is empty. Fix such i. Here \(T_{M+2}>S^{1/6}\)
for large S. Starting after the first long interval, the next
interval of length at least \(T_i\) exists and begins at
distance at most \(D=3(M+2)T_{i+1}\) from its predecessor
long interval's last position. This counts all short intervening
intervals and all bad positions.

Use a deterministic grid of \(O(M+1)\) integers of spacing at
most \(cS/(4(M+1))\) to choose s in the first half of the first
long interval, with \(t-s\gg S/(M+1)\) to its last position t.
We can union bound over i and grid points s. For each choice,
condition only on the history to s. Then t is determined by
(3) on the event under study. Discard choices with inadmissible
t. Write
\[
             w=u_s/4^{t-s}.
\]
This rational has odd denominator and \(v_2(w)=0\) or 1.
For a start \(t+d\) of the next interval of length
at least \(T_i\), where \(1\le d\le D\), put
\(v=q_{t+d}-q_s\). Iterating the integer relation from §3 gives
\[
            w3^v-4^d u_{t+d}=r\in\mathbb Z,\qquad
                        0<|r|\le4^D.                             \tag{4}
\]
Indeed \(u_t=w3^{q_t-q_s}\), and in (4) the x terms cancel,
leaving errors bounded by
\(3^{2d}|v_t|+4^d|v_{t+d}|\le4^D\) since \(t-s\gg S/(M+1)\)
and \(D=o(S/(M+1))\). Nonvanishing follows from the valuations
modulo 4.

The new interval implies
\(v_2(u_{t+d})\ge 2(\lfloor T_i\rfloor-1)\).
Thus \(w3^v\equiv r\pmod{4^{\lfloor T_i\rfloor-1}}\)
in rationals with odd denominator. For any two possible
counts \(v<v'\) with \(v'-v\le T_i/4\), multiply this
congruence by \(3^{v'-v}\) and subtract the other. There is
no wrap, since
\((1+3^{T_i/4})4^D<4^{\lfloor T_i\rfloor-1}\) for large S.
Hence \(r'=3^{v'-v}r\) exactly and \(v'-v=O(D)\).
The allowed counts v therefore meet every interval of length
\(T_i/4\) in a set of diameter \(O(D)\).

The count \(q_t-q_s\) differs from v by at most \(2D\).
Conditionally on the history to s it has a binomial distribution
with \(2(t-s)\) trials. The probability of these allowed values
is
\[
             O_p\left(D/T_i+D/\sqrt{t-s}\right).
\]
Indeed partition into intervals of length \(\lfloor T_i/8\rfloor\),
each admitting \(O(D)\) values. For a unimodal mass function the
sum of interval maxima is bounded by the reciprocal interval
length plus twice the maximum mass, by summing the variation
within intervals. The bound above is exponentially small in L
since \(D/T_i=3(M+2)e^{-L/10}\). Summing over i and s only
costs \(O((M+2)^2)\). This proves
\[
              \Pr(B\le M)\ll_p e^{-c_p\sqrt{\log S}}.
\]

## 5. Iteration

The expected product in (2), ignoring the tail, is now
\(O_p(\exp[-c_p\sqrt{\log S}])\). Except with probability
\(O(e^{-c_p S})\), the tail parameter lies in
\([\eta S,(1-\eta)S]\) by the single endpoint concentration
bound. Hence the pure character bound follows by induction in
geometrically increasing ranges of S. Explicitly, take
\(F(S)=C\exp[-c(\log(2+S))^{3/2}]\). Then
\(F(\eta S)/F(S)\le\exp[O_\eta(c\sqrt{\log S})]\), so with c
small the product term in (2) is bounded by \(F(S)/2\) if the
induction bound holds at all smaller parameters up to
\((1-\eta)S\). The exceptional term is also at most \(F(S)/2\)
for large S. Choose C to cover bounded S. This finishes the pure
estimates and (1).

## 6. The central range for solenoid characters

The concentration around \(p(N+\gamma b)=b\) has an exact
limit profile for each fixed dyadic and ternary orbit in frequency
space. Let \(u\ne0\) be an integer coprime to six, put
\(f(t)=\Phi(t,-t\bmod 1)\) for \(t\in\mathbb Z[1/3]\), and set
\[
                      C_u=\sum_{j\in\mathbb Z} f(u3^j).
\]
This converges absolutely with every polynomial weight by (1).
For integers \(D\to\infty\), \(b\ge0\),
\((b-pD)/\sqrt D\to y\in\mathbb R\), one has
\[
        \sqrt D\, f(u2^D3^{-b})
        \longrightarrow
        \frac{e^{-y^2/(2p(1-p))}}{\sqrt{2\pi p(1-p)}} C_u .
\]
Indeed, the character with frequency \(u2^D3^{-b}\) annihilates
every diagonal translation with denominator dividing \(2^D\),
since the real and ternary phases cancel. Conditioning on a prefix
of length D gives exactly
\[
          f(u2^D3^{-b})=\sum_q\Pr(\mathrm{Bin}(D,p)=q)\,
                                    f(u3^{q-b}).
\]
Apply the local binomial limit for fixed \(j=q-b\) and dominated
convergence using the uniform \(O(D^{-1/2})\) mass bound.
This formula does not assert \(C_u\ne0\).

[prior]: https://rstation.ai/problems/collatz/papers/50

## 7. Off the fair central range in squared integral norm

Write \(\mu=\mu_{1/2}\). For the fair real marginal alone,
[December 11, Density][density] already proposes a bounded
density and tail asymptotics, with translation estimates in
[Octave][octave]. The point here is a **joint** bound retaining
arbitrarily many trits, with real and ternary frequency scales
allowed to vary together. We do not need the earlier density
results as inputs.

Take integers \(l,b\ge0\) and partition frequency space into regions
with \(2^l\le|\xi|<2^{l+1}\) and exact ternary conductor \(3^b\),
including \(|\xi|<1\) in the region \(l=0\). Set
\(n=\lfloor l+\gamma b\rfloor\), \(Q=1+l+b\).
For any fixed \(\epsilon>0\) assume
\[
                            |n/2-b|\ge\epsilon Q .
\]
Then, with \(\Phi\) at \(p=1/2\),
\[
  \sum_{k\bmod 3^b}^{*}
     \int_{\text{region}}|\Phi(\xi,k/3^b)|^2\,d\xi
          \ll_\epsilon \exp[-c_\epsilon(\log(2+Q))^{3/2}],       \tag{5}
\]
where the star imposes exact conductor. This does not imply
summability in the central range.

Condition on the n-bit prefix. For each grade q write
\(P_q=2^{-n}\binom nq\). The prefix sum is
\[
   H_q(\xi,k)=2^{-n}
       \sum_{|w|=n,\ q_w=q}
             \exp\left(2\pi\mathrm i D_w
                      \left(\frac{\xi}{2^n}
                       +\frac{k\,2^{-n}\bmod 3^b}{3^b}\right)
                 \right),
\]
where \(2^{-n}\) in the second term denotes the modular inverse.
All \(D_w\) in this sum are distinct integers by Boundary §2.
Thus on the whole region
\[
                       \|H_q\|_2^2\ll P_q .                      \tag{6}
\]
Indeed \(k\,2^{-n}\) runs through distinct residues, and the
real intervals for \(\xi/2^n\) have lengths \(O(3^{-b})\).
The resulting intervals on the circle overlap only boundedly.
Changing variables costs \(2^n\), and orthogonality on the
circle then gives \(2^n 2^{-2n}\binom nq\).

Each \(H_q\) is multiplied by the transform at the residual
character with multiplier \(3^q/2^n\). For
\(|q-n/2|\le\epsilon Q/2\) we have \(|q-b|\ge\epsilon Q/2\).
If \(q>b\), the ternary character disappears, and the real
frequency is at least \(3^{q-b}\). Here \(l\ge1\) since for
\(l=0\) we have \(n/2\le b\), forcing \(q<b\) in this range.
If \(q<b\), the real frequency is \(O(3^{q-b})\), and
the ternary depth is \(b-q\). In either case the pure
estimates with §1 bound the residual transform by the right
side of (5), changing constants. The other grades have
exponentially small total weight by Hoeffding and use the
bound one. The triangle inequality with (6), followed by
Cauchy–Schwarz over at most \(n+1\) grades, proves (5),
since any polynomial loss in Q is harmless.

In particular the real marginal and its restriction to any fixed
finite trit observation have square-integrable densities, by
expanding in finitely many ternary characters and summing (5) for
large l. For each of these densities f the translation modulus
satisfies
\[
  \|f(\cdot+h)-f\|_1+\|f(\cdot+h)-f\|_2
       \ll_A(\log(1/|h|))^{-A}\qquad (0<|h|\le1/2).
\]
For the \(L^2\) bound split at frequency \(|h|^{-1/2}\)
using Plancherel and (5). For \(L^1\) use Cauchy–Schwarz on
\(|x|\le(\log(1/|h|))^{2A+2}\) and the finite half moment
outside, increasing the \(L^2\) exponent as needed.

## 8. A fair and a biased summand

Let \(\mu_p\) be the joint law at any fixed subcritical bias.
The sum or difference of two independent samples, one from
\(\mu\) and one from \(\mu_p\), has an \(L^2\) density on E.
Indeed on \(M\le R<2M\) the squared transform of the latter
law is \(O(1/M)\) by (1), and the integral of the squared
fair transform is \(O(\sqrt M)\) by Smoothing (4). Summing
over dyadic M proves the assertion by Plancherel.

For \(p\ne1/2\) the high-frequency energy of this density even
decays faster than any inverse power of M. In fact on each
\((l,b)\) region of §7, either the fair conductor mismatch
\(|n/2-b|\ge\epsilon Q\), or
\(|p(l+\gamma b)-b|\ge\epsilon Q\), for large Q and
sufficiently small fixed \(\epsilon=\epsilon(p)>0\). In the
first case use (5), in the second (1) on the biased factor
together with Smoothing (4) on the fair one. There are only
\(O(M^2)\) regions meeting \(M\le R<2M\). Again no external
synchronization estimate is used.

[density]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[octave]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/OCTAVE.md
