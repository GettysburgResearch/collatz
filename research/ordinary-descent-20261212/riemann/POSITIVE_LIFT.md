# Positive-height lifts of all bounded-ratio words

**PROPOSED written construction.** The examples below live off the
integer diagonal. They do not give a counterexample to Collatz.
Their purpose is to test arguments that try to exclude escape by
uniqueness of a finite positive dual measure, even after imposing
counting and real-height restrictions.

Use the two coordinates \((r,z)\in\mathbb R\times\mathbb Z_3\) and
the same affine formula on both of them:
\[
          F_0(v)=v/2,\quad F_1(v)=(3v+1)/2,\qquad
          \lambda_0=1/2,\quad \lambda_1=3/2 .
\]
Write \(I_i\) for the inverse map on the range. Both \(I_0\)
and the legal \(I_1\), allowed at \(z\equiv2\bmod3\), are used.
For \(s>1\) define the raw inverse operator on tests by
\[
      (\mathcal K_s f)(v)=2^{-s}f(I_0v)+
                    (3/2)^s1_{z\equiv2\bmod3} f(I_1v).
\]

## Result

Fix an infinite binary word beginning in 1, containing infinitely
many ones. Use its consecutive odd-site gaps in the notation
of [BRIDGE_TRACE.md, (1)](BRIDGE_TRACE.md), with ratio
\(R_i=\exp(-S_i)\rho_i(y_i)\). The ratio is independent of
the initial trit. The following two conditions are equivalent.

* \(\sup_i R_i<\infty\).
* There exists a countable set P with the following properties,
  for which the given word occurs as the forward itinerary of
  a point.

