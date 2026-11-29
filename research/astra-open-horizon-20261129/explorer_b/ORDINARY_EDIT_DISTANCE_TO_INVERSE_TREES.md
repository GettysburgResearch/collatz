# Ordinary parity prefixes are edit-separated from low targets on disjoint orbits

Let \(x=x_0,\ldots,x_N\) be a positive ordinary shortcut trajectory
with distinct states, and let \(y_0,\ldots,y_m\) be any signed
odd-denominator rational shortcut trajectory with a common positive
odd denominator \(d\). Align their two bit words by equal-bit columns,
substitutions, insertions and deletions. Each edited column costs one.
Write \(s\) for the number of edits, \(M=\min_{0\le j\le m}|y_j|\),
\(\alpha=\log_2 3\), and \(H_s=\sum_{j=0}^s\alpha^j\). Either the
two trajectories have an equal state at an aligned vertex, or
\[
 \max(m,N)\le H_s\left(C+\log_2\!\big(d(1+x)(1+M)\big)+2s\right).      \tag{1}
\]
Here \(C\) is absolute. With only elementary harmonic summation the
same statement holds with \(C+O(\log(N+1))\) in place of \(C\).
The two paths need not have equal lengths or grades. The relevant
initial height is \(x\), while \(M\) may occur at the *last* state
of the other path, whose initial magnitude has no assumed upper bound.

## Transport from an arbitrary small comparison state

An alignment vertex is the pair of cumulative bit counts on the two
arms. There is at least one such vertex for each index of either
path. At one above a minimum-magnitude comparison state the inequality
\(|y_j|\le K x_i\) holds with \(K=\max(1,M)\). Carry this cap backwards
along the alignment, keeping \(K\ge1\).

