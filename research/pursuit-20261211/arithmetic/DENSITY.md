# A bounded real density and its exact tail

**Proposed written theorem.** Let R have the stationary law of the
two fair random maps \(x\mapsto x/2,\ x\mapsto(3x+1)/2\).
The input here is the translation estimate
[Octave, (6)](OCTAVE.md), which uses
[Profile, §4, (10a)](../symbolic/Symbolic63Profile.md).
We propose that the law has a version of its density f such that

* f is bounded and left continuous everywhere. It is continuous
  except possibly at nonnegative dyadic rationals.
* For every \(x>0\),
  \[
            f(x)\asymp (1+x)^{-2},\qquad
       \lim_{x\to\infty}x^2 f(x)=\frac1{3\ln3-4\ln2}.                \tag{1}
  \]
* At **every positive integer** x the real density exists from
  both sides and is strictly positive. In particular
  \[
        \Pr(x-u<R\le x) \sim \Pr(x<R\le x+u)\sim u f(x)
                    \qquad(u\downarrow0).
  \]

Dyadic points in the first assertion include integers. Section 2
removes the positive integers from the possible exceptions. The exact discontinuity set is given below. The real marginal
here does not retain a specified ternary residue or orbit.

## 1. Summable changes of scale at every real argument

Put \(P_i(x)=2^i\Pr(x-2^{-i}<R\le x)\) for \(i\ge0\).
For a word w of length i with q ones the composed map is
\((3^q R+B_w)/2^i\), where
\[
                 B_w=\sum_{j=1}^q 2^{a_j}3^{q-j},\qquad
                 0\le a_1<\dots<a_q<i .
\]
As in [Octave](OCTAVE.md) these offsets are distinct for fixed
i and q. The number of binary ones of each offset is at most
\(q^2\), since the number of ones is subadditive and
\(3^j<2^{2j+1}\). These statements are verified in
[Octave.lean](Octave.lean) and [Digits.lean](Digits.lean).

Write
\[
 D_q(y)=2\Pr(y-\tfrac12<3^q R\le y)-\Pr(y-1<3^q R\le y).
\]
Stationarity and the fair weights give
\[
         P_{i+1}(x)-P_i(x)=\sum_{w\in\{0,1\}^i} D_{|w|_1}(2^ix-B_w).
                                                                        \tag{2}
\]
We will prove, for each A and uniformly in x, that
\[
              \sum_{i\ge q}\ \sum_{|w|_1=q,\ |w|=i}
                   |D_q(2^ix-B_w)|\ll_A(1+q)^{-A}.               \tag{3}
\]
This is stronger than a bound for a fixed i. Indeed for each i
the inner sum alone is bounded by
\(\|f(\cdot+3^{-q}/2)-f\|_1\), using an arbitrary version of the
density from Octave. To check this, take the difference of the two
half-cell integrals and use distinctness of the offsets so that the
half-cells are disjoint. By (6) of that note this gives every power
of decay. We need to restrict how many i can contribute.

Only \(x>0\) matters. Write \(m_i=\lfloor2^i x\rfloor\),
\(u_i=2^ix-m_i\), using the terminating expansion at dyadic x.
The binary weight of \(m_i\) is nondecreasing, increasing by one
each time a one is appended. The summand vanishes at nonpositive
arguments. In a remaining term let \(p=m_i-B_w\ge0\), so that
its argument is \(p+u_i\).

**Positive p.** If \(1\le p<2^k\), the weight of \(m_i\)
is at most \(q^2+k\) and its number of trailing zeros is at most
\(q^2+k\). For the latter, subtracting p from a positive multiple
of \(2^\ell\) leaves at least \(\ell-k\) ones if \(\ell\ge k\).
See [Digits.nearby](Digits.lean). Thus at most
\((q^2+k+1)^2\) different i occur. In fact for each allowed
weight, each further appended zero increases the trailing count.