1. Both coordinate projections separately are injective on P. Its
   real coordinates all exceed one. The natural count satisfies
   \(\#\{v\in P:r(v)\le X\}\sim d X\) for some \(0<d<\infty\).
2. From every point all legal inverse branches belong to P, and
   exactly one of \(F_0,F_1\) maps the point into P. The resulting
   forward dynamics has one component, every path eventually joins
   the specified itinerary, and every real height tends to infinity.
3. The product \(U(v)\) of \(3r/(3r+1)\) at the successive chosen
   1 departures is bounded above by one and below by an absolute
   positive constant. For **every** \(s>1\) the nonzero finite
   positive mass
   \[
                  \mu_s=\sum_{v\in P}(U(v)/r(v))^s\,\delta_v
   \]
   satisfies \(\mathcal K_s^*\mu_s=\mu_s\). Projection gives the
   same identity on trits alone. All its trit points have finite
   ordinary stationary trace H.
4. At \(s=2\) this is an atomic alternative to Haar on the trits,
   since \(((1/2)^2+(3/2)^2/3)=1\) makes additive Haar probability
   fixed as well. There is an odd-step version with all gap branches
   and the same squared weights as for an actual escape.

In particular under the critical conditioned law of the bridge
note, the sampled word admits such a lift almost surely.
The density d can be made arbitrarily small. An explicit test
case is the all-one itinerary, with additional pointwise
control of the siblings in §2.

The construction uses the continuous strict kernel and the
last-minimum expansion of [TERNARY_TRACE.md](TERNARY_TRACE.md).
It follows the idea of the expanding all-one spine in Kepler's
log-height construction. Here a separate real lift keeps the
**exact additive constants**, all legal inverse heights remain
positive, and the measures are finite and atomic.

## 1. Uniform inverse estimates at finite-trace points

Use the word conventions, \(G(a)\), H, and the limiting real
fibre \(\mathcal F^a\) of the trace note. For all finite-trace
points a and every legal word w one has
\[
                  \beta_w+A_w\ll G(a)\asymp1+H(a).                \tag{1}
\]
In fact the sum of \(A_v\) over prefixes v of any one w is
\(O(G(a))\). Classify each prefix by its last minimum of the
score. For a fixed last-minimum prefix u the remaining factors
are bounded by \(e^{-\gamma(|v|-|u|)}\) by strictness.
Sum first over lengths and then over u, using the very definition
of G. Since each new bit adds at most half the preceding
multiplier to the intercept, (1) follows. In particular
\(\mathcal F^a\) is supported on a bounded interval at **every**
finite-trace point.

There is also the uniform count, for \(h>0\),
\[
                  \#\{w\ {\rm legal\ at}\ a:A_w\ge h\}
                           \ll G(a)/h .                            \tag{2}
\]
For strict words this holds with the factor G removed. Indeed
the sum of their weights in each unit strip of
\(\log(1/A_w)\) is uniformly bounded. Use the binomial
convolution from (3) of the trace note and the strip bound in
§5 of [the record note](RECORD_CONES.md). Summing the resulting
counts over strips up to \(\log(1/h)\) is geometric. For
unrestricted words, sum the strict estimate with threshold
\(h/A_u\) over the last-minimum prefixes u. This proves (2).

For later use take \(R>2\sup_w(\beta_w+A_w)\) with the supremum
over all legal words at a. As \(X\to\infty\), counting words,
\[
   \frac1X\#\{w\ {\rm legal\ at}\ a:(R-\beta_w)/A_w\le X\}
             \longrightarrow
            \frac1\nu\int\frac{d\mathcal F^a(v)}{R-v}.              \tag{3}
\]
For strict words the same limit holds with \(\mu_a\), the
limiting strict measure. To verify that version use the
calculation in §5 of the record note with \(U_a(t,j)\) of
the trace note. At \(L=\log X\) a compactly supported Lipschitz
test f of log-source ratio uses
\(g_s(v)=e^s f(s+\log(R-v))\), evaluated at
\(s=\log(1/A_w)-L\). These tests have bounded Lipschitz norms
and common compact s-support on the range of the marks; extend
the mark tests by endpoint constants if needed. Their s-integral
is \((R-v)^{-1}\int e^u f(u)\,du\). This gives the strict limit
by the strip calculation, with the small-source tail bounded by
(2). After cutting at u as in (2), use the strict limit at
\(a_u,(R-\beta_u)/A_u\). All new source arguments remain
positive and bounded away from zero for each fixed u, because
the original R exceeds twice the supremum. In fact
\(R-\beta_u>2A_u(\beta_z+A_z)\) for each legal continuation z.
The normalized count for this u is \(O(A_u/R)\) by (2) for
strict words. Domination and (9) of the trace note prove (3).

## 2. Choosing the trit spine

Let \(e_0,e_1,\ldots\) be the given word. Put
\[
 C_0=1,\qquad C_{t+1}=\lambda_{e_t} C_t,\qquad
 z_0=z,\qquad z_{t+1}=F_{e_t}z_t
\]
with z Haar distributed. Write \(j_t=\sum_{l<t}e_l\).
At every t the law of \(z_t\) is Haar on one trit cylinder
of depth \(j_t\), and H is a density of the stationary law by
the trace note. Consequently
\[
         \mathbb E[H(z_t)/C_t]=\rho_{j_t}(z_t)/C_t.                 \tag{4}
\]
The trace satisfies
\[
     H(v)=\tfrac12 H(2v)+
                 \tfrac32\,1_{v\equiv2\bmod3} H((2v-1)/3).         \tag{5}
\]
One proof uses the row version of (8) of the trace note: the
unrestricted length-t row mass converges to H by the same
last-minimum cut and the strict row limit (4) there. If G is
infinite, keeping any finite set of the cut prefixes gives
the lower limit infinity. The finite row recursion gives (5).
Therefore \(H(z_t)/C_t\) is nondecreasing. At the successive
odd sites t, (4) is precisely the ratio of the bridge note.
Assuming that ratio bounded, monotone convergence gives
\[
                \sup_t H(z_t)/C_t<\infty
                \qquad\text{almost surely}.                       \tag{6}
\]
Fix an irrational z with (6). Write \(J_t\) for the set of
other legal inverse bits at \(z_{t+1}\), excluding the observed
\(e_t\). Subtracting successive normalized terms in (5) gives
\[
    \sum_{t\ge0}\sum_{i\in J_t}
                \lambda_i H(I_i z_{t+1})/C_{t+1}<\infty.
\]
At every 1 departure there is an even sibling, whose trit
\(2 z_{t+1}\) is a unit, with H bounded below. Hence
\(\sum_{e_t=1}1/C_t<\infty\). Across each gap the raw
multipliers first grow by \(3/2\) and then halve on every
zero. Summing the geometric sequence of reciprocals up to
each next odd site thus gives
\[
          \sum_{t\ge0}\frac1{C_t}<\infty,\qquad
          \sum_{t\ge0}\sum_{i\in J_t}
                  \frac{1+H(I_i z_{t+1})}{C_{t+1}}<\infty.         \tag{7}
\]

**All-one case.** Here
\(z_t=-1+(3/2)^t(z+1)\). In (4) the right side equals
\((2/3)^t\rho_t(-1)\). We also have
\(\mathbb E H(2z_t)=\rho_t(-2)=O(1)\), since
\(-2\to-1\to-1\) is nonperiodic at \(-2\), by §5 of the
trace note. Markov and Borel–Cantelli give
\(1+H(2z_t)=o(t^{1+\epsilon})\) almost surely for every
\(\epsilon>0\), taking a countable sequence of exponents.

Here is an elementary bound \(\rho_n(-1)\ll(3/2)^n\). Decode
legal words stopped at the n-th reverse 1 from the negative odd
fixed point \(-1\) of the odd map. In forward order group them
by the first arrival d in odd steps. After that arrival the
factor is \((3/2)^{n-d}\). Before it the total weight is
\(O(1+d)\). Indeed the negative first-hit sources x are
distinct at fixed d, the segments to \(-1\) are simple, and
the weight is at most \(C/|x|\) by the argument of (14) in
the trace note with \(q=1\). For \(|x|\le e^{C_1d}\) sum the
harmonic series. For larger \(|x|\), a word of length t satisfies
\(|x|+1\le2^{t+1}\), so the total weight is bounded by
\(3^d\Pr(G_1+\cdots+G_d\ge C_1d/\log2-1)\) for independent
fair geometric gaps. This is bounded for sufficiently large
\(C_1\). The case \(d=0\) is immediate. Summing over d gives
the desired estimate, establishing bounded ratio for this word.

## 3. The real lift

Choose a sufficiently large irrational R. Write
\[
    V_t=\frac13\sum_{l<t,\ e_l=1} C_l^{-1},\qquad
    r_t=C_t(R+V_t),\qquad v_t=(r_t,z_t).
\]
Thus \(r_0=R,\ r_{t+1}=F_{e_t}r_t\), and
\(V_\infty<\infty\) by (7). By (1), (6) and (7) we can
ensure \(R>V_\infty\) and
\[
       \sup_{w\ {\rm legal\ at}\ z_t}(\beta_w+A_w)<r_t/4
                      \qquad\text{for all }t\ge0.                  \tag{8}
\]
Let \(P_t\) consist of all inverse words from \(v_t\), including
the empty word, and set \(P=\bigcup_t P_t\). These sets are nested
since \(F_{e_t}v_t=v_{t+1}\). Every real height is
\((r_t-\beta_w)/A_w>1\) by (8).

Distinct words at a fixed \(v_t\) have distinct real preimages
and distinct trit preimages. Equality in either coordinate would
identify the two rational affine maps, by irrationality.
The equal slopes give equal lengths and equal grades by unique
factorization; the intercepts then identify the words by the
offset argument of [the spectrum note](TRIT_SPECTRUM.md).
Comparisons at different times reduce to one larger time by
prefixing the appropriate spine segment. This proves both
injectivities, as well as the uniqueness
of the chosen forward edge. Indeed if \(F_i v\) belongs to P,
express both points from a common spine vertex and concatenate
the i edge. The word for v then determines i. All legal inverse
edges are present by construction. Forward iteration reaches the
spine and goes to infinity by (7).

To obtain the count, (3) gives a limiting density for each
\(P_t\), positive at least for \(t\ge1\) since \(z_t\) is a
unit then. The added part \(P_{t+1}\setminus P_t\) consists of
\(v_{t+1}\) and the entire inverse tree of each
\(I_i v_{t+1}\), \(i\in J_t\). Up to real height X it has size at most
\[
          \frac{C X}{r_{t+1}}
                     \left(1+\sum_{i\in J_t}(1+H(I_i z_{t+1}))\right)
\]
by (2) and (8), including the single vertex. Indeed an inverse
word from a sibling must have multiplier at least
\(3 r_{t+1}/(4\lambda_i X)\). These normalized upper bounds
are summable by (7). Thus the density of the union exists
and is finite and positive. It is \(O_z(1/R)\) at fixed word,
by including \(P_0\) in the same estimate.

## 4. Exact finite measures for all powers

For \(v=F_w^{-1}(v_t)\) the product of the ordinary corrections
through \(v_t\) is \(A_w r(v)/r_t\), directly from the affine
gains. From \(v_t\) along the spine the infinite product is
\((R+V_t)/(R+V_\infty)\). Hence
\[
                       U(v)=\frac{r_t-\beta_w}{C_t(R+V_\infty)},
\]
at least \(3/8\) by (8). If i is the chosen
forward bit and \(y=F_i v\), then
\[
                       U(v)/r(v)=\lambda_i U(y)/r(y).
\]
The counting estimate implies summability of the s-th powers
for each \(s>1\). Reindex by the unique forward edge, using all
legal inverse edges at each target, to prove the fixed measure
identity. Each trit reached by an inverse word has finite H by
(5), (6) and positivity. The odd-step claim follows by restricting
to points whose chosen next bit is 1. Every positive-length
inverse gap word from such a point uses bits \(0^{g-1}1\)
in the outer-first convention, and each point in the restriction
has a next visit to the restriction. The s-th power of its
multiplier is \((3\cdot2^{-g})^s\).

## 5. Necessity and the remaining diagonal condition

Conversely, suppose such a P exists with the given itinerary.
Write \(v_t=(r_t,z_t)\) for that path. For every legal w at
\(z_t\), the preimage lies in P, so \(\beta_w+A_w\le r_t\).
Preimages for distinct words are distinct, by unique forward
choice and absence of cycles. Hence the count at \(3r_t\) in
(3) is bounded by the count for P, since increasing the terminal
height from \(r_t\) to \(3r_t\) only increases every initial
height. Equation (3) applies since H is finite. It gives
\[
               d\ge \nu^{-1}\int\frac{d\mathcal F^{z_t}(v)}{3r_t-v}
                        \ge \frac{H(z_t)}{3\nu r_t}.
\]
The product lower bound gives \(r_t\le C_t r_0/U(v_0)\).
At every odd site use \(\rho_{j_t}(z_t)\ll H(z_t)\) from
the trace note for units, keeping t zero separately, to deduce
the required bounded ratio.

The construction keeps the two coordinate projections separate.
Its real heights are irrational, and the binary decision is a
mark supplied by the graph. Neither equality with a positive
integer nor the arithmetic parity rule follows from the stated
operator and counting properties.
