# Fourier compression relative to a rare terminal event

**PROPOSED written theorem.** Let $T(2x)=x$, $T(2x+1)=3x+2$
and $Q_j(x)$ count odd departures on the first j steps. Use
binary logarithms in this note. On an arbitrary interval of
$N=2^L$ consecutive positive integers write $x=A+u$,
$0\le u<N$, with u uniform. Put
$$
   \gamma=\log 3,\qquad\mu=1-\gamma/2,\qquad
   B=40\sqrt L\log L,\qquad J_*=\lfloor(L-B)/\mu\rfloor .
$$
Consider any
$$
       f(u)=g(Q_n(x),T^nx),\qquad |g|\le1,\qquad
       \rho=\mathbb E_u|f(u)|^2\ge L^{-D}
$$
for fixed $D>0$, with either of these two conditions.

* $n\ge J_*$ and g arbitrary.
* $n\ge0$ and for every q the function $y\mapsto g(q,y)$
  is periodic with a period at most $2^B$, possibly depending
  on q.

For normalized Fourier coefficients on u modulo N put
$p(h)=|\widehat f(h)|^2/\rho$. For every fixed $\epsilon>0$,
$$
          \boxed{\displaystyle
          \mathsf H(p)\ll_{D,\epsilon} L^{1/2+\epsilon}.}         \tag{1}
$$
For $0<\delta\le1$ a common list independent of $A,n,g$ of
size at most $2^{O_{D,\epsilon}(L^{1/2+\epsilon}/\delta)}$
misses at most $\delta$ of p, equivalently at most
$\delta\rho$ of the original squared norm. For example one
may select a single grade of probability of order $L^{-1/2}$,
or condition on any subset of final labels having at least
inverse polynomial probability in L. See the arithmetic use
of this **relative** conclusion in [SIEVE](SIEVE.md).

We use [INTERVAL](../trace/INTERVAL.md), in particular the
channel approximation and the frequency transport there,
including [TAO (1)](../harmonic/TAO.md). We use the Haar
survival bound for translated pairs of
[FUSION](../probe/FUSION.md) as in
[ENTROPY §1](../trace/ENTROPY.md). For unit-modulus tests a
sharper square-root bound appears in
[MULTISCALE](../renewal/MULTISCALE.md). The new step below
is a moment argument allowing the small norm in (1). A
translation discrepancy at one date can be excessive when
conditioned. We sum it across many dates and shorten the
survival tests to disjoint blocks before applying Hölder.

## 1. The channel construction with normalization

We give the modifications of INTERVAL, using its notation
on the intermediate channels. Take $0<\epsilon<1/4$ by
decreasing it if needed. Use $K=\lceil L^{\epsilon/2}\rceil$
and $J=\min(n,J_*)$. Here negligible means $O_a(L^{-a})$
for every fixed a. For $0\le j\le J$ use the retained grades
$|q-j/2|\le\sqrt L\log L$ with input intervals
$$
   I_{j,q}=3^q2^{-j}[A,A+N),\qquad W_{j,q}=3^q2^{L-j}.
$$
Their log widths are at least $(L-\mu j)/2$.
Write $P_j$ for the distribution of $(Q_j(x),T^jx)$.
By INTERVAL (3) it is within negligible sum norm of
$$
 P_j^*(q,y)=\mathbf1_{I_{j,q}}(y)D_{j,q}(y)/W_{j,q}
$$
on retained channels, zero elsewhere. Here $D_{j,q}$ has
period $3^K$, mean $\pi_j(q)=2^{-j}\binom jq$ and supremum
at most $3^K$.

For $g_j(q,y)=g(q+Q_{n-j}(y),T^{n-j}y)$ put
$U_j(q,y)=\sqrt{P_j^*(q,y)}\,g_j(q,y)$ as in INTERVAL (5).
Its squared norm equals $\rho$ up to negligible error, since
$g_j(Q_j(x),T^jx)=f(u)$. The contraction and approximation
in INTERVAL (6)–(8) hold verbatim. At the interval boundaries
one needs only the bound $|g_j|\le1$, and on incoming edges
the two observations agree by composition. Thus normalization
of each $U_j$ to norm one costs only a polynomial factor in
the error estimates.

In particular one has a coupling of the channel Fourier
probabilities with frequencies $t_j$ measured in turns.
Except with negligible probability, for some $b\in\{0,1\}$
at each step,
$$
     q_{j+1}=q_j+b,\qquad
     3^{K+1}(2t_j-3^b t_{j+1})=0\bmod1 .                         \tag{2}