Take \(k_0=10(q+1)\). For \(p<2^{k_0}\) positive, the bound
for a single i now suffices, increasing its exponent by five.
For \(2^{k-1}\le p<2^k,\ k>k_0\), the sum at a single i is
at most
\[
        \Pr(3^q R>2^{k-1}-1)\ll 3^{q/2}2^{-k/2}
\]
by disjoint cells and the fractional moment. Multiply by the
bound on the number of i and sum over k.

**Zero p.** At most one word at each i can give p zero.
Here \(m_i\) has at most \(q^2\) ones. For \(u_i\ge 2^{-k_0}\),
a one is appended in the next \(k_0\) positions, so there are
at most \((q^2+1)k_0\) such i. Use the single-i bound. For
smaller \(u_i\), use \(|D_q(u_i)|\le\Pr(R\le u_i/3^q)\ll u_i/3^q\).
Indeed the distribution function at \(z\le1/2\) equals half
its value at \(2z\). At fixed weight the nonzero \(u_i\) double
with each appended zero, so those below \(2^{-k_0}\) sum to
at most \(2^{1-k_0}\). This proves (3).

The series obtained by telescoping (2) therefore converges at
every x and is bounded uniformly. Its sum, including \(P_0\),
gives a version of the density f by Lebesgue differentiation.
For continuity it suffices, by (3), to check the sum at each
fixed q. At nondyadic \(x>0\), \(m_i\) eventually has more
than \(q^2+k\) ones, for any fixed k. Once this happens the
same is true in a neighborhood for this and all subsequent i.
Only the uniformly small large-p tail remains if k is large.
At a positive dyadic x the same argument applies from the
**left**, using the binary expansion ending in ones for the
prefix just to the left. At x itself, eventually \(u_i=0\)
and the trailing zeros exclude small positive p. Finite sums
are continuous because R has no atoms. At zero the left limit
and value both vanish. This proves the first assertion.

## 2. Removing positive integers from the exceptional set

Stationarity gives the following identity first almost everywhere
and then everywhere, by left continuity, with f zero on \(x\le0\):
\[
                  f(x)=f(2x)+\tfrac13 f((2x-1)/3).                \tag{4}
\]
At all rationals of odd denominator other than integers we already
have continuity. For an integer \(x\ge1\), expand (4) a finite
number L of steps, continuing to expand **only integer arguments**.
All arguments remain positive. Each occurrence of an integer z
at the end of a length-L branch has weight \(3^{-q}\), where
q counts the second branches. It gives a genuine inverse path of
the shortcut map from x to z, since the inverse odd branch, when
integral, is odd. Different branches give different z by determinism.

We need the sum of these integer remainders to be small. For this
it suffices to know the upper bound \(f(y)\ll y^{-2}\) at large y,
proved independently in §3 below using only left continuity. In
a sufficiently small neighborhood of x, each of the finitely many
final real arguments corresponding to z stays above \(z/2\).
Thus the contribution from all \(z>K\) is \(O(1/K)\) uniformly
in L, after taking the neighborhood small enough for each L.
For \(z\le K\) the counts \(q\) tend to infinity with L, uniformly
over these branches. Indeed, a bounded q and bounded z bound every state
by \((3/2)^q(K+1)\). There are at most \(q+1\) runs of halvings
and each has bounded length by positivity. Hence the total length
is bounded. The contribution from \(z\le K\) tends to zero as
L grows. All stopped noninteger arguments are points of continuity.
First choose K and then L. This proves continuity at x.

## 3. Matching upper and lower bounds

There is a compact interval \([a,b]\) of positive length in
\((0,\infty)\) on which f is bounded below by a positive constant.
Indeed f integrates to one and is continuous off a countable set.
By (4) a finite affine word with q ones carries such a bound to its
image with loss at most \(3^q\). The word of q ones and then
\(t-q\) zeros has map
\[
               x\longmapsto(3^q/2^t)(x+1)-2^{q-t}.
\]
For every fixed positive \(\lambda\) one may take \(q\to\infty\)
and \(t\ge q\) with \(3^q/2^t\to\lambda\), by irrationality of
\(\log_2 3\). Hence the interiors of such images cover the positive
axis. A finite subcover gives a positive lower bound on every
compact subinterval. Equation (4) gives \(f(x)=f(2x)\) for
\(0<x\le1/2\), extending this conclusion down to zero from
the right.

