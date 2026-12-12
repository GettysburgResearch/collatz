# Dyadic poles and a packing bound for contacts with the negative basin

**Proposed written theorem.** Use the tilted trit law \(\sigma_s\)
and notation \(p,q,\beta,W_s,T\) of [RIESZ](DYNAMICS_RIESZ.md).
In particular \(1<s\le\log_2(5/2)\), \(p=1-2^{-s}\),
\(q=3^s/(2^s-1)=3^\beta\). The proof uses only elementary counting
and the estimates proved there.

## 1. Logarithmic growth from the noninteger poles alone

Put
\[
 P_{k,n}=\frac{3^{k-1}n}{2^k}-1,\quad k\ge1,\quad n\ge5\ {\rm odd},
 \qquad D_{k,n}(z)=\frac{|z-P_{k,n}|_3^{-\beta}}{(P_{k,n}+1)^s}.
\]
All the poles are positive, with reduced denominator exactly
\(2^k\). Their coefficients sum to a finite number. Write
\(M=\sup_{k,n}D_{k,n},\ G=\sum_{k,n}D_{k,n}\).
The poles can also be described as the forward images of
\(n/2-1\) under zero or more unrestricted applications of the
odd shortcut branch.

Under \(\sigma_s\) both functions are finite a.e. and
\(G-M\in L^{1,\infty}\). For \(F=M\) and \(F=G\),
\[
 \boxed{\displaystyle
 c_s W_s
  \le \liminf_{L\to\infty}\frac{L}{\log L}\sigma_s(F>L)
  \le \limsup_{L\to\infty}\frac{L}{\log L}\sigma_s(F>L)
  \le C_s W_s }                                                \tag{1}
\]
for positive finite constants. Thus any escaping trajectory
would force a **logarithmic** excess over weak \(L^1\), even
though the poles avoid all the integers. Boundedness of every
positive orbit is equivalent to \(o(\log L/L)\) for either
tail. Neither the exclusion of this excess nor the problem of
other cycles is settled here.

There is also an asymptotic formula (8) in terms of a sparse
collection of signed labels. A feature of the argument is a
deterministic separation lemma along **every** trajectory,
independent of how high it starts.

## 2. Negative labels near a positive path

Use the signed shortcut map on integers. For \(u<0\) reaching
\(-1\), let \(r(u)\) be its first arrival time and \(\ell(u)\)
the number of even departures before arrival. Then
\[
                   |u|\le 2^{\ell(u)}.                          \tag{2}
\]
Indeed when reversing from \(-1\), an inverse odd step
\(z\mapsto (2z-1)/3\) does not increase the absolute size
of a negative integer, and an inverse even step doubles it.

Let \(y_t=T^t x\), \(x>0\), and write \(j_t\) for the number of
odd departures through time \(t-1\). At time \(t\ge1\) use the
following set of **contacts** with the negative basin:
\[
 \mathcal N_t=\{u<0:T^{r(u)}u=-1,\ \ell=\ell(u)\le j_t,\quad
                 n=3^{1-\ell}(y_t-u)\ {\rm is\ an\ odd\ integer}
                                           \ \ge5\}.           \tag{3}
\]
Every such u has parity opposite to \(y_t\). In particular, once
\(y_t\ge3\), there is a contact with \(u=-1\) for even \(y_t\)
and with \(u=-2\) for odd \(y_t\).

**Packing lemma.** For \(N\ge1\),
\[
 \sum_{t\le N}\#\mathcal N_t\ll N,\qquad
 \sum_{t\le N}\#\{u\in\mathcal N_t:\ell(u)\ge B\}
                    \ll N/B\qquad (B\ge1).                      \tag{4}
\]
Moreover for each fixed u and integer \(D\ge1\), the number of
its contacts up to N with \(v_3(y_t-u)\ge D\) is
\(O_u(1+N/D)\).

