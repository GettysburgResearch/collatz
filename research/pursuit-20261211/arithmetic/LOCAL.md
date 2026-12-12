# Individual high ternary digits at every base residue, and first arrivals from above

**Proposed written results, using the [transfer estimate](../symbolic/Symbolic63Transfer.md) and Wren's joint atom construction.** We obtain an estimate at **each** lifted residue, even after fixing the sum of the gaps and a real window of unit size. The observation theorem alone bounds a sum of errors. The change here is to realize each fixed base residue as a physical endpoint, which can be as large as required.

Write
\[
 \gamma=\log_2 3,\qquad
 a=\frac{(2-\gamma)^2}{\gamma(4-\gamma)}=0.0450019989\ldots,
 \qquad \alpha=\frac{2-\gamma}{4-\gamma}=0.1718555092\ldots .
\]
Fix \(C>0\) and \(\epsilon>0\). Take \(n\to\infty\), integer
\(|s-2n|\le C\sqrt n\), \(0\le d\le(a-\epsilon)n\), and put
\(Y=2^s/3^n\). The modulus \(3^d\) may thus be any power of three
up to \(Y^{\alpha-\delta}\) for any fixed \(\delta>0\), by choosing
a sufficiently small margin.

For independent gaps with \(\Pr(G_i=j)=2^{-j}\), \(j\ge1\), set
\(S_i=\sum_{l\le i}G_l\) and \(Z_n=\sum_{i=1}^n3^{i-1}2^{-S_i}\).
Use the ordinary real value for interval tests and the inverse of
two for modular tests. For any real interval J of **fixed positive
length**, in any location, define
\[
       H_k(z,J)=3^k\Pr(S_n=s,\ Z_n\in J,\ Z_n\equiv z\bmod 3^k).
\]
Then, uniformly in **all** \(z\bmod 3^{n+d}\) and translations of J,
\[
              H_{n+d}(z,J)=H_n(z,J)+O_A(n^{-A})                     \tag{1}
\]
for every fixed \(A>0\). Constants may also depend on the fixed
parameters and the length. Here the right side uses the reduction
of z. For every fixed \(\eta>0\), uniformly in **all units** z,
\[
               H_{n+d}(z,(0,\eta))\gg_{\eta,C,\epsilon} n^{-1/2}.   \tag{2}
\]
Thus (1) gives a relative error smaller than every inverse power
for these near-zero windows. We make no such relative assertion
for arbitrary translated J.

## Exact starting intervals and arbitrary targets

For any positive integer y prime to three, take \(0<\eta<1/4\).
Consider the odd positive integers
\[
            Y(y-\eta)< x < Yy,\qquad
            T^s x=y,\quad Q_s(x)=n,                                \tag{3}
\]
where \(T\) is the shortcut map and \(Q_s\) counts odd departures.
Write N for their number and \(N_b\) for the count on \(x\equiv b\bmod3^d\).
Then
\[
       N\gg_{\eta,C}Y/\sqrt n,\qquad
       N_b=3^{-d}N(1+O_A(n^{-A}))                                  \tag{4}
\]
uniformly in y and b. All states before this arrival **strictly exceed
y**. Thus these are first arrivals even if y is periodic. In addition to
the target and clocks, one may prescribe a long initial parity word as
described below. The region in (3) has length \(\eta Y\), independent
of how large y is.

## A word and its ordinary realization

For positive gaps \(g_1,\ldots,g_n\) of sum s let \(A_g=2^sZ_n\).
This is an odd positive integer. At a chosen positive endpoint y,
\[
             x=\frac{2^s y-A_g}{3^n}=Y(y-Z_n)                       \tag{5}
\]
is integral just when \(Z_n\equiv y\bmod 3^n\). When integral and
positive, it is odd and follows the indicated path to y. The last
gap \(g_1\) in forward time consists of an odd step followed by
\(g_1-1\) even steps. To undo it, \(w=(2^{g_1}y-1)/3\) is an odd
positive integer by the congruence, and the same equation holds for w
with the remaining list. This proves realization by induction. Conversely
an odd source uses its entire s-step word in reversed gaps, with no
initial zeros. Distinct lists give distinct sources for fixed \(n,s,y\).
The [Lean proofs](Local.lean) establish this equivalence and injectivity
using the exact shortcut equation.

