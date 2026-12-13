# Isolating the integer resonance by following the trit shift through time

**PROPOSED written theorems.** At a given time and grade, impose both a
ternary congruence on the endpoint and a short real interval on the
decoded input. Allow a new word at every date, with no compatibility
between the letters. Only the grade clock has to be consistent.

* Infinitely many individual hits are possible on a set of shifts
  of ternary Hausdorff dimension \(H_2(\log_3 2)=0.949955\ldots\).
  Equation (4) gives the spectrum at prescribed slopes.
* Hits with upper time density one restrict the shift to a set of
  **Hausdorff dimension zero**, even after taking the union over
  all clocks.
* Hits on all sufficiently late dates force a **nonpositive dyadic
  shift and an escaping ordinary integer**. The same conclusion
  follows from arbitrarily long runs at a rational shift, or runs
  of length proportional to their starting dates at a shift
  algebraic over the rationals in \(\mathbb Z_3\).

This removes most translations from consideration. The shift zero
remains **OPEN**. At zero the test detects exactly the ordinary
trajectory, with no averaging over inputs. In particular the
metric bounds do not prove the upper estimate needed in
[DYADIC_CROSSINGS](DYADIC_CROSSINGS.md). Additional bounded cycles
are allowed throughout.

## 1. The finite test and the statements

Fix an integer \(a\ge1\). The shortcut is \(T x=(3^e x+e)/2\)
on positive integers with \(e=x\bmod 2\). Use \(Q_t(x)\) for its
number of odd departures in t steps. For a chronological word w
of t arbitrary bits with d ones, write
\[
  F_w(v)=A v+B_w=\frac{3^d v+I_w}{2^t},\qquad A=3^d/2^t,
\]
composing the affine maps indicated by the bits. Call \((t,d)\)
a **hit** at \(z\in\mathbb Z_3\) if \(0\le d\le t\), \(A\ge1\)
and there are such a word and an integer \(y\ge1\) with
\[
  B_w-y\equiv z\pmod {3^d},\qquad
              a\le (y-B_w)/A<a+1/3.                             \tag{1}
\]
The congruence uses the inverse of two. The orientation is chosen
so that the cleared excess over a is the least nonnegative residue
\[
  r_t=2^t y-I_w-3^d a=[-2^t z]_{3^d},\qquad
                          0\le 3r_t<3^d.                         \tag{2}
\]
At fixed \(t,d,z\) there is at most one witness \((w,y)\). We
prove this and a stronger restriction below.

A clock has \(d_0=0\), \(d_{t+1}-d_t\in\{0,1\}\).
Write hit dates for \(t\ge1\) at which (1) holds with \(d=d_t\).
Intervals of consecutive integers include both ends.
The following conclusions allow the clock to be chosen after z.

**Persistence.** Each of the following conditions implies that
\(z=-K\) with \(K\ge0\) dyadic and that the orbit of a tends to
infinity.

1. All sufficiently late dates are hits.
2. The shift is rational and the clock has arbitrarily long runs
   of hits.
3. The shift is algebraic and there are runs \([l,u]\) of hits
   with \(l\to\infty\), \(u-l\ge c l\) for some fixed \(c>0\).

Conversely, if a escapes, then **every nonpositive integer shift**
has hits on all sufficiently late dates with the actual clock
\(d_t=Q_t(a)\). We do not claim that all nonintegral dyadic shifts
then work. The implication in condition 3 for irrational algebraic
shifts uses the classical rational S-adic Subspace Theorem. The
other statements need no Diophantine approximation input.

