# Gaps between changes of rounding at a random clock

**Proposed written estimates.** Use
[REAL_CONTEXT](REAL_CONTEXT.md) with fixed \(L\ge2\),
finite clocks, \(r\) nonconstant, reference iid clock
law p with mean \(r_*>0\), and positive mean real drift
\(b_*=\log M-r_*\log3\). No choice of digit list is needed
in this note. Consider finite rounded paths from real u,
with
\[
  1\le u\le M,\qquad u_i=e^{S_i}u=N_i+x_i\ge1
                        \quad(0\le i\le n),\qquad
              -1/2\le x_i<1/2.
\]
Thus
\[
 Q_i N_{i+1}=M N_i-a_i,\qquad Q_i x_{i+1}=Mx_i+a_i,
               \qquad M=2^L,\qquad Q_i=3^{r_i}.
\]
Take **any** joint probability on these clocks and paths.
Give \(N_0\), then at each date give the clock followed
by the label a. The current integer \(N_i\) is known from
the history; the current real phase need not be.
Write J for the number of jumps (nonzero labels), and
\[
        B=\mathbb E J,\qquad K=\sum_{i<n}\mathbb E D(p_i\Vert p)
\]
for the causal divergence of the clocks, where \(p_i\) is
the law of the clock given that history. Write \(H_i\)
for the realized entropy of the label given history and
current clock. Set
\[
       D_i=v_3(N_i),\qquad
       X_i=\min(n+1,\,1+\log(1/|x_i|)).
\]
At zero phase take \(X_i=n+1\).
The bounds below are the analogues of
[GAPS](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md). Include the initial and
final zero runs; h denotes the length of such a run.
For every \(\epsilon>0\),
\[
 \begin{split}
   \sum_{i<n}\mathbb E H_i
                    &\le C_\epsilon(B+1)+\epsilon K+C\log(n+1),\\
   \mathbb E\sum_{\rm runs}\log(1+h)
                    &\le C(B+K+1+\log(n+1)).                    \tag{1}
 \end{split}
\]
Only the bounds in (1) are needed. Uniform integrability
of retained log lengths will come from marking intervals.

## 1. Paying for large depths at jumps

Use the reference law with the same initial integer law,
the same conditional label kernels and fresh independent
p clocks; extend arbitrarily at histories of zero
probability. The divergence of the actual finite strings
against this law equals K. The exponential payment rule
[GAPS (5)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md) holds on any adapted
disjoint scan of these strings. In particular for a run
of h zero steps call it irregular if either the sum of r
is below \(r_* h/2\) or the sum of real log drifts is
below \(b_* h/2\). Then
\[
                  \mathbb E\sum_{\rm irregular}h\ll B+K+1        \tag{3}
\]
by bounded independent concentration at each possible
length, even allowing the scan to enter in the middle of
a zero run as in GAPS §2. We only use disjoint scan
intervals through the jump at the end or to the horizon.

We need one additional deviation bound allowing arbitrary
selection of endpoints. Let \(\mathcal U\) be the union
of all date intervals \([i,j)\), \(0\le i<j\le n\), whose
initial date is a jump and which have
\(S_j-S_i\le C_*\), for any fixed constant \(C_*\). Then
\[
                     \mathbb E|\mathcal U|\ll_{C_*}B+K.         \tag{4}
\]
For detail let \(V\) be the maximum total length of disjoint
such intervals. Under the reference law use an additional
random scan. At every reached jump i, after seeing its
clock and label, choose either to skip it with probability
\(1/2\) or to test a length l with probabilities
\(c_1 e^{-c_2 l}\) summing to \(1/2\). Use a small
\(c_2>0\). In a test through an available interval multiply
a running weight by \(c_3 e^{2c_2 l}\) times the indicator
of the required deviation on it, then resume at the
end. For unavailable lengths use weight one and finish.
The conditional expectation of each multiplier is at most
one for fixed small \(c_2,c_3>0\), since the l minus one
remaining clocks are fresh independent draws and the
first b is bounded. Thus the final weight averaged over
the scan has reference expectation at most one. On every
fixed path this average is at least
\(\exp(c_2 V-CJ)\) for some fixed C: use the choices
selecting a maximizing disjoint family and skipping all
other reached jumps. The entropy variational inequality
gives \(\mathbb E V\ll B+K\). Greedily choosing longest
disjoint intervals shows \(|\mathcal U|\le3 V\), proving
(4). No causal rule for choosing the maximizing family
is assumed.

