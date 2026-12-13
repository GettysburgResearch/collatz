# Recovering a launch from sparse middle digits at nearly one bit per bit

**PROPOSED written theorem.** Work in odd time on positive odd
integers, \(2^{a_t}x_{t+1}=3x_t+1\), \(a_t\ge1\).
Let \(S=2^L\). Fix \(0<\epsilon<1/10\). For all sufficiently
large L consider **all** launches
\[
                S\le x_0<2S,\qquad
                x_t\ge S\quad(0\le t\le 2H),
                \qquad H=\lfloor S^a\rfloor                         \tag{1}
\]
with \(a=\epsilon/40\). There is **no upper bound** on the states
after launch, and distinctness or absence of mergers is unnecessary.

There are constants \(A,b,c>0\), b an integer, depending only on
\(\epsilon\). Set
\[
              m=\lceil A\log_2 L\rceil,\qquad
              v_t=\lfloor\log_2 x_t\rfloor .
\]
A probe at date t reads **just b consecutive binary digits of
the actual odd integer** at positions
\[
                    v_t-L+m-b,\ldots,v_t-L+m-1                     \tag{2}
\]
with position zero the units bit. This is a fixed window measured
from the leading bit. No exponent or height tag has to be
transmitted. One schedule of \(O_\epsilon(L)\) such probes, fixed
for the entire family, works as follows.

* All probe dates are in \([H,2H)\) and separated from one another
  by at least \(H^{1/2}\).
* The probe answers alone place the launch in a union of
  \(O_\epsilon(1)\) real intervals of length \(2S^{\epsilon/10}\).
  This holds even if an arbitrary fraction at most c of the probe
  answers is corrupted. The intervals may depend on the answers.
* To recover the launch exactly, include \(\lceil\epsilon L/10\rceil+2\)
  low bits of the launch and its bit at position \(L-1\).
  At most \(O_\epsilon(1)\) further probes of form (2), chosen
  adaptively in the same range and still separated from all the
  others, suffice. These supplemental answers and the launch bits
  are taken without error.
* The **total number of answer bits**, including the launch bits
  and these extra answers, is at most \((1+\epsilon)L\).

The schedule can be found by finite search. There is no efficiency
claim, and the constants can be large. The benchmark L counts bits
of an arbitrary integer in the launch interval. It is not a lower
bound on the entropy of the restricted family (1).

The proof uses simultaneous tests of bounded integer combinations
of trajectories. A union bound on pairs would lose a factor of two
in the number of probes. We instead test k-tuples for a large
**fixed** k, and show that a list with no such independent tuple
is covered by a bounded number of short intervals.