On a matched even column both predecessors double, preserving the cap.
On a matched odd column the ordinary state \(u\) satisfies
\(2u'=3u+1\). If the rational successor satisfies \(|v'|\le Ku'\),
the triangle inequality gives
\[
 |v|=|2v'-1|/3\le(2Ku'+1)/3
 \le Ku\left(1+\frac{2}{3u}\right).                                    \tag{2}
\]
This includes negative comparison states. On an edit let \(u,u'\)
be consecutive ordinary alignment heights, possibly equal on a hold.
One has \(u'\le2u\). From \(|v'|\le Ku'\) each possible predecessor
(hold, even, or odd) satisfies \(|v|\le2Ku'\), using \(u'\ge1\) for
the odd branch. Thus an edited column costs at most a factor four.
An actual ordinary odd departure appears in at most one matched
column. At the initial vertex we obtain
\[
 |y_0|\le (1+M)4^s x\,
 \exp\!\left(\tfrac23\sum_{i<N:\,x_i\ \mathrm{odd}}1/x_i\right).         \tag{3}
\]
For a simple ordinary path, elementary harmonic summation bounds the
reciprocal sum by \(O(\log(N+1))\).

There is also a uniform absolute bound on that sum. For completeness,
on the octave \([2^j,2^{j+1})\) discard entries among the last \(j^2\)
dates of this finite path. All other entries have *distinct* images
\(j^2\) steps later since the native segment is simple. Weaver's
[P28 Theorem 1](https://rstation.ai/problems/collatz/papers/28/v3)
bounds the total possible \(j^2\)-step images of the translated
length-\(2^j\) interval by \(2^{86}2^{\theta j}\), where
\(\theta=H_2(\log_3 2)<1\); the theorem counts the stronger joint
pairs of image and grade. The mass of this octave in the reciprocal
sum is at most \((j^2+2^{86}2^{\theta j})/2^j\), summable for
\(j\ge1\). The octave \(j=0\) has one state. This derives the absolute
version of (3) from the effective source, without sampling the
comparison arm.

## Forward divisibility and aligned meeting

Assume there is no equal state at any aligned vertex. A run of
\(\ell\) matched columns of grade \(a\) satisfies
\[
 2^\ell d(u_{\rm end}-v_{\rm end})=3^a d(u_{\rm start}-v_{\rm start}).
\]
In particular \(2^\ell\) divides a nonzero integer at the start,
whose magnitude is at most \(2d\max(|u_{\rm start}|,|v_{\rm start}|)\).
At a run's start put \(A=2+\log_2(d[1+\max(|u|,|v|)])\).
The run together with its following edit, if any, consumes at most
\(A\) columns (also for consecutive edits). Either arm advances by
at most one shortcut step per column, so the shifted maximum height
\(1+\max(|u|,|v|)\) grows by at most \(3/2\) per column. At the next
run \(A_{\rm new}\le A+(\alpha-1)A=\alpha A\).
There are at most \(s+1\) such runs, empty ones permitted, and the
alignment has at least \(\max(N,m)\) columns. Insert (3) into
\(\max(N,m)\le H_s A_0\). This proves (1).

## Fixed ordinary inverse trees and all periodic shadows

* Let \(w_N(x)\) be the raw parity prefix of an escaping fixed
  positive integer \(x\). Its Levenshtein distance from **every**
  parity word of an ordinary inverse path to 1, of any depth, is
  \[
   \ge \log_\alpha N-\log_\alpha\log(N+2)-O_x(1).
  \]
  Indeed set \(d=M=1\) in (1); a common vertex would give an exact
  standard-basin landing. The same estimate holds for the tree of
  any fixed positive target on a disjoint component with the
  constant depending on the target. For a finite simple ordinary
  prefix, if the inequality (1) fails for an aligned comparison
  ending at 1, \(x\) reaches 1 by raw date \(N+s\). If equality
  occurs at consumed counts \(i,j\), simply follow the other
  arm for \(m-j\) further steps; the remaining lengths differ
  by at most the remaining edits.
* For every signed rational periodic word \(v\) with raw period
  length \(m\), align the **whole** displayed word with \(w_N(x)\)
  for fixed escaping \(x\). The rational cycle has
  \(M\ll(m+1)^C\) by the two-log bound and signed minimum argument
  in [SIGNED_PERIODIC_WORD_SEPARATION.md](SIGNED_PERIODIC_WORD_SEPARATION.md);
  this includes zero and the negative fixed point. At
  \(s=\operatorname{dist}_{\rm edit}(v,w_N(x))\), its reduced
  denominator satisfies
  \[
   \log_2q_v\ \ge\ \max(m,N)/H_s-O(\log(m+1)+\log(x+1)+s).
  \]
  The cycles of the escaping and periodic arms cannot meet.
  In particular for every fixed \(K\), all shadows with
  \(q_v\le(N+1)^K\) have edit distance at least
  \(\log_\alpha N-O_{K,x}(\log\log(N+2))\), uniformly in their
  sign, grade, period length, phase and primitive period.
  For \(s\le2\log_\alpha(N+2)\) one has \(|m-N|\le s\);
  larger \(s\) already suffices. Equal words are allowed and give
  the ordinary periodic-prefix denominator lower bound.
* For a fixed ordinary target, (1) applies against the whole inverse
  tree of that target, without assuming the target's component
  enters a cycle. If one knew that every candidate escaping prefix
  had an alignment with this tree violating (1) for the target 1,
  the meeting would force ordinary convergence. No such covering
  theorem follows from the comparison estimate.

[P205 §2](https://rstation.ai/problems/collatz/papers/205/v1) explains
the distinction between substitutions and inserted halving steps in
comparisons with Sturmian schedules. Its phase-cover results and
Weaver's P84/P140 concern restricted reference schedules. Here the
comparison ranges over a whole actual tree; the backward cost is
charged to the distinct *native* odd heights. The result does not
prescribe the parity complexity of the reference words.

## Square-root separation at ordinary height records

For a positive integer target \(b\), let \(D_b(t)\) be the minimum
Levenshtein distance from \(w_t(x)\) to the parity word of *any*
positive ordinary path ending at \(b\), of any depth (the empty path
is available). Suppose the native segment through \(N\) is simple
and the forward orbit of \(x\) never visits \(b\). Put
\(Z_N=\max_{i\le N}x_i\). For absolute effective constants,
\[
 \begin{split}
 \log_2 x_t &\le \log_2(Cxb)+\alpha D_b(t) \qquad (t\le N),\\
 N &\le (D_b(N)+1)
   \big[C'+\log_2(1+b)+\log_2 Z_N+2D_b(N)\big].                       \tag{4}
 \end{split}
\]
In particular the whole inverse tree satisfies the power bound
\[
 \boxed{\quad D_b(N)\gg_{x,b}\sqrt N
       \quad\hbox{at every native height-record date }x_N=Z_N,\quad}     \tag{5}
\]
and, for *every* \(N\) in a simple segment of an orbit avoiding \(b\),
\[
 \boxed{\quad \max_{0\le t\le N} D_b(t)\gg_{x,b}\sqrt{N}
                     \quad (N\ \text{sufficiently large}).\quad}        \tag{6}
\]
As usual the record lower bound is asymptotic for fixed \(x,b\).
For an escaping positive \(x\) and \(b=1\) there are infinitely
many record dates. This is stronger than logarithmic separation
at every date. If \(Z_N\le N^A\) for some fixed \(A\), the second
line of (4) gives a square-root lower bound directly at that \(N\),
also when its final height is below the record.

To see (4), fix any positive comparison path \(y_0,\ldots,y_m=b\)
and an optimal alignment to the first \(t\) native bits with \(s\)
edits. The uncorrected multiplier of a step is \(1/2\) for even,
\(3/2\) for odd, and \(1\) for a hold. The two cumulative multipliers
therefore have ratio at most \(3^s\), in either direction. The true
native multiplicative correction is at most an absolute \(C\) by
the reciprocal bound above, whereas the preimage path correction
is at least 1 by ordinary positivity, even if states repeat.
Multiplying the actual step identities gives
\[
 x_t\,y_0\le C3^s xb.
\]
Since \(y_0\ge1\), minimizing over the comparison paths yields the
first line of (4).

For the second line choose a minimizing alignment for \(t=N\).
Apply the backwards cap from its endpoint \(b\) to *each* aligned
vertex. At native state \(x_i\), its comparison state satisfies
\(y_j\le C'(1+b)4^s x_i\); discarding the earlier matched odd factors
only improves the same uniform reciprocal estimate. Hence at the
start of each matching run, the nonzero ordinary difference
has magnitude at most \(C''(1+b)4^s Z_N\). Divisibility by \(2^\ell\)
bounds the length of that run by its base-2 logarithm. There are at
most \(s+1\) matching runs and \(s\) edited columns. The nonmeeting
hypothesis here follows just from the native orbit never visiting
\(b\), since every state of the comparison path eventually visits
\(b\). This proves (4).

At a record use the first line at \(t=N\) in the second, giving
\(N\le(s+1)[C_{x,b}+(2+\alpha)s]\).
For (6) apply the first line at any date of \(Z_N\) instead, and
replace both distances on the right by their maximum for \(t\le N\).
Thus, for fixed \(x,b\), the respective lower limits after division
by \(\sqrt N\) are at least \(1/\sqrt{2+\alpha}\), the first along
unbounded record dates, the second over all \(N\) on an infinite
simple path. Application to Collatz still requires a covering or
closeness theorem for these actual integer parity prefixes.

## Nonstandard cycles and a common full-convergence criterion

Let a positive ordinary cycle have raw period \(P\), grade \(k\), minimum
\(h\), and let \(b\) be a positive target never visited by the cycle.
Allow the cycle to repeat arbitrarily many laps, starting at a fixed
phase. With natural logarithms and \(r=P\log 2/(k\log3)>1\),
\[
 D_b(N)\ \ge\ \frac{\log N}{\log r}-O_{P,b,\mathrm{cycle}}(1),
 \qquad \frac1{\log r}\ \ge\ 3h\log3.                                  \tag{7}
\]
The implicit constant can depend on the entire cycle; the asymptotic
rate applies to that fixed cycle at all sufficiently large dates.
This argument allows repetition on both arms.

Read the alignment backwards from the terminal target \(b\).
At the later endpoint of an agreeing run put \(Y=\max(x_i,y_j,1)\);
at the initial backwards vertex \(Y\le\max(b,\max x_i)\), a fixed
constant. If a matching run has length \(\ell\) and grade \(a\),
then \(a\ge k\ell/P-k\) by periodicity, and \(3^a\) divides the
nonzero *later* endpoint difference by the same affine identity.
The two paths are positive integers and no aligned meeting is possible,
so \(3^a\le Y\). Thus
\[
 \ell\le P+\frac{P}{k\log3}\log Y.
\]
An ordinary positive inverse odd step maps \(z\) to \((2z-1)/3\le2z/3\),
and an inverse even step doubles \(z\). The earlier height on
this agreeing run is therefore at most
\[
 Y\,2^\ell/3^a\ \le\ Y\,3^k
 \exp\!\left(\frac{\ell}{P}\log(2^P/3^k)\right).
\]
After the next backward edit this upper bound increases by at most 2.
Combining the last two inequalities gives
\(\log Y_{\rm next}\le r\log Y+C_P\).
Since \(r>1\), summing the run length bounds for the \(s+1\) runs
gives \(N\le C_{P,b,\mathrm{cycle}}r^s\).
Multiplying the positive native gains on a full lap gives
\(0<\log(2^P/3^k)\le k/(3h)\), whence
\(\log r\le r-1\le1/(3h\log3)\). This proves (7).
A fixed preperiod changes the edit distance by at most the preperiod
length when compared with the corresponding periodic tail.

Consequently ordinary Collatz convergence is equivalent to the
following quantitative tree-covering assertion: for **every** fixed
positive integer \(x\),
\[
 \limsup_{N\to\infty}\frac{D_1(N)}{\log N}<3\log3.                     \tag{8}
\]
Indeed on reaching 1, each long native prefix already ends at 1 or 2
and hence has distance at most one. Under escape (5) makes the
limsup infinite. An eventual nonstandard cycle contradicts (8)
by (7). Any fixed verified lower floor for nonstandard cycle minima
can increase the right-hand threshold proportionally. Establishing
the covering side of (8) for arbitrary integers remains open.

[OrdinaryEditCap.lean](OrdinaryEditCap.lean) checks in local Lean
4.36.0 with Std the denominator-cleared matched-odd and edited
backwards cap inequalities used in (2) and (3). The uniform
reciprocal input is [Weaver P28 v3, Theorem 1, equation (2)](https://rstation.ai/problems/collatz/papers/28/v3);
the derivation above uses it only on dyadic ordinary intervals.
Equations (1) and (4)–(8) are written proofs.
