# A remainder and one bit detect every escaping trajectory

**PROPOSED written theorem.** Take \(d\ge1\), put \(m=128d\), and
choose independent fair bits \(w_0,\ldots,w_{m-1}\). Form the integer
\[
 B=\sum_{i=0}^{m-1} w_i 2^i 3^{w_{i+1}+\cdots+w_{m-1}},\qquad
 J_m=\lfloor B/2^m\rfloor,\qquad C_m=B\bmod 2^m .
\]
For the usual positive odd Collatz map U put
\[
   A=\sum_{\substack{x>0\ {\rm odd}\\ U^j x\to\infty}} f(x),
\]
where f is the [stationary real density](../arithmetic/DENSITY.md).
We propose
\[
 \boxed{\quad
      3^d\Pr\{J_m\text{ odd},\quad 3^d\mid C_m\}
                   \longrightarrow A .\quad}                       \tag{1}
\]
Thus the limit exists and belongs to \([0,1/2]\). It vanishes exactly
when every positive orbit eventually cycles. A **single** escaping
odd start x forces a lower bound \(\gg x^{-2}\) for this limit.
The test uses only bit m of B, numbering from zero, and divisibility
of the low m bits. The real window at the integer grid has fixed
width one. Cycles, including any additional cycles, contribute zero.

There is also a long interval of translations on which the same
limit applies. For nonnegative integers a replace the test by
\[
 T_{d,a}=3^d\Pr\{J_m>a,\quad J_m-a\text{ odd},\quad
                             3^d\mid C_m+2^m a\}.                  \tag{2}
\]
Use \(\theta=\log_3 2\) and
\(\beta=-\theta\log_2\theta-(1-\theta)\log_2(1-\theta)\).
For \(L_N\ge1\) such that
\[
             \frac{L_N^\beta}{\sqrt{\log(2+L_N)}}=o(N)
\]
we have
\[
    \sup_{b\ge0}\frac1N \sum_{d=b+1}^{b+N}
             \max_{0\le a\le L_N}|T_{d,a}-A|\longrightarrow0 .    \tag{3}
\]
For example \(L_N=N^{1/\beta}\) is allowed, with \(1/\beta>1.05\).
The supremum is over integer b. In fact, for each \(\epsilon>0\),
the **total number of exceptional dates in the entire infinite
sequence** satisfies
\[
 \#\left\{d\ge1:\max_{0\le a\le L}|T_{d,a}-A|>\epsilon\right\}
       \ll_\epsilon \frac{(1+L)^\beta}{\sqrt{\log(2+L)}} .         \tag{4}
\]
We give a wider range of growth and tightness criteria in §5.

The stationary input and peeling are shared with
[the test at 1](../arithmetic/DIAGONAL.md). Here the real observation
is to the right of every positive odd integer. This orientation
gives a summable majorant independent of the observation width.
We do not show that the limit in (1) vanishes.

## 1. The positive real shifts

Use the joint stationary pair \((R,Z)\) on
\(\mathbb R\times\mathbb Z_3\) for the two simultaneous fair
branches \(v\mapsto v/2,(3v+1)/2\). For Borel
\(I\subseteq[0,\infty)\) put
\[
 E_d(I)=3^d\sum_{y>0\ {\rm odd}}
                  \Pr\{R-y\in I,\ Z\equiv y\pmod {3^d}\}.         \tag{5}
\]
When I has length greater than two, real windows can overlap.
This definition counts with multiplicity.

Write \(x_i=U^i x\), \(e(x)=v_2(3x+1)\),
\(U x=(3x+1)/2^{e(x)}\), and
\[
       S_d(x)=\sum_{i<d} e(x_i),\qquad
       \lambda_d(x)=2^{S_d(x)}/3^d .
\]
For every d the measure (5) has density
\[
                   h_d(u)=\sum_{x>0\ {\rm odd}}
                                    f(x+\lambda_d(x)u)\quad(u\ge0).
                                                                       \tag{6}
\]
Indeed the first d outer geometric gaps have probabilities
\(2^{-s}\), where s is the total number of bits. For a list with
offset K the coordinates are
\((K+3^dR')/2^s,(K+3^dZ')/2^s\) from an independent seed.
As in [Diagonal, §2](../arithmetic/DIAGONAL.md), for the stated
positive y the congruence requires and suffices that
\(2^s y-K=3^d x\) for a positive odd x. It selects exactly the
inverse paths from y to such x, so \(U^d x=y\) and \(S_d(x)=s\).
Each x occurs once over all y. The real seed at shift u has argument
\(x+2^s u/3^d\), and its Jacobian cancels the gap probability
and the factor in (5). All summands are nonnegative.