## 2. Two depth estimates

First, at a jump i with large \(X_i\), for offsets
\(1\le u\le c_0 X_i\) within the horizon,
\[
                       1+\log(1/|x_{i+u}|)\le C_0 u .
\]
Indeed \(M x_i\) is tiny so \(0<|a_i|<Q_i\).
In the expansion
\[
 \begin{split}
  A_{i,u}&=\sum_{j=0}^{u-1}M^{u-1-j}
                        (Q_i\cdots Q_{i+j-1})a_{i+j},\\
  (Q_i\cdots Q_{i+u-1})x_{i+u}&=M^u x_i+A_{i,u},\\
  (Q_i\cdots Q_{i+u-1})N_{i+u}&=M^u N_i-A_{i,u},                \tag{5}
 \end{split}
\]
the integer is nonzero modulo \(Q_i\) and the first term
in the second line has size below \(1/2\). The argument
of GAPS §3 therefore gives
\[
  \mathbb E\sum_{i:\,a_i\ne0}\log(2+X_i)
                       \le C_\epsilon(B+1)+\epsilon K+C\log(n+1).
                                                                  \tag{6}
\]
Indeed send weight \(1/u\) to the indicated offsets,
including beyond n. At each receiving date the contributing
distances are geometrically separated, since for two
centers \(i<j\) their common receiving date v satisfies
\(v-j\le c_0 X_j\le(j-i)/4\), taking \(c_0 C_0<1/4\).
A regular h-step zero string starting at s, if receiving
from i, has \(b_* h/2\le1+\log(1/|x_s|)\le C_0(s-i)\)
by real growth, so receives bounded total weight. Irregular
ones receive \(O(\log(1+h))\), paid by (3) and
\(\log(1+h)\le C_\epsilon+\epsilon h\). Jump dates each
receive bounded weight. Beyond n sum by distance from
the horizon, using \(X_i\le n+1\). This proves (6).

Now take a jump i with large \(D_i\). For \(1\le u\le c_0D_i\)
within the path, if \(A_{i,u}\ne0\) then
\[
                        D_{i+u}\le C_0 u                         \tag{7}
\]
by (5), since \(|A_{i,u}|\le e^{Cu}\) and its 3-order
is then strictly below \(D_i\) for small \(c_0\). If it
vanishes, \(x_{i+u}=e^{S_{i+u}-S_i}x_i\).
As \(Q_i\mid a_i\) at such a deep jump, we have
\(|x_i|\ge1/(2M)\). In the vanishing case this implies
\(S_{i+u}-S_i\le\log M\). This second possibility matters
because individual clocks may have negative real drift.

Select large-D jumps in increasing order, omitting j from
the selection if for some previously selected i,
\(j-i\le c_0D_i\) and \(A_{i,j-i}=0\).
The selected jumps satisfy
\[
 \mathbb E\sum_{i\ \rm selected}\log(2+D_i)
                      \le C_\epsilon(B+1)+\epsilon K+C\log(n+1).
                                                                  \tag{8}
\]
Indeed use the same weights as in (6) with range \(c_0D_i\).
Two selected centers active together satisfy the geometric
separation by construction and (7). If a regular h-step
zero string beginning at s receives from i, we again have
\(h\ll s-i\). When \(A_{i,s-i}\ne0\), use
\(r_* h/2\le D_s\le C_0(s-i)\).
When it vanishes, use \(|x_i|\ge1/(2M)\) and
\[
       e^{S_s-S_i}/(2M)\le |x_s|\le e^{-b_*h/2}/2 .
\]
The bounded negative increments give the assertion.
The irregular runs and the horizon are handled as before,
since \(D_i=O(n+1)\) by \(1\le N_i\le M^{n+1}+1\).
This proves (8). For every omitted large-D jump the
interval from its preceding jump up to it lies in
\(\mathcal U\) with \(C_*=\log M\) by (5) and the
omission rule. These preceding gaps are disjoint.

## 3. Causal entropy

At date i write \(d_i\) for the time since the preceding
jump, taking \(i+1\) if there was none. The code assigning
the nonzero alphabet total probability
\[
             \xi\big((2+D_i)^{-2}+(1+d_i)^{-2}\big)
\]
divided uniformly among it, for small \(\xi>0\), bounds
the conditional entropy. All its parameters are already
known. At selected jumps the cost beyond \(O_\xi(1)\)
is at most \(2\log(2+D_i)\). At omitted large-D jumps
use \(2\log(1+d_i)\), bounded by
\(C_\epsilon+\epsilon d_i\), then (4). At bounded-depth
jumps it is bounded.

