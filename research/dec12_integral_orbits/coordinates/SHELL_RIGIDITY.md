# Physical statistics of nearly maximal families in one grade

**Proposed written theorem.** Use [RIVAL_WINDOWS](RIVAL_WINDOWS.md)
for the height H, correction \(A(z)=H(z)-z\), grade minima
\(M_i\), costs \(T_i\), initial comparison costs \(G_i\),
constants \(b,\gamma,s_b\) and function f. Take
\(b<\gamma=\log_2 3\). Assume an escaping component of odd trit
units, or use the formal references of RIVAL_WINDOWS §6 with
the interpretation below. At grade zero the shell d has
\(H(z)=2^dM_0\).

We obtain an exponentially small exceptional count on the
initial portion of the paths ending near the cut specified
below. The theorem uses no randomness assumption on
the reference or on an ordinary escaping trajectory.

## Statement

Fix \(2\le a<\infty\) and put
\[
  r=\frac{a-\gamma}{a-b},\quad F=\frac{f(a)}{a-b},\quad
  N=\left\lfloor\frac d{a-b}\right\rfloor,\quad p=1/a .
\]
Use the same annulus as in RIVAL_WINDOWS (2),
\[
                2^{(r-\eta)d}\le A(z)\le 2^{(r+\eta)d}.            \tag{1}
\]
If \(a=\mu_b=(1-2^{-s_b})^{-1}\), then \(F=s_b\), and one
can also take the **entire shell**, with no condition (1).

Write \(z_i=S^i z,\ h_i=v_2(3z_i+1)\). The raw parity word
is the string formed by a one followed by \(h_i-1\) zeros for
each successive i. The following assertions hold to any fixed
positive accuracy, on **every** contiguous interval I of odd
indices in \([0,N)\) of length at least any prescribed positive
fraction of N.

* The mean gap is a. The frequencies of fixed finite gap patterns
  are those of independent geometric gaps
  \(\Pr(G=g)=p(1-p)^{g-1}\) for \(g\ge1\). The frequencies of
  fixed finite raw parity words over the corresponding raw
  interval are the independent Bernoulli-p frequencies.
* At odd dates \(i\in I\), test any fixed window of surrounding
  gaps, the residue of \(z_i\) modulo \(2^u3^v m\) for any
  fixed \(u,v\ge0,\ \gcd(m,6)=1\), and the fractional part
  of \(\log_2 z_i\) in a fixed arc. The joint frequencies are
  given by the following law. Take a two-sided sequence
  \((G_j)_{j\in\mathbb Z}\) of the independent geometric gaps.
  At the center use residues
  \[
  \begin{aligned}
    R_2&=-\sum_{l=0}^{u-1}3^{-l-1}2^{G_0+\cdots+G_{l-1}}
                                      \pmod {2^u},\\
    R_3&=\sum_{l=1}^{v}3^{l-1}2^{-(G_{-1}+\cdots+G_{-l})}
                                      \pmod {3^v}.
  \end{aligned}                                                   \tag{2}
  \]
  Empty sums in exponents are zero. The residue modulo m and
  the real phase are uniform, independent of each other and
  of the entire gap sequence. Formula (2) retains the dependence
  of the other two residues on the gaps.

Use any fixed finite collection of these tests. Omit windows
that extend outside the sampled interval. For some \(c>0\)
and all sufficiently small fixed \(\eta>0\), the number of
starts in (1) failing any of the requirements is at most
\[
                              2^{(F-c)d}                          \tag{3}
\]
for all sufficiently large d. In the whole-shell case the
number of starts outside any prescribed fixed positive width
in (1) also has a strict exponent loss.

For formal references a start means a first meeting of
excess d. The statistics refer to actual positive starts
under any common finite realization through all meetings
and tests. The exception estimate is uniform over that choice
of realization. The proof in §4 for full counts works also
at \(0<r<r_2=(2-\gamma)/(2-b)\), taking \(F=r,\ a=2\)
and \(N=\lfloor rd/(2-\gamma)\rfloor\) in the tests.
No assertion that the upper rate r is attained there is needed.

## 1. A rigidity lemma at one inverse target

Use physical-order lists of n gaps with total t reaching
one positive odd target, possibly depending on n.
Suppose \(t/n\to a>2\). Define
\[
     s=f'(a),\qquad \beta=a-f(a)/s,\qquad
           \max(1,\beta)<B<\gamma .
\]
Require every suffix of length l to have total at least
\(Bl\). If a family has at least
\(2^{nf(a)-o(n)}\) distinct lists, sample uniformly from it.
Then every limit of the expected empirical gap process on
the whole word is the independent geometric law of mean a.
This holds also upon restricting the empirical process to
any prescribed subinterval of length at least a fixed positive
fraction of n.