For \(x\ge20\) write
\(Lg(x)=g(2x)+g((2x-1)/3)/3\). Then \(g_-(x)=x^{-2}\)
satisfies \(Lg_-\ge g_-\), whereas \(g_+(x)=x^{-2}-4x^{-3}\)
satisfies
\[
      g_+(x)-Lg_+(x)=
            \frac{8x^3+186x^2-87x+14}{4x^3(2x-1)^3}>0 .
\]
Compare f with suitable constant multiples of these two functions,
choosing the constants so that the bounds hold on \([13,20]\).
For either comparison let h denote the positive part of the
violation on \([20,\infty)\), extended by zero elsewhere.
Then \(h\in L^1\), \(h\ge0\), \(h\le{\bf1}_{[20,\infty)}Lh\).
Here L is extended to all x by the same formula. Its integral
on the whole line equals that of h. Hence equality holds almost
everywhere, with \(Lh=0\) below 20. The term \(h(2x)\) now
forces h to vanish below 40, and iterating proves \(h=0\)
almost everywhere. Left continuity gives the comparisons everywhere
above 20. This proves the two-sided estimate in (1).

## 4. Exactly which points are discontinuities?

They are zero and the images of zero under all finite words of the
two affine maps. To see this, take a positive noninteger dyadic
\(x=m/2^d\) in lowest terms. Expanding (4) through d levels gives
arguments of the form \((m-B_w)/3^q\), with weights \(3^{-q}\).
Every nonzero argument is a continuity point by §§1–2. At a zero
argument f has value zero and a strictly positive right lower
limit by §3. All the affine arguments are increasing. Thus a
zero argument gives a discontinuity, with no cancellation possible,
and its absence gives continuity. Conversely every nonzero affine
image of zero can be obtained from a word beginning with a one,
by removing initial zeros. Then \(B_w\) is odd and the word
length is exactly the reduced denominator exponent.

## 5. The limit of the density at infinity

Here are details to establish a pointwise density limit, rather
than deducing a derivative from a tail probability. In this section
use random pairs \((M,Q)\) with the **tilted** probabilities
\[
          (1/2,0)\quad\text{with probability }1/4,\qquad
          (3/2,1/2)\quad\text{with probability }3/4 .
\]
Let \(X_0=Y_0=x\), and at each step use a fresh pair and put
\(X'=X/M,\ Y'=(Y-Q)/M\). Then \(X_n^2 f(Y_n)\) is a martingale
by (4). The ratio \(Y_n/X_n\) starts at one and decreases by
\(Q/X\) each step. Fix \(H\ge 60\) and take \(x>H\). Let
\(\tau=\inf\{n:X_n<H\}\), finite almost surely since
\(\mathbb E\ln M=(3/4)\ln3-\ln2>0\).

Stop also when the ratio is at most \(1/2\). Up to and including
this earlier stopping time the ratio is at least \(1/3\), so
the stopped martingale is uniformly bounded by §3. The probability
of cutting the path short, including a possible ratio failure
at \(\tau\), is \(O(1/H)\). Indeed
\[
                 \mathbb E\sum_{j<\tau}X_j^{-1}\ll 1/H .
\]
In each unit interval of \(\ln X\) the expected number of visits
is bounded uniformly, by stopping on its first visit. A further
visit n steps later requires \(|\sum_{j=1}^n\ln M_j|\le1\),
an exponentially small probability for large n by positive drift
and bounded increments. Sum the bounds over the intervals above
\(\ln H\) with weights \(e^{-j}/H\). By optional stopping,
\[
 x^2 f(x)=
    \mathbb E\!\left[X_\tau^2 f(Y_\tau)
          {\bf1}_{Y_\tau>X_\tau/2}\right]+O(1/H) .                 \tag{5}
\]

### A marked renewal limit