If \(Z_n<1/4\), all earlier states are greater than y.
Here is a slightly stronger statement. For a path with
\(2^t v=3^q x+c\) and integer \(v\ge b\), if
\((3b+1)c<2^t v\), every state before v is greater than b.
Undoing an even step replaces v by \(2v\) and keeps the inequality.
For an odd last step from w the new carry is \(3c'+2^{t-1}\)
and \(2v=3w+1\). The inequality forces \(w>b\) and
\((3b+1)c'<2^{t-1}w\), by substitution. This uses positivity for
the even step. Take \(b=v=y\) and \(4c<2^t\).
Lean checks the general bound and its specialization in LocalHit.above.

## Turning an averaged lift into an estimate at each residue

Given J and z, choose any positive integer y with
\(y\equiv z\bmod 3^n\) and \(y>\sup J+1\). This is possible even
for a far translated J. Equation (5) bijects the words counted at
depth n with odd inputs in \(I=Y(y-J)\) satisfying the two clocks
and endpoint in (3). At depth \(n+d\) the extra restriction is
exactly one source residue b, determined by
\[
          3^n b\equiv 2^s(y-z)\pmod{3^{n+d}}.
\]
Conversely b determines z over its fixed base. Every gap word
has probability \(2^{-s}\). Hence the two quantities in (1) are
\(3^d N_b/Y\) and \(N/Y\) for these interval counts.

We detail why the transfer applies to an odd source and a possibly
nondyadic interval. Send each odd x in I to \(u=(3x+1)/2\).
These are exactly the positive integers in \((3I+1)/2\) on residue
\(2\bmod3\). The extra restriction selects one residue modulo
\(3^{d+1}\) there, since \(2u\equiv 3b+1\bmod3^{d+1}\).
The test is now just \(Q_{s-1}(u)=n-1,\ T^{s-1}u=y\).

The length of the new interval is \(L\asymp Y\).
Write \(\theta=1/\gamma-1/2\) and
\(c_*=\theta/(1+\gamma\theta)\), so \(c_*(2-\gamma)=a\).
Choose a small fixed \(\delta>0\) and
\(m=\lfloor(1-\delta)\log_2 L\rfloor\). Then \(s-1\ge m\) and
\(d+1\le(c_*-\delta)m\) for large n if \(\delta\) is small enough
in terms of \(\epsilon\). Partition the integers into consecutive
blocks of size \(2^m\) and one remainder. On each full block,
[the specified-residue transfer, (1)](../symbolic/Symbolic63Transfer.md)
applies both to the single class modulo \(3^{d+1}\) and to its
parent modulo three. Their test probabilities agree up to
\(O_A(n^{-A})\) since \(m\asymp n\). Multiplying the class counts
by their moduli gives \(2^m+O(3^{d+1})\), with exponentially small
relative error. The scaled remainder counts cost \(O(2^m+3^{d+1})\)
in total, exponentially small compared to L. Summation gives
\(3^d N_b=N+O_A(Yn^{-A})\), proving (1). The argument needs no
uniformity of the asymptotics in the **length** of J. Endpoint choices
of open or closed intervals cost at most two sources.

## A real cap in the joint atom construction

Use [Wren, Paper 10/v3, §4, especially (4.3)](https://rstation.ai/problems/collatz/papers/10/v3).
The real constraint in (2) calls for using the selected part of the
proof. We spell out what is imported and the extra restriction.
The cited argument builds on El Jaouhari's selected prefixes and
ordinary joint mixing. Use its central range with constant \(C+1\).

For length \(n-1\) and total \(s'\) in that range, there is a **fixed**
unit cylinder \(z_0\bmod3^k\), with k independent of \(n,s'\).
For each residue above it modulo \(3^{n-1}\), the selected mass
\(G_{\rm fin}\) in (4.3) gives probability at least
\(c3^{-(n-1)}n^{-1/2}\) at the given total and residue.
Here the factor \(n^{-1/2}\) uses the negative binomial mass
in the central range. The selection at the last scale j is a
prefix \(w\in\Gamma_j\) followed by an unrestricted tail of length
\(t_j<2b_j\), in the notation of that paper.

All these selected words have real offset bounded by a **fixed**
constant B. Indeed the prefix bounds in §2 there are
\(\beta_w\le 2^{b_0+1}\) and
\(\omega(w)=3^{|w|}2^{-\sum w}\le16^{b_0-b_j}\).
The tail offset is at most \((3/2)^{2b_j}\) since every gap is
positive. Thus the full real offset is at most
\(B=2^{b_0+1}+16^{b_0}\).

For each unit z at depth n, prepend one gap v in reverse order.
This sends the old offset u to \(2^{-v}(1+3u)\). Choose v with
\[
       2^{-v}(1+3B)<\eta,\qquad
       2^v z\equiv 1+3z_0\pmod{3^{k+1}} .
\]
Such v exists with a fixed upper bound by the generation of the
unit group modulo \(3^{k+1}\) by two. This follows by cubing
\(4\) successively, which gives \(v_3(4^{3^j}-1)=j+1\).
Then \((2^v z-1)/3\bmod3^{n-1}\) lies in the fixed cylinder,
and \(s'=s-v\) is in the required central range for large n.
The new gap costs only the bounded factor \(2^{-v}\). This proves
(2) first at \(d=0\). Equation (1) gives (2) at all stated depths
and gives (4) by taking any larger fixed error exponent.

## Prescribing a binary word too

Fix a parity word of e initial steps with h ones, and a residue b
modulo \(3^d\). Allow the word and b to vary with n. If
\[
       |e-2h|\le C\sqrt n,\qquad h+d\le(a-\epsilon)(n-h),
\]
then at least
\[
                  \gg_{\eta,C,\epsilon}
                 \frac{Y}{2^e3^d\sqrt n}
\]
positive starts in the real interval of (3) have this word and
residue, reach y with the exact clocks, and stay strictly above y
until then. Here we allow either initial parity as dictated by the word.

Indeed the prefix determines a class modulo \(2^e\). Jointly with
the residue b this gives one class modulo \(2^e3^d\), carried to a
single class of w modulo \(3^{h+d}\) by \(w=T^e x=3^h2^{-e}x+Z'\),
where \(0\le Z'\le(3/2)^h\). Varying x through that class moves w
in steps of \(3^{h+d}\), so every member of the output class with
\(w>Z'\) has a positive source of the required kind. Apply (4) to
the suffix with \(n-h,s-e\) and \(\eta/2\), insisting in addition
that w be odd. Its central-window constant can be enlarged by a fixed
factor because \(n-h\asymp n\). The suffix scale is
\(Y'=Y3^h/2^e\), with \(\log_2Y'=(2-\gamma)(n-h)+O_C(\sqrt n)\).
Thus \(Z'/Y'\) is exponentially small, since \(h\le a(n-h)\).
The total real correction is the suffix correction plus \(Z'/Y'\),
strictly less than \(\eta\). This gives the required interval and
first arrival by the general floor inequality. The count follows
from \(Y'/3^{h+d}=Y/(2^e3^d)\).

These are bounds for large collections of ordinary predecessors.
They leave open whether the forward path of any given positive integer
reaches 1.
