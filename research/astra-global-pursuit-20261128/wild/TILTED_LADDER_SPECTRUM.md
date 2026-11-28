# Tilted first-passage powers and their extremal ternary points

Let \(K_s f(y)=\sum_w A_w^s f(F_w^{-1}y)\), summing over one-level
first-passage words legal at \(y\in\mathbb Z_3\). A length-\(m\)
concatenation in this operator has \(m+h\) odd bits and \(h\) even
bits at some \(h\ge0\). Read forward it stays strictly above its
starting imbalance after the first departure and ends \(m\) levels
higher. Read backward it first descends \(m\) levels at its end.
Write \(F_w(x)=A_{m,h}x+B_w\). Then
\[
 A_{m,h}=(3/2)^m(3/4)^h,\qquad 0\le B_w<2(3/2)^m .
\]
Indeed each individual level has intercept less than one and slope
at most \(3/2\), by [the Dyck comparison](CATALAN_LAST_EXITS.md).

## Operator norm and extremal points

For fixed \(m,h,y\), at most \(1+2(4/3)^h\) words occur. Choose
any positive integer representing \(y\) modulo \(3^{m+h}\).
Every legal word has an integer inverse. Its true source belongs
to a real interval of length \(2(4/3)^h\) by the intercept bound.
Distinct words at the fixed raw length \(m+2h\) have distinct
integer sources by deterministic forward parity.

Consequently for \(s>1\),
\[
 (3/2)^{sm}\le\|K_s^m\|_{C(\mathbb Z_3)\to C(\mathbb Z_3)}
 \le (3/2)^{sm}\sum_{h\ge0}(3/4)^{sh}(1+2(4/3)^h).             \tag{1}
\]
Each finite partial sum acts continuously. The tail converges in
operator norm. The lower bound comes from the all-odd word at
\(-1\). Thus the spectral radius is exactly \((3/2)^s\).

In fact \(D_m(y)=(3/2)^{-sm}K_s^m1(y)\) has a pointwise limit.
Its strictly positive set is exactly
\[
 {\cal E}=\{F_v(-1):v \text{ any finite raw bit word}\},
                                                                    \tag{2}
\]
where the empty word is included and both affine maps act on
\(\mathbb Z_3\). To see necessity, a positive subsequential limit
and (1) yield arbitrarily long legal reverse words having at most a
fixed number of even bits. Compactness of binary sequences gives an
infinite legal reverse itinerary with only finitely many even bits.
After the last one, an infinite odd suffix from \(z\) requires
\(z+1\in3^k\mathbb Z_3\) for every \(k\), so \(z=-1\).
Conversely, given \(y=F_v(-1)\), prepend sufficiently many odd bits
to \(v\) at its source. The resulting forward path in imbalance is
strictly positive and ends at any prescribed sufficiently large
level \(m\). Its normalized contribution is \((3/4)^{s h(v)}>0\),
where \(h(v)\) counts its even departures.

For convergence on (2), \(D_m(-1)\) is nondecreasing by the direct
odd inverse branch back to \(-1\), and bounded by (1). All points
of (2) are dyadic rationals. Once the even map is first applied at
\(-1\), the reduced denominator is two and doubles at every later
raw step. Thus \(-1\) is the only ordinary integer in (2). For an
exceptional \(y\) of denominator \(2^k\), take all legal reverse
prefixes of raw length \(k\). Their decoded endpoints are ordinary
integers: each step removes one power of two, and ternary legality
removes any factor three in the denominator. If \(m>k\), the first
descent to \(-m\) is still ahead after each prefix \(u\). Conditioning
on these finitely many prefixes gives exactly
\[
 D_m(y)=\sum_u (3/4)^{s h(u)}
   D_{m-(2q(u)-k)}(F_u^{-1}y),
\]
where \(q(u)\) counts odd bits. Every term except those ending at
\(-1\) tends to zero by necessity above; the others converge.
This proves the claimed limit throughout \(\mathbb Z_3\).

There is a stronger pointwise result on the actual positive integers:
\(\sum_{m\ge0}K_s^m1(y)<\infty\) at each fixed \(y>0\). A source
\(x\) contributing at raw date \(t\) has \(A_t^s\le(y/x)^s\).
Each date can occur at most once in the sum over levels. For a
nonperiodic target there is at most one visit per ordinary source,
giving the bound \(y^s\zeta(s)\). For a periodic target all visits
after the first are separated by its period, with lap multiplier
\(0<A_{\rm lap}<1\) by its exact positive affine orbit equation.
The bound becomes \(y^s\zeta(s)/(1-A_{\rm lap}^s)\).

