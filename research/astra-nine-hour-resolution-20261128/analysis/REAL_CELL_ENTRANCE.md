# Entrance from high unit intervals for Chamberland's real map

Let
\[
 f(x)=x+\tfrac14-(x/2+\tfrac14)\cos(\pi x),\qquad I_n=[n,n+1).
\]
Lebesgue measure is denoted by \(\ell\). Write \(a_n(A)=\ell(A\cap I_n)\).
For each measurable set satisfying \(f^{-1}A=A\) on the positive half-line,
the limit \(d_f(A)=\lim_{n\to\infty}a_n(A)\) exists. There are absolute
\(C,\gamma>0\) such that
\[
 \sup_{f^{-1}A=A}|a_n(A)-d_f(A)|\le Cn^{-\gamma}.                 \tag{1}
\]
If \(m\) is sufficiently large and \(A\cap I_m\) has positive measure, then
\[
 a_n(A)\ \ge\ c\,a_m(A)/m \quad(n\ge2m) .                         \tag{2}
\]
The constants in (2) are absolute. Equality and inclusion modulo
Lebesgue-null sets suffice, since the analytic map is nonsingular.
The same entrance argument bounds the fraction whose *actual* real orbit
hits a prescribed measurable subset of \(I_m\). The limit concerns real
Lebesgue sources in each unit interval.

## A one-step estimate for arbitrary observables

With-\(n\)-dependent sign put \(R_n(t)=1-(-1)^n\cos(\pi t)/2\),
\(0\le t\le1\). The law of \(R_n(U)\) for \(U\) uniform is independent of
\(n\); call the common random variable \(R\). Its density is
\[
 p(r)=\frac1{\pi\sqrt{1/4-(r-1)^2}},\qquad \tfrac12<r<\tfrac32 .
\]
Since \(\mathbb E R=1\) and \(R\) is nonconstant, \(\mathbb E\log R<0\).

Here and below \(b>0\) can be chosen small and absolute, for example
\(b=1/8\). For any measurable \(0\le h\le1\) set \(h_j=\int_{I_j}h\).
Uniformly for \(s\in I_n\) one has
\[
 \left|\int_{I_n} h(f(x))\,dx-\mathbb E h_{\lfloor sR\rfloor}\right|
      \le Cn^{-b}.                                                   \tag{3}
\]
There is also an exact lower kernel: numbers \(K(n,j)\ge0\) satisfy
\[
 \int_{I_n} h(f(x))\,dx\ \ge\sum_jK(n,j)h_j,\qquad
 \sum_j|K(n,j)-\mathbb P(\lfloor nR\rfloor=j)|\le Cn^{-b}.          \tag{4}
\]
Nonzero rows have \(j\ge n/2-1,\ j\le 3n/2+2\). On every fixed compact
interior dilation interval \(D\subset(1/2,3/2)\) one has
\(K(n,j)\ge c_D/n\) for \(j/n\in D\) and \(n\) sufficiently large.

For details, trim \(t\) to \([\delta,1-\delta]\) with \(\delta=n^{-1/8}\).
Uniformly for \(s\in I_n\), the normalized maps \(f(n+t)/s\) and
\(R_n(t)\) differ by \(O(n^{-1})\) in \(C^1\). On the trimmed interval
their derivatives have constant common sign and absolute value at least
\(c\delta\). Interior inverse parameters at a common normalized output
differ by \(O(n^{-1}\delta^{-1})\). Bounded second derivatives give a
difference \(O(n^{-1}\delta^{-3})\) between the inverse densities there.
The two image endpoints differ by \(O(n^{-1})\), costing at most
\(O(n^{-1}\delta^{-1})\) mass off the overlap. The discarded source ends
cost \(O(\delta)\). Thus the full pushforward of the source unit interval
and the law of \(sR\) differ in total variation by \(O(n^{-b})\).