For fixed H the expectation in (5) has a limit as \(x\to\infty\).
Use the successive strict ascending ladder words W of the walk
\(S_n=\sum_{i=1}^n\ln M_i\), each ending on first exceeding its
previous record. The words are independent with the same law.
Their lengths have exponential tails by the same drift bound.
Each word gives a height \(b=b(W)\in(0,\ln(3/2)]\) and a map
\[
                 Y\longmapsto e^{-b}Y-c(W).
\]
Here \(0\le c(W)\le |W|/2\), since the partial sums of the
word before the last step are nonpositive and each Q contributes
at most \(1/2\) times the exponential of that partial sum minus b.
The height law is nonarithmetic. Possible values include
\(\ln(3/2)\) and \(2\ln(3/2)-\ln2\), whose ratio is irrational.

Stop the ladder process at its first height sum strictly above
\(t=\ln(x/H)\). For any fixed L, its last L words
\(w_1,\ldots,w_L\), in chronological order, and overshoot v have
limiting joint law
\[
        \frac{\prod_{j=1}^L\Pr(W=w_j)}{\mathbb E b}
                     {\bf1}_{0<v<b(w_L)}\,dv .                    \tag{6}
\]
In fact the pre-block renewal height must lie in an interval
of length \(b(w_L)\) translated by \(t-\sum_j b(w_j)\).
Restrict v to any subinterval and apply
[Blackwell's renewal theorem](https://encyclopediaofmath.org/wiki/Blackwell_renewal_theorem)
to the positive nonarithmetic increments b. The endpoint convention
does not affect the limit, by bounding an atom by the renewal mass
of arbitrarily small fixed intervals. All renewal masses on intervals
of length \(\ln(3/2)\) are bounded by an absolute constant, by
starting at the first renewal in the interval and using positive
probability of a fixed positive increment. Thus summation over
the countable word choices is justified.

Now \(X_\tau=He^{-v}\), and \(X_\tau-Y_\tau\) is the sum of
the contributions of the c's, each discounted by the product of
\(e^{-b}\) for the words after it. The terms earlier than the last
L have expected sum \(O(\rho^L)\), uniformly in x, where
\(\rho=\mathbb E e^{-b}<1\). Indeed for a term with j later
words fix its suffix of length \(j+1\) and apply the preceding
uniform renewal bound to the possible height just before the
suffix. Its expectation is at most
\(C\,\mathbb E c\,\rho^j\) by independence. This bound also works
when fewer than L words have occurred, interpreting omitted
old terms as zero. We obtain a joint weak limit by first using
a fixed L and then increasing L. Equivalently sample the final
word with height bias, the preceding infinite sequence independently
with original word law and v uniformly within the final height.
Conditionally on the entire word sequence, \(X_\tau\) in the limit
has a continuous distribution and the difference \(X_\tau-Y_\tau\)
is fixed. Thus the ratio boundary and the countable discontinuity
set of f have zero limiting probability. The integrand is bounded
on the terminal range. This proves convergence of the expectation
in (5).

Its error there is \(O(1/H)\) with an absolute constant.
Taking H arbitrarily large gives equality of the upper and lower
limits of \(x^2 f(x)\), say with common value C.

### Identifying C

Return to the **fair** probabilities of the original maps.
Let \(m(K)=\mathbb E\min(R,K)\). We have
\(\Pr(R>K)\sim C/K\) by integration. Consequently for fixed
\(a>0\) we have \(m(K)-m(K/a)\to C\ln a\).
On one hand
\[
 m(K)-\mathbb E[Mm(K/M)]
       =\mathbb E[M(m(K)-m(K/M))]
             \ \longrightarrow\ C\mathbb E[M\ln M].
\]
On the other hand the left side is
\(\mathbb E[\min(MR+Q,K)-\min(MR,K)]\), which tends to
\(\mathbb E Q=1/4\) by bounded convergence. This proves (1).

## What is checked?

[Digits.lean](Digits.lean) checks the bounds for binary weights,
subtraction from a multiple of a power of two, and their application
to the same offset as in [WordTest.lean](WordTest.lean). The
Fourier input, summation over scales, density comparisons and
renewal limit are written proofs. The random branches used in this
note are independent choices. The deterministic parity rule on
ordinary integers is a further constraint.