## A uniform gap on the positive integer cone

Fix \(C>0\). For every positive integer \(y\le C(3/2)^m\) a
legal word with excess \(h\) has \(1\le x\le C(4/3)^h\).
Starting at an ordinary \(n>0\), a run of \(r\) odd departures has
\(2^r\mid n+1\) and ends at \(n'\) with
\(n'+1=(3/2)^r(n+1)\). Thus \(r\le\log_2(n+1)\), and
\(\log_2(n'+1)\le b\log_2(n+1)\) with \(b=\log_2 3\).
An even step only decreases this log height. The \(h\) even bits
separate at most \(h+1\) odd runs, allowing zero lengths, so
\[
   m\le q\le\log_2(x+1)\sum_{j=0}^h b^j
                    \le C'(1+h)b^h .
\]
This forces \(h\ge(\log m-\log\log(2+m)-O_C(1))/\log b\):
if \(h\ge\log m/\log b\) this is immediate, and below that
value \(1+h=O(\log(2+m))\). Removing all smaller \(h\) in (1)
gives the uniform positive ordinary estimate
\[
 \sup_{1\le y\le C(3/2)^m}D_m(y)
 \ll_{C,s}
    \left(\frac{\log(2+m)}{m}\right)^{
                (s-1)\log(4/3)/\log(\log_2 3)}.                  \tag{5}
\]
The supremum in (5) is over integers. The positive cone contains
the entire last-exit sequence from a fixed ordinary source.
The loss is polynomial after the exponential normalization in (1).

## Haar normalization and the real sign barrier

The integral of one branch of excess \(h\) against ternary Haar is
\(A_{1,h}^s 3^{-(h+1)}\). Summing with the Catalan counts gives
\[
 M(s)=\frac{(3/2)^s}{3}\frac{2}{1+\sqrt{1-4(3/4)^s/3}} .
\]
We have \(M(1)=M(2)=1\), with \(M(s)<1\) for \(1<s<2\) by strict
log convexity. Dividing the branch Haar weights by \(M(s)\) makes
them exactly the laws of reversed iid Bernoulli words up to the first
downward ladder hit, with odd probability
\[
                    p_s=\tfrac12(1+\sqrt{1-4(3/4)^s/3}).
\]
Indeed \(p_s=(3/2)^s/(3M(s))\) and
\(p_s(1-p_s)=(3/4)^s/3\). Each particular word has weight
\(p_s^{h+1}(1-p_s)^h\). Concatenation gives the first hit of
\(-m\) in the same biased walk. For \(s=2\) the odd probability
is \(3/4\).

The raw affine product has positive mean log gain under this law
when \(p_s>\log 2/\log3\). Equivalently
\((\log M)'(s)>0\), since the derivative is the mean log gain per
one-level word and its mean duration is finite when \(s>1\).
For \(1<s-\delta<s\) such that \(M(s-\delta)<M(s)\), the
unconditioned sign-compatible event satisfies
\[
 \Pr_s(B_w<y)\le(3y)^\delta
                   \left[\frac{M(s-\delta)}{M(s)}\right]^m.       \tag{3}
\]
The first forward departure is odd, hence \(B_w/A_{m,h}\ge1/3\).
Apply Markov's inequality to \(A_{m,h}^{-\delta}\).
At a positive ordinary target every legal path does have \(B_w<y\),
as negative sources and zero preserve their signs. The exact
pointwise kernel, however, is
\[
 K_s^m1(y)=M(s)^m\mathbb E_s
      \left[3^{m+h}{\bf1}_{\{y\equiv B_w\bmod 3^{m+h}\}}\right]. \tag{4}
\]
The potentially large conductor factor remains in (4).

As one genuine spatial bound, for \(s>\log_2 3\), equation (1)
gives
\[
 \sum_{y\ge 3^m} y^{-s}K_s^m1(y)
 \ll_s \left[(3/2)^s3^{\,1-s}\right]^m ,
\]
which decays exponentially. A fixed positive starting source can
produce last-exit targets below a constant times \((3/2)^m\).
Neither this spatial tail nor the fixed-target summability controls
the moving positive ordinary targets at those smaller heights.
