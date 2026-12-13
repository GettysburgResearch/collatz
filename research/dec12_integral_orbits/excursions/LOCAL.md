# Local digit tests along one high orbit

**PROPOSED written theorem, with the Fourier input below.** Let
\(T(x)=(3^e x+e)/2,\ e=x\bmod2\), on positive ordinary integers.
Use base-two logarithms throughout. Fix \(\eta>0,\ 0<\delta<1\)
and a nonempty binary word W. Put
\[
 L=\log S,\qquad n=\lfloor\delta L/2\rfloor,\qquad \tau=\delta/100 .
\]
Consider any N consecutive states of a trajectory with
\(N\ge S^\eta\) and every state at least S. No upper bound or
simplicity assumption is required. Call a date a hit for a band
if its state is odd and contains W from high to low wholly in that
band, with positions numbered from zero at the units bit.

There exist \(c,\sigma>0\) and an integer C, independent of S and N,
such that for all sufficiently large S, **apart from at most**
\(O(NS^{-\sigma})\) **launch dates** i, the following holds.

If \(x_i\le S^{1+\tau}\), the next n departures, starting at i,
contain at least \(cn\) hits in **each** band
\[
             [A,A+C],\qquad 0\le A\le(1-\delta)L.
\]
Exclude launches without n remaining departures, or charge them to
the exceptional count by taking \(\sigma<\eta/2\). Different bands
can use different dates. In particular on paths entirely in
\([S,S^{1+\tau}]\) this is a statement about almost every short
window at once. For an individual band, double counting gives a
positive fraction of hits on the full path if a positive fraction
of launches meet the ceiling. It does not assert positive frequency
of a particular residue modulo a power of two.

The point of using rounded **quotients** is that sums of many
different paths can retain the same missing binary digits.
A small set of ordinary integers need not have a small iterated
sumset. The quotient argument forces one here without ever
requiring that all parities at a date agree across the paths.

## 1. Lower bound for sums on any large selection

Use [PR 232, RESTRICTION (2), floor case](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/RESTRICTION.md).
The required statement is that for each fixed \(0<\epsilon<1/4\)
some fixed integer r satisfies
\[
 \int_0^1\Big|\sum_{i<N} w_i e^{2\pi i t x_i}\Big|^{2r}\,dt
       \ll_{\eta,\epsilon} S^{-1+\epsilon}
                    (N\sum |w_i|^2)^r.                              \tag{1}
\]
The source proves this using angular differencing and a finite
irrationality measure for \(\log_2 3\). Its proof is a written
preprint input. The exponent or dependence of r on \(\epsilon\)
will not matter. For a selection I of dates let \(rX_I\) be all
sums of r members of \((x_i)_{i\in I}\), allowing repetitions.
Use indicator weights, expand the integral by orthogonality and
apply Cauchy–Schwarz to the counts of representations. This gives
\[
             |rX_I|\gg S^{1-\epsilon}(|I|/N)^r .                   \tag{2}
\]
In particular the lower bound is \(S^{1-\epsilon-o(1)}\) if
\(|I|=NS^{-o(1)}\), even for selections made using future information.

## 2. A common pattern of exact divisions

It suffices to prove the exceptional estimate for a single A
uniformly in its allowed range. A union over \(O(L)\) choices then
costs a decrease of \(\sigma\). Suppose the single-band assertion
fails. Taking successively width j, hit threshold \(n/j\), and
exceptional fraction \(S^{-1/j}\), along a sequence \(S\to\infty\)
there are at least \(NS^{-o(1)}\) launches under the ceiling
with \(o(n)\) hits, uniformly for one width tending to infinity.
We may take j arbitrarily slowly increasing and \(j=o(n)\).

