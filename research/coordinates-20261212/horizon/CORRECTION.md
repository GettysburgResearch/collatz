# Real displacement entropy on a trajectory with excess odd steps

**PROPOSED written theorem.** Use the positive integer shortcut
\(T(x)=(3^e x+e)/2,\ e=x\bmod2\). The hypothesis in our
trajectory application is an ergodic empirical parity law of
positive entropy with odd frequency \(p>\log_3 2\). We do not
know whether there can be such an ordinary trajectory.

## 1. Statements

Let \((E_i)_{i\in\mathbb Z}\) be any stationary ergodic binary
process. Use natural logarithms and the notation
\[
 \mathcal P_i=\sigma(E_j:j<i),\qquad
 Q_{i,n}=\sum_{a=0}^{n-1}E_{i+a},\qquad
 p=\mathbb E E_0,\qquad h=H(E_0\mid\mathcal P_0),
 \qquad d=p\log3-\log2>0.
\]
Define the real series
\[
 D_i=\sum_{j\ge0}\frac{2^j E_{i+j}}{3^{Q_{i,j+1}}},
                  \qquad 3^{E_i}D_i=E_i+2D_{i+1}.               \tag{1}
\]
It converges almost surely by the ergodic theorem. For a real
random variable V write \(H_m(V)=H(\lfloor2^m\{V\}\rfloor)\),
using the fractional part to avoid any tail moment hypothesis.
Then
\[
 \boxed{\displaystyle
       \lim_{m\to\infty}\frac{H_m(D_0)}{m\log2}=\min(1,h/d),
       \qquad H(E_0\mid\mathcal P_0,D_0)=(h-d)_+.}               \tag{2}
\]
If \(h>0\), the conditional law of \(D_0\) given its bit past
\(\mathcal P_0\) is almost surely nonatomic.

