# Quantitative simultaneous returns by shifting the grade

**Proposed written theorem.** This strengthens
[MULTIPLIERS](MULTIPLIERS.md) on clocks with an adjustable
number of ones. The improvement uses the quantitative
neighborhood estimate in
[PR229, SHARP (1)](https://github.com/GettysburgResearch/collatz/blob/46657d97a124a06125db19a9890f46edc367a3a3/research/pursuit-20261211/arithmetic/SHARP.md)
and the central prefix counts of [RETURN_TRACE §§2–3](RETURN_TRACE.md).
As there, use
\[
 T(2v)=v,\quad T(2v+1)=3v+2,\qquad
 Q_i(x)=\#\{0\le h<i:T^h x\text{ odd}\}.
\]

For \(n\ge1\) and an integer grade J put
\(K=4^n/3^J\). For an integer k let \(P_{n,J}(k)\) count
distinct odd \(v\ge3\) such that
\[
   T^{2n}(kv)=v,\qquad Q_{2n}(kv)=J,\qquad
         kv,T(kv),\ldots,T^{2n}(kv)\text{ are distinct}.         \tag{1}
\]
Below k is restricted to
\[
        \delta K\le k\le(1-\delta)K,\qquad k\equiv u\pmod d       \tag{2}
\]
with \(0<\delta<1/2\), d odd and \(d\le K^\eta\), for some
absolute \(\eta>0\). Sums and counts in k use (2).

* If all positive integer paths are bounded then
  \(P_{n,J}(k)\ll_\delta 1\) for every grade, as in
  MULTIPLIERS. This uses the equality of the correction to
  \(k/K\) and the reciprocal packing on simple paths.
* If any trajectory escapes, for every fixed
  \(0<\epsilon<1/2\) there is a \(\delta>0\) and, for every
  sufficiently large n, a choice
  \[
                n\le J\le n+n^{1/2+\epsilon}
  \]
  such that uniformly in the progressions (2),
  \[
       \max_k P_{n,J}(k)\gg\sqrt{\log n},\qquad
       \frac dK\sum_k P_{n,J}(k)^p
                        \gg_p (\log n)^{(p-1)/2}\quad(p\ge1).    \tag{3}
  \]
  The bounds still hold using a **single** list of
  \(O(\sqrt n)\) targets on one orbit, each
  \(\le\exp(n^{1/2+\epsilon})\).
* Suppose an escaping trajectory satisfies
  \(\limsup_i i^{-1}\log T^i a>0\). There is a fixed
  \(\delta>0\) such that for infinitely many n one can
  choose \(n\le J\le (1+\epsilon)n\), and a list of
  \(\asymp\sqrt n\) targets on this trajectory, all
  \(\le\exp(\epsilon n)\), giving the following sharp orders
  for a subcount \(P'\). For each listed target
  \(v=T^i a\), retain only returns passing through a at date
  \(2n-i\), with a chosen odd unit on the escaping trajectory
  as in §1. Uniformly in the progressions,
  \[
  \begin{split}
     \frac dK\#\{k:P'(k)>0\}
        &\asymp \frac dK\#\{k:P'(k)\ge c\sqrt n\}
            \asymp n^{-1/2},\\
     \frac dK\sum_k P'(k)^p&\asymp_p n^{(p-1)/2}\quad(p\ge1) .   \tag{4}
  \end{split}
  \]
  Here \(c>0\) is fixed. In particular there would be a
  positive fraction of **all** the chosen targets returning
  for each of many common multipliers. The constant
  \(\epsilon>0\) in this assertion can be arbitrarily small.

In the two escape implications all choices apart from k are
made before choosing the progression. Implied constants may
depend on the fixed trajectory and on \(\epsilon\). These
results do not prove an upper bound on the number of returns
for a putative escaping orbit.

## 1. Keeping the central estimate at later orbit dates

Choose a fixed escaping odd unit a and put
\[
     y_i=T^i a,\qquad h_i=Q_i(a),\qquad
     V_i=3^{h_i}2^{-i}a/y_i .
\]
One can pass to a later odd unit without changing the positive
growth limsup. By [RECORD_CONES §1](RECORD_CONES.md), the
correction \(V_i\) decreases weakly from 1 and is bounded
below by an absolute positive constant. In particular
\(h_i\ge (\log_3 2)i-O_a(1)\).

Take an interval I of \(\lfloor\sqrt n\rfloor\) consecutive
dates, ending at r, with \(\gg\sqrt n\) odd sites. Assume
\(\sqrt n\le r\le\lambda n\), where \(\lambda>0\) is an
absolute small constant to be chosen, and set
\[
           J=n+\lfloor h_r-r/2\rfloor.
\]
For large n,
\(n\le J\le n+r/2\) and \(\log K\asymp n\).
For every odd \(v=y_i\) with \(i\in I\), count positive
sources x with
\[
        T^{2n-i}x=a,\qquad Q_{2n-i}(x)=J-h_i,\qquad
                         x\equiv vu\pmod{vd}.                    \tag{5}
\]
The input clock and its multiplier are
\[
      t=2n-i,\quad q=J-h_i=t/2+O(\sqrt n),\qquad
                R=2^t3^{-q}=K v V_i/a.
\]
The local estimate (7) of RETURN_TRACE applies with
\(n' = \lfloor t/2\rfloor\) in that estimate. Since a is a
fixed unit with \(H(a)>0\), the unrestricted count in (5)
without the progression is \(\asymp_a R/\sqrt n\).
Every source lies in \([1,aR]\). As
\(v\le a 2^r\), by taking \(\lambda,\eta\) sufficiently
small, \(vd\) lies in the small-power range of the
progression theorem in RETURN_TRACE §3 with its error power
5. The date t exceeds a quarter of the binary log of the
interval length. Thus the count in (5) is
\[
                         \asymp_a K/(d\sqrt n).                  \tag{6}
\]
The resulting \(k=x/v\) gives (1), by appending the i
dates from a. The whole segment escapes and is simple. Its
correction is \(k/K\), bounded below by an absolute constant
and, for \(i>0\), above by \(3a/(3a+1)\) since it includes
the odd departure from a. This gives a single \(\delta>0\)
for (2).

In counting all returns for these v we can also use (5)
as a lower bound. For an upper bound on the **support** and
first moment we must pay attention to the other paths into v:
a path ending at v need not have passed through a.

## 2. Restriction to the preassigned path

For each target retain in \(P'\) only the returns with the
two clock conditions at a in (5). The grade at that visit is automatic for (1). The lower bounds on the unrestricted \(P\) in (3)
and on large multiplicities in (4) need no such tests.

Let \(C_a\) be the closure of the correction products up to a
first visit to a. A trajectory reaching a cannot have visited
a earlier, since a escapes. Every ratio retained above belongs
to \(V_i C_a\). Put
\[
                        \omega_I=\max_{i\in I}|V_i-V_r|.
\]
All such products are in the \(\omega_I\)-neighborhood of
\(V_r C_a\). SHARP bounds the length of the
\(s\)-neighborhood of this last set by
\(O_a(1/\sqrt{\log(1/s)})\) for small s, uniformly since
\(V_r\) is bounded below. Thickening the lattice points
by intervals of length \(d/K\) gives
\[
 \frac dK\#\{k:P'(k)>0\}
       \ll_a \bigg(\log\frac1{\omega_I+d/K}\bigg)^{-1/2}         \tag{7}
\]
when the scale tends to zero. By (6),
\[
      \frac dK\sum_k P'(k)\asymp_a 1,\qquad P'\le\sqrt n.        \tag{8}
\]
Here all target sites are distinct by escape. Thus whenever
\(\omega_I\ll n^{-c_0}\) with fixed \(c_0>0\), (3)
follows by Hölder. If \(\omega_I\ll e^{-c_0 n}\), the
upper bounds in (4) follow immediately. The part of the
first moment from \(P'<c\sqrt n\) is then arbitrarily small
for sufficiently small c by (7). The upper bound in (8)
gives the lower count in (4), and the moment lower bounds
follow.

## 3. Finding the intervals

For the first assertion let
\(N=\lfloor n^{1/2+\epsilon}/2\rfloor\).
On the dates from \(\lfloor N/3\rfloor\) to N, the number of
odd sites is at least
\((\log_3 2-1/3)N-O_a(1)\), using the lower bound for
\(h_N\). Partition into intervals of length
\(\lfloor\sqrt n\rfloor\), discarding a remainder. There
are \(\gg n^\epsilon\) intervals each with
\(\gg\sqrt n\) odd sites. The sum of their oscillations
\(\omega_I\) is at most 1 by monotonicity. Hence one has
\(\omega_I\ll n^{-\epsilon}\). This gives the asserted
grade and size ranges and (3).

For the second assertion choose infinitely many r attaining
a running maximum of
\(S_r=b h_r-a_0 r\), where here \(a_0=\log2, b=\log3\),
with \(S_r\ge c_1 r\) for some \(c_1>0\).
Indeed \(S_i=\log y_i+O_a(1)\), and one can take the
running maximum up to a sequence of dates with positive
linear growth. Use \(n=\lceil r/\lambda'\rceil\) with
\(0<\lambda'<\min(\lambda,\epsilon/2)\) fixed, and the
interval of length \(\lfloor\sqrt n\rfloor\) ending at r.
For large r this interval has \(\gg\sqrt n\) odd sites by
\(S_r\ge S_i\) at its left endpoint. On the entire interval
\(S_i\ge c_1 r-O(\sqrt n)\), so \(y_i\ge e^{c_2 n}\) for
some \(c_2>0\). Each change of \(V_i\) is at most
\(1/(3y_i+1)\). This proves exponential smallness of
\(\omega_I\), with the stated grade and size restrictions,
and finishes (4).