On the trimmed branch, let \(K(n,j)\) be the infimum of its inverse
derivative in absolute value over each complete physical unit output
cell, and set it to zero on all other cells. This gives the first
inequality of (4) by substitution. The incomplete end cells cost at most
\(O((n\delta)^{-1})\). The physical inverse density has Lipschitz
constant \(O(n^{-2}\delta^{-3})\) on the complete cells, using
\(|f''|\le Cn\) and \(|f'|\ge cn\delta\). Replacing it by each cell
infimum costs \(O(n^{-1}\delta^{-3})\) in total since there are \(O(n)\)
cells. This proves the loss bound \(1-\sum K=O(n^{-b})\).
The image endpoints on the full source cell lie between \(n/2\) and
\(3n/2+2\) by the formula for \(f\). The trimmed branch covers every
fixed compact interior dilation interval and \(|f'|\le Cn\), proving
the last assertion. Finally the measure with density \(K(n,j)\) on cell
\(I_j\) is dominated by the actual pushforward and has mass
\(1-O(n^{-b})\). Projecting the total-variation estimates onto the output
cells proves (4), also with \(s\) in place of \(n\) in its probability.
Using the cell-constant lower measure to test \(h\) proves (3).

## A single density for all high cells

Extend \(a_n(A)\) as \(a(s)=a_{\lfloor s\rfloor}(A)\).
Equation (3) and invariance give
\[
 |a(s)-\mathbb E a(sR)|\le Cs^{-b}.
\]
Run \(S_0=s,\ S_{k+1}=S_kR_{k+1}\) with independent copies, and stop at
\(\tau=\inf\{k:S_k\le M\}\), where \(s>M\) and \(M\) is large. Negative
log drift gives \(\tau<\infty\) almost surely. The positive constant
\(v=\mathbb ER^{-b}-1\) and telescoping at \(\tau\wedge N\) give
\[
 v\,\mathbb E\sum_{k<\tau\wedge N}S_k^{-b}
   =\mathbb E S_{\tau\wedge N}^{-b}-s^{-b}\le(2/M)^b .
\]
Consequently \(a(s)=\mathbb E a(S_\tau)+O(M^{-b})\), uniformly in \(A,s,M\).

The distribution of \(S_\tau/M\) has a uniform mixing estimate over
successive thresholds spaced by factors four. At a threshold the
relative position \(r\) is in \([1/2,1]\); stop next at \(1/4\) and
rescale again. This one transition minorizes a fixed positive multiple of
Lebesgue measure on \([0.80,0.88]\). Indeed, take three consecutive
factors in a sufficiently small fixed-radius neighborhood of
\((0.33/r)^{1/3}\), a compact subinterval of \((1/2,1)\) as \(r\)
varies. All intermediate positions exceed \(1/4\), and the last lies in
\([0.32,0.34]\). The fourth factor has density bounded below on the
whole required range into \([0.20,0.22]\), with a bounded change of
scale. This proves the minorization with a fixed coefficient
\(\varepsilon>0\). Subtracting the common probability component shows
one-step total-variation contraction by \(1-\varepsilon\).

For any \(s,t\ge N>M\), first stop each walk at the largest \(4^k M\le N\),
and use those \(k\) common lower thresholds. Their terminal laws at \(M\)
differ by at most \((1-\varepsilon)^k\) in probability total variation.
It follows that the oscillation of \(a\) above \(N\) is
\(O(M^{-b}+(1-\varepsilon)^{\lfloor\log_4(N/M)\rfloor})\).
Taking \(M=\sqrt N\) proves (1), uniformly over the invariant events.
This uses independence only in the explicitly constructed comparison walk.

## A positive mass from each bounded target

Normalize every large row \(K(i,\cdot)\) to a probability \(Q_i\).
By (4) and compactly bounded step ratios, uniformly for large \(i\),
\[
 \mathbb E_{Q_i}\log(j/i)\le-\eta,\qquad
 \mathbb E_{Q_i}(j/i)^{-b}\ge1+\eta
\]
for some \(\eta>0\). Start the \(Q\) walk at \(n\ge2m\), stopping at its
first \(i\le M=5m/3\). The entrance is in \([M/2-1,M]\). Applying
the first drift inequality through \(\tau\wedge N\) to \(\log i\)
bounds \(\mathbb E(\tau\wedge N)\) by
\(\eta^{-1}\log(n/(M/2-1))\), so entrance occurs almost surely.
Applying the second inequality as in the previous section bounds
\(\mathbb E\sum_{k<\tau} i_k^{-b}\ll M^{-b}\).
If each \(Q_i\) step is retained with probability \(\sum_jK(i,j)\),
the chance of being killed before entrance is therefore \(O(M^{-b})\).
Iteration of the exact measure domination in (4), first through bounded
stopped histories and then by exhaustion, transports at least this
surviving mass as a mixture of uniform entrance cells. More explicitly,
an invariant event satisfies \(a_i\ge\sum_jK(i,j)a_j\) at every stage.

In every entrance cell \(i\), \(m/i\) lies in a fixed compact subinterval
of \((1/2,3/2)\) for large \(m\). One more exact branch thus contributes
\(K(i,m)a_m\ge c a_m/m\). This proves (2). For hitting a measurable
subset \(D\subseteq I_m\), use the backward-invariant hitting inequality
\(a_i\ge\sum_jK(i,j)a_j\) for the eventual-hit event and
\(a_m\ge\ell(D)\); forward invariance is unnecessary for this version.

## Integer consequence

Lygeros and Rozier proved that
\[
 J_j=[j,j+7/(2\pi^2j)] ,\qquad f(J_j)\subseteq J_{Tj}
\]
for every positive integer \(j\). They use this to show that an escaping
integer produces a wandering interval. Their explicitly conjectural
equidistribution of phases is unnecessary for (1) and (2).
[Lygeros and Rozier, Lemma 2.2, Theorem 4.1 and Section 6](https://www.eiris.it/ratio_numeri/ratio_26_2014/RM_26_5.pdf)

Let \(A\) be the real points whose future never enters \(J_1\), including
time zero. Since \(f^2 J_1\subseteq J_1\), this \(A\) is completely
invariant. If any positive integer misses 1, every dyadic ancestor \(m\)
of that integer also misses 1, and the mutually disjoint trapping
intervals give \(J_m\subset A\). Choosing one sufficiently large such
\(m\), (2) gives \(a_n(A)\gg m^{-2}\) for **every** \(n\ge2m\).
Consequently a limsup of one for the single-cell real fractions that
eventually hit \(J_1\) would prove the full integer conjecture.
If a positive integer escapes, the same argument gives a positive limit
\(d_f(\{x:f^kx\to\infty\})\). Any fixed escaping integer's dyadic
ancestor supplies the initial interval. These implications do not use
the newer positive predecessor density results on ordinary integers.

The hitting fraction at infinity is undetermined. Negative drift in the
auxiliary walk controls first passage to a high cutoff, and a real orbit
can subsequently enter a low shadow interval. Real points that land in a
shadow interval follow its integer itinerary. Establishing absorption
into \(J_1\) at density one remains open.
