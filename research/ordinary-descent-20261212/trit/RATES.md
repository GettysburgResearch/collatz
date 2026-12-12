# Early total stopping times and progression counts at the same two clocks

**Proposed written theorem.** Let \(\tau\) be the first arrival
at 1 for the shortcut map as in [ORDINARY](ORDINARY.md), with
\(\tau=\infty\) on failure. For \(a>a_*=1/\theta_*\), put
\[
  D(a)=a\log2-\log3,\qquad f(a)=a\log a-(a-1)\log(a-1)-\log3,
  \qquad t(a)=a/D(a),\quad E(a)=f(a)/D(a).
\]
All logarithms are natural. The function t is strictly
decreasing, \(t(2)=2/\log(4/3)\).

There is an absolute \(\sigma>0\), and we set
\[
               I_X=[X,X(1+(\log X)^{-\sigma})).
\]

1. **Lower bound at both clocks.** Fix \(a>a_*\) and
   \(\epsilon>0\). For some \(\delta>0\), at every sufficiently
   large real X there are single integers \(L_X,n_X\) with
   \[
     L_X=t(a)\log X+O(\sqrt{\log X}),\quad
     n_X=\log X/D(a)+O(\sqrt{\log X})                           \tag{1}
   \]
   such that every progression \(u\bmod d,\ 1\le d\le X^\delta\)
   contains at least \(X^{E(a)-\epsilon}\) integers in \(I_X\)
   with \(\tau(x)=L_X\) and \(Q_{L_X}(x)=n_X\).
   The clocks here can be chosen independently of all the
   progressions and of the desired exponent accuracy.
2. **Exact early large deviations.** For
   \(1/\log2<t\le t(2)\), take the unique \(a\ge2\) with
   \(t(a)=t\). Uniformly for any \(d=X^{o(1)}\) and any
   \(u\bmod d\),
   \[
   \boxed{\displaystyle
     \#\{x\in I_X:x\equiv u\bmod d,\ \tau(x)\le t\log X\}
                                 =X^{E(a)+o(1)}.}              \tag{2}
   \]
   The exponent is the same in \([X,2X)\) and also for
   the test \(\tau(x)\le t\log x\). For the clocks in (1)
   the count of their simultaneous exact values in \(I_X\)
   has this exponent for all \(a\ge2\).
   For \(t>t(2)\) the early **cumulative** exponent is one.
   The estimate (1) by itself does not give matching upper
   bounds for individual late dates.

The lower bound combines the exact-clock construction of
ORDINARY with [LOGARITHMIC](LOGARITHMIC.md).
The upper bound uses [EXCURSIONS](../kepler/EXCURSIONS.md)
and its explicit role for the positivity of the target.

## 1. A common clock in all the progressions

Write \(w=(\log X)^{-\sigma}\). Choose \(y=5\).
Take n within \(O(\sqrt{\log X})\) of
\(\lfloor\log X/D(a)\rfloor\) and \(L=an+O(\sqrt{\log X})\)
so that
\[
                w/4 < \log5+L\log2-n\log3-\log X < w/2 .       \tag{3}
\]
Indeed use \(\|h\log_2 3\|\gg h^{-C}\) as in
[LIFTS](LIFTS.md). Dirichlet approximation gives a positive
\(h\ll 1/w\) with \(\|h\log_2 3\|\le w/100\).
Multiples of this h through \(O(w^{-(C+1)})\) give a
\(w/100\)-net, so (3) follows on choosing
\(\sigma<1/(2(C+1))\). These choices need no exponent
tolerance or modulus. Take \(L_X=L+4,\ n_X=n+1\).

We count paths of length L with n odd departures to 5.
Use the regular blocks of ORDINARY §1, chosen to lose at
most an arbitrarily small \(\epsilon_1>0\) in their log
counts per gap relative to \(f(a)\), for clock ratios in
a fixed neighborhood of a. The block lengths are N and
\(N+1\), their minimum real expansion is \(R>1\), and
their real inverse offsets are bounded by a fixed C
as in that proof.

