# How long can a polynomial family stay near its starting height?

**Proposed written theorem.** Use the positive shortcut map
\(T(x)=(3^e x+e)/2,\ e=x\bmod2\). Write \(\gamma=\log_2 3\),
\(\alpha=1/\gamma\), and \(L=\log_2 M\). Here M is the number of
integer parameters, **not** a bound on the initial states. All logs
are binary.

## 1. A sharp duration bound

Fix a degree bound d, an index \(1\le r\le d\), and positive constants
\(\eta,B,U,\epsilon\). For some \(\delta,\sigma>0\) and all sufficiently
large M take **any real polynomial**
\[
          P(v)=\sum_{j=0}^d a_j v^j,\qquad
                  M^\eta\le |a_r| M^r\le M^B .                     \tag{1}
\]
Choose the polynomial anew at every M. The other coefficients, even
the ones above r, are unrestricted. For at most \(O(M^{1-\sigma})\)
integers \(1\le v\le M\) does there exist a positive integer start x
with all of the following properties:
\[
 \begin{split}
    &|x-P(v)|\le M^\delta,\qquad x\ge M^\eta,\\
    &T^i x\ge x M^{-\delta}\qquad(0\le i\le\lfloor U L\rfloor),\\
    &\#\{0\le i\le\lfloor U L\rfloor:T^i x\le x M^\delta\}
                           \ \ge\ (B-r+\epsilon)L.                 \tag{2}
 \end{split}
\]
For this version assume \(B\ge r\). If \(B<r\), the same conclusion
holds with \(\epsilon L\) in the last line. The exceptional parameters
count **existence** of an allowed start, so errors may be adversarial.
One can impose the upper and lower height test throughout the shorter
interval ending after \((\max(B-r,0)+\epsilon)L\) steps instead,
by taking that interval as the horizon. There is no assumption of
distinctness, either within a path or across parameters.

For instance no fourfold odd cycle with minimum \(s\ge M^\eta\)
can contain points near more than \(O(M^{1-\sigma})\) positions of
a real arithmetic progression of length M and step in
\([1,M^{B-1}]\). Take \(U>B\). All intermediate shortcut values
in the lap lie between s and \(6s+1\), and the lap can be repeated.
The same bound holds for the union of all cycles satisfying those
bounds, with different minima allowed. There is no dependence on
the absolute location of the progression. Compare the residue
estimates relative to **path length** in
[PR 232, Superlog](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/SUPERLOG.md)
and the laws for **fixed** polynomial families in
[PR 230](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/POLYNOMIAL.md)
and [PR 233](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/BRANCHES.md).

For \(B>r\) the threshold \(B-r\) in the flat case is sharp.
Set \(k=\lfloor (B-r)L\rfloor\) and take a parity word of length k
with partial odd counts \(\lfloor\alpha i\rfloor\).
There is an integer c with that word, determined modulo \(2^k\).
Indeed the two lifts after i positions have iterates differing by
an odd number at i, giving both next parities. Take
\(P(v)=c+2^k v^r\) and increase c by a large multiple of \(2^k\)
to meet the lower height requirement. Every parameter has that
same parity word. The homogeneous multipliers are in \([1/3,1]\)
through time k and the accumulated affine errors are \(O(k)\).
All these trajectories stay within constant factors of the start
through that time.

## 2. A restriction even at isolated returns

Here is the stronger result used in the proof. It also treats an
atypical clock while the states are descending. Suppose (1) holds
and on a sequence tending to infinity there are \(M^{1-o(1)}\)
parameters with starts \(x=x(v)\ge M^\eta\),
\(|x-P(v)|\le M^{o(1)}\). Let q(i) count odd departures in the first
i steps. Suppose uniformly across the selected parameters
\[
   \log_M(|a_r| M^r)\to\rho,\qquad
    \frac{\gamma q(\lfloor tL\rfloor)-\lfloor tL\rfloor}{L}
                  \longrightarrow f(t)\qquad(0\le t\le U),         \tag{3}
\]
with uniform convergence in time. No height or distinctness
condition is needed on the subsequent iterates for this version.
Thus f is Lipschitz, \(f(0)=0\), and the limiting odd-count clock
is \(g(t)=(f(t)+t)/\gamma\).

Call t a test time if
\[
     0\le t<U,\qquad f(t)=\min_{0\le u\le t} f(u),\qquad
                    \rho+f(t)>0,
\]
and there are arbitrarily small \(s>0\) with \(t+s\le U\) and
\(g(t+s)-g(t)\ne s/2\). This last condition rules out a whole
right neighborhood with exactly the fair-bit limiting slope.

For **every** finite increasing list of test times \(t_1<\cdots<t_J\),
\[
 \boxed{\qquad \rho+f(t_1)\ \ge\
         r+\sum_{j=2}^J\min\{r,t_j-t_{j-1}\} .\qquad}             \tag{4}
\]
In particular one anomalous new minimum requires
\(\rho+f(t)\ge r\). If \(0<\rho<r\), the entire profile up to the
first time \(f=-\rho\) is the fair-bit line
\(f(t)=(\gamma/2-1)t\). To see this, start at zero and extend the
initial line to its maximal endpoint. If the endpoint is below U
and still has \(\rho+f>0\), it is a running minimum and must itself
start a right neighborhood of the line. This contradicts maximality.