We spell out the mask construction from
[PR 234, BAND_CODE §2](https://github.com/GettysburgResearch/collatz/blob/85e0e791ee2021a2570f1882660a49d38cb4b568/research/integer-fibres-20261212/bands/BAND_CODE.md).
Use the open dyadic arc corresponding to W. There are fixed
\(D\ge1,m\ge1,\rho>0\) such that if \(\|Dz\|\ge1/8\) then
some \(2^u3^v z\bmod 1\), \(0\le u,v\le m\), is in this arc
with margin \(\rho\). This is the finite circle test in
[PR 229, §1](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/pointwise/Pointwise63Window.md),
from Furstenberg's topological theorem and compactness. Choose
\(R=\lfloor\sqrt j\rfloor,\ b=A+2R,\ M=2^b\). At local time t put
\[
         D x_t=M V_t+r_t,\qquad -M/2\le r_t<M/2 ,
\]
using local indices from the launch. In a full R-window from t
containing at least \(m+1\) odd dates and no hit, \(|r_t|<M/8\).
Indeed, at the odd date at offset s with v earlier odd departures,
\(2^s x_{t+s}=3^v x_t+C_s,\ 0\le C_s<2^s 3^v\). The tested point
at \(z=x_t/M\) differs from \(x_{t+s}/2^{b-u-s}\) by at most
\(2^{m+R-b}3^m=o(1)\). The resulting word lies in the band, and
all these digits exist since \(b<L\) and the floor is S.

Mark the union of all full R-windows with at most m odd departures,
each hit and its preceding R dates, and the final R dates.
Add the immediate predecessor of every marked date in that union.
There are \(o(n)\) changes of mark and \(o(n)\) marked odd dates.
Indeed, a minimal subcover of the first union by its windows has
multiplicity at most two, hence at most \(2n/R\) windows, and the
other two types use \(O(R(1+n/j))=o(n)\) dates. The extra
predecessors cost at most one per interval. At every unmarked
step both remainders are small. Thus
\[
      k_t=2V_{t+1}-3^{e_t}V_t
          =(3^{e_t}r_t+D e_t-2r_{t+1})/M=0.                       \tag{3}
\]
At any marked step we still have \(|k_t|\le 3\) for large j.

Split into maximal runs of constant mark. Freeze the mask and
each run's odd count on a common subset I of size \(NS^{-o(1)}\).
Indeed the masks with \(o(n)\) changes cost \(o(n)\) bits by
the binomial bound. With t runs of lengths \(\ell_a\) the counts
cost at most \(t\log(1+n/t)=o(n)\) bits by concavity.

## 3. All sums obey the same missing-digit bound

On each run of length \(\ell\), odd count q, we have
\[
                2^\ell V_{\rm end}=3^q V_{\rm start}+K .
\]
On an unmarked run K vanishes. Otherwise
\(|K|\le 3\cdot 3^q(2^\ell-1)\) by expanding (3). Take r launches
from I and add these identities. Each marked run requires at most
\((1+6r)2^\ell 3^q\) choices for the **sum** of its K values.
There is no r in the exponents. Each unmarked run has only one
choice. Write g for the number of unmarked steps. Multiplication
over runs gives at most \(2^{n-g+o(n)}\) lists of summed carries
because the total marked odd count and number of runs are \(o(n)\).
Here r is fixed in advance.

Each list fixes the sum of the initial V values modulo \(2^n\).
Indeed concatenation gives the total multiplier \(3^{Q_n}\),
which is odd, with the same exponents for every tuple. Restoring
the r initial remainders gives at most \(O_r(M)\) choices for
\(D\sum x_i\bmod 2^{b+n}\) per list. Since
\(b+n\le L\) for large j and \(0<D\sum x_i\le DrS^{1+\tau}\),
\[
                |rX_I|\ll_{r,D} S^{1+\tau}2^{-g+o(n)} .           \tag{4}
\]
Here D need not be invertible modulo the power of two. We count
the actual integer sums multiplied by D, an injective operation.

Finally \(2^nS\le 3^{Q_n}(S^{1+\tau}+2^n)\), by the affine
identity from the beginning of a launch. Hence
\[
  g\ge Q_n-o(n)\ge(n-\tau L-1)/\log 3-o(n)
                  \ge (\delta/4)L
\]
for large j. With \(\epsilon=\delta/10\), (4) contradicts (2).
This proves the stated assertion.

## 4. Boundary

This proof needs many launches relative to the whole sample, hence
the exceptional fraction. It gives no information at a prescribed
single launch of an escape growing rapidly above S. An odd input
can contain all fixed short binary words near the bottom and still
have a strongly biased itinerary. The proof uses no assumption
about the new abc or tensor manuscripts. The comparison with
[INTERIOR](https://github.com/GettysburgResearch/collatz/blob/85e0e791ee2021a2570f1882660a49d38cb4b568/research/integer-fibres-20261212/bands/INTERIOR.md)
is that the current argument includes \(A=o(\log S)\) and gives
a local exceptional estimate, at the cost of the specified link
between launch height, floor and length.

## 5. Formal scope

[CarrySums.lean](CarrySums.lean) checks (3) on small remainders,
addition of the equations on each run, recovery of the initial sum
modulo the product of the binary divisors and the finite cardinality
bound used in (4). In the last theorem take one representative tuple
per distinct sum. The variable Z is D times the sum, d is the
summed remainder, and B gives the bounds for the summed carries,
zero on each unmarked run. H bounds the number of top quotients.
The mask, bounds supplied to the finite theorem, analytic lower
bound and limit argument are written mathematics. Replay with
Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842
using `lean -DwarningAsError=true CarrySums.lean`.