$$
The change from the padded input transform to p as in
INTERVAL (9) can still be made with
$\|h/N-t_0\|\le L^{C_D}/N$ at cost $O_D(L^{-5})$ in
probability. For example use end strips of width
$\lceil NL^{-2D-20}\rceil$ in its linear cutoff, so their
squared norm after normalization is $O(L^{-D-20})$.
The same two differences and Schur bound there with
$C_D=4D+60$ give the claim. In particular the excess cost of
specifying the exact index h remains $O_D(\log L)$ bits
on the successful coupling.

## 2. The moment estimate on ordinary inputs

For a nonzero integer c let $A_c(y,m)$ indicate failure of
the trajectories from y and $y+c$ to agree **both in state
and in odd count** after m steps. Use the parity rule on all
signed integers for this test. This event depends only on y
modulo $2^m$. Both counts are fixed there and at equal counts
the common input translation by $2^m$ changes both states by
the same amount. Also $A_c(y,m)$ decreases in m, since a
fusion persists. For y uniform modulo $2^m$ we use
$$
       \mathbb E A_c(y,m)\ll
                \min\!\left(1,\sqrt{\frac{1+\log(2+|c|)}{1+m}}\right).
                                                                    \tag{3}
$$
This is the survival estimate in the inputs specified above.
Initial residues modulo $2^m$ correspond bijectively to parity
words of length m. This follows by induction, since changing
the initial residue by $2^{m-1}$ preserves the first $m-1$
decisions and flips the next one via the odd multiplier.

Consider a dyadic shell of dates
$$
            T_0\le J-j<2T_0,\qquad T_0\ge B.
$$
Write $m=\lfloor T_0/1000\rfloor$ and take any piece of this
shell of at most m consecutive dates. Let $\mathcal D$ be any
set of dates in the piece spaced at least l apart, $l\ge1$.
Put $V=1+\log(2+|c|)$ and
$$
                  Z(x)=\sum_{j\in\mathcal D} A_c(T^j x,m).
$$
For every fixed positive integer r,
$$
       \boxed{\displaystyle
       (\mathbb E_x Z(x)^r)^{1/r}
                \ll_r 1+\frac{\sqrt{T_0 V}}{l}.}                 \tag{4}
$$

At the first date j of the piece the next $2m$ parity bits
are jointly uniform up to negligible total variation. Indeed
$2m+K\log 3$ is well below $\log W_{j,q}\ge\mu T_0/2$
at every retained channel. The period $2^{2m}3^K$ combines
the trit weights and uniform binary residues by coprimality.
The incomplete final period costs negligible total mass since
its entire weight is at most the period times $\pi_j(q)/W_{j,q}$.
Use $P_j^*$ on the piece's first date and the negligible
error from §1. The resulting error in an rth moment is still
negligible since $0\le Z\le O(L)$ and r is fixed.

For fair parity bits expand the rth moment, ordering the
positions $j_1\le\cdots\le j_r$ at cost at most $r!$.
For $a<r$ replace the horizon m by $j_{a+1}-j_a$ and for
$a=r$ leave it at m. These replacements only increase the
product of the indicators. A zero horizon gives the constant
one. The resulting events now use disjoint parity blocks,
so their probabilities multiply. The last factor is bounded
by (3) at m and the others by (3) at the successive gaps.
Summing from the earliest position, with its successor
fixed, costs
$$
   O\left(1+\sqrt V\sum_{1\le d\le m/l}(dl)^{-1/2}\right)
       =O(1+\sqrt{mV}/l)
$$
at each removal by spacing. For the last position there are
at most $1+m/l$ choices times the bound in (3) at m, also
within this cost. This proves (4) with no assumption of
independence of overlapping long tests.

## 3. Weighted frequency tails over a shell

Write $a_j=\operatorname{center}(3^{K+1}t_j)$ in
$(-1/2,1/2]$. We claim, for $\mathcal D$ in §2 and any
integer $1\le b\le m$,
$$
  \sum_{j\in\mathcal D}\Pr\{|a_j|\ge2^{-b}\}
      \ll_r \rho^{-1/r}
                  \left(1+\frac{\sqrt{T_0(1+K+b)}}{l}\right).      \tag{5}
