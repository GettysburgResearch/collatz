# Sparse paths under a random clock

**Proposed written estimates.** This is the quantitative part
of the application of [CLOCKED](CLOCKED.md). In contrast with
[LIFTS](../trit/LIFTS.md), lifts away from zero are allowed
with **no suppression at all** near zero. In particular the
integer label can jump long before a real trajectory would
leave a neighborhood of zero.

## 1. Model and conclusions

Fix a finite alphabet of clock symbols with law p positive on
each letter. Each gives \(0\le r\le L\) integral for a fixed
\(L\ge1\), with r nonconstant. Put
\[
 M=2^L,\quad Q=3^r,\quad b=\log M-\log Q,
                    \qquad \bar b=\mathbb E_p b>0 .
\]
Consider paths of length n beginning at \(x_0=0\) with
\[
        Q_i x_{i+1}=M x_i+a_i,\qquad -1/2<x_i\le1/2,
                            \qquad a_i\in\mathbb Z .             \tag{1}
\]
Insist on \(a_0\ne0\). Then every later phase is nonzero,
by the growing product of ternary denominators and coprimality
with M. Use **any** joint probability on clocks and lifts.
Reveal at each step the clock first, then the label. Write J
for the number of jumps (nonzero labels), and put
\[
     B=\mathbb E J,\qquad
     K=\sum_{i<n}\mathbb E\,D(p_i\Vert p)
\]
where \(p_i\) is the conditional law of clock i given *both*
past strings, and D is relative entropy in nats. Thus K
includes any information on future clocks that has already
been revealed by the lifts. Set
\(D_i=1+\log(1/|x_i|)\) for \(i\ge1\).
The reuse of the letter D for depths with an index will be
unambiguous.

The following estimates hold with constants depending only
on the data, and on \(\epsilon\) when used. A gap after jump
j consists of the zero steps beginning at \(j+1\) and
ending just before the next jump, or at the horizon. Its
length is h, possibly zero. Include the final gap.
\[
\begin{split}
 \mathbb E\sum_{i\ge1:a_i\ne0}\log(1+D_i)
     &\le C_\epsilon B+\epsilon K+C\log(n+1),                    \tag{2}\\
 \mathbb E\sum_{\rm gaps}\log(1+h)
     &\le C(B+K+\log(n+1)).                                      \tag{3}
\end{split}
\]
On any sequence with \(K=O(B)\) and \(\log(n+1)=o(B)\),
there is the important strengthening
\[
  \lim_{R\to\infty}\limsup_n B^{-1}
     \mathbb E\sum_{i\ge1:a_i\ne0}
          1_{D_i>R}\log(1+D_i)=0 .                              \tag{4}
\]
The distinction is intentional. The proof needs integrability
of log gap in the limit but uniform integrability of log depth
at a jump.

## 2. Drift exceptions and a rule for charging clock events

For an adapted procedure looking at disjoint intervals, compare
against a reference law that at every step draws a fresh clock
with law p and uses the **same conditional law of the label**
given history and clock. Extend that kernel arbitrarily by legal
lifts on unused histories. The relative entropy of the actual
path law with respect to this law is K, by the chain rule.
In particular, if nonnegative payments w on successive intervals
have a conditional exponential moment
\(\mathbb E_{\rm ref}e^{\lambda w}\le C_0\) from each entrance,
then
\[
            \lambda\mathbb E\sum w\le K+(\log C_0)
                             \mathbb E\#\{\text{intervals}\}.     \tag{5}
\]
Indeed divide by \(C_0\) at each entrance and iterate, then
use the exponential variational inequality. The test may
involve all the observations in the interval. We only need
the conditional moment, uniformly in the entrance. One can
sample future reference clocks first when taking an upper
bound by existence of suitable labels. The first jump
requirement need only hold on the actual law.

Call a zero gap of length h irregular if the sum of its b's
is less than \(\bar b h/2\). From any entrance the reference
probability of irregularity at a given length h is
\(O(e^{-c h})\), by the exponential moment test, dropping
the label conditions. Use the zero run through the next jump,
including that jump in the observed interval. By (5),
\[
                  \mathbb E\sum_{\rm irregular} h
                                           \ll B+K.             \tag{6}
\]
This holds also for a scan taking remaining segments of
preexisting zero runs at stopping times, provided that the
intervals are disjoint and their number is at most \(J+1\).

## 3. A deterministic estimate for early jumps