## 3. From a thin collection of parities to a rational approximation

Fix the list of test times. For a sufficiently small constant
\(\kappa>0\) choose one witnessing \(s_j\in(0,\kappa)\) at each time.
Write \(u_j=\lfloor t_j L\rfloor,\ n_j=\lfloor(t_j+s_j)L\rfloor-u_j\),
\(q_j=q(u_j)\), \(\lambda_j=3^{q_j}2^{-u_j}\).
Freeze all the \(q_j\) and the counts at the other ends of the
windows by pigeonholing. There are only polynomially many records
in L. There remain \(M^{1-o(1)}\) parameters.

At time \(u_j\), uniformly for this subfamily,
\[
                 T^{u_j}x=\lambda_j P(v)+O(M^{o(1)}).              \tag{5}
\]
In fact the multiplier from the start is at most \(M^{o(1)}\)
and so is the multiplier from any earlier time to \(u_j\), by
the running minimum condition and (3). The sum of \(O(L)\) affine
corrections and the propagated launch error have the stated bound.

Let \(Q_j=2^{n_j}\). The integer on the left of (5) modulo \(Q_j\)
has at most \(Q_j^{1-c_j}\) possibilities for some fixed \(c_j>0\).
The words in the window have limiting odd fraction
\((g(t_j+s_j)-g(t_j))/s_j\ne1/2\). Use the binary entropy bound for
the binomial and the bijection of parities with residues. The
constant \(c_j\) may be arbitrarily small, but it is fixed before M
tends to infinity. Hence the fractional parts
\(\lambda_j P(v)/Q_j\bmod1\) for the subfamily lie in the
\(M^{o(1)}/Q_j\) neighborhood of at most \(Q_j^{1-c_j}\) points.
Round them to multiples of \(1/Q_j\). At most \(Q_j^{1-c_j/2}\)
grid points are needed for large M. Some arc of length \(2/Q_j\)
therefore has empirical mass at least
\(M^{-s_j(1-c_j/2)-o(1)}\) among **all** M parameters.
A function equal to one on this arc and decreasing linearly to
zero over \(1/Q_j\) at either end has integral \(O(1/Q_j)\)
and Lipschitz norm \(O(Q_j)\). Consequently the full polynomial
sequence fails \(M^{-3s_j}\)-equidistribution for large M.