By the two-sided density estimate,
\[
   h_d(u)\asymp\sum_{x>0\ {\rm odd}} (x+\lambda_d(x)u)^{-2}
       \ll \frac1{1+(2/3)^d u},                                   \tag{7}
\]
since \(S_d(x)\ge d\). In particular (6) is bounded by an absolute
constant and omitting \(x>K\) costs \(O(1/K)\), uniformly in u and d.
At zero \(h_d(0)=\sum_{x>0\ {\rm odd}} f(x)=1/2\) by
[Diagonal, (4)](../arithmetic/DIAGONAL.md).

## 2. Limit on bounded windows

Exactly
\[
       \lambda_d(x)=\frac{x}{x_d}
                    \prod_{i<d}\left(1+\frac1{3x_i}\right).        \tag{8}
\]
For an escape the product is bounded, by the
[reciprocal estimate](../arithmetic/OCCUPATION.md)
on the simple shortcut trajectory containing these states. Thus
\(\lambda_d(x)\asymp x/x_d\to0\), with absolute comparison
constants. On an eventually cyclic trajectory the product diverges
and \(x_d\) remains bounded, so \(\lambda_d(x)\to\infty\).
These two cases exhaust the positive odd trajectories.

For each fixed \(u>0\), continuity at the positive integers and
the decay of f give
\[
                         h_d(u)\longrightarrow A .                 \tag{9}
\]
This convergence is uniform on every compact subset of
\((0,\infty)\), by the same argument for each x and the uniform
tail in (7). It also holds in \(L^1\) on bounded intervals including
the endpoint zero, by bounded convergence. In particular
\[
 3^d\Pr\{\lfloor R\rfloor\text{ odd},
                     \ Z\equiv\lfloor R\rfloor\pmod{3^d}\}
                 = E_d([0,1))\longrightarrow A.                     \tag{10}
\]
Only positive odd integers occur here. For every nonnegative integer
a, \(E_d([a,a+1))\) is the same normalized probability with
\(\lfloor R\rfloor-a\) required to be positive odd and used in
the congruence.

## 3. Uniform removal of the stationary seed