At a jump i from great depth, for integer offsets
\(1\le u\le c_0 D_i\) within the path,
\[
                    D_{i+u}\le C_1 u .                          \tag{7}
\]
Here and below \(c_0>0\) is sufficiently small. In fact
\(M x_i\) is tiny at such a jump, so \(0<|a_i|<Q_i\).
In the expansion
\[
  (Q_i\cdots Q_{i+u-1})x_{i+u}= M^u x_i+
       \sum_{j=i}^{i+u-1}M^{i+u-1-j}(Q_i\cdots Q_{j-1})a_j
\]
the integer sum is nonzero modulo \(Q_i\). The first term has
size less than \(1/2\). This proves (7). Decrease \(c_0\) so
that \(c_0 C_1<1/4\). Jumps of bounded depth cost \(O(J)\)
in (2).

For a deep jump i integrate \(dt/(t-i)\) over
\([i+1,i+c_0 D_i]\). This pays for \(\log(1+D_i)\)
up to a constant. At any t the distances to active jumps
are geometrically separated. Indeed, if \(i<j<t\) are active,
\(t-j\le c_0 D_j\le(j-i)/4\) by (7). Hence the sum of
integrands is at most twice the one from the nearest active
jump. The part beyond n has total \(O(\log(n+1))\),
since \(D_i=O(n+1)\) by ternary denominator and all active
distances are at least one. More explicitly use
\(2/\max(1,t-n)\) there.

Consider now a zero gap starting at date s after a jump.
On \([s,s+h]\) every active center i satisfies \(i<s\).
If the gap is regular and i is active anywhere there then
\[
      (\bar b/2)h\le D_s\le C_1(s-i).
\]
The first inequality is real expansion along the zero steps,
the second is (7). The nearest center already active at s
therefore gives a bounded integral on the gap. An irregular
gap costs \(O(\log(1+h))\) by the same integral without the
lower bound on distance. The unit intervals of the jump
steps themselves cost \(O(J)\). This proves (2) using (6)
and \(\log(1+h)\le C_\epsilon+\epsilon h\).

We record the tail version. Retain only the integrals
with \(t-i\ge R\). On each regular gap their sum is now
\(O(\min(1,h/R))\), on an irregular gap it is at most
\(O(\min(h/R,\log(1+h)))\), and the jump intervals cost
\(O(J/R)\). These bounds use geometric separation pointwise
even if an integral starts part way through a gap. Once (3)
is proved, gaps longer than \(\sqrt R\) have expected count
\(O((B+K+\log(n+1))/\log R)\). For irregular gaps longer
than \(\sqrt R\) use (6) and
\(\sup_{h>\sqrt R}\log(1+h)/h\to0\).
A jump with \(D_i>R^3\) is still charged at least a fixed
fraction of \(\log(1+D_i)\) by the integral above R for
large R. This proves (4) subject to (3).

## 4. The middle range of exit depths

Start just after a jump, or at a later stopping time,
with initial depth \(R=1+\log(1/|x|)\) sufficiently large.
Number this entrance by zero. Suppose the next jump is at
t, after t zero steps. Then
\[
     x_t=M^t3^{-m_t}x,\qquad m_t=\sum_{i<t}r_i .
\]
Use constants
\[
         0<\alpha<\alpha'<\alpha''<\delta<1/4
\]
and a small fixed \(\lambda>0\). In this section consider
\[
                 \lambda\log R< D_t\le R^\alpha .                \tag{8}
\]
In particular \(0<|a_t|<Q_t\). We give a test **at the exit**
with conditional reference probability \(O(R^{-c})\).
Outside the test we have the following restriction on every
continuation, without any probability cost. For integer
\(R^{\alpha''}\le u\le R^\delta\) there is no integer k with
\[
         3^L\nmid k,\qquad |M^u x_t-k|<e^{-C_2 u},                \tag{9}
\]
where \(C_2\) is a sufficiently large fixed constant.

First discard as part of the test any exit (8) failing
\[
                      |t-R/\bar b|\le C_3\sqrt{R\log R}.         \tag{10}
\]
Under independent clocks the failure has probability
\(O(R^{-2})\) by bounded-increment concentration and a union
bound, choosing \(C_3\) large. Indeed
\(t\log M-m_t\log3=R-D_t\), so t is at least a constant
times R. Above a large constant times R use an exponentially
decreasing tail in t. This works for every allowable exit
rule. Now \(m_t\) lies in a fixed window of length
\(O(\sqrt{R\log R})\).