Apply the ordinary torus result
[Green–Tao, Proposition 4.3](https://arxiv.org/pdf/0709.3562#page=20).
It gives an integer multiplier of size at most \(M^{O_d(s_j)}\)
making the order l binomial coefficients of this polynomial,
for \(1\le l\le d\), within \(M^{-l+O_d(s_j)}\) of integers.
Multiplying by \(d!\) and converting to powers of v preserves
these bounds because only orders \(l\ge r\) contribute at order r.
Thus, with positive integers \(m_j\) and signed integers \(k_j\),
\[
    m_j\le M^{O_d(\kappa)},\qquad
        |m_j\lambda_j a_r-k_j|
                         \le M^{-r+O_d(\kappa)}.                 \tag{6}
\]
Here the numerator includes the factor \(Q_j\) removed from the
polynomial denominator. In particular none of the \(k_j\) vanishes
for sufficiently small \(\kappa\), since
\(\log_M|\lambda_j a_r|=\rho+f(t_j)-r+o(1)\).

One can now let \(\kappa\downarrow0\) along a diagonal sequence.
Alternatively choose a single sufficiently small \(\kappa\)
depending on the fixed list and a putative strict violation of
(4). We use the diagonal notation in what follows.

## 4. The cost of the gaps

Let \(Q=q_J,\ m=\prod_j m_j=M^{o(1)}\). Form the nonzero integers
\[
       Z_j=2^{u_j}3^{Q-q_j}\,\frac m{m_j}\, k_j .
\]
Equation (6) gives
\[
    Z_j=3^Q m a_r+O\left(3^Q M^{-r-f(t_j)+o(1)}\right),\qquad
        v_2(Z_j)\ge u_j,\qquad v_3(Z_j)\ge Q-q_j .              \tag{7}
\]
Their absolute values are at most \(M^{O(1)}\). In fact if all
successive gaps are strictly below r, the upper bound in (4)
on their sum follows just from integrality, as detailed in §6.
For arbitrary gaps we use the rational Subspace Theorem as in
[PR 234, Interior §4](https://github.com/GettysburgResearch/collatz/blob/121ac26146953d1d3e6df11487c3e6aad7766dea/research/integer-fibres-20261212/bands/INTERIOR.md).
The version needed here follows from
[Evertse–Ferretti §1.1](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2)
at \(\infty,2,3\). For fixed independent rational forms at each
place in k variables, integer vectors of size \(M^{O(1)}\) with
product of absolute values of the forms at most \(M^{-c}\),
for fixed \(c>0\), lie in finitely many proper rational subspaces.
In dimension one the product formula suffices.

Restrict to a rational subspace of smallest dimension k containing
infinitely many samples. No coordinate form on it vanishes. Take
a forward greedy basis E of coordinate forms in increasing order
and a backward greedy basis F in decreasing order. Identify the
vectors with their integral coordinates on E. At 3 use E and at
2 use F. At infinity keep the first member of E and subtract it
from each remaining member. These are fixed bases.

Since \(f(t_j)\) is nonincreasing down the list, the logarithm
to base M of the product at infinity is at most
\[
 k\gamma Q/L+\rho-rk-\sum_{j\in E,\ j>1} f(t_j)+o(1).
\]
At the finite places together the upper bound is
\[
      -k\gamma Q/L+\sum_{j\in E}\big(t_j+f(t_j)\big)
                              -\sum_{j\in F}t_j+o(1).
\]
At a cut just before j, the excess of F over E on the right is
the sum of the ranks of the suffix and the prefix minus k. It is
nonnegative, and at least one when \(j\notin E\), since that
nonzero coordinate belongs to both spans. Therefore
\[
       \sum_{j\in F}t_j-\sum_{j\in E}t_j
                         \ge\sum_{j\notin E}(t_j-t_{j-1}).
\]
In the combined upper bound the first basis element costs r,
and every other j costs either r or at least \(t_j-t_{j-1}\).
A strict violation of (4) would thus give a fixed negative exponent
and contradict minimality of the subspace by the theorem. This
proves (4). The sum of the capped gaps is also the length added
after the first interval when adjoining
\([t_j,t_j+r]\) in order. Isolated test times therefore matter
even when their Lebesgue measure is zero.

## 5. Passage to the finite assertion

Suppose (2) fails as a uniform estimate. By taking \(\delta,\sigma\)
tending to zero, we have a sequence with \(M^{1-o(1)}\) parameters,
choosing one admissible positive integer per parameter. Pass to a
subsequence on which \(\rho\) exists. The functions in (3) are
uniformly within \(O(1/L)\) of uniformly bounded 1-Lipschitz
interpolants. By compactness we can keep \(M^{1-o(1)}\) parameters
with a common limiting f. Indeed at each fixed accuracy there is
a finite net independent of M. Let the accuracy go to zero so
slowly that the net size is \(M^{o(1)}\), keep a largest cell and
pass to a convergent subsequence of the interpolants.

For every retained path all heights are at least \(M^{\eta-o(1)}\).
Its total correction to the log height over \(O(L)\) steps is
\(O(L M^{-\eta+o(1)})\). Hence \(f\ge0\), and the set \(\{f=0\}\)
has measure at least \(\max(B-r,0)+\epsilon\). For the measure
statement, the mesh intervals of length \(1/L\) at all counted
visits are eventually contained in \(\{f\le a\}\) for every fixed
\(a>0\), apart from the last truncated interval. Let \(a\downarrow0\).

Every zero of f before U is a test time, since the fair-bit line
starting there would be negative immediately to the right. For
\(B<r\), (4) precludes even one. Otherwise the zeros before U have
measure at most \(\rho-r\). Indeed for any finite subset the union
of its intervals \([t_j,t_j+r]\) has length at most \(\rho\) by
(4). On a compact subset of the zeros before U choose a finite
mesh from that subset containing its largest point. The union of
intervals extended to the left by the mesh accuracy covers the
subset and extends r beyond its largest point. The number of
components before extension is at most \(1+U/r\), so the extra
length tends to zero. Approximate the full set of zeros before U
by such compact subsets. This contradicts the lower bound and
proves the theorem.

## 6. The elementary last step for short gaps

When all successive gaps are strictly less than r, compare consecutive
approximations in (6). The integer
\[
       2^{u_j-u_{j-1}}m_{j-1}k_j
              -3^{q_j-q_{j-1}}m_j k_{j-1}                          \tag{8}
\]
is zero for large M. Indeed the main terms cancel and each error
is \(O(M^{t_j-t_{j-1}-r+o(1)})\), by the nonincrease of f.
Multiplying the rational identities from (8) gives
\[
      2^{u_J-u_1} m_1 k_J =3^{q_J-q_1}m_J k_1 .
\]
Thus \(m_J k_1\ne0\) is divisible by \(2^{u_J-u_1}\), proving
\(t_J-t_1\le\rho+f(t_1)-r\) by (6). For J equal to one use just
\(|k_1|\ge1\). In particular the sharp duration theorem for staying
in the band throughout needs no Subspace Theorem.

The result allows departures far above the launch height, and even
permanent escape with no later return. It does not establish
descent for individual inputs.

[Contacts.lean](Contacts.lean) checks the summation by parts for
the two greedy bases, the resulting bound by capped gaps on integer
time grids, and the chaining and divisibility after the integer
identities (8) are known. The approximation and limit arguments,
including the two outside theorems, are written mathematics.
