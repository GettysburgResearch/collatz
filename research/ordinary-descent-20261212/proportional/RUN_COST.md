# A logarithmic cost for every run of small exchange phases

**Proposed written theorem.** This note and [FREQUENCIES](FREQUENCIES.md)
give a route to relative source comparison at a fixed proportional
delay. The problem and the exchange phases come from
[Weaver and Wren, paper 91](https://rstation.ai/problems/collatz/papers/91),
abbreviated WW, and its predecessors. In particular, the idea of a
ternary residue at a random crossing comes from their clock argument,
as does using visits to a thin band after an exit. We give the needed
estimates below. The main additional issue is **overlap**. The
random clocks in WW pay for completed episodes. For the application
here we must account also for runs nested inside an episode. We
use a product of functions of the distances to the different
boundaries. Only one boundary at a time can be close at a given
scale.

## 1. Statement and conventions

Put \(\lambda=\log_2 3,\ \alpha=1/\lambda\). Take independent
Bernoulli-\(\alpha\) bits, in blocks of four. Put \(A_t=a+Q_{4t}\)
with \(Q_j\) the number of ones before date j and a any integer
\(0\le a\le n\). Use
\[
  H_t=\lambda A_t-4t,\qquad d_t=m-2-4t,
  \qquad
  r_t=\operatorname{center}_{2^{d_t}}(b3^{-A_t-3})
\]
for fixed odd integer b and \(n/2\le m\le 2n\) integral. The
centered representative is in \((-2^{d_t-1},2^{d_t-1}]\).
We use only \(0\le t\le n\) with \(d_t\ge n/10\). The independent
increments of H have mean zero, absolute value at most four,
and fixed positive variance. No survival conditioning is used.

A vertex t is black if
\[
                    |r_t|\le 2^{d_t-12}
\]
and good otherwise. Let \([J,V]\) be a deterministic interval
of block indices with \(V-J\ge c_0 n\) for fixed \(c_0>0\).
Write \(I=[J,\lfloor(J+V)/2\rfloor]\) for its first half and
G for the number of good vertices on the whole interval. Let
\({\cal B}\) consist of the maximal consecutive black runs **in I**,
possibly truncated at either endpoint. Lengths are in vertices.
For every \(\xi>0\) there are \(\epsilon>0,C<\infty\) such that
uniformly over these parameters
\[
 \boxed{\displaystyle
  {\mathbb E}\exp\left(
     \epsilon\sum_{B\in{\cal B}}\log(1+|B|)-\xi G
                     \right)\le C(n+1)^C .}                     \tag{1}
\]
The constants may depend on \(\xi,c_0\). The exponent in the
polynomial can be taken absolute. We make no claim that all these
runs are independent. The distinction between the first half and
the entire interval leaves time after each counted exit to observe
further bits.

For a black vertex its label is the nonzero integer
\(K=3^{A_t+3}r_t\). Adjacent black vertices have the same label:
if the count increases by j then
\(3^j r_{t+1}-r_t\) is divisible by \(2^{d_{t+1}}\), and its
absolute value is at most \((81+16)2^{d_{t+1}-12}\).
For each encountered label set
\[
 v=\nu_3(K)-3,\qquad
 L=\log_2|K|+12-(m-2)-3\lambda .
\]
At its occurrence \(A_t\le v,\ H_t\ge L\).
At every **later** vertex with \(A_t\le v\) the congruence
\(K=b\bmod 2^{d_t}\) persists. In particular,

* if \(H_t\ge L\) then t is black with this same label,
* if \(L-10<H_t<L\) then t is good, since
  \[
     |K|/(3^{A_t+3}2^{d_t})=2^{L-H_t-12}\in(2^{-12},1/4).
  \]

Both statements follow by testing the centered representative itself.
An exit from a black run at its first subsequent vertex is either
by crossing the count top \(A_t>v\), or by crossing the side
\(H_t<L\) while \(A_t\le v\). Its first subsequent vertex is good
by the adjacent-label calculation (and by maximality). When
a run is counted only up to the end of I we can treat it as
unfinished instead.

## 2. A stopped estimate at a count crossing

Start at any revealed black vertex \(t_0\) in I. Write
\(s=v-A_{t_0}\), so \(0\le s\le Cn\) by the bound on \(r_{t_0}\).
Let \(\tau\) be the first number of additional blocks with more
than s new ones, and let the overshoot be \(j\in\{1,2,3,4\}\).
We use bit blocks beyond the interval, if necessary, only to bound
unrestricted probabilities. Let
\[
 q=\lfloor(\log_3(s+2))/3\rfloor,\qquad
 P=\max(0,\lfloor(q-4)/4\rfloor).
\]
For every fixed \(\beta>0\), the conditional expectation
\[
 {\mathbb E}\!\left[
  e^{-\beta G_*}\,
  1_{\{\text{first exit is by count and }t_0+\tau\in I\}}
                              \mid {\rm past}\right]
                         \ll_\beta(1+s)^{-c_\beta},              \tag{2}
\]
where \(G_*\) counts good vertices from \(t_0+\tau\) through
\(t_0+\tau+P\), and \(c_\beta>0\). These observations fit before V
for large n. This variant needs only independent bits and the case
in which the original black run lasts to the count crossing.

For large s write \(K=3^{v+3}u\), \(3\nmid u\), and
\[
        E=\left\lfloor
              \frac{H_{t_0}+\lambda s-L}{4}\right\rfloor .
\]
While the run persists we have \(t-t_0\le E\).
Thus the counted exits have \(\tau\le E+1\).
For every value l, \(\Pr(\tau=l)\ll(1+s)^{-1/2}\) by summing
the at most four binomial atoms at that date, using \(4l>s\).
Consequently \(\tau>E-P\) in the event costs at most
\(O((1+P)/\sqrt{s})\). Also, outside a window of
\(O(\sqrt{s\log(s+2)})\) consecutive possible values about
\(s/(4\alpha)\), the probability is \(O((s+2)^{-2})\) by
Hoeffding applied at the endpoints of that window, with a sufficiently
large constant.

For a crossing in the central window with \(\tau\le E-P\),
the seed
\[
          z=-u2^{-d_{t_0+\tau}}\bmod 3^q
\]
is supported on a fixed nonzero class modulo three. For each
overshoot, its restricted subprobability is bounded by
\(O(\sqrt{\log(s+2)})\) times uniform measure on that class.
Indeed the order of 16 modulo \(3^q\) is \(3^{q-1}\), by
\(\nu_3(16^{3^i}-1)=i+1\) from repeated cubing. Each possible
seed therefore uses only one residue class of crossing times
modulo \(3^{q-1}\). Sum the preceding atom bound over the central
window, using \(3^q\le(s+2)^{1/3}\). This is a bound for
subprobabilities, so any earlier restrictions can be dropped.
The next P blocks after crossing are fresh.

For \(0\le i\le P\) put \(t=t_0+\tau+i\) and \(h=A_t-v\),
so \(1\le h\le q\). Then
\[
    3^h r_t=u+z_i2^{d_t},\qquad
    z_i\equiv16^i z\bmod 3^h,\qquad
    |u|2^{-d_t}\le2^{-12}.
\]
The last inequality uses \(t-t_0\le E\), and the first two
use the surviving congruence for K, cancelling \(3^{v+3}\).
If the distance of \(16^i z/3^h\) from the integers is at least
\(1/4\), this vertex is good. For a fixed future with at least
P ones, the increasing list of h values contains \(\gg P\)
distinct values at least two, for all sufficiently large P,
since each increment is at most four. Test one i for each such h
in increasing order. Under a uniform seed, reveal the trits from
the bottom up. Conditional on the lower \(h-1\) trits, the next
trit is uniform, and multiplication by \(16^i\) permutes the three
possibilities. At least one of the resulting three fractions lies
in \([1/4,3/4]\). Thus the mean discount is \(O(e^{-c_\beta P})\)
by successive conditioning. The event with fewer than P ones
in the next P blocks also has exponentially small probability
in P. Applying the seed domination and using \(P\gg\log(s+2)\)
for large s proves (2), after reducing the exponent. Bounded s
require only a change of constant.

## 3. Charging side exits in the presence of other runs

Use only the **first occurrence** of each label within I. At a
side exit at date e put \(r=v-A_e\ge0\), the residual number of
ones to the old top. There is at most one such exit per label
in this section. We claim that for every \(\beta>0\), some
\(\delta>0\) gives
\[
 {\mathbb E}\exp\left(
       \delta\sum_{\rm first\ side\ exits}\log(1+r)
                                   -\beta G\right)\ll_\beta 1.  \tag{3}
\]
For a first occurrence touching the left end of I use the label
as seen there. Only exits within I are used.

Take \(T=\lfloor c_* r\rfloor\) with fixed \(c_*>0\) sufficiently
small in terms of \(c_0\). We require \(1000 T\le r\) and
\(e+T\le V\), possible since \(r\le C n\). Ignore \(T=0\)
for now. On the next T transitions this label still has residual
at least \(996 T\). At the exit \(L-4\le H_e<L\).
Associate to the label the positive function
\[
                 f_K(x)=16+|x-(L-5)|.
\]
Use it starting at e until time \(e+T\), or the first time
\(f_K(H_t)\ge 24T^{1/4}\), whichever comes first. Write \(\sigma\)
for that end time. The label is active at dates \(e\le t<\sigma\).
This rule and the decision to start are adapted.
Initially \(f_K(H_e)\le21\), and at every active time
\(f_K(H_t)\le21+4T\le25T\).

**Separation.** At a given vertex t, order the active labels
by decreasing T. If two have respective durations \(T_i\ge T_j\),
their difference is a nonzero multiple of
\(2^{d_t}3^{A_t+3+996T_j}\). By the formula for L,
\[
          \max(L_i-H_t,L_j-H_t)\ge 996T_j+11 .
\]
But \(L_j-H_t\le4+4T_j\). Thus
\(f_i(H_t)\ge 996T_j\) and \(f_j(H_t)\le25T_j\).
In particular there cannot be two with the same T.
Consequently, for \(z_i=1/f_i(H_t)\) on the active labels,
\[
                        \left(\sum z_i\right)^2\le4\sum z_i^2,
             \qquad \sum z_i\le1/8 .                             \tag{4}
\]
These weaker numerical bounds follow from geometric separation
and \(f_i\ge16\).

**Product estimate.** Let \(\Delta=H_{t+1}-H_t\) with
\(\mathbb E\Delta=0,\ |\Delta|\le4,\ \mathbb E\Delta^2=\sigma_0^2>0\).
For some small absolute \(b_0,\eta>0\) the one-step factor
\[
 D_t=\prod_{\rm active\ i}
       \left(\frac{f_i(H_t+\Delta)}{f_i(H_t)}\right)^\eta
          \exp\left(b_0\eta\sum_i z_i^2
                              -\eta\,1_{\{t\ \rm good\}}\right)  \tag{5}
\]
has conditional mean at most one. The exponential multiplies the
whole product once. Indeed at a good vertex the log of the product
is at most \(4\eta\sum z_i\le\eta/2\), so take \(b_0\le1\).
At a black vertex none of the absolute-value corners can be crossed,
since \(|H_t-(L_i-5)|\le4\) would force a good vertex by §1.
Each factor before exponentiation is \(1+\Delta a_i\), with
\(a_i=\pm z_i\). Put \(P(u)=\prod_i(1+u a_i)^\eta\).
For \(|u|\le4\),
\[
   P''(u)/P(u)=
          \eta^2\left(\sum_i\frac{a_i}{1+u a_i}\right)^2
               -\eta\sum_i\frac{a_i^2}{(1+u a_i)^2}.
\]
Since \(3/4\le1+u a_i\le5/4\), (4) makes this at most
\(-\eta\sum z_i^2/4\) for all sufficiently small \(\eta\).
Also \(P(u)\ge1/2\) by (4). Taylor expansion with the uniform
second derivative bound yields
\({\mathbb E}P(\Delta)\le1-\eta\sigma_0^2\sum z_i^2/16\).
This proves (5) for small enough \(b_0\). Empty products cause
no problem.

Multiply (5) over \(J\le t<V\). Successive conditioning bounds the
expectation by one. For each activated label its own factors
telescope to
\[
 \left(\frac{f_K(H_\sigma)}{f_K(H_e)}\right)^\eta
           \exp\left(b_0\eta\sum_{e\le t<\sigma} f_K(H_t)^{-2}\right)
                        \ \ge\ c\, T^{c'\eta}.                  \tag{6}
\]
Indeed a threshold hit yields the bound by itself. If no hit
occurs, the sum is at least \(T^{1/2}/24^2\) and the final
ratio before exponentiation is at least \(16/21\).
This proves the estimate with a constant loss per label, including
\(T=0\) after replacing T by \(1+r\).
To obtain (3) at *arbitrary* \(\beta>0\), note that the number
of labels used is at most \(G+1\). Raise the resulting inequality
to a sufficiently small positive power by Jensen, so both the
discount in (5) and the logarithm of all per-label losses together
cost at most \(\beta G+O_\beta(1)\).

## 4. Repeated labels and the scan

Repeated runs need no simultaneous estimate. On returning to a
label already seen, its entrance height satisfies \(0\le H_t-L\le4\).
Indeed the previous vertex had count at most v and the label
congruence already held. A previous height at least L would
have given the same black label. Conditional on this entrance,
the tail of the repeated run length is \(O((1+l)^{-1/2})\) at
length l, by the one-sided bound in [BALLOT, §1](../path/BALLOT.md)
applied to the centered four-bit increments. The same proof uses
only bounded overshoot and the \(O(1/\sqrt j)\) maximal binomial
atom at block date j. In particular we can multiply a small fixed
positive power of \(1+l\) over these runs for a constant cost per
run in conditional expectation. More precisely, divide each factor
by a common upper bound on its conditional expectation at entrance
and iterate to successive run ends. Search for the next such
entrance is adapted. The number of runs of any kind is at most
\(G+1\), so Jensen as in §3 gives, for any \(\beta>0\),
\[
  {\mathbb E}\exp\left(
     \delta\sum_{\rm repeated}\log(1+l)-\beta G\right)\ll_\beta1
                                                                    \tag{7}
\]
for some \(\delta>0\).

For the remaining argument scan from J through I. Whenever the
current vertex is black, use the remaining part of its run, even
if the scan entered in the middle. Write l for the number of
black vertices until exit and s for the count gap **at scan
entrance**. Stop without charging the last run if its exit does
not lie in I. After a count exit include the P subsequent blocks
of §2 and resume searching at the vertex after the last observation.
After a side exit resume at the next vertex. Thus the count-exit
observation intervals are disjoint. Good search vertices can
simply be passed over.

There are three estimates, conditional on the current black vertex.
In each restricted expectation multiply the integrand by the event
indicator and keep the original conditional law at entrance.

* At a count exit (2) bounds the expectation of the discount on
  its observations by \(C_\beta(1+s)^{-c_\beta}\) on that event.
* At a side exit with residual \(r\le (1+s)^{1/4}\), the probability
  is \(O((1+s)^{-1/4})\). Indeed the height at the exit belongs to
  \([L-4,L)\) and the number of additional ones is \(s-r\).
  For each allowed integer r these conditions give at most two
  possible times, each \(\gg s\) for large s. The corresponding
  binomial atom is \(O(s^{-1/2})\).
* The conditional expectation of
  \((1+l/(1+s))^2\) on all completed runs is bounded by an absolute
  constant. Up to the vertex just before exit there are at most s
  additional ones, so the tail beyond \(C(1+s)\) is exponentially
  decaying by a binomial bound.

Consequently we can put a positive log weight on
\(1+l/(1+s)\) for every processed run, and on \(1+s\) for count
exits and for the indicated small-residual side exits. More
precisely let W denote the sum of the respective logarithms. For
any \(\beta>0\) there exists \(\delta>0\) with
\[
                {\mathbb E}\exp(\delta W-\beta G)\ll_\beta 1 .   \tag{8}
\]
Indeed first use the discount \(e^{-G_*}\) on count exits and
Cauchy–Schwarz with (2) and the other two estimates to get a
constant conditional expectation bound on the weighted factor
for a small fixed power. On an unfinished run the factor is one.
Divide by this constant at each processed stage, iterate by
conditioning at the successive scan entrances and then use
Jensen as in (7). There are at most \(G+1\) stages and the total
count-exit discount uses at most G good vertices.

To finish, the skipped vertices after count exits number at most
\(\sum_{\rm count} (1+P(s))\ll G+1+W\), since
\(P(s)=O(\log(1+s))\). They account for at most that much logarithmic
weight, using \(\log(1+x+y)\le\log(1+x)+y\).
An unfinished final run costs \(O(\log(n+1))\).
Charge all repeated runs to (7). In a remaining processed run,
\[
     \log(1+l)\le\log(1+s)+\log(1+l/(1+s)).
\]
The first term is in W except possibly for a large-residual
side exit. For that exit \(\log(1+s)\le4\log(1+r)\) and
the original run is the first one of its label, so it is
charged in (3). This remains true if a short initial part of
the run was skipped, because v and the eventual exit are unchanged.
It follows that the sum in (1) is bounded by an absolute constant
times the three nonnegative sums of (3), (7), (8) together with
\(G+1+\log(n+1)\). Apply Hölder to those three estimates,
decreasing the positive exponent to absorb G into the prescribed
discount. This proves (1). One may first reduce \(\xi\) to at most
one and the positive exponent to at most one, giving an absolute
power of \(n+1\) from the unfinished run.

## Why this is a different cost estimate

A single crossing can contain many black runs when the walk passes
below a side and then continues beneath the old triangle. Charging
only disjoint complete crossings need not control the sum of their
individual log lengths. The residual at an early side exit funds
the missing weight. The argument in §3 runs all its outstanding
distance tests concurrently, without making any independence
assertion about those tests or dropping the newly formed runs.