Fix u for the moment. In each interval of possible m's of
length \(R^{\alpha'}\), the m's passing (9) must all be
within L of one another. Indeed for two candidates with
m-difference \(v\ge L\), after ordering by m the normalized
phases satisfy
\[
             M^{t_2-t_1}x_{t_1}=3^v x_{t_2}.
\]
The time difference is \(O(R^{\alpha'}+R^\alpha)\) and is
allowed to be negative. Apply this relation to the two
approximating integers, clearing any negative exponent.
The error is less than one, so the resulting integers must
be equal. This is impossible modulo \(3^L\). In fact the
argument works **simultaneously** for all u in
\([U,2U]\), by including the extra factor
\(M^{u_2-u_1}\) on the appropriate side and taking
\(C_2>4\log M+4\). Only \(O(\log R)\) dyadic intervals
are needed.

For each m there are \(O(R^\alpha)\) possible t, and for
each such t its m-atom under the reference clocks is
\(O(R^{-1/2})\). The latter bound follows, for example, by
conditioning on the positions of two fixed distinct possible
r-values and using the binomial atom bound on those positions,
with exponential tails for their number. Summing proves the
claimed power saving. The event being tested only uses the
entrance and exit data. No clocks after t are revealed.

### Charging the middle exits that pass the restriction

Use any set of **disjoint scanned runs** from an entrance
through the jump at their end. Write i for the absolute date
of such a jump. Keep the middle exits satisfying (10) for
which (9) never occurs. For each, integrate \(dv/(v-i)\)
from \(i+2R^{\alpha''}\) through \(i+R^\delta/2\).
This pays a constant times \(\log R\). The distances to active
centers are again geometrically separated. For two centers
\(i<j\), the scanned length before j is at least a constant
times its own entrance depth by (10), so
\(v-j\le(j-i)/4\) when the minimum R is large enough.
The total integral beyond n is \(O(\log(n+1))\), as in §3.

If a regular zero gap beginning at s meets one of these
intervals, put
\[
                  u=\max(s-i,\lceil R^{\alpha''}\rceil).
\]
Then \(1\le u\le R^\delta\), and \(h\ll u\).
Otherwise \(s+h>i+u\), and the sum of the b's from \(i+u\)
through \(s+h-1\) is at least
\(\bar b h/2-u\log M\), which for a sufficiently large ratio
\(h/u\) forces
\[
          (Q_i\cdots Q_{i+u-1})|x_{i+u}|<e^{-C_2 u}.
\]
Expanding as in (7) gives (9), since the integer sum is
nonzero modulo \(Q_i\), hence also modulo \(3^L\).
Consequently at every point of the overlap the distance
to the active center is at least a constant times h.
Summing the integrands gives a bounded integral per regular
gap. An irregular one costs \(O(\log(1+h))\), and jump
steps again cost \(O(J)\). This proves a total bound
\(O(B+K+\log(n+1))\) in expectation for these payments.

## 5. Exits near ordinary expansion time

Use the same entrance data. Suppose \(D_t\le\lambda\log R\).
Take \(P=\lceil\log R\rceil\). Under the reference law the
conditional probability of such an exit with at most \(\eta P\)
jumps in the P steps beginning at t is \(O(R^{-c})\), if
these steps are observed. Here \(\lambda,\eta>0\) are chosen
sufficiently small, in that order. We use finite irrationality
type of \(\log M/\log3\), as in
[LIFTS §1](../trit/LIFTS.md), for instance from the bound of
[Rhin quoted in Simons–de Weger, Lemma 12](https://www.impan.pl/shop/publication/transaction/download/product/82263?download.pdf).
Thus for some fixed A,
\(\|k\log M/\log3\|\gg k^{-A}\) for every positive integer k.

Discard exits outside (10) as above. The sum of b over the
P steps is at least \(\bar b P/2\) except with probability
\(O(e^{-cP})\) at a fixed date. In the union bound over t
this exceptional probability is multiplied by at most
\(O((1+\log R)^{3/2})\), since at each candidate t there
are \(O(1+\log R)\) allowed values of \(m_t\), each of
probability \(O(R^{-1/2})\), independent of the future clocks.

For the other outcomes fix the P clocks beginning at t.
One may use a common string in the sum over t and average
afterwards, by independence and identical distributions.
There are at most \(C_\eta e^{f(\eta)P}\) possible strings
of the jump labels, with \(f(\eta)\to0\) by the finite
alphabet bound. Each confines \(x_t\) to a real interval
of length at most \(e^{-\bar b P/2}\) by (1). As
\(|x_t|\ge R^{-\lambda}\), this confines
\(\log|x_t|/\log3\) modulo one to an arc of length
\(O(R^{-\bar b/2+\lambda})\). This is a test of
\[
                    (\log|x|+t\log M)/\log3\bmod1 .
\]
For \(\lambda<\bar b/4\), partition the time window in
(10) into pieces of length \(\lfloor R^\chi\rfloor\)
with \(0<\chi<\min(1/3,\bar b/(5A))\). Each piece has at
most one visit to the arc by irrationality type. This
saves \(R^\chi\) up to logarithmic factors in the union
bound, enough for small \(\eta\). This proves the estimate.

## 6. Accounting for all the gaps

Start scanning at date one. On entering with depth R
observe the zero run and its exit jump. If the path ends
before such a jump, charge \(O(\log(n+1))\) for the last run
and stop. Bounded R requires no extra observations. For
large R and the near exits of §5 also take the P steps
beginning at that jump, then resume. If there are too few
steps left, finish there. This last near exit and everything
skipped after it cost \(O(\log(n+1))\), since \(R=O(n+1)\)
and \(\log(1+h)\le h\).

For the other scanned segments the initial zero length t
has \(\log(1+t)\ll 1+\log R\) in the regular case. In the
irregular case use (6), including for runs begun in the
middle. To pay for \(\log R\) at large R, use the following
bounds.

* At \(D_t>R^\alpha\) use (2) on the actual exit jump.
* For (8), the exceptional test of §4 has probability
  \(O(R^{-c})\) conditionally under the reference law. For
  the rest use the integration estimate of §4.
* For \(D_t\le\lambda\log R\), use the exceptional event
  of §5, or pay \(O(\log R)\) from the \(\eta P\) jumps.
  The skipped P steps are themselves also covered at this
  cost.

For the exceptional tests, (5) pays for \(\log R\)
by using any sufficiently small positive exponential
parameter. All observations for each test are inside that
scan interval. These intervals are disjoint. Splitting
a zero run only increases the sum of logarithmic costs.
This proves (3), and §3 now gives (4).

## 7. Conditional entropy at jump dates

For use in passing to a limit, let
\(H_i=H(a_i\mid\text{both past strings},\text{current clock})\)
denote the realized conditional entropy. We have
\[
       \sum_{i<n}\mathbb E H_i
          \le C_\epsilon B+\epsilon K+C\log(n+1)                 \tag{11}
\]
for every \(\epsilon>0\). Moreover, along the sequences in (4),
\[
         \lim_{R\to\infty}\limsup_n B^{-1}
            \sum_{i=1}^{n-1}\mathbb E[1_{D_i>R}H_i]=0 .          \tag{12}
\]

Here are details for the possible negative increments b.
For sufficiently large H let \(w_H(u)=(H+u)^{-2}\),
\(F_H(u)=1/(H+u)\). At a zero step,
\(D_{i+1}=D_i-b_i\) and convexity gives an increase of
\(F_H\) at least \(w_H(D_i)b_i\). At a jump we lose at most
\(C/H\) against this bound. The conditional mean of b differs
from \(\bar b\) by at most \(C\sqrt{D(p_i\Vert p)}\) by
Pinsker. Telescoping and using
\(C\sqrt v\le \bar b/2+C'v\) therefore gives
\[
        \sum_{1\le i<n}\mathbb E w_H(D_i)
                    \ll (1+B)/H+K/H^2 .                         \tag{13}
\]
For a code on the fixed label alphabet put probability
\(\xi(1+D_i)^{-2}\) in total on the nonzero labels,
uniformly, and the rest on zero. Use any \(0<\xi\le1/2\).
Its expected cost bounds the entropy. The zero cost is
at most \(2\xi(1+D_i)^{-2}\), the jump cost at most
\(C_\xi+2\log(1+D_i)\). Use (2), (13) with H fixed, and
then small \(\xi\) to obtain (11), paying a bounded cost at
the first step. For (12) fix \(\xi\), use (4) for the jumps
and (13) with \(H=R\) for the zero steps at depths above R.
