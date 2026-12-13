# Common return times for a positive fraction of multipliers

**PROPOSED written theorem, conditional on the cited analytic inputs.**
This is a population constraint on an unbounded ordinary trajectory.
It does not exclude such a trajectory or any additional cycles.

Use natural logs, the positive shortcut \(T(2x)=x,\ T(2x+1)=3x+2\),
and write \(Q_t(x)\) for the number of odd departures in t steps.
Let
\[
 R(t,q)=2^t3^{-q},\qquad \nu=\log 2-\tfrac12\log 3,\qquad
 U_t(x)=\frac{x}{R(t,Q_t(x))T^t x}
       =\prod_{\substack{i<t\\T^ix\ {\rm odd}}}\frac{3T^ix}{3T^ix+1}.
\]
For a multiplier k and a target v call
\[
       T^t(kv)=v,\qquad Q_t(kv)=q,\qquad
       kv,T(kv),\ldots,T^t(kv)\ \text{all distinct}              \tag{1}
\]
a simple return with clock \((t,q)\). Its correction product is
\(k/R(t,q)\), the same for every target at that clock.

## 1. Statement

There is an absolute \(h_0>0\). Fix **any** \(0<h<h_0\), put
\(n=\log K,\ Y=K^h\), and take \(K\) large.

* If every positive orbit is bounded, then at each fixed
  \(0<\delta<1/2\), **all** returns (1) with
  \(\delta\le k/R(t,q)\le1-\delta\) have v bounded in terms of
  \(\delta\), uniformly in \(k,t,q\).
* If a positive orbit escapes, there exist \(c,\delta>0\) such that
  the following holds for **every** sufficiently large K.
  Choose a list of \(\asymp n\) distinct odd targets
  \[
                         Y^{1/2}\le v\le Y
  \]
  on this orbit. The list can be chosen before any modulus or
  residue. For **each** \(1\le D\le Y\) and **each** residue u,
  at least \(cK/D\) integers
  \[
                         K\le k<2K,\qquad k\equiv u\pmod D
  \]
  have simple returns at \(\ge cn\) different listed targets,
  with \(t\le 2Y\) and
  \(\delta\le k/R(t,q)\le1-\delta\). For each such k one
  can keep \(\ge cn\) targets and partition them into groups
  \[
    \boxed{\quad\text{at least }c\sqrt n\text{ targets per group,
           each group with a single common }(t,q).\quad}        \tag{2}
  \]
  There is no oddness restriction on D.

Thus to exclude escape it would suffice, for instance, to show on
one sequence of octaves that a vanishing fraction of some such
progression has even **one** group of size \(c\sqrt{\log K}\),
for every fixed \(c,\delta>0\). The clocks are allowed to depend on k.
The target scale and the time limit can use an arbitrarily small
fixed positive power. The conclusion uses the same clock on each
whole group, including both its duration and its grade.

The starting point is the single-clock argument in
[PR 231, SHIFTED_MULTIPLIERS](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/SHIFTED_MULTIPLIERS.md).
There the sharp \(\sqrt n\) multiplicity regime on linear clocks
requires positive limsup exponential growth. We take a window just
before the **first crossing** of a small power of K. This also works
for arbitrarily slow escape. Varying time and grade together, then
using uniqueness of first arrival, gives positive proportions of
multipliers. The choice of central clocks for each target separately
allows linearly many prescribed binary digits of k.

## 2. Short segments and three inputs

We prove a statement on arrivals at a fixed positive target a first.
The application to (1) then follows by attaching the actual subsequent
orbit of a. The same arrival counts can occur on the standard
component, as §6 illustrates.

Let \(L=\lfloor hn/20\rfloor\). Take a positive segment
\(y_{j-L},\ldots,y_j\), with \(y_{s+1}=T y_s\), and write
\[
 v=y_j\in[Y/2,Y],\qquad
 r_i=j-i,\qquad g_i=Q_{r_i}(y_i),\qquad
 v=3^{g_i}2^{-r_i}y_i+\beta_i .                                  \tag{3}
\]
Use a list I of \(\gg_h n\) indices \(j-L\le i<j\) with distinct
odd \(y_i\in[Y^{1/2},Y]\). Here and below the constants may depend
on a, h and the lower constant in the size of I. For every such i,
\[
            0\le\beta_i\le (3/2)^L-1,\qquad
                       \beta_i/v\ll K^{-h/2}.                    \tag{4}
\]
Indeed the largest intercept is obtained with all bits odd.