$$
Choose $c=3^{K+1}v$ for $1\le v\le2^{b+1}$.
Translation by c preserves each periodic weight.
Since $\log W_{j,q}\ge\mu T_0/2$ the channel boundary strips
of width c have negligible mass even using the supremum bound
on $D_{j,q}$ and dividing by $\rho$. On the interior, if
$A_c(y,m)=0$, then $g_j(q,y)=g_j(q,y+c)$ since $n-j\ge m$.
Otherwise apply $|v_1-v_2|^2\le2(|v_1|^2+|v_2|^2)$ and
change variables in the second term. By Parseval, up to
negligible error,
$$
 \mathbb E[1-\cos(2\pi v a_j)]
   \ll \rho^{-1}\mathbb E_x
       |f(u)|^2\big(A_c(T^j x,m)+A_{-c}(T^j x,m)\big).
$$
In passing to the right we used the $P_j^*$ approximation
in §1 for the bounded test $|g_j|^2 A_{\pm c}$. Sum over j
first. Hölder gives
$$
    \mathbb E |f|^2 Z
         \le \rho^{1-1/r}(\mathbb E Z^r)^{1/r}
$$
by $|f|\le1$. Apply (4) to each sign of c, then average over
v. When $|a_j|\ge2^{-b}$ the geometric average of the
exponentials has magnitude at most $1/4$. This proves (5).

## 4. Counting the description bits

We complete the common code of INTERVAL §6. At date J
we describe $a_J$ to accuracy $1/W_{J,q_J}$ outside
a negligible event with $O(B)$ bits. For $J=J_*$ this
is immediate from the width upper bound on retained
grades. For $J=n<J_*$, on each terminal interval $U_J$
is a periodic function of period $P\le 3^K 2^B$ restricted
to that interval. If $W_{J,q}\le2^{10B}$ simply give
the frequency to the required accuracy. Otherwise expand
the periodic factor into its P modes as in INTERVAL §5.
The fraction of the channel squared norm outside arcs
of radius $2^{4B}/W_{J,q}$ about those modes is
$O(P 2^{-4B})$ by the geometric sum and Cauchy estimate
there. This holds for any nonzero channel since multiple
complete periods in the interval give the lower bound
for its norm by the mean square of the periodic factor.
Encode P, a mode, the offset in that arc and the lift
for multiplication by $3^{K+1}$ at cost $O(B)$, including
the terminal grade.

Partition $[0,J)$ into the dyadic shells of §2 with the
same pieces of length at most m, costing a bounded number
of pieces per shell. Use singletons for the final $O(B)$
steps with $J-j<2B$. The partition can be fixed from J
alone. Subdivide each piece into aligned dyadic intervals
using at most two of each length. At every interval of
length l beginning at i, (2) gives
$$
                   2^l a_i-3^{q_{i+l}-q_i}a_{i+l}\in\mathbb Z .
$$
If both endpoint magnitudes are less than $2^{-2l-2}$ this
integer is zero. Use a flag and the grade difference to
describe a zero case, and split a nonzero case in half.
At a nonzero singleton simply give the grade difference
and the bounded integer. The decoding proceeds backwards
from J.

For any dyadic $l\le m/4$ the expected number of nonzero
intervals of this length in a piece, including all potential
intervals whether visited or not, is
$$
       O_r\left(\rho^{-1/r}
                 (1+\sqrt{T_0(1+K+l)}/l)\right).
$$
Indeed the starting dates and the ending dates each have
spacing l, so (5) with $b=2l+2$ applies. One end date just
outside the piece can be charged trivially. Larger lengths
cost boundedly many intervals each. The number visited at
any length is at most twice the number of nonzero parents
plus the initial dyadic pieces of that length. Summing the
cost $O(1+\log l)$ per visited interval over powers of two
gives
$$
 O_r\!\left(\rho^{-1/r}
       \big(\log^2 L+\sqrt{T_0(1+K)}\big)\right)
$$
per piece. For the last sum use
$\sum_{l=2^j}(1+\log l)/\sqrt l<\infty$.
The total expected cost including the terminal field is
$$
 O_r\!\left(B+\rho^{-1/r}
                    (\log^3 L+\sqrt{L(1+K)})\right).
$$
Choose r sufficiently large that $D/r<\epsilon/2$.

As in INTERVAL, the terminal frequency error propagates by
$3^{q_J}2^{-J}=W_{J,q_J}/N$. Lifting back to $t_0$ costs
$O(K+1)$ more bits, then (9) of INTERVAL as modified in §1
costs $O_D(\log L)$ to give h exactly. One failure flag
allows a literal L-bit description on the coupling or
terminal error events, with probability $O_D(L^{-5})$.
All descriptions can be prefix-free using fixed fields for
J and grades, the dyadic flags and fixed precisions at each
given width. No shift or test is needed to decode. The coding
inequality proves (1), and Markov on the lengths gives the
common list with the stated size.