**Time density.** In the ternary metric a depth-D residue cylinder
has diameter \(3^{-D}\). Then
\[
 \boxed{\displaystyle
  \dim_H\left\{z:\ \exists(d_t),\
   \limsup_{N\to\infty}
      \frac{\#\{1\le t\le N:t\text{ is a hit}\}}N=1\right\}=0 .} \tag{3}
\]
We use dimension zero for the empty set.

**Sporadic hits.** Write \(\gamma=\log_2 3\),
\(\alpha=1/\gamma\) and use binary entropy \(H_2\), including its
continuous endpoint values. For \(p\in[\alpha,1]\), consider
shifts admitting hits at \(t_i\to\infty\), \(d_{t_i}/t_i\to p\)
on some clock. The Hausdorff dimension of this set is
\[
 \boxed{\displaystyle
        s(p)=\frac{H_2(p)+\gamma p-1}{\gamma p}.}                 \tag{4}
\]
Allowing arbitrary infinitely many hits gives dimension
\(s(\alpha)=H_2(\alpha)\). The lower bound in (4) can in fact
use one clock for the entire constructed set, with \(A\to\infty\)
at the selected dates. It does not put any particular rational
shift in that set.

For context see [the earlier dimension theorem for exceptional integer translates](https://github.com/GettysburgResearch/collatz/blob/d047ed354be36b04cd7fc6d9b22b111106248d26/research/critical-orbit-mellin/SHIFT_ESCAPE_DIMENSION.md)
and [the dimension of expanding inverse prefixes at a fixed target](https://github.com/GettysburgResearch/collatz/blob/ca59d1801ec29f73c86c17d1f2a8e0a25087a1a1/research/astra-open-range-20261130/explorer_c/DIMENSION_OF_TERNARY_EXPANDING_PREFIXES.md).
Both already give the entropy value at the endpoint, in their
respective settings. The aperture in (1) confines the **decoded
real source** to the same short interval throughout. It imposes a
carry relation across dates. At a fixed expanding slope the number
of endpoint choices contributes the extra \(\gamma p-1\) in (4).

## 2. Two finite constraints

For fixed t and d, the intercepts \(I_w\bmod2^t\) distinguish
the words. Indeed, writing \(w=e v\) with the first bit e gives
\[
                    I_w=2I_v+3^{d-e}e.
\]
Its parity fixes e. Subtract, divide by two and continue with
the known grade \(d-e\). It follows from (2) that the witness
is unique. The same uniqueness holds on **any** half-open
decoded interval of length at most one. In that case the
cleared input \(2^t y-I_w\) is fixed modulo \(3^d\) and belongs
to a half-open real interval of length at most \(3^d\). This
also allows intervals with negative endpoints.

At a hit, if \(2^k\mid r_t\) for \(0\le k\le t\), the first
k letters are the ordinary letters of a. To see this, reduce
\(2^t y=3^d a+r_t+I_w\) modulo two for \(k>0\). The forced
bit is \(e=a\bmod2\). The next equation after division has
input \(Ta\), grade \(d-e\), excess \(r_t/2\), and tail word v.
In particular
\[
                    Q_k(a)\le d\le Q_k(a)+t-k .                 \tag{5}
\]

For adjacent hit dates on any clock,
\(r_{t+1}\equiv2r_t\bmod 3^{d_t}\). Both sides lie in
\([0,3^{d_t})\) because \(d_{t+1}\le d_t+1\) and (2) holds.
Thus a whole run has
\[
                  r_u=2^{u-l}r_l\qquad([l,u]\text{ hits}).        \tag{6}
\]
In particular, knowing z modulo \(3^{d_l}\) and just the **two
endpoint grades** determines z modulo \(3^{d_u}\) on this run,
since \(-2^u z\equiv2^{u-l}r_l\bmod3^{d_u}\). The intermediate
grades need not be supplied.

## 3. Persistent hits

If a run begins at l and never stops, \(d_t\ge\alpha t\) on
the run. By (6), \(2^l z=-r_l\) in \(\mathbb Z_3\). In this
case \(K=r_l/2^l\) is nonnegative dyadic. Equation (5) at
\(k=t-l\) gives
\[
          3^{Q_{t-l}(a)}2^{-(t-l)}
                  \ge (2/3)^l\,3^{d_t}2^{-t}\ge (2/3)^l .
\]
A bounded positive trajectory is eventually a cycle, and
the multiplier of a lap is strictly less than one. Indeed a
positive cycle contains an odd departure, hence its affine
intercept is positive. Its iterated multipliers tend to zero,
contradicting this bound. An unbounded trajectory never repeats,
so it tends to infinity.

For a rational \(z=m/n\) take \(n>0\), \(3\nmid n\). At any
hit the integer
\[
        L_t=\frac{n r_t+2^t m}{3^{d_t}}
                 \quad\text{satisfies}\quad |L_t|\le n/3+|m|.
\]
On a run \(3^{d_{t+1}-d_t}L_{t+1}=2L_t\) by (6).
If nonzero its two-adic valuation rises by one at each step.
Thus every run longer than \(1+\log_2(n+|m|)\) has \(L_t=0\)
throughout. Arbitrarily long runs force \(z=-K\) with
\(K\ge0\) dyadic. Fix h with \(2^h K\) integral. At the
late ends t of those runs, \(r_t=2^t K\), and (5) with
\(k=t-h\) gives the same multiplier bound with h in place of l.
This proves the second assertion.

Let z now be algebraic irrational in \(\mathbb Z_3\). On a
run \([l,u]\) the nonzero integer vector \((r_l,2^l)\)
satisfies
\[
  |r_l+2^l z|_3\le3^{-d_u},\qquad
                 r_l\,3^{-d_u}<2^{-(u-l)}/3.                    \tag{7}
\]
Here use (6) and the fact that two is a ternary unit.
Apply the S-adic Subspace Theorem with the coordinate forms
at infinity and at two, and \(X+zY,Y\) at three. All pairs
are independent at their place. The product of the six form
values in the normalized local absolute values is at most
\(r_l\,3^{-d_u}\). If \(u-l\ge c l\), this is at most
\(H^{-c\log_3 2}\) with \(H=\max(r_l,2^l)\le3^l\).
One may halve the exponent to get a strict inequality and use
primitive vectors, since a common factor is a power of two and
removing it preserves the product. Finitely many proper rational
subspaces contain the resulting vectors. On any line occurring
infinitely often, \(r_l/2^l\) would be a constant rational and
(7) would force z to be its negative. This proves assertion 3.

For the converse we recall the elementary simple-path bound in
[PR 230, SIMPLE](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/SIMPLE.md).
A finite simple segment has \(O(X^{H_2(\alpha)})\) states up
to X. Briefly, put \(t=\lfloor\log_2 X\rfloor\). Apart from
the final t dates and \(O(2^{tH_2(\alpha)})\) exceptions by
binary parity classes, a visit at height at most X has next
t-step grade \(\le\alpha t-2\). Its state at the common offset
t is at most \(X/9+(3/2)^t\le X/2\) for large X. The exceptions
use at most two integers per word in \([1,X]\). Iteration
over halved X proves the estimate. Thus an escape has finite
reciprocal sum, and
\[
  A_t=3^{Q_t(a)}2^{-t}=\frac{T^t a}{a}
       \prod_{\substack{j<t\\T^j a\ {\rm odd}}}
                         \frac{3T^j a}{3T^j a+1}\longrightarrow\infty.
\]
For any integer \(K\ge0\) take the actual word from a and
\(y=T^t a+K\). In (1) the decoded real source is \(a+K/A_t\)
and the shift is \(-K\bmod3^{d_t}\). This gives the claimed
hits at all large dates.

## 4. Covering the set of shifts with few misses

For a date range \([1,N]\), prescribe b missing dates and let
the remaining dates form m runs \([l_j,u_j]\). We have
\(m\le b+1\). The ordered endpoint grades have at most
\(\binom{N+2m}{2m}\) choices by counting weakly increasing
lists. Given these data and the previous trits, a run leaves
no further choice through its last grade by (6). Up to the
final hit grade D, the number of unrestricted trits is at most
\[
      d_{l_1}+\sum_{j>1}(d_{l_j}-d_{u_{j-1}})
      \le l_1+\sum_{j>1}(l_j-u_{j-1})\le b+m .
\]
Also \(D\ge\alpha(N-b)\) since the last hit is no earlier
than \(N-b\).

For \(0<\delta<1/2\), the shifts having a clock with at most
\(\delta N\) misses are covered by
\[
   \sum_{b\le\delta N}
      \binom Nb\binom{N+2b+2}{2b+2}3^{2b+1}
            \le \exp\!\big(O(\delta\log(1/\delta))N+o_\delta(N)\big)
\]
cylinders of diameter at most \(3^{-\alpha(1-\delta)N}\).
For any \(s>0\) choose \(\delta\) sufficiently small. The sum
over N of the s-powers of these diameters, with multiplicity,
then converges. This proves (3). The argument even permits
a separate clock for each chosen N.

## 5. The exact dimension for infinitely many hits

At a fixed \(t,d\), each word has at most \(1+A/3\) endpoint
choices in (1). A hit fixes a depth-d cylinder. With
\(p'=d/t\ge\alpha\), the number of cylinders is thus at most
\[
       2\binom td A\le 2\cdot 3^{d s(p')}.
\]
Sum the powers of the diameters over all t and d with \(p'\)
in a small neighborhood of p and then shrink that neighborhood.
This proves the upper bound by continuity. Also s is decreasing
on \([\alpha,1]\), since the derivative of
\((1-H_2(p))/p\) is \((-\log_2(1-p)-1)/p^2\) in the interior.
This gives the upper bound for arbitrary infinitely many hits.

### Uniform counts inside one block construction

Choose \(1\le k\le n\) with \(b=3^k/2^n>1\). Use the
\(L=\binom nk\) words of length n and grade k as an alphabet.
A string of J letters has grade \(D=kJ\), slope \(A=b^J\)
and
\[
              s_0=\log_3(L b)/k .
\]
Consider the depth-D residues z from **all** such strings and
all y in (1). Distinct pairs give distinct residues by §2.
For any prescribed prefix of q trits with \(0\le q\le D\),
the number of residues in that cylinder lies between
\[
 L^J\left\lfloor\frac{A}{3\cdot3^q}\right\rfloor
 \quad\text{and}\quad
 L^J\left\lceil\frac{A}{3\cdot3^q}\right\rceil .                 \tag{8}
\]
Indeed, for each word y ranges in a half-open interval of
length \(A/3\) and one progression modulo \(3^q\).

A second upper bound, uniform in J and q, is
\[
                        C_{n,k,a}(L b)^J3^{-s_0 q}.              \tag{9}
\]
To prove it let \(h=\lfloor q/k\rfloor\). The normalized marks
\(B_w/b^j\) of all j-block strings are bounded by a constant
depending only on the alphabet. This follows by summing the
single-letter intercepts against \(b^{-1},b^{-2},\ldots\).
Consequently \(0<y\le C A\). On the last h blocks the inverse
real input \((y-B_{\rm tail})/b^h\) ranges in
\([-C',C' b^{J-h}]\). Its pair consisting of the suffix word
and y must satisfy the given shift modulo \(3^{kh}\), since
the earlier part of the intercept vanishes modulo that power.
By the length-one uniqueness in §2, there are
\(O_{n,k,a}(b^{J-h})\) such pairs. Each admits at most
\(L^{J-h}\) earlier strings. This proves (9), absorbing one
alphabet factor for the rounded h.

### Nesting the cylinders

Choose alphabets \((n_i,k_i)\) with \(k_i/n_i\to p\) from
the allowed range and \(s_{0,i}\to s(p)\). Take \(n_i\to\infty\)
and apply Stirling's formula, using \(k_i=\lceil\alpha n_i\rceil\)
at \(p=\alpha\). At \(p=1\) one may use the same single-letter
alphabet \(n_i=k_i=1\) each time. At stage i choose the
repetition count \(J_i\) so large that, writing \(P=D_{i-1}\)
with \(D_0=0\),
\[
       \log_3 A_i\ \ge\
               i^2(1+P+\log_3(2+C_{n_i,k_i,a}))+3 .              \tag{10}
\]
Also require the dates \(n_iJ_i\), the grades \(D_i=k_iJ_i\)
and their differences to be nondecreasing, with dates strictly
increasing. This is possible by increasing \(J_i\), using
\(k_i<n_i\) throughout for \(p<1\). The prescribed dates and
grades then fit a single clock.

In each surviving parent of depth P retain all stage-i cylinders
that it contains. We impose fresh words at each stage. By (8)
and (10), each parent has at least
\(c(L_i b_i)^{J_i}3^{-P}\) children with an absolute \(c>0\).
Assign equal conditional mass to the children of each parent.
For \(P\le q\le D_i\) the conditional mass in any depth-q
subcylinder has the bounds
\[
 \begin{cases}
   C\,3^{P-q}, & q\le\log_3 A_i,\\
   C\,C_{n_i,k_i,a}\,3^{P-s_{0,i}q}, & q\ge\log_3 A_i,
 \end{cases}
\]
by (8) and (9), with absolute C. Fix \(0<s'<s''<s(p)\).
By (10) the second bound is at most
\(3^{-s''(q-P)}\) for all sufficiently large i. The first
is at most \(C3^{-s''(q-P)}\). Multiplying through the parents
gives a bound \(C_0 C^i 3^{-s'' q}\). Since \(D_{i-1}/i\to\infty\),
this is \(O(3^{-s' q})\). The mass distribution principle
proves dimension at least \(s'\), and then (4) follows.
The sparse dates in this construction can be extremely far
apart. They do not give the runs in §3.

## 6. Finite verification and remaining question

[ShiftedWords.lean](ShiftedWords.lean) checks uniqueness for the
cleared input, the adjacent carry, iteration, (5) and the combined
run bound with arbitrary lengths in Lean 4.36 Std. All five
audited statements use only the standard axioms. Run
[check_shifted_words.py](check_shifted_words.py) with
\(\texttt{python -OB check_shifted_words.py}\) for 26,741
witnesses, 3,212 adjacent pairs, 84,692 anchor tests, 29,830
block cylinder counts and 72,071 rational links.
The asymptotic arguments and the Subspace Theorem application
remain written mathematics.

A useful open endpoint of this argument is to show that a fixed
ordinary anchor cannot supply arbitrarily long runs at a fixed
rational shift. At shift zero the residue \(r_t\) in (2) vanishes
identically, so (6) imposes no new restriction. The number of
shifts or words in any single-scale estimate does not control this
exact resonance.