Here are the analytic inputs.

* [RC (1), (2), (7) and §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
  At a fixed ternary unit \(A\ge3\), for \(b\to\infty\) and
  \(|p-b/2|\le C\sqrt b\), there are
  \(\gg_C R(b,p)/\sqrt b\) starts w with \(T^b w=A,\ Q_b(w)=p\)
  at a strict record of \(22t-35Q_t\). All lie in
  \([(A-C_0)R(b,p),AR(b,p)]\) for an absolute \(C_0\).
  We also use the simple-path packing estimate from §1.
* [LP (1), translated progressions](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md).
  At any date \(\ge\lfloor(\log_2 H)/4\rfloor\) the law of the
  exact endpoint and grade in a length H integer interval changes
  by \(O((\log H)^{-3})\) in total variation on any one prescribed
  class of an odd modulus \(\le H^\gamma\) for some absolute
  \(\gamma>0\).
* [SHARP (1), neighborhood bound](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/SHARP.md).
  Write \(C_a\) for the closure of products \(U_t(x)\) stopped
  at a **first** visit to a. Its real s-neighborhood has length
  \(O(1/\sqrt{\log(1/s)})\) for small s, by reflection and
  restriction to the finite arrivals. We need only the upper bound.

Fix \(h_0\le\min(1/100,\gamma/10)\). In the arrival calculation
use either an odd escaping ternary unit \(a>100(C_0+1)\) with
\(A=a,\ s=0\), or \(a=4,\ A=2^s a>100(C_0+1)\) with fixed s.
For escape take a sufficiently late odd point, possible since there
are infinitely many odd departures and all states after the first
one are ternary units. A visit to A produces a first visit to a
after s further steps. In the escaping case this is because a
cannot repeat. In the second case 4 cannot have occurred before
A since the subsequent orbit of 4 stays below A.

## 3. A family of central clocks

For the prescribed class write \(D=2^\ell d\) with d odd,
\(0\le\ell\le hn/\log 2\). For \(i\in I\), the initial
\(\ell\) parities at \(k y_i\) are fixed by the class. Write
\[
 T^\ell(k y_i)=\mu_i k y_i+\xi_i,\qquad
 \mu_i=3^{p_i}2^{-\ell},\qquad p_i=Q_\ell(k y_i),\qquad
                         0\le\xi_i\le (3/2)^\ell .
\]
Put
\[
 B_i=g_i-p_i-(r_i-\ell)/2,\qquad
 m_i=\frac{\log(Kv/a)-B_i\log3}{\nu}.
\]
We have \(|B_i|\le(L+\ell)/2\le hn\) and \(6n<m_i<8n\)
with margins \(\gg n\) for large K. Allow integer m and q with
\[
  |m-m_i|\le\sqrt n,\qquad
                1.3\le \frac{a R(m,q)}{Kv}\le1.5.                \tag{5}
\]
Each i admits \(\asymp\sqrt n\) such pairs and there are \(O(n)\)
pairs in the union. Indeed at fixed m at most one q is possible.
Its existence tests the rotation \(m\log_3 2\) on an interval
modulo one of fixed positive length \(\log_3(1.5/1.3)\).
Irrational rotation equidistribution is uniform in the starting
point and translate of this interval, by a finite mesh of bounding
intervals.

For a pair in (5) require
\[
       T^{m+r_i}(k y_i)=a\ \text{for the first time},\qquad
                         Q_{m+r_i}(k y_i)=q+g_i.                 \tag{6}
\]
We claim that for every eligible i and pair, the number of k
in the octave and class satisfying (6) is
\[
                              \gg \frac{K}{D\sqrt n}.             \tag{7}
\]
First remove the fixed \(\ell\) steps and reserve the final s
halvings. The intervening clock and multiplier are
\[
 b=m+r_i-\ell-s,\qquad p=q+g_i-p_i,\qquad
 R'=R(b,p)=R(m,q)2^{r_i}3^{-g_i}\mu_i 2^{-s}.
\]
In particular \(p-b/2=q-m/2+B_i+s/2=O(\sqrt n)\) by (5)
and the definition of \(m_i\). Also \(5n\le b\le9n\) and
\(n/2\le\log R'\le 2n\) for all large K.

Take the integer interval of w with
\[
                   0.98 A R'\le w\le A R'.
\]
It contains the entire RC cell. Every w there in the progression
of \(\mu_i k y_i+\xi_i\), \(k\equiv u\bmod D\), gives k in
the required octave. Indeed its upper endpoint divided by
\(\mu_i y_i\) is \(aR(m,q)/(v-\beta_i)\) by (3).
Use (4), (5) and \(\xi_i/(\mu_i y_i)=o(K)\) to get both
endpoints after subtraction. The progression spacing is the
**odd** integer
\[
                     d\,3^{p_i} y_i\le K^{4h}.
\]
The number H of integers in the interval is \(\asymp A R'\).
Hence the spacing is \(\le H^\gamma\) and
\(b\ge(\log_2 H)/4\) for large K.

Apply LP to the event \(T^b w=A,\ Q_b(w)=p\).
Its unrestricted probability is \(\gg_A n^{-1/2}\) by RC.
The strict-record predicate was used only to lower bound this
unrestricted probability. It has **not** been included in the
LP event. The LP error is \(O(n^{-3})\), so the number of
successful w on the progression is
\[
             \gg \frac{A R'}{d\,3^{p_i} y_i\sqrt n}
                  \asymp \frac{K}{D\sqrt n}.
\]
The affine relation for the initial bits is an exact bijection
with the k progression. This proves (7), including first arrival
by the choice of A in §2.

## 4. Concentration at each clock and counting across clocks

Let \(N_m(k)\) count the indices i satisfying both (5) and (6),
with value zero if q does not exist. At a fixed m with any hits,
(3) and (6) give
\[
 \frac{k v}{a R(m,q)}
       =\frac{U_{m+r_i}(k y_i)}{1-\beta_i/v}.
\]
The numerator on the right belongs to \(C_a\). Consequently the
left side, which no longer contains i, lies within \(O(K^{-h/2})\)
of \(C_a\). Its progression spacing is comparable to \(D/K\).
Thicken each occupied point by half that spacing. By SHARP,
\[
                \#\{k:N_m(k)>0\}\ll K/(D\sqrt n).                \tag{8}
\]
This upper bound charges the union over i **once**.

On the other hand, by (7) and the number of eligible pairs,
\[
      \sum_k\sum_m N_m(k)\gg nK/D,\qquad
                     \sum_m N_m(k)\le |I|\le L.                 \tag{9}
\]
The second bound holds separately at every k, because a given
i can reach a for the first time at only one date. The terms
\(0<N_m(k)<c_1\sqrt n\) contribute \(O(c_1 nK/D)\)
by (8) and the \(O(n)\) possible m. Choose \(c_1>0\) sufficiently
small. From (9), at least \(c_2K/D\) different k have at least
\(c_2 n\) hits retained in groups \(N_m(k)\ge c_1\sqrt n\).
This proves the arrival version of (2).

## 5. The return theorem

Suppose an orbit escapes. Start it at a as in §2, use \(y_i=T^i a\)
and let \(j+1\) be the **first** date with \(y_{j+1}\ge Y\).
Then \(v=y_j\) is odd, \(Y/2\le v<Y\), \(j<Y\) by simplicity
(up to integer rounding), and \(j>L\) by the bound \(T x\le2x\).
The preceding L states satisfy \(Y^{1/2}\le y_i<Y\) for large K.
There are \(\gg L\) odd sites among them. In fact (3)–(4)
give \(3^{g_{j-L}}2^{-L}\ge 1/3\) for large K. Take those odd
sites as I. All indices in I are positive.

For every hit in (6) attach the next i steps from a. This gives
\[
              t=m+j,\qquad Q_t(k y_i)=q+Q_j(a),\qquad
                             T^t(k y_i)=y_i .
\]
Thus every retained group uses a single common clock, and
\(t\le Y+9n\le2Y\). The entire segment is simple as it escapes.
The correction product is bounded below by an absolute positive
constant by RC §1. It is at most \(3a/(3a+1)<1\) because it
contains the odd departure at a. This supplies \(\delta\)
and proves the second assertion of §1.

For the converse, the reciprocal sum over all states above B on any
simple segment is \(O(B^{-\sigma})\) for some absolute \(\sigma>0\)
by RC §1 and dyadic summation. Since \(1-U_t\) is at most the sum
of \(1/(3x+1)\) over odd departures, a product at most \(1-\delta\)
requires a visit to a fixed finite set. If all orbits are bounded,
the union of the forward orbits of this set is finite. It contains
every target v in question. This proves the first assertion.

## 6. A control inside the standard component

Choose \(j=L\), \(b_0=\lceil Y/(3\cdot 3^L)\rceil\), and
\[
                  y_i=2^{L+1-i}3^i b_0-1\qquad (0\le i\le L).
\]
These form a strictly increasing all-odd segment with
\(y_L\in[Y/2,Y]\) and \(y_0\ge Y^{1/2}\) for large K.
Use \(I=\{0,\ldots,L-1\}\), \(a=4\). Sections 2–4 apply verbatim.
In particular for a positive fraction of k, \(\gg n\) different
starts \(k y_i\) first hit 4 in groups with common
\[
                \big(\text{arrival time}+i,\quad
                        \text{arrival grade}+i\big)=(m+L,q+L).
\]
For \(D=1\), \(B_i=(L-i)/2\) so each m accommodates at most
\(O(\sqrt n)\) different i in (5). There are then
\(\gg\sqrt n\) such groups for each of the selected k.
The slopes \(y_i/y_{i'}\) for distinct \(1\le i,i'<L\)
are ratios of different odd ternary units, hence are never
powers of 3. They approach ratios of powers of 2 and 3 to
high relative precision.

This example limits attempts to rule out the necessary convergence
of many paths to one specified point by treating the scaled
first-arrival times as jointly independent. A proof still has to
exploit the continuation from that point back to the large targets
or some other feature of escape.

## 7. Several targets chosen before k

There is a version of (2) with **any fixed number of targets chosen
before the multiplier**. Here assume \(D\le Y\) with
\(v_2(D)\le\sqrt n\), including \(D=1\). For each fixed integer
\(p\ge2\) there is a constant \(B_p\). In the escape case, for
every sufficiently large K, one can choose p targets at dates in
a single interval of length \(B_p\) on the orbit in §5, such that
at least \(c_p K/D\) multipliers in the prescribed octave and class
satisfy (1) **simultaneously for all p targets at one clock per k**.
The choice of targets may now depend on the progression. The time,
size and correction restrictions in §1 still hold.

To prove this, use just the indices
\(j-\lfloor\sqrt n\rfloor\le i<j\) with \(y_i\) odd. Both in §5
and in §6 these number \(\gg\sqrt n\) by the same endpoint comparison
as in §5. Now \(|B_i|=O(\sqrt n)\), so there are only
\(O(\sqrt n)\) clock pairs in all of (5). The bounds (7) and (8)
continue to hold. The first bound of (9) becomes
\(\gg\sqrt n K/D\) and the last bound becomes \(\le\sqrt n\).
As before at least \(c_3K/D\) multipliers have **some** common
m for at least \(c_3\sqrt n\) different hits. Choose one such m
for each of these k.

Partition the short interval of dates into consecutive blocks
of at most \(B_p\) dates, taking
\(B_p\ge 4p/c_3\) fixed. Each selected k has \(\gg_p\sqrt n\)
blocks containing at least p of its hits. Otherwise the blocks
with fewer than p would account for at most
\(p(\sqrt n/B_p+1)\), and the others could not supply the rest.
There are only \(O_p(\sqrt n)\) possible p-tuples in these
blocks. Counting pairs of a multiplier and one such tuple proves
the assertion by averaging.

### A diagonal atom for first arrivals

For the standard example of §6, take \(D=1\) and use the same
argument on the arrival side. There are p fixed slopes for each K,
\(y_{i_1},\ldots,y_{i_p}\), with pairwise ratios outside
\(2^{\mathbb Z}3^{\mathbb Z}\), and a constant \(c_p>0\) such
that for at least \(c_pK\) multipliers in the octave,
\[
                 \tau_4(k y_{i_b})+i_b
            \quad\text{is the same finite integer for every }b .
\]
Here \(\tau_4\) is the first visit time to 4. The corresponding
grades plus \(i_b\) also agree. This is a statement on actual
finite arrivals.

For uniform k on the octave, assign \(+\infty\) to missed arrivals
and put
\[
            Z_b=\frac{\tau_4(k y_{i_b})-\nu^{-1}\log(k y_{i_b})}
                            {\sqrt{\log K}} .
\]
On those simultaneous hits \(|Z_b|\ll1\) by (3)–(5), since
\[
 \nu(m+r_i)=\log(Kv/a)-g_i\log3+r_i\log2+O(\sqrt n)
           =\log(K y_i/a)+O(\sqrt n).
\]
Also \(|Z_b-Z_1|\ll_p n^{-1/2}\) by the bounded span of the dates.
Thus every weak subsequential limit on the compactified product
puts mass at least \(c_p\) on a **bounded** part of the full
diagonal. Apply the closed-set inequality first with fixed positive
width about that part of the diagonal and then let the width go
to zero. In particular even a pairwise law giving zero mass to the
finite diagonal cannot hold uniformly at any fixed small power
of slope height. This does not address a subpower-height theorem,
since the constants can deteriorate as \(h\downarrow0\).

[Finite checks](check_packets.py) exercise the affine lift, the
dyadic progression removal, the product formula and the simultaneous
first-arrival phenomenon at 4. They give no asymptotic estimate.

## 8. A subpower time limit

There is a useful interpolation. Let
\[
        S=\log Y\longrightarrow\infty,\qquad S\le h_0 n,
             \qquad n=\log K .
\]
The constants in the following bound may be chosen independently
of the rate at which S grows. For the putative escaping orbit take
the same first upward crossing and the preceding
\(L=\lfloor S/20\rfloor\) dates before j. For every \(D\le Y\)
and residue u, at least \(c K/D\) multipliers in the octave and
class have at least \(c S\) simple returns of §5, with
\[
       t\le Y+9n,\qquad
       \text{size of each retained group}\ \ge
                          c\,\frac{S^{3/2}}{S+\sqrt n}.          \tag{10}
\]
The targets remain between \(Y^{1/2}\) and Y. Here c is fixed for
the chosen orbit, as is the lower and upper product margin.
For example, \(Y=\exp((\log K)^{1/3+\epsilon})\) with
\(0<\epsilon<1/6\) gives groups of size
\(\gg (\log K)^{3\epsilon/2}\) with \(t\le 2Y\).

To verify (10), use \(h=S/n\) in §§2–5. There are
\(\gg S\) odd indices since \(g_{j-L}\ge L\log_3 2-O(1)\).
All constants of (7) are uniform, since every centered clock
deviation is bounded by the same constant times \(\sqrt n\),
the length and modulus inequalities retain slack, and the
irrational rotation uses the same interval. The total number of
possible m is \(O(S+\sqrt n)\), by \(|B_i|\le S\).
In (8) the neighborhood now has radius \(O(e^{-S/2})\), giving
\(O(K/(D\sqrt S))\) multipliers at each m.
The lower incidence count is \(\gg SK/D\), the upper count per
multiplier is \(O(S)\), and discarding groups below the threshold
in (10) costs only \(O(c S K/D)\). This gives the assertion.