For comparison, [Jordan and Rapaport](https://arxiv.org/abs/1908.00271)
give a dimension theorem for projections of ergodic measures
for self-similar systems of contractions with exponential
separation. Here the branch at a zero has multiplier **two**
in (1) read from future to past. We give a proof at the
level of entropy based on the exact denominator of a
shortcut word and [ALTERNATING](ALTERNATING.md). We use no
dimension theorem for real iterated function systems.

For the application, let \(x_i=T^i x\) be an ordinary trajectory
whose empirical parity words of every fixed length converge
in frequency to this process, with \(h>0\). In particular
\(Q_{0,n}(x)/n\to p\). Then \(x_i\) grows exponentially.
At each of these ordinary states the corrected displacement
\(\xi(x_i)-x_i\) of [MINIMA](MINIMA.md) is given by (1)
applied to the **actual** future bits. Its empirical law
converges to the law of \(D_0\), as proved in §6. Thus (2)
describes the distribution obtained by sampling dates on a
single trajectory under the stated hypotheses.

More strongly, write \(\mathcal G_B(H,K)\) as in
[ALTERNATING §1](ALTERNATING.md), counting \(0\le k<K\)
for which **some** positive nonrepeating y satisfies
\(\xi(y)=3^k H\) and \(3^k H-y\le B\). For every fixed \(B>1\)
we have
\[
 \boxed{\displaystyle
     \lim_{K\to\infty}\limsup_{N\to\infty}
       \frac1{NK}\sum_{i<N}|\mathcal G_B(\xi(x_i),K)|=0 .}       \tag{3}
\]
We prove this in [TRIT_TAILS](TRIT_TAILS.md). In particular
it applies to actual companions merging at equal time.
The order of limits and the fixed bound B matter here.
The claim allows the exponential widths of [WIDTH](WIDTH.md).

## 2. The upper real digits and the hidden bits

For a word \(W=E_0\ldots E_{n-1}\), write
\[
 \begin{aligned}
     Q_j&=Q_{0,j},& q&=Q_n,& r&=2^n3^{-q},\\
     I&=\sum_{i=0}^{n-1}2^i E_i3^{q-Q_{i+1}},&
     K&=\lfloor I/2^n\rfloor,& V&=I\bmod2^n,\quad
                                      \mathcal C=(K,q).
 \end{aligned}
\]
We use least residues. The real identity from (1) is
\[
                    D_0/r=K+V/2^n+D_n.                         \tag{4}
\]
In particular \(K\) has at most exponentially many values,
as \(I\le 2^n3^n\). Given q, the first j chronological
bits of W determine the lowest j bits of V and conversely.
In fact prior bits known, the next one changes the next
digit of V by a unit. Negative exponents may be interpreted
modulo \(2^n\) using the inverse of three when extending
the map to arbitrary bit prefixes at a prescribed q.

Write \(c=H(E_0\mid\mathcal P_0,D_0)\). Then
\[
 \begin{split}
     H(W\mid D_0)&=cn+o(n),\\
     H(W\mid\mathcal C)&=cn+o(n),\\
     H(\mathcal C)&=(h-c)n+o(n).                               \tag{5}
 \end{split}
\]
The first line follows by the chain rule, since given the
first i bits, \(D_0,D_i\) determine each other. The ith
summand becomes \(H(E_0\mid E_{-i},\ldots,E_{-1},D_0)\)
by stationarity. These entropies tend to c by martingale
convergence. The third line follows from the second by
\(H(W)=nh+o(n)\).

For the lower bound in the second line we have
\(H(\mathcal C\mid D_0)=o(n)\). Indeed after recording
q at cost \(O(\log(n+1))\), (4) allows at most \(T+3\)
choices of K on \(D_n\le T\), for fixed integer T.
The tail has probability \(\Pr(D_0>T)\) and can cost
at most \(O(n)\) per outcome. Split by the event and then
let T tend to infinity.

For the upper bound use the first i bits and \(\mathcal C\)
to estimate \(D_i\) by substituting \(r K\) for \(D_0\)
in the affine recursion. The absolute error is at most
\[
               \frac{r}{2^i3^{-Q_i}}(1+D_n).
\]
For every fixed \(0<\epsilon<1\), simultaneously for
\(i\le(1-\epsilon)n\) this tends to zero in probability.
Indeed \(\max_{j\le n}|Q_j-pj|=o(n)\) almost surely and
\(D_n\) has a fixed law on finite real values.

Fix a finite interval partition \(\mathcal I\) of the real
line with boundaries of zero \(D_0\)-probability. The
estimated partition symbol at i is therefore incorrect
with probability \(o(1)\), uniformly in this range. For
any fixed l and \(l\le i\le(1-\epsilon)n\) the ith
chain-rule summand in \(H(W\mid\mathcal C)\) is at most
\[
           H(E_0\mid E_{-l},\ldots,E_{-1},\mathcal I(D_0))
                      +o(1).
\]
This follows by conditioning on the l previous bits and
the estimated partition symbol, using continuity of
finite entropy. The discarded bits cost at most
\((l+\epsilon n+1)\log2\). Increasing l, refining the
partitions to generate the Borel sets and sending
\(\epsilon\) to zero proves (5).

## 3. Digit counts at two different resolutions

Set
\[
        m=\lfloor dn/\log2\rfloor,\qquad
        A=\lfloor2^n\{D_n\}\rfloor,\qquad
        B=\lfloor2^n\{D_0/r\}\rfloor .
\]
The letter B here denotes a digit block. Then
\[
 \begin{aligned}
        H(\mathcal C)&=H_m(D_0)+o(n),\\
        H(B,\mathcal C)&=H_{m+n}(D_0)+o(n).                    \tag{6}
 \end{aligned}
\]
Here is a direct check of the entropy comparisons. Work
on the event \(D_n,D_0\le T\) and
\(|\log_2(1/r)-m|\le\epsilon n\) for fixed T and
\(\epsilon>0\). Given q, the integer
\(\lfloor D_0/r\rfloor\) differs from K by at most
\(T+1\), and B appends n bits of the fractional part.
Also \(\lfloor D_0\rfloor\) has at most \(T+1\) choices.
For \(l=0,n\), a real interval from the mesh \(r2^{-l}\)
meets at most \(2+2^{\epsilon n}\) intervals of the
mesh \(2^{-m-l}\), and conversely. Thus the two conditional
entropy costs in either comparison are at most
\(O_T(1)+O(\log(n+1))+\epsilon n\log2\) on this event.
The complements cost \(O(n)\) per outcome by the alphabet
sizes, and have probability \(\le 2\Pr(D_0>T)+o(1)\).
This proves (6).

Combining (5) and the first line of (6), putting
\(\Delta=(h-c)/d\), gives
\[
                 H_l(D_0)=\Delta l\log2+o(l)                  \tag{7}
\]
for all l, since m increases to infinity with bounded
increments. In particular \(\Delta\le1\).
The second line of (6) and stationarity now give
\[
 \begin{split}
       H(B\mid\mathcal C)&=\Delta n\log2+o(n),\\
       H(A\mid\mathcal C)&=\Delta n\log2+o(n).
 \end{split}                                                     \tag{8}
\]
For the second line, the mutual information of A with
the entire word W is \(o(n)\). Indeed A uses only the
future starting at n, and the word conditional on that
future has entropy \(nh\) by the reversed entropy rate
identity.

## 4. Alternating in a common real interval

It remains to prove that \(c>0\) forces \(\Delta=1\).
Since \(V/2^n\) is an exact point of the dyadic mesh,
(4) yields the finite equality
\[
                            B=A+V\pmod{2^n}.                    \tag{9}
\]
We keep the same \(\mathcal C\) throughout the argument.
By §3, \(H(W\mid A,\mathcal C)=nc+o(n)\). The pair
\((W,A)\) determines \((W,B)\) and conversely by (9).
Equality of the entropy rates in (8) gives also
\(H(W\mid B,\mathcal C)=nc+o(n)\).

Draw \(\mathcal C\), then a state from the conditional
law of A. Make a fixed even number s of transitions,
alternating the conditional transition \(A\to B\)
and its reverse. Redraw the word in each transition,
given just the current state and \(\mathcal C\). Write
\(A_0,\ldots,A_s\) for the successive states and
\(W_j,V_j\) for the recorded words and residues,
\(1\le j\le s\). The conditional marginals on the two
sides are preserved, and the current state follows
from the initial one and the preceding words. We obtain
\[
 \begin{split}
  H(W_1,\ldots,W_s\mid A_0,\mathcal C)&=snc+o(n),\\
   \sum_{j=1}^s(-1)^{j-1} V_j &\equiv A_s-A_0\pmod{2^n}.
 \end{split}                                                     \tag{10}
\]
Consequently the expected KL divergence of the conditional
word list given \(A_0,\mathcal C\) from the product of s
copies of \(\mathcal L(W\mid\mathcal C)\) is \(o(n)\),
by (5) and the chain rule. The same holds for the list
of V's.

Here we need a block nonconcentration assertion under
the **conditional** one-word law. For every fixed l
let \(P_{i,l}\) be the largest conditional atom of the
bits from i through \(i+l-1\) given \(\mathcal C\)
and their own prefix from zero to \(i-1\). Suppose \(c>0\).
For every fixed k with \(k\ge l\), along the starts
\(i=0,k,2k,\ldots\) of full k-blocks,
\[
   \limsup_{n\to\infty}
      \frac{1}{\lfloor n/k\rfloor}
        \sum_{i}\mathbb E P_{i,l}\ \le b_l,\qquad b_l\to0 .    \tag{11}
\]
Indeed condition further on \(\mathcal P_0,D_0\). The sum
of the expected KL changes in the conditional k-block
distributions, including the final partial block, is
\[
     H(W\mid\mathcal C)-
         H(W\mid\mathcal C,\mathcal P_0,D_0)=o(n).
\]
To see this, \(H(W\mid\mathcal P_0,D_0)=nc\) by (1) and
stationarity, and \(H(\mathcal C\mid D_0)=o(n)\) by §2.
Pinsker gives \(o(1)\) change in the average largest
l-bit atom for fixed k. Removing \(\mathcal C\) from the
refined distributions also costs \(o(1)\), since adding
\(\mathcal C\) to the past and \(D_0\) costs \(o(n)\)
in the same block chain rule.

The remaining expected maximum atom is precisely that
of \(E_0,\ldots,E_{l-1}\) given
\(\mathcal P_0,D_0\), by the recurrence and stationarity.
Call this value \(b_l\). The negative log conditional
probability of the realized l-bit word is the sum of
l successive shifts of the one-bit information function
for this conditioning. This uses that \(D_i,D_0\)
determine one another given the first i bits. The
function is integrable with mean c. The ergodic theorem
and \(c>0\) imply that the expected probability of this
realized word tends to zero by bounded convergence.
This expectation bounds \(b_l^2\) by the sum of squares
argument of [ALTERNATING §4](ALTERNATING.md). This
proves (11), which also holds for the low-to-high
digits of V by the prefix bijections given q.

We can now apply the finite convolution proof of
[ALTERNATING §§4–5](ALTERNATING.md) in base two.
Choose l so \(b_l\) is small, then fixed k large
compared with l. At a uniformly chosen full k-block
the expected fraction of conditional comparison laws
with largest atom modulo \(2^l\) exceeding \(1/2\)
is at most \(2b_l+o(1)\) by (11). Hence except for
fraction \(4b_l+o(1)\) in probability at least half
are good. All expectations include \(\mathcal C\).
Use the product of the conditional comparison laws.
The Fourier bound at characters of order \(>2^l\)
is uniform over these laws by finite compactness.
Taking s sufficiently large and fixed makes the
entropy of the signed sum on a good block at least
\((k-l)\log2-\epsilon k\). The total expected KL
error on all blocks is \(o(n)\) by (10) and the
conditional chain rule. The carry into each block
is fixed given all the lower individual blocks.
Pinsker and continuity on the fixed group therefore
give
\[
    H(A_s-A_0\bmod2^n\mid A_0,\mathcal C)
                       \ge n(\log2-o_\epsilon(1))-o(n),
\]
where the loss can be made arbitrarily small by
the choices of l, k and s. This entropy is at most
\(H(A_s\mid\mathcal C)=H(A\mid\mathcal C)\), proving
\(\Delta=1\) by (8). Together with (7) and \(c\ge0\)
this gives (2).

## 5. No atoms conditional on the past

Given the past, the law of \(D_i\) is a mixture over
\(E_i\) of injective affine images of the law of
\(D_{i+1}\) given the past through i. The event that
the realized value is an atom of its conditional law
is invariant modulo null sets. This follows as in
[AUXILIARY §6](AUXILIARY.md), since within a chosen
component, the countable set of mixture atoms is hit
only on atoms of that component almost surely.

If \(h>0\) and these laws were purely atomic almost
surely, then \(H_m(D_0\mid\mathcal P_0)=o(m)\), where
this denotes conditional entropy of the same finite
mesh as \(H_m\). Retain finitely many atoms up to an
arbitrarily small mass loss and use bounded convergence
after normalization. But \(I(\mathcal C;\mathcal P_0)\)
is bounded by \(H(W)-nh=o(n)\). The first comparison
in (6) has conditional costs \(o(n)\) in both directions,
so \(I(\lfloor2^m\{D_0\}\rfloor;\mathcal P_0)=o(n)\)
at those m too. This contradicts (2). Ergodicity now
excludes any atoms.

## 6. Convergence along an ordinary trajectory

For the ordinary orbit of §1 write \(q_i=Q_{0,i}(x)\).
We have \(q_i=pi+o(i)\) by hypothesis and
\(x_i\ge3^{q_i}2^{-i}x\). Thus the product for \(\xi\)
converges, and (1) for \(\xi(x_i)-x_i\) follows also
by telescoping that product.

Choose \(\log_3 2<a<b<p\). We show
\[
 \lim_{L\to\infty}\limsup_{N\to\infty}\frac1N
     \#\{i<N:\ q_{i+r}-q_i<ar\text{ for some }r\ge L\}=0.      \tag{12}
\]
For \(i<N\), \(r\ge N\), the inequality is impossible
for large N by \(q_j=pj+o(j)\), uniformly on this range.
Call a date bad at length l if its next l bits have
fewer than \(bl\) ones. Its limiting frequency tends
to zero as \(l\to\infty\) by the assumed word law and
the ergodic theorem. On an interval of length r with
fewer than \(ar\) ones, the sum of the counts over all
contained windows of length l is at most \(lar\).
Consequently at least \(r-l+1-ar/b\) of these starting
dates are bad at length l. For \(L\) large enough
relative to l this is a fixed positive fraction of r.

Select the first offending date, its witnessing interval,
then the next uncovered offending date and repeat. The
selected disjoint intervals cover all offending starts,
and lie in \([0,2N)\). Their total length is bounded
by a fixed multiple of the count of bad length-l dates
there. First taking N large, then l large and L sufficiently
large proves (12).

Off the exceptional set in (12), the tail of (1) after L
terms is bounded by a geometric series with ratio
\(2/3^a<1\), uniformly in i. Truncations depend on a
fixed number of parity bits and hence have their prescribed
limiting laws. Sending L to infinity proves the weak
convergence claimed in §1. The same argument permits joint
tests with any fixed prefix of the parity tape or any fixed
dyadic residue of the ordinary state, which is determined
by such a prefix.