The bias transfer comes from
[PR 242, INDIVIDUAL](https://github.com/GettysburgResearch/collatz/blob/5e88fc0be43237fa4ee48393c0bdaef0f699f1ea/research/critical-20261213/visits/INDIVIDUAL.md).
Here the time test is uniform in the launch combination, and
we continue the transfer for an extra bounded number of steps
until a Riemann sum suffices. This avoids any higher derivative
test. Compare also [SHORT_RECORDS](SHORT_RECORDS.md) for
polynomially shorter lags in L and stronger hypotheses on the
trajectories, and the earlier
[near-return rectangle](https://github.com/GettysburgResearch/collatz/blob/1714962ba4514f7578516fae401dfb30091fc14f/research/dec12_integral_orbits/rectangles/RECOVERY.md)
with whole words of valuations. The input about powers of two and
three used below is only the elementary finite-type bound of
[LOG](https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/pointwise-20261213/sorted/LOG.md).

## 1. Aligned combinations

Let \(\gamma=\log_2 3,\ \rho=\epsilon/10\), so \(a=\rho/4\).
Write \(G_t=\sum_{i<t}a_i\). For a path in (1) use the rational
numbers
\[
       R_t=2^{G_t-\lfloor t\gamma\rfloor}x_t
            =2^{\{t\gamma\}}x_0\prod_{i<t}(1+1/(3x_i)).
\]
Throughout \(0\le t\le 2H\) these are in \([S,5S)\) for large S,
since the product is \(1+O(H/S)\). Thus
\[
           Y_t=2^{L-v_t}x_t\in[S,2S),\qquad
                       R_t=w_t Y_t,\quad w_t\in\{1,2,4\}.          \tag{3}
\]
In particular (2) reports
\(\lfloor B\{Y_t/M\}\rfloor\) with \(M=2^m,\ B=2^b\).

Use any fixed bound U and take integer coefficients with
\(\sum|u_i|\le U\) on any family of paths in (1). Write
\[
 F_t=\sum_i u_i R_t^{(i)},\qquad D=\sum_i u_i x^{(i)}_0 .
\]
Then
\[
 \begin{split}
   F_t&=2^{\{t\gamma\}}D+O_U(H),\\
   F_{t+j}&=2^{\{(t+j)\gamma\}-\{t\gamma\}}F_t+O_U(j)
                           \quad(0\le t\le t+j\le 2H).
 \end{split}                                                       \tag{4}
\]
The second estimate follows from the same product on just j steps.
We prove that for every fixed \(\omega>0\), by taking A sufficiently
large in terms of \(\epsilon,U,\omega\), for all sufficiently large L
\[
          |D|\ge S^\rho\quad\Longrightarrow\quad
     \left|\frac1H\sum_{H\le t<2H}e(F_t/(4M))\right|\le\omega ,
                 \qquad e(v)=\exp(2\pi i v).                       \tag{5}
\]
The lower bound on \(|D|\) matters. The real error in (4) over
the whole interval need not be small compared with M.

## 2. Increasing the modulus

Fix such a combination, and let \(C(P)\) be the absolute mean in
(5) with any positive real modulus P in place of \(4M\).
We use \(\|q\gamma\|\ge Q^{-D_0}\) for every \(1\le q\le Q\)
and Q sufficiently large, for a fixed \(D_0\ge2\). One may take
\(D_0=53\) from LOG. The norm here is distance to integers.

Choose an integer \(q\ge1\) with \(q\gamma\equiv\zeta\bmod1\),
\(\delta=|\zeta|\le1/2\). For an integer J with \(J\delta<1/10\),
\(Jq\le H\), shifting t by \(hq\), \(0\le h<J\), gives
\[
 \left|\frac1H\sum_{H\le t<2H}
       \big(e(F_t/P)-e(2^{h\zeta}F_t/P)\big)\right|
               \ll_U J\delta+Jq/H+Jq/P .                          \tag{6}
\]
Indeed the last \(hq\) terms cost the middle error. On each
progression of step q the phase \(\{t\gamma\}\) advances by
\(\zeta\) modulo one. In a progression of length n, at most
\(O((n\delta+2)(J+1))\) phases are within \(J\delta\) of an
integer, by lifting to the real line. Their total proportion
costs \(O(J\delta+Jq/H)\). Elsewhere use (4) and the derivative
bound on e.

Put \(z=C(P)>0\), \(J=\lceil32/z^2\rceil\). If the cost of (6)
is at most \(z/2\), average over h and then apply Cauchy–Schwarz
in t. The resulting mean square is at least \(z^2/4\), and
the diagonal terms contribute \(1/J\le z^2/32\). Thus some
distinct \(h,i\) give
\[
   P'=\frac{P}{|2^{h\zeta}-2^{i\zeta}|},\qquad
   C(P')\ge z^2/8,\qquad
         \frac{P}{2J\delta}\le P'\le\frac{2P}{\delta}.              \tag{7}
\]
The last bounds use \(J\delta<1/10\).

### The last range by direct rotation

Choose a fixed \(\eta>0\) sufficiently small that
\(2\eta<a/(4D_0)\). For
\[
                  |D|S^{-2\eta}\le P\le |D|S^{-\eta}
\]
we have \(C(P)\ll S^{-\eta/2}\). Indeed by (4) it suffices to
average \(e(V2^{\{t\gamma\}})\) with \(V=D/P\),
\(S^\eta\le |V|\le S^{2\eta}\), at cost
\(O_U(S^{a-\rho+2\eta})\).
Use a reduced approximation \(p/q\) given by Dirichlet with
\(q\le Q=\lfloor S^{a/2}\rfloor\), \(|q\gamma-p|\le1/Q\);
reducing the fraction preserves the inequality. The finite-type
bound gives \(q\ge Q^{1/D_0}\) for large S. On each block of q
consecutive terms the phases are within \(1/Q\) on the circle
of a translated uniform q-grid, by starting the comparison afresh.
The phases crossing zero cost \(O(1/q)\), and the remaining
errors and Riemann sum cost \(O(|V|/q)\). The final partial block
costs \(O(q/H)\). The integral of \(e(V2^u)\) on \([0,1]\)
is \(O(1/|V|)\) by integration by parts. These bounds prove
the claim.

### Getting to the last range

Fix \(\beta>0\) with
\[
         \beta< a/4,\qquad (D_0+2)\beta<\rho-2\eta.
\]
There is a constant \(\sigma>0\) such that
\[
        C(P)< S^{-\sigma}\qquad
               (S^\beta\le P\le |D|S^{-2\eta}) .                  \tag{8}
\]
To see this, choose fixed
\(0<\tau<\min(\eta/(4D_0),\beta/4)\) and
\(Q=\lfloor S^\tau\rfloor\). Use Dirichlet to take
\(1\le q\le Q,\ Q^{-D_0}\le\delta\le1/Q\).
Whenever \(z\ge S^{-\tau/10}\) in the range of (8), (6)
costs \(o(z)\) and (7) gives
\[
                  P S^{\tau/2}\le P'\le P S^\eta
\]
for sufficiently large S. Thus we can reach the last range
in at most \(1+\lceil4/\tau\rceil\) steps as
\(|D|\le 2US\). Since \(z'\ge z^2/8\), choosing \(\sigma\)
sufficiently small ensures that a starting \(z\ge S^{-\sigma}\)
would stay above \(S^{-\tau/10}\) through this bounded number
of steps. This contradicts the last-range estimate and proves (8).

### Starting from logarithmic powers

Now take \(4M\le P<S^\beta\) and \(z\ge P^{-1/40}\).
Use \(Q=\lfloor Pz^4/C_1\rfloor\), with \(C_1\) a sufficiently
large constant in terms of U, and choose q by Dirichlet as
before. The cost in (6) is at most \(z/2\) for large S.
In fact \(J\delta\ll_U P^{-1}z^{-6}=o(z)\),
\(Jq/H\ll P/H=o(z)\), and \(Jq/P\le 33z^2/C_1\).
Hence (7) gives, with a constant \(C_2\ge1\),
\[
      P^2 z^6/C_2\le P'\le P^{D_0+2},\qquad
                        C(P')\ge z^2/8 .                          \tag{9}
\]
For clarity, write \(l_i=\log P_i\),
\(d_i=\log(1/C(P_i))+\log 8+\log C_2+1\) using natural logs.
Starting with \(P_0=4M\), (9) yields
\[
      d_i\le 2^i d_0,\qquad
      l_i\ge 2^i(l_0-3i d_0).
\]
If \(C(4M)>\omega\), then \(d_0\) is bounded independently
of L. Take \(R=2+\lceil\log_2(\log S/l_0)\rceil\).
Since \(l_0\ge A\log L\), taking A sufficiently large ensures
\(l_0-3R d_0\ge l_0/2\) for large L. Up to R steps the lower
bound \(C(P_i)\ge P_i^{-1/40}\) therefore persists whenever
needed. We must reach \(S^\beta\) by then, with overshoot at
most \(S^{(D_0+2)\beta}<|D|S^{-2\eta}\). At that step
\(d_i/l_i\le 2d_0/l_0=o(1)\), contradicting (8). This proves (5).

## 3. A simultaneous collision bound

Take \(k,b\ge 100/\rho\) fixed integers. Call a tuple
\(x^{(1)}_0,\ldots,x^{(s)}_0\), \(2\le s\le k\), separated if,
for every nonzero integer vector u with
\(\|u\|_\infty\le 4kB\),
\[
                 \left|\sum_i u_i x^{(i)}_0\right|\ge S^\rho .
\]
For a uniform date t in the probe interval, the probability that
all s answers agree for a separated tuple is at most
\[
                            2^{-(b-8)(s-1)}.                       \tag{10}
\]
Indeed fix the values of \(w_i\in\{1,2,4\}\) from (3) for the
moment. Agreement requires
\[
       \left\|\frac{(4/w_i)R_t^{(i)}-(4/w_s)R_t^{(s)}}{4M}\right\|
                          \le 1/B\qquad(i<s).
\]
We bound this event over **all** dates without conditioning on
the \(w_i\). For \(n=B/4\) use the nonnegative trigonometric
majorant
\[
                 K(v)=\frac3{n^2}\left|\sum_{0\le j<n}e(jv)\right|^2.
\]
On \(\|v\|\le1/B\) it is at least one by the sine formula. Its
mean is \(3/n=12/B\), its Fourier coefficients are nonnegative,
and their sum is 3. Expanding the product of \(s-1\) such
majorants, any nonconstant character uses a nonzero bounded
coefficient vector of the specified type. Apply (5) with
\(U=4k^2B\), choosing \(\omega\) sufficiently small once for
all \(2\le s\le k\). The probability for these fixed choices
of \(w_i\) is at most
\[
                (12/B)^{s-1}+3^{s-1}\omega\le 2(12/B)^{s-1}.
\]
Multiplying by \(3^s\) proves (10). For \(s=2\) the same proof
requires only
\[
       |u x^{(1)}_0-v x^{(2)}_0|\ge S^\rho
                      \qquad(u,v\in\{1,2,4\}),                    \tag{11}
\]
since the nonzero Fourier frequencies multiply exactly these
differences.

## 4. Choosing the probes and decoding

Choose
\[
                        n_*=\left\lceil(1+4\rho)L/b\right\rceil
\]
dates independently and uniformly from the probe interval.
With probability tending to one they have the claimed separation
by the union bound \(O(n_*^2 H^{-1/2})\). The probability that
**any** separated k-tuple agrees in at least \((1-\rho)n_*\)
coordinates is at most
\[
           S^k\,2^{n_*}\,
                  2^{-(b-8)(k-1)(1-\rho)n_*}=o(1).
\]
Indeed \(b,k\ge100/\rho\) and \(0<\rho<1/100\) give
\[
     (1+4\rho)\big((1-8/b)(1-1/k)(1-\rho)-1/(bk)\big)>1.
\]
Fix a schedule avoiding both failures.

Given any received vector, retain as candidates all launches
disagreeing in at most \(c n_*\) answers, \(c=\rho/(2k)\).
No separated k-tuple is retained, since its members would agree
on at least \((1-kc)n_*\) coordinates. In a nonempty candidate
set choose a maximal separated subfamily, allowing singletons
with the same small-relation rule. It has size \(d<k\), and
write its members as \(z_1,\ldots,z_d\). Every other candidate
x satisfies
\[
               |v x+u_1 z_1+\cdots+u_d z_d|<S^\rho
\]
for integers of magnitude at most \(4kB\), with \(v\ne0\)
since the original subfamily was separated. Each such choice
gives an interval of length at most \(2S^\rho\). Including the
chosen members proves the covering claim.

The specified low launch bits leave at most one candidate in
each interval, hence a bounded list. Two remaining candidates
differ by at least \(4S^\rho\) and are in the same half of
\([S,2S)\) by the extra leading bit. They satisfy (11), since
unequal weights there differ by a factor at least two. Thus by
(10) in its pair version there are at least \(H/2\) dates at
which their probes disagree. Choose one for each pair, avoiding
the \(H^{1/2}\)-neighborhoods of all previously chosen dates.
The number excluded is \(O_\epsilon((L+1)H^{1/2})=o(H)\).
These choices can be made by a deterministic rule from the
candidate list, so no transmission of their indices is needed.
The answers separate the list. The total answer length is
\[
                 b n_*+\rho L+O_\epsilon(1)
                           \le(1+\epsilon)L
\]
eventually, as required.

**First gap.** The argument proves information content of sparse
middle digits. It does not bound the number of possible answers
sharply enough to rule out a long path satisfying (1). It gives
no descent or upper bound on stopping times.

## Finite controls

Run `python3 -B check_middle_bits.py` and
`lean -DwarningAsError=true MiddleBits.lean` with Lean 4.36.0
and Std. The bias estimates and the asymptotic selection are
written proofs.

The Python example uses separate small parameters \(L=18,H=32\).
Of the odd launches in \([2^{18},2^{19})\), exactly 87 stay above
or at \(2^{18}\) through odd date 64. For these, six two-bit probes
at dates \(32,38,44,51,57,63\) with \(m=11\), together with the
three low launch bits and the bit at position 17, distinguish every
launch even after one erased probe. This is an exact finite example,
independent of the asymptotic choice of parameters.