On zero steps the age contributions sum to
\(O(\xi(J+1))\). For the depth contributions,
\[
              \sum_{i<n}\mathbb E (2+D_i)^{-2}\ll 1+B+K .
\]
Indeed at zero steps \(D_{i+1}=D_i-r_i\), so
\((2+D_i)^{-1}\) increases by at least
\(r_i(2+D_i)^{-2}\). At jumps allow a bounded error.
The conditional mean of \(r_i\) differs from \(r_*\)
by at most \(C\sqrt{D(p_i\Vert p)}\). Telescope, using
\(C\sqrt v\le r_*/2+C'v\). This proves the bound.
Taking (8), (4) with small coefficients and then choosing
\(\xi\) small gives the first part of (1).

## 4. Near-natural exits of a zero run

From a scan entrance let \(R=v_3(N)\), with N the initial
integer at that entrance. Renumber from zero through its
next jump t, with t intervening zero steps. Thus
\[
       N_t=M^t3^{-m_t}N,\qquad D_t=R-m_t,
                        \qquad m_t=\sum_{i<t} r_i .
\]
For large R fix
\[
  0<2\alpha<\alpha'<\alpha''<\delta<1/4.
\]
For all exits with \(D_t\le R^\alpha\) discard as exceptional
\[
                   |t-R/r_*|>C\sqrt{R\log R} .                 \tag{9}
\]
The conditional probability of this under the reference
law is \(O(R^{-2})\), by bounded concentration and a union
bound at all possible dates. This is valid regardless
of the exit rule. At each remaining t the probability
of any particular \(m_t\) is \(O(R^{-1/2})\). One can
condition on the locations assigned either of two distinct
r-values, applying the binomial atom bound there and
exponential concentration for their number.

Let \(P=\lceil\log R\rceil\). At a near exit
\(D_t\le\lambda\log R\), require at least \(\eta P\)
jumps among the P steps beginning at t when these are
observed. The probability of failure under the reference
law is \(O(R^{-c})\) for sufficiently small positive
\(\lambda,\eta\).
To prove this, choose \(0<\chi<\min(r_*/4,1/(4\log3))\),
and then \(\lambda<\chi/4\). Except with probability
\(O(e^{-cP})\) at fixed t the P future clocks have grade
at least \(r_*P/2\); multiplying by the number of
candidate t and \(m_t\) and their atom bound costs at
most powers of \(\log R\), by independence.
For the remaining outcomes fix the P future clocks in
the union bound, using a common string for all t before
averaging by their identical distribution. A label word
on those steps determines \(N_t\bmod3^{\lfloor\chi P\rfloor}\)
by (5). There are at most \(C_\eta e^{f(\eta)P}\)
words with fewer than \(\eta P\) jumps, where
\(f(\eta)\to0\). For each such word and each of
\(O(1+\log R)\) possible depths \(D_t\), the required
residue fixes \(M^t\) modulo
\(3^{\lfloor\chi P\rfloor-D_t}\), since \(3^{-R}N\)
is a unit. The order of \(M=2^L\) there is at least
a constant times \(3^{\lfloor\chi P\rfloor-D_t}\).
Indeed \(v_3(4^s-1)=1+v_3(s)\) by binomial expansion,
first for exponents prime to three and then by cubing.
Thus the admissible t are spaced by a positive power
of R, and the time window in (9) and the atom bound give
a power saving for sufficiently small \(\eta\).

## 5. Middle exits

Suppose now
\[
                   \lambda\log R<D_t\le R^\alpha .
\]
Use an exceptional test at the exit. In addition to (9),
test whether for some integer
\(R^{\alpha''}\le u\le R^\delta\) there is an integer A with
\[
   M^u N_t\equiv A\pmod {3^{\lceil C_1u\rceil}},\qquad
                    e^{-2R^\alpha}\le |A|/M^u\le 2 .             \tag{10}
\]
For a sufficiently large fixed \(C_1\), this test has
conditional reference probability \(O(R^{-c})\).
It depends only on the current integer and entrance data,
without any subsequent clocks or real phase information.

To prove the bound use dyadic bins \([U,2U]\) for u,
and divide the time range in (9) into intervals of
length \(R^{\alpha'}\). Two candidates in a common
pair of bins satisfy
\[
 M^{t_2-t_1}N_{t_1}=3^{m_{t_2}-m_{t_1}}N_{t_2},
                    \qquad |m_{t_2}-m_{t_1}|\le R^\alpha.
\]
Here candidates may correspond to different clock sequences;
the identity uses only the fixed entrance integer.
Substitute the two congruences. After clearing negative
exponents one gets the **exact** relation
\[
 M^{t_2-t_1} A_1/M^{u_1}
                    =3^{m_{t_2}-m_{t_1}} A_2/M^{u_2}.
\]
Indeed the resulting integers agree modulo
\(3^{\lceil C_1 U\rceil}\) and are each of size at most
\(\exp(C_2 U)\) for fixed \(C_2\) independent of
\(C_1\), by the displayed size bounds and
\(R^{\alpha'}=o(U)\). Taking absolute values gives
\(|t_2-t_1|=O(R^\alpha)\).
For each t there are \(O(R^\alpha)\) possible
\(m_t\)'s. The union bound thus costs at most
\(O(R^{2\alpha-\alpha'})\) times logarithmic factors,
which proves the assertion.

Consider a middle exit outside the exceptional tests,
at absolute date i. If \(|x_i|<e^{-R^\alpha}\) then
\(\log R\ll\log(2+X_i)\) by \(R=O(n+1)\), so (6) pays
for it. Otherwise send weight \(1/v\) to dates \(i+v\)
with \(2R^{\alpha''}\le v\le R^\delta/2\).
This pays a constant times \(\log R\).
Use only exits from disjoint scan intervals.
Two centers i before j contributing at the same date
have geometrically separated distances since the scan
length before j is at least a fixed multiple of its
entrance depth by (9), whereas its contributing offsets
are at most the \(\delta\)-th power of that depth.
The total weight beyond the horizon is \(O(\log(n+1))\).

If a regular zero string beginning at s of length h
receives from i, put
\[
                    u=\max(s-i,\lceil R^{\alpha''}\rceil).
\]
Then \(u\le R^\delta\) and \(h\ll u\).
Otherwise \(i+u\) is in the zero string with the two sums
of r and real drift from there to its end bounded below by
\(r_*h/2-Lu\) and \(b_*h/2-u\log M\), respectively.
Consequently \(D_{i+u}\ge r_* h/2-Lu\) and
\(|x_{i+u}|\le e^{-b_* h/2+u\log M}\).
Equation (5) forces (10) with \(A=A_{i,u}\):
the first inequality gives the divisibility for
sufficiently large \(h/u\), and the second gives
\[
     |A/M^u+x_i|\le (3^L/M)^u e^{-b_*h/2+u\log M}
                                      \ll e^{-c' h},
\]
which is much smaller than \(e^{-R^\alpha}\).
This is impossible. Thus every contributing distance
within that string is at least a constant times h.
Its total receipt is bounded; irregular strings receive
\(O(\log(1+h))\) as before. This pays for these middle
exits in expectation by \(O(B+K+1+\log(n+1))\).

## 6. Summing the run lengths

Scan from the initial date. On entering a zero string
observe it through its next jump t or through the horizon.
At a near exit with large entrance depth R, also observe
the P steps beginning at t, resuming after them. If too
few remain, stop. This last near exit and everything
skipped at the end cost \(O(\log(n+1))\) in total because
\(R=O(n+1)\) and \(\log(1+h)\le h\). A last run with
no exit also costs \(O(\log(n+1))\).

The logarithm of a scanned length plus one is bounded
by \(C\log(2+R)\) on regular zero runs. Use (3) for
irregular ones, including segments entered in the middle.
Bounded R costs only a constant per regular segment.
At exits with \(D_t>R^\alpha\), use (8) if the deep
jump was selected, and otherwise pay for the **actual
scanned zero length** by (4), since it lies in the
preceding gap of the omitted jump. For the middle case
use §5. For near exits outside exceptions, pay
\(O(\log R)\) from the \(\eta P\) jumps tested in §4.
In either case of near exits this amount covers the
additional P steps as well. The exceptional tests of
§§4–5 have conditional reference probability \(O(R^{-c})\),
so the exponential payment rule of §1 pays for
\(\log(2+R)\) on each exception at total expected cost
\(O(B+K+1)\). The tests use only observations within
the corresponding disjoint scan intervals. The use of
the unobserved real phases in the **deterministic**
bounds did not enter these probability tests.
A cut through a zero run only increases the sum of
logarithmic costs. This proves the second assertion
of (1).