Reserve at the end of the backwards construction the
complete branch of LOGARITHMIC (2), of grade q and clock H
for all the progressions simultaneously, with
\(q\le H\ll\log(2X^\delta)\).
In particular, at every positive odd unit after the regular
blocks we may choose a completion leading to **any**
specified residue u modulo \(d\le X^\delta\), including
those forcing an even x. The real offset of this last
branch has magnitude at most \(3^q\), since it is a sum
of q terms \(3^{j-1}2^{-s_j}\) at strictly increasing
backward odd dates \(s_j\). The expansion is \(2^H/3^q\).
When this offset is viewed at the start of the regular
blocks it is divided by at least \(R^k\) for k such blocks.
We will have \(k\ge n/(2(N+1))\), so choose \(\delta\)
sufficiently small that \(3^q/R^k\le1\) for large X.

Choose a first inverse gap g keeping a unit at 5 with
\(g=O(\log\log X)\) and
\[
                 2^{-g}\big(1+3(C/(1-R^{-1})+1)\big)<w/20 .
\]
Allocate \(n-q-1\) gaps to the regular blocks and total
clock \(L-H-g\) by the rounding argument of ORDINARY.
For small enough fixed \(\delta\), the ratios lie in the
allowed neighborhood, \(q\le n/3\), and the asserted lower
bound on k holds. The total inverse offset at 5 is positive
and less than \(w/20\), so (3) puts x in \(I_X\) for all
large X. The first arrival at 1 is exactly at \(L+4\)
by the argument at 5 in ORDINARY. The last four steps
contribute one odd departure.

For each progression separately the regular choices yield
at least
\[
                 \exp\{(n-q-1)(f(a)-\epsilon_1)\}
\]
different starts. Even if the last branch ends at an even
x, distinct regular words cannot agree at x. Iterate forward
H steps first, then use the unique valuation sequence to
recover the regular words. Taking \(\epsilon_1\) small,
then \(\delta\) small, proves (1).

## 2. A matching upper exponent for fast arrivals

It suffices to count the entire octave \([X,2X)\).
Suppose \(T^L x=1\) for the first time and write
\(n=Q_L(x)\). Since all positive states before first
arrival are distinct, multiplying the equations gives
\[
       \log x=L\log2-n\log3-
          \sum_{\substack{0\le i<L\\T^i x\ {\rm odd}}}
                         \log(1+1/(3T^i x))
             = L\log2-n\log3+O(\log(2+L)).                     \tag{4}
\]
Indeed the absolute correction is bounded by one third
of a harmonic sum. Separate off all initial even steps
of x before the first odd state. At root 1 this leaves a
legal inverse word of n gaps and cost at most L, permitting
a nonunit final arrival. With the initial even count given,
the word determines x.

Consider \(L\le t\log X+o(\log X)\). There are only
\(O((\log X)^3)\) triples of clock, grade and initial even
count. Take a largest class and a subsequence with
\(L/\log X\to t'\le t\). By (4),
\(t'\ge1/\log2\). If equality holds then \(n=o(\log X)\).
There are at most \(\binom Ln=X^{o(1)}\) words, by counting
compositions of cost at most L, including the empty case.
Otherwise for the unique \(a'\ge a\) with \(t(a')=t'\)
we have
\[
              n/\log X\to 1/D(a'),\qquad L/n\to a'.
\]
Apply EXCURSIONS (1) at the positive root 1 to give at most
\(X^{E(a')+o(1)}\) possibilities. On \([2,\infty)\), E
is nonincreasing. Indeed the numerator of its derivative
is \(f'D-f\log2\), zero at 2 with derivative \(f''D<0\).
This proves the claimed upper exponent for cumulative
and exact counts, including the test with \(\log x\).

For the cumulative lower bound, use (1) at any fixed
ratio slightly larger than a. Its time constant is
strictly smaller than t, so the indicated dates fit.
Let the ratio decrease to a and the exponent error tend
to zero. For \(t>t(2)\) use \(a=2\). This proves (2)
and all the stated variants.