For the proof suppose that contacts at \(t\le t'=t+d\) have
\(\ell,\ell'\in[A,1.1 A]\) with \(A\ge20,\ d\le A/10\).
Reverse from the second negative label \(u'\) using the actual
d parities of the positive path on this interval. The result v
is a negative integer. Indeed with \(b=j_{t'}-j_t\le d\),
\[
                   y_t-v=2^d3^{-b}(y_{t'}-u')
\]
and each intermediate inversion is integral since \(y_{t'}-u'\)
is divisible by \(3^{\ell'-1}\). For \(d>0\), v has the same
parity as \(y_t\) and so differs from u. For \(d=0\), distinct
contacts already have \(v=u'\ne u\). Thus
\[
 3^{0.9A-1}\le |u-v|\le \max(|u|,|v|)\le 2^{1.2A},
\]
since their difference is divisible by
\(3^{\min(\ell-1,\ell'-1-b)}\). This is impossible. In this range
of \(\ell\) the number of contacts is \(O(1+N/A)\).
Sum over a geometric partition through \(\ell\le N\), treating
bounded \(\ell\) by (2). This proves (4).
For fixed u and large D the same reversal with \(d\le D/10\)
would give \(3^{D-d}\le 2^d |u|\), again impossible.

## 3. Decoding the large poles

We give a formula for the sum of the probabilities of the
individual events \(D_{k,n}>L\), where \(L>1\). For a fixed
pole write
\[
                    H_j(P)=q^j/(P+1)^s .
\]
The event is the trit cylinder \(P+3^j\mathbb Z_3\) with
\(L<H_j(P)\le qL\). Its law uses the raw Bernoulli address
of the series, in outer-first order, through the j-th one.
The two maps are
\[
                   F_0(z)=z/2,\qquad F_1(z)=(3z+1)/2,
\]
with respective probabilities \(1-p,p\). A prefix of length
m with j ones has probability
\((2^s-1)^j 2^{-sm}\) and slope \(3^j2^{-m}\).
Given such a prefix ending in one, the condition at depth j
is precisely that its inverse at P belong to \(\mathbb Z_3\).
This also ensures trit legality at intermediate steps by
inverting the prefix congruence one step at a time.

First, uniformly in \(j\ge1\),
\[
                  \sigma_s(-1+3^j\mathbb Z_3)\ll_s p^j.          \tag{5}
\]
At \(-1\), each legal inverse ends at a negative odd u reaching
\(-1\). The word is determined by u and j because it is the
actual path through j odd departures, between odd endpoints.
It has \(j+\ell(u)\) steps. Its probability is
\(p^j2^{-s\ell(u)}\le p^j |u|^{-s}\), proving (5).
The same conclusion at \(j=0\) is trivial.

If \(j<k\) the cylinder is that of \(-1\). The number of
n for given \(j,k\) is at most
\(3 L^{-1/s}q^{j/s}(2/3)^k\). Summing over \(k>j\) bounds
their number by \(C L^{-1/s}p^{-j/s}\), so any contributing
j satisfies \(p^j\ll_s1/L\). The total of their probabilities
is \(O_s(1/L)\) by (5) and a geometric sum.

Suppose \(j\ge k\). The first k raw bits can always be read.
Let w be those bits in chronological order of application,
with \(\ell\) zeros and \(k-\ell\) ones. Inverting them at P
gives a positive integer y. Integrality follows because the
denominator \(2^k\) has been cleared and the inverse was legal
at three. Positivity follows because every k-step unrestricted
image of 0 is at most \((3/2)^k-1<P\). The first chronological
bit of w disagrees with the parity of y, since otherwise the
final reduced denominator would be smaller than \(2^k\).

If the whole prefix has length k, then \(j=k\) and all bits
are ones. Its probability is \(p^k\) and \(H_j(P)p^k=(3/n)^s\).
There are \(O_s(1)\) eligible k per n by the geometric ratio
\(p^{-1}>1\). This costs another \(O_s(1/L)\).

Otherwise the remaining bits, inverted from y, end at a
positive odd integer x. They encode its actual t-step forward
path to y, with \(t\ge1,\ y=y_t,\ j_t=j-k+\ell\).
As in [RIESZ (4)](DYNAMICS_RIESZ.md), y can be even. Now
\[
                   F_w(u)=-1,\qquad u=y-3^{\ell-1}n ,
\]
where \(F_w\) applies w in chronological order. This u is an
integer, even at \(\ell=0\) since then
\(F_w(y)+1=(3/2)^k(y+1)\). It is negative by monotonicity.
An integer input and integer output through these maps require
the correct chronological parities throughout. Any first
mismatch would give a reduced denominator two and each
subsequent bit would double that denominator. So w is exactly
the path from u to \(-1\), padded by ones, and \(\ell=\ell(u)\).
The inequality \(j\ge k\) gives \(\ell\le j_t\), as in (3).

Conversely, given \(x,t,u\) with \(u\in\mathcal N_t\) (x positive odd
and \(t\ge1\)), choose any \(k\ge \max(1,r(u))\), pad the
negative word by ones and append it after the t ordinary steps.
The resulting unrestricted address has \(j=j_t+k-\ell\ge k\)
and gives \(P=P_{k,n}\) with the n of (3). The trit prefix read
from the end stops at a one because x is odd. This is a bijection
of contributions, retaining k. Distinct prefixes giving the
same active cylinder for a fixed pole are disjoint word events.

For this indexing put \(A_t=3^{j_t}2^{-t}\) and write
\[
 B_{t,u}=\left(\frac{A_t}{y_t-u}\right)^s,\qquad
 h_{t,u,k}=\frac{q^{j_t}}{(y_t-u)^s}\,p^{-k}(2^s-1)^\ell .
\]
These equal, respectively, \(H_j(P)\) times prefix probability
and \(H_j(P)\) itself. Thus
\[
 L\sum_{k,n}\sigma_s(D_{k,n}>L)
 =
 \sum_{x>0\ {\rm odd}}\sum_{t\ge1}\sum_{u\in\mathcal N_t}
     B_{t,u}
     \sum_{\substack{k\ge\max(1,r(u))\\L<h_{t,u,k}\le qL}}
                    \frac{L}{h_{t,u,k}}+O_s(1).                \tag{6}
\]

## 4. The logarithmic coefficient

Define \(h_t=q^{j_t}/(y_t+1)^s\) as in RIESZ. In (6) one has
\[
 B_{t,u}\le x^{-s},\qquad
 h_{t,u,k}\ge 2^{-s} h_t p^{-k},\qquad
 h_t\ge (3/2)^t/(x+1)^s .                                      \tag{7}
\]
Indeed \(y_t+1\le y_t-u\le 2(y_t+1)\) by (2), (3) and
\(n\ge5\). The other estimates are [RIESZ (3), (6)](DYNAMICS_RIESZ.md).
There are \(O_s(1)\) eligible k per contact since their heights
grow geometrically. By (7), \(t\ll_s \log L+1+\log x\). Thus
(4) gives \(O_s(x^{-s}(\log L+1+\log x))\) per source in (6),
including the sum over all its contacts.

In fact, with \(b(x)=(U(x)/x)^s\) as in RIESZ,
\[
 \boxed{\displaystyle
 L\sigma_s(M>L)=
 \sum_{x>0\ {\rm odd}} b(x)\sum_{t\ge1}\sum_{u\in\mathcal N_t}
     \sum_{\substack{k\ge\max(1,r(u))\\ L<h_{t,u,k}\le qL}}
                       \frac{L}{h_{t,u,k}}+o(\log L).}           \tag{8}
\]
To prove this, first retain only a finite set of x, then
\(\ell\le B\) and \(v_3(y_t-u)\le D\) for large fixed B,D.
The normalized error divided by \(\log L\) can be made
arbitrarily small in upper limit, choosing the parameters in
this order by (4), (7) and the fixed-u packing estimate.
For each x and these finitely many u,
\(B_{t,u}\to b(x)\) by [RIESZ (3)](DYNAMICS_RIESZ.md).
This proves the replacement in (6) at cost \(o(\log L)\).

We check disjointness on the retained terms after discarding
bounded t. Then \(j-k=j_t-\ell\to\infty\) uniformly, since
\(j_t\to\infty\) for each x. In particular \(j>v_3(P+1)\):
\[
              v_3(P+1)=k-\ell+v_3(y_t-u)=k+O_{B,D}(1).
\]
Two intersecting cylinders must therefore have the same
valuation of the shifted pole, so their k values differ by
\(O_{B,D}(1)\). The active height conditions give
\(h_t\asymp_{B,D,s} h_{t'}\) since each is comparable with
\(L p^k\) or \(Lp^{k'}\). On this finite set of sources, by
[RIESZ (6)](DYNAMICS_RIESZ.md),
\[
          n,n'\ll h_t^{4/5},\qquad 3^{j-k},3^{j'-k'}\gg h_t .
\]
Here \(3^{j_t}\ge q^{j_t}\ge h_t\). If \(k'\ge k\), intersection
would give
\[
       3^{\min(j,j')-k+1}\mid 3^{k'-k}n'-2^{k'-k}n .
\]
The right side has size \(O(h_t^{4/5})\), strictly smaller
than the modulus for sufficiently large t. It must vanish,
so \(k'=k,\ n'=n\) by oddness. Each pole has a unique active j.
This proves the needed disjointness of distinct poles. Even when
several prefixes give the same pole they were already disjoint
as events in address space. Restoring the truncations proves (8).

For the upper bound in (1) use (7), (4) in (8). For the lower
bound, on an escaping trajectory take the contact of \(\ell=0\)
or 1 indicated after (3). It is available for all sufficiently
large t. For all such \(t\le c\log L\), with c sufficiently
small depending only on s, the height \(h_{t,u,1}\) is below
L by \(j_t\le t\). Since \(p^{-1}\le q\), at least one k
contributes at least \(1/q\) to the inner sum. Sum first over
finitely many x and then exhaust the series. This proves (1)
for M.

## 5. Reducing the sum to its largest pole

Write \(v=v_3(z+1)\). This is finite a.s. and
\(\sigma_s(v\ge h)\ll_s p^h\) by (5). The total over all
poles with \(v_3(P+1)\ne v\) is \(O_s(p^{-v})\). Indeed put
\(n=3^a m,\ 3\nmid m\). The kernel on these poles is
\(q^{\min(v,k-1+a)}\). For \(k\le v+1\) sum first over a and
m using \(q/3^s<1\), at cost \(O_s(p^{-k})\) for each k.
For \(k>v+1\) sum \(O_s(q^v(2/3)^{sk})\).

For poles with matched valuation, put
\[
          \xi=2^{v+1}(z+1)/3^v,\qquad i=2^{v+1-k}m .
\]
Then i is a positive integer determining the pole uniquely,
and
\[
                    D_{k,n}(z)=2^s p^{-v} i^{-s}|\xi-i|_3^{-\beta}.
\]
The argument of [RIESZ §4](DYNAMICS_RIESZ.md) applies also to
coefficients \(i^{-s}\), for any subset of the labels. At level
L at most one exceeding pole of the normalized expression
\(i^{-s}|\xi-i|_3^{-\beta}\) can have \(i\le L\), since matching
moduli exceed L. Integration in L gives
\[
   G\le M+C_s p^{-v}(1+F(\xi)),\qquad
   F(a)=\sum_{i\ge1}\min(i,i^{-s}|a-i|_3^{-\beta}).              \tag{9}
\]

Here the negative basin supplies a finite measure
\[
    \tau=\sum_{\substack{u<0\ {\rm odd}\\u\ {\rm reaches}\ -1}}
       2^{-s\ell(u)}\ \mathcal L\big(2^{1-\ell(u)}(Z-u)\big),
                      \qquad Z\sim\sigma_s.
\]
For any Borel set A and integer \(h\ge0\),
\[
               \Pr(v=h,\ \xi\in A)\le p^h\tau(A).                \tag{10}
\]
For \(h\ge1\) use the prefix decomposition in (5) through h ones.
On such a prefix with endpoint u, the random series satisfies
\(Z+1=3^h2^{-h-\ell(u)}(Z'-u)\), for an independent copy
\(Z'\). This gives (10) by dropping the remaining restriction
on valuation. For \(h=0\) the term \(u=-1\) suffices.

We claim \(\int F\,d\tau<\infty\). Write
\(C_y(z)=\min(y,(y+1)^{-s}|z-y|_3^{-\beta})\).
By the power saving over octaves in [RIESZ §4](DYNAMICS_RIESZ.md),
\[
          \sum_{y\ge1}(1+\log y)\mathbf E C_y(Z)<\infty.          \tag{11}
\]
The terms \(i\le4\) cost a bounded amount. For \(i\ge5\) and
\(\ell=\ell(u)\ge1\), put \(y=u+2^{\ell-1}i\), a positive
integer comparable to \(2^\ell i\), by (2). Then
\[
 2^{-s\ell}\min(i,i^{-s}|2^{1-\ell}(Z-u)-i|_3^{-\beta})
                              \ll_s C_y(Z).
\]
For any given y there are \(O(1+\log y)\) possible values of
\(\ell\), each allowing at most two negative u by (2) and
\(u\equiv y\bmod 2^{\ell-1}\). The corresponding i is forced.
This part follows by (11).

For \(\ell=0\) the only label is \(u=-1\), giving \(2(Z+1)\).
Condition on the first raw bit. For zero the distance becomes
\(|Z'-(i-2)|_3\); for one it becomes \(|3Z'-(i-3)|_3\).
The second is 1 unless \(3\mid i\), when it is
\(3^{-1}|Z'-(i-3)/3|_3\). The sum is integrable by (11)
and \(\sum i^{-s}<\infty\). This proves the claim.

Finally by (10) and geometric summation
\[
 \Pr\{p^{-v}(1+F(\xi))>L\}
 \le \int\sum_{h\ge0:\ Lp^h<1+F(a)}p^h\,d\tau(a)
 \ll_s L^{-1}.
\]
Equation (9) proves finiteness a.e. and \(G-M\in L^{1,\infty}\).
For any fixed \(0<\delta<1\) the cost of \(G-M>\delta L\)
is negligible in (1). Use the result for \(M>(1-\delta)L\)
and let \(\delta\downarrow0\) to conclude.

## 6. Verification scope

[DynamicsDyadic.lean](DynamicsDyadic.lean) checks the integer
inversion used in the packing lemma, the general coincidence
test for two labels at specified depth, and separation in the
range \([10A,11A]\) within any window of A raw steps for
positive integral A. The geometric summation, trit decoding,
probability estimates and asymptotic statements are written proofs.