We give the details since the upper exponent alone leaves
room for deterministic portions of a word. Use the record
decomposition of
[LADDER §§1–3](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/LADDER.md)
at level B. Cut the walk \(T_i-Bi\) at each first later date
weakly reaching its current height. The final date is a
maximum by the suffix condition, so every piece completes.
In each piece all proper initial sums are at most B times
length. For a fixed terminal integer and piece cost there
are only \(O_B(1)\) possible lists. Indeed the affine offset
in RIVAL_WINDOWS (3) before the terminal term is bounded
by \([3(1-2^{B-\gamma})]^{-1}\), confining the source to
an interval of that length. A source fixes the whole piece.

Here and below entropy is in bits. Pass to a subsequence on
which the expected fraction of dates in pieces of length l
has a limit \(p_l\) for each l. Put
\(\lambda=\sum_l p_l\). Retain pieces of length at most
\(R_n\uparrow\infty\) slowly enough that their expected
fraction tends to \(\lambda\). Encode the positions, lengths
and costs of the other pieces. There are \(o(n)\) such pieces
with total length and cost \(O(n)\). The code uses \(o(n)\)
bits by the binomial bound for compositions, using ordered
endpoints for the positions. In the reverse chain rule for
entropy, after the code is given, the omitted pieces then cost
only \(o(n)\) more bits by the bounded choice above. If
\(\lambda=0\), the retained positions cost \(o(n)\) bits in
expectation as well, by the same composition bound on their
total cost. This contradicts the assumed size.

Condition a uniformly sampled date on retention and record
the gaps, marking each retained date by its piece length and
offset. Use a dummy mark off the retained set. Every fixed
window meets a dummy with probability tending to zero since
there are \(o(n)\) omitted intervals. Tightness of the marks
follows by the choice of \(R_n\), and that of gaps from the
bounded total cost per site. After extraction there is a
stationary limiting marked process, by the same bound on
omitted intervals. In each ergodic component \(\xi\), write
\(a_\xi,h_\xi\) for the mean gap and entropy rate of the
unmarked process. It is ergodic there as well. Since every
complete piece has mean at least B,
\[
      a_\xi\ge B,\qquad
       \lambda\int a_\xi\,d\Pi(\xi)\le a-(1-\lambda)B ,            \tag{4}
\]
where \(\Pi\) is the component law. For the first inequality
redistribute each gap equally over its marked piece and use
stationarity for expected outgoing and incoming mass. For
the second, the omitted complete pieces already cost at least
B per date. Apply truncation to the retained gaps before
passing to the limit.

For clarity, the entropy estimate of LADDER gives
\[
                  f(a)\le\lambda\int(h_\xi-\gamma)_+\,d\Pi .      \tag{5}
\]
Indeed for fixed m partition the retained positions into
aligned windows of length m, charging leftover letters by
a composition bound of \(o(n)\) bits. In the reverse chain
rule the later letters and the terminal fix the endpoint
of each window, hence its residue modulo \(3^m\), which
is the second formula in (2) at depth m. Average over
all m possible alignments. Concavity of conditional entropy
bounds the contribution per original date in the limit by
\(\lambda/m\) times the entropy of the stationary m-window
given its terminal trit residue. Passage of entropy to the
limit at fixed m uses the uniform first moment bound, by
truncation and comparison with a geometric reference law
of arbitrarily small exponential rate. Divide the ordinary
window entropy by m and use ergodic decomposition. For the
residue entropy use concavity and Fatou to bound its lower
limit per site by the integral of
\(\min(h_\xi,\gamma)\), by the
[stationary trit entropy theorem](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/surplus/ERGODIC.md)
applied in reverse order. This proves (5).

By the relative entropy inequality against the geometric
law of mean a,
\[
     (h_\xi-\gamma)_+\le s(a_\xi-\beta).
\]
Since \(a_\xi\ge B>\beta\), equality requires
\(h_\xi>\gamma\) and the full independent geometric law
of mean a. Combining (4)–(5) gives
\[
 f(a)\le s(a-\beta)-s(1-\lambda)(B-\beta).
\]
The first term equals \(f(a)\), so \(\lambda=1\) and equality
holds throughout. This proves the claim for the entire word.
For a prescribed long subinterval and its complement, any
limiting empirical laws on parts of positive limiting proportion
are stationary and average to the same Bernoulli law. This
law is ergodic, so the laws on the parts equal it. Their means
also converge, by nonnegativity, the common limit of the total
mean and lower semicontinuity on each part.

## 2. Locating the relevant prefix when a is above two