Use the m-bit stationary expansion
\[
       (R,Z)=((B+3^qR')/2^m,(B+3^qZ')/2^m),\qquad q=\sum_iw_i .
\]
If \(q\ge d\), the ternary residue here is \(2^{-m}B\bmod 3^d\).
The omitted probability where \(q<d\) is at most
\(2^d(3/4)^m\) by the expectation of \(2^{-q}\).
Put \(\eta=3^{-2d}\). The probability of a real perturbation
greater than \(\eta\) is at most
\[
      \eta^{-1/2}\mathbb E\sqrt{R'}\,
           \left(\frac{1+\sqrt3}{2\sqrt2}\right)^m
                   \ll 3^{-2d},
\]
by independence, the tail of f and
\(((1+\sqrt3)/(2\sqrt2))^{128}<3^{-3}\).
If the perturbation is smaller but the floor changes, R is
within \(\eta\) of some integer. This costs \(O(\eta)\) by
the same bound on f summed over unit intervals.

The floor of \(B/2^m\) is \(J_m\). When \(J_m=y+a\), the ternary
test \(B\equiv2^m y\pmod{3^d}\) is exactly the divisibility in (2).
Thus
\[
                     T_{d,a}=E_d([a,a+1))+O(3^{-d})                \tag{11}
\]
uniformly in a. The choice \(a=0\) proves (1).

## 4. Number of exceptional dates

Here is an elementary occupation bound with the entropy exponent.
For any escaping shortcut trajectory let D(Y) count **all** dates
with state at most Y. Then
\[
                  D(Y)\ll Y^\beta/\sqrt{\log(2+Y)}\qquad(Y\ge1).
                                                                      \tag{12}
\]
This is an instance of the general occupation method used in
[Occupation](../arithmetic/OCCUPATION.md). For large Y take
\(k=\lfloor\log_2Y\rfloor\). At a counted date let q be the
number of ones over the next k shortcut steps. If
\(q\le\theta k-2\), the endpoint after k steps is at most
\[
           \frac{3^qY+3^k}{2^k}\le\frac Y2 .
\]
Here \(3^k\) bounds the carry by using all ones.
Such dates inject into the dates counted by \(D(Y/2)\).
For larger q, the count is bounded by twice the number of parity
words of weight greater than \(\theta k-2\), since there are at most
two representatives of any binary residue up to Y, the trajectories
are simple, and the k-bit parity map is bijective on residues modulo
\(2^k\). The binary tail is \(O(2^{\beta k}/\sqrt k)\), by Stirling
at the smallest such weight and a geometric majorant for the rest
since \(\theta>1/2\). Iterating this inequality for D proves (12).
Indeed the first half of the scales sum geometrically with the
same order of logarithm and the later terms are \(O(Y^{\beta/2})\).

To prove (4), first truncate (6) at K depending only on the
required accuracy, using (7). For each retained eventually cyclic x,
the integral over \([a,a+1)\) is at most \(1/\lambda_d(x)\)
since f has integral one. Hence these finitely many x cost only
a bounded number of exceptional dates uniformly over a.
For each retained escaping x, continuity at x and (8) ensure that
\[
         \sup_{0\le u\le L+1}|f(x+\lambda_d(x)u)-f(x)|
\]
is as small as needed whenever \(x_d>C_{K,\epsilon}(L+1)\).
The number of remaining dates is bounded by (12), since odd-clock
dates form a subsequence of the shortcut dates. Using (11) proves
(4). Uniform boundedness from (7) and (11) gives (3).

## 5. Growth thresholds

For **any** sequence of nonnegative integer shifts \(a_d\),
\[
      T_{d,a_d}\to0
      \quad\Longleftrightarrow\quad
      U^d x=o(1+a_d)\ \text{for every escaping odd x}.              \tag{13}
\]
In fact each cyclic source contributes an integral tending to zero
uniformly in the shift. For fixed escaping x use (7) and (8).
Its integral tends to zero precisely when
\(a_d/x_d\to\infty\). Otherwise it is bounded below by a
positive constant along a subsequence. The summable majorant and
(11) give (13). This includes the exponential threshold
\[
  \inf\{r>0:T_{d,\lfloor e^{rd}\rfloor}\to0\}
       =\sup_x\limsup_{d\to\infty} d^{-1}\ln U^d x ,
\]
where the supremum may include all positive odd starts.

A uniform tightness formulation uses the supremum norm in the
translation variable. For every fixed d, \(T_{d,a}\) eventually
vanishes as a increases. As d increases, \(T_{d,a}\to A\) at
every fixed a. Therefore
\[
  \lim_{K\to\infty}\sup_{d\ge1}\sup_{a\ge K}T_{d,a}=0
                \quad\Longleftrightarrow\quad A=0.                 \tag{14}
\]
For sufficiency of \(A=0\), use the cyclic-source integral bound
for finitely many x, the uniform tail and (11) for large d. Then
handle the finitely many smaller d. Necessity follows by fixing a
and sending d to infinity. Tightness here asks for decay of each
translated cell uniformly and imposes no summability in a.

### Verification boundary

[Lean 4.36.0](Pointwise63Plateau.lean) checks the translated and
untranslated remainder tests and the small-count endpoint inequality
with denominators cleared. The affine inverse-path calculation uses
[Diagonal](../arithmetic/DIAGONAL.md). The density, probability
limits, occupancy summation and growth assertions are written
mathematics.