It suffices for (3) to obtain a contradiction from families
of violating starts of size at least \(2^{Fd-o(d)}\) along
\(d\to\infty,\ \eta\to0\). This formulation gives the stated
strict exponent by choosing successively smaller losses if
none existed. Work with such a family.

For each start choose the cut n of RIVAL_WINDOWS §2 with
\(B_d=\gamma-1/\log_2(d+2)\). For large d the cut satisfies
\[
 \begin{split}
 n&=O(d),\qquad T_n\le d+G_n,\qquad
             T_n-T_{n-l}\ge B_d l\quad(1\le l\le n),\\
 \log_2 A(z)&=T_n-\gamma n+o(d).                                 \tag{6}
 \end{split}
\]
Indeed \(B_d\) is eventually bounded away from b, and
the constant \(C_{B_d}\) in RIVAL_WINDOWS (5) is
\(O(\log d)\). Thus n, the total t of the prefix and
its terminal integer can be fixed at polynomial loss.
For a formal reference use a common realization through
the cuts as well. The resulting lists are distinct by
determinism. In that case all later gaps after a first
meeting can be taken from the reference.

With (1), \(t-\gamma n=rd+o(d)\), hence
\[
          n\le (1-r)d/(\gamma-b)+o(d)=d/(a-b)+o(d).
\]
The estimate RIVAL_WINDOWS (6) at the tangent
\(s=f'(a),\ \beta=a-f(a)/s<\gamma\) gives
\[
            Fd\le s\big(rd+(\gamma-\beta)n\big)+o(d).
\]
At \(n=d/(a-b)\) its main terms are equal. Therefore
\[
                 n=N+o(d),\qquad t=an+o(d).                      \tag{7}
\]
The pressure estimates here use a fixed tangent and only
the suffix comparison by \(B_d\) in (6), which eventually
dominates any fixed comparison strictly below \(\gamma\).

For the whole-shell version let \(F=s_b,\ a=\mu_b\).
The tangent at \(s_b\) gives \(t-bn=d+o(d)\). To see
that (7) is still necessary, take a limit \(n/d\to\theta\).
For **every** s in a sufficiently small neighborhood of
\(s_b\), the tangent at \((1-2^{-s})^{-1}\) gives
\[
    s_b\le s+\theta\big(bs-\gamma-\log_2(2^s-1)\big).
\]
The equality at \(s=s_b\) implies vanishing derivative there,
so \(\theta=1/(\mu_b-b)\). This also forces
\(\log_2 A(z)=rd+o(d)\) by (6). Thus a family violating any
prescribed fixed width in (1) cannot have whole-shell rate.

Now apply §1 to the lists in (7), taking any fixed
\(\max(1,\beta)<B<\gamma\). Their size has rate at least
\(f(a)\) per gap. There is no issue from replacing n by N in
the prescribed tests. If \(N>n\), the additional gaps cost at
most \(B_d(N-n)\) by maximality of the cut. If \(N<n\), the
discarded \(o(n)\) final letters cost \(o(n)\) in expectation,
by uniform integrability from convergence of the means.
The gap laws and means of §1 therefore hold on any
prescribed macroscopic subinterval of \([0,N)\).

## 3. Residues, mantissas and the raw parity tape

Take the uniform law on the family or a further subfamily of
the same rate. Sample a date uniformly in a prescribed long
subinterval and pass to a limiting two-sided empirical process.
Use fixed padding outside the path under consideration.
The limit is stationary and its gap projection is Bernoulli
by §1. The residues (2) follow from the affine equations,
looking u steps ahead and v steps back, since all gaps
are positive.

The residue modulo m evolves by the permutation
\(L_g(x)=(3x+1)/2^g\bmod m\) with \(g=h_i\).
There is a unique stationary extension of this iid gap process
obeying that rule. To prove this, first use the product of
the two-sided gap law with the uniform law on a residue at
time zero and extend the residue forwards and backwards.
It is mixing. Indeed the generated permutation group is
transitive. It contains doubling \(D=L_1L_2^{-1}\) and
\(L=D L_1:x\mapsto3x+1\), and \(D L D^{-1}L^{-1}\)
adds one. Since the group is finite and every g has positive
probability, the associated Markov chain on residues is
irreducible. It is aperiodic since \(L_1\) fixes minus one.
Mixing of the joint law on cylinder tests follows by evolving
this finite chain through the unobserved gap between the
test windows. Any other extension has a density bounded
by m against this law, since the entire gap process and
residue at zero determine the extended process. Invariance
and ergodicity give equality.

The real phase advances by \(\gamma\bmod 1\) in the limit.
Indeed each step differs from this rotation by
\(\log_2(1+1/(3z_i))\). On escaping paths the fraction of
dates with \(z_i\le C\) is negligible for fixed C, since
no state repeats. For formal references the identity for
\(z_i+A_i\) and the decrease of \(A_i/(z_i+A_i)\)
give the same conclusion. In detail,
\(A_i/(z_i+A_i)\le A_0/(z_0+A_0)\le2^{-(1-r)d+o(d)}\)
on the selected data, and (6) bounds
\(T_i-\gamma i\le rd+o(d)\) for all i by maximality of n.
Thus \(z_i\ge2^{(1-r)d-o(d)}\).

The only stationary joining of the mixing residue and gap
system with this irrational rotation is the product.
Indeed the conditional expectation of a nonconstant Fourier
character of the phase, given the two-sided gap and residue
process, would be an eigenfunction of the latter with
eigenvalue unequal to one. Mixing forces it to vanish.
This proves the asserted law, also for arcs by continuity
of their boundaries under the limiting uniform measure.

For a raw parity word, assign occurrences to the gaps in
which their starting dates lie. The count per gap depends
on finitely many consecutive gaps and is bounded by that gap's
length. Uniform integrability and the mean a give the limiting
frequency by averaging these counts and dividing by a. This
is the Bernoulli-p frequency. For instance in an independent
Bernoulli-p tape, conditioning on a one fixes exactly this iid
law of successive gaps, and in the unconditioned tape each
date belongs to the gap from a unique preceding or current one.

Finally, if a fixed test failed on some subinterval for each
start in a family contradicting (3), retain one failing test,
one sign and one pair of subinterval endpoints, at only
polynomial loss. The limiting means and frequencies just
proved contradict that deviation. For a raw frequency one
can first multiply the inequality by the raw length of the
tested interval, whose mean per gap tends to a.

## 4. The full-count case

Let \(0<r\le r_2,\ a=2,\ F=r,\ \kappa=2-\gamma\) and
\(N=\lfloor rd/\kappa\rfloor\). This case uses
[FULL_WINDOWS](FULL_WINDOWS.md) and needs no entropy theorem
on trits. Suppose a family of at least \(2^{rd-o(d)}\)
starts in the shell with \(A_0\le2^{rd+o(d)}\) violates
the assertion. We need only this upper bound on the correction.
Fix the test and the violating subinterval as before.

In each transfer in FULL_WINDOWS (4), in addition to the
count of ones impose the fair frequencies of finitely many
raw parity patterns on every prefix of the length-m tape,
with additive error \(o(d)\) in the counts. The same exponential
exception bound holds for each fixed positive tolerance
before the diagonal choice. Indeed split occurrences of a
pattern according to the starting date modulo its length
to obtain independent indicators in each class. Apply the
binomial bound and sum over the classes and prefix lengths.
For any finite list of fixed gap patterns, these tests force
the required geometric gap frequencies on every initial
segment of the n transferred gaps, with additive error
\(o(d)\). A gap pattern \(g_1,\ldots,g_k\) is the raw pattern
starting with a one and having its next k ones at the
successive partial sums of the gaps. Its fair frequency is
\(2^{-1-\sum g_j}\). There are \(2l+o(d)\) raw positions
in the first l gaps, which gives the required count up to
\(o(d)\), uniformly in l.

At each stage every retained terminal still has a preimage
passing all the previous tests. Iterate any fixed number of
times as in FULL_WINDOWS. By a slow diagonal increasing both
the number of iterations and the finite list of gap patterns,
one can choose one start at each selected d such that through
the first \(N-o(d)\) odd steps all these cumulative counts
have error \(o(d)\) for each fixed pattern, as does
\(T_l-2l\). More explicitly, at stage k of the diagonal
include the first k patterns of an enumeration, require the
sum of the finitely many tolerances to be at most \(1/k\),
and take enough transfers that the uncovered fraction is
at most \(1/k\). Take d sufficiently large for each such
fixed choice. The affine positive series gives
\[
                      T_N\le \gamma N+\log_2 A_0\le2N+o(d).
\]
Thus the remaining gaps also cost only \(o(d)\). The chosen
paths have the Bernoulli gap limit and convergence of means
on every prescribed macroscopic subinterval. Section 3 now
applies to their empirical laws. In the formal case use
\(T_i-\gamma i\le\log_2 A_0\) from the same series in place
of (6). This contradicts the selected deviation.

The argument also covers \(r=1\) for an actual escaping
component if \(b=\gamma\), with \(N=\lfloor d/\kappa\rfloor\).
The large-state assertion there uses nonrepetition, regardless
of the comparison of \(A_0\) with the shell height.
All of these conclusions concern selected initial portions
of paths. They do not establish a frequency on the eventual
common ray.
