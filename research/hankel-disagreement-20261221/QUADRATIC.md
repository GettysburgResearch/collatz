# Quadratic local recovery over every field

**PROPOSED.** The cubic cost of [DECIMATE](DECIMATE.md) can be reduced to quadratic for the shortcut map. We add one more local identity. The proof tracks multiplicities, including in positive characteristic. Over the binary field [Principia's moving filter][M] already has a linear cost.

Let $f$ be a binary label satisfying
$$
 f(2x)=f(x),\quad f(8x+4)=f(8x+5),\quad f(16x+2)=f(16x+3)
$$
on the inputs used below. For an invariant label the last pair meets in four steps at $9x+2$. For $d\ge1$, let $J$ be least with $2^J>16d^2$ and $A=4\cdot2^J\le128d^2$.

**Result.** For every $y\ge1$ with $f(y)\ne f(y+1)$, the rows
$$
           (1,f(x),\ldots,f(x+d)),\qquad Ay-d\le x\le A(y+1)
$$
span the whole $(d+2)$-dimensional space over every field. The lower bound on the number of such blocks and on residual errors in DECIMATE §3 holds with this $A$ instead. One may take the smaller of the two prescribed scales, using its respective hypotheses.

## 1. The four local identities for the difference

As in DECIMATE §2 a dependence with a nonzero tap extends the common interval $[Ay,A(y+1)]$ to a two-sided sequence $g$ with translate dimension of $\Delta g$ at most $d$. A dependence with no active tap is impossible and order zero forces equal endpoints directly. Write
$$
 g_j(n)=g(2^j n),\quad h_j=\Delta g_j,\quad r_j=\dim\operatorname{span}_{b\in\mathbb Z} S^b h_j.
$$
Then $h_{j+1}(n)=h_j(2n)+h_j(2n+1)$ and $r_j\le d$. Throughout the observed interval divided by $2^j$, $g_j=f$. In particular, where the arguments are internal, $h=h_j$ obeys
$$
 h(16n+2)=h(16n+4)=h(16n+12)=h(16n+8)+h(16n+9)=0.               \tag{1}
$$
The last sum uses doubling. These identities extend to all integers when the interval contains $r_j$ complete aligned blocks of length 16, by the zero propagation argument of DECIMATE §1. The single identity $h(8n+4)=0$ needs only $r_j$ complete blocks of length 8.

We prove $r_j\le4d\,2^{-j/2}$ up to $J$. At any established level $j\le J-4$, the available count of length-16 blocks is $2^{J-j-2}\ge2^{(J-j)/2}>4d\,2^{-j/2}$. At $j\le J-1$ the count of length-8 blocks is $2^{J-j-1}$, sufficient by the same estimate for $J-j\ge2$ and by integrality for $J-j=1$. Hence every earlier identity used to prove a new bound is available. At the end $r_J<1$, so $g_J$ is constant. The endpoints then agree, a contradiction.

## 2. Frequencies with their multiplicities

Extend scalars to an algebraic closure. This preserves rank. A finite translate sequence is a sum over distinct nonzero frequencies $\lambda$ of
$$
             \lambda^n\sum_{a<m_\lambda} b_{\lambda,a}\binom na,
                  \qquad b_{\lambda,m_\lambda-1}\ne0 .
$$
The translate dimension is $\sum m_\lambda$. Indeed shift minus $\lambda$ lowers the binomial index by one up to a nonzero scalar on that frequency. The displayed sequences of index below $m$ form a basis of the order-$m$ solution space for $(S-\lambda)^m$ by triangular evaluation at $0,\ldots,m-1$. Distinct factors split by the polynomial Chinese remainder theorem. Binomials for integer $n$ are evaluated as integers before reduction.

Under $n\mapsto Mn+b$ the frequency becomes $\lambda^M$ and its leading coefficient at index $a$ is multiplied by $\lambda^b M^a$. This follows by extracting degree $a$ in $(1+u)^b(1+((1+u)^M-1))^n$. In particular the index never increases. Call a frequency **active at level $l$** if its multiplicity is at least $l$, for a fixed positive integer $l$.

**Characteristic two.** For $M=2^j$ an original multiplicity $m$ contributes at most $\lceil m/M\rceil$ to $h_j$, since $(1+u)^M-1=u^M$ and $h_j$ sums $M$ translated subsequences. The map $\lambda\mapsto\lambda^M$ is injective. For $j\ge1$, every frequency present in $h_{j-1}$ has multiplicity at least two there. A simple frequency cannot disappear from $h_{j-1}(8n+4)$ since eighth powers are distinct. This uses the available length-8 identity. Thus every contributor at level $j$ started with $m>2^{j-1}$. Summing $\lceil m/2^j\rceil\le 2m/2^j$ over these contributors suffices. This argument uses no separability of the original recurrence.

## 3. The branching calculation in other characteristics

For each fixed $l$ and active frequency $\eta$ of $h_j$, call the active frequencies of $h_{j-b}$ whose $2^b$-th power is $\eta$ its descendants at distance $b$. There is always at least one for $b\le j$, since neither shifting nor sampling increases index. Assign weight $w(\eta)=1$ to finite odd order and $2$ otherwise. Descendants have at least the weight of the parent.

At distance three there must be at least two descendants if $j\ge3$. Otherwise $h_{j-3}(8n+4)=0$ is impossible at the top index of the sole active frequency over $\eta$. At distance four we claim the following for $j\ge4$.

* If there are at least two descendants at distance two, use them.
* If there is just one at distance two, the sum of descendant weights at distance four is at least $4w(\eta)$.

To prove the second assertion, four or more active descendants suffice immediately. Suppose there are at most three. Look at the greatest binomial index above $\eta$ in $h_{j-4}$. Write $b_\lambda$ for the nonzero coefficients at this top index, omitting lower terms. Apply (1) at that index and cancel the common nonzero power of 16. The four equations are
$$
 \sum b_\lambda\lambda^2=\sum b_\lambda\lambda^4
 =\sum b_\lambda\lambda^{12}
 =\sum b_\lambda\lambda^8(1+\lambda)=0.                           \tag{2}
$$
The middle two equations force each eighth-power class separately to have vanishing fourth moment, since there are at most two such classes. No class can be a singleton. All the top frequencies thus have the same eighth power. With just two, the first two equations force opposite frequencies with opposite coefficients, violating the fourth equation. With three, their squares must be distinct, since otherwise grouping by the two distinct squares in the first two equations would leave a singleton. Thus there are exactly three, all at the top index.

When $\eta$ has odd order at most one of these three can have odd order, so their weights suffice. For the other case, write the three frequencies as $x,ix,\delta x$, where $i^2=-1$ and $\delta^2=\pm i$. This is possible since any three of the four possible squares include an opposite pair. Scale the coefficients to $A,B,1$. Equation (2) gives
$$
             A+B=1,\qquad A-B=-\delta^2,\qquad
             2+x(A+iB+\delta)=0.
$$
At distance two the isolated fourth power $(\delta x)^4$ remains active, since $\eta\ne1$ and the sum $1+z+z^2+z^3$ is nonzero on all three roots. By the singleton assumption the two contributions at $x^4$ cancel at the top index. Dividing by $x^4-1$ gives
$$
              A/(x-1)+B/(ix-1)=0,\qquad x(iA+B)=1.
$$
If $\delta^2=-i$ then $iA+B=0$. Otherwise $iA+B=1+i$ and $A+iB=0$. It follows that $x=1/(1+i)$ and $\delta x=-2$, so $4=(\delta x)^2=1/2$. In characteristic seven this equality is possible, but then $\eta=(-2)^{16}=2$ has order three. This contradicts the assumed weight two and completes the claim.

## 4. From branching to rank

At fixed $l$, the number of distance-$j$ active descendants in $h_0$ of any active $\eta$ of $h_j$ is at least $2^{j/2}w(\eta)/4$. For $j=0,1,2$ one suffices and for $j=3$ use the distance-three observation. Induct using distance two when there are two active descendants there and otherwise distance four by the claim. Distinct descendants at the same distance have disjoint sets of descendants at level zero, since the power map is a function. Summing over $\eta$, then over $l$, gives $d\ge r_0\ge 2^{j/2}r_j/4$.

This proves the rank estimate used in §1. The extra identity at $16n+2$ is essential to the calculation in (2). The proof does not supply an upper bound on how often these full-rank windows occur for a nonconstant label.

[M]: https://github.com/antoshashakov/collatz-atg/blob/8754722b83eb2c9cbaa24c2035f3af4174859690/rigidity/moving-filter.md
## 5. A real exception to the unweighted local count

One cannot simply replace the weighted argument by demanding four frequencies in (2) whenever just one fourth power survives. In characteristic seven let $s_0=2,s_1=1,s_{j+2}=s_{j+1}-4s_j$ and $h(n)=s_{n+1}+(-2)^n$, extended with period 48. Then (1) holds and the block sums of lengths $1,2,4,8,16$, sampled at the corresponding strides, have translate dimensions $3,3,1,1,1$. This is an example at the four-level test only, not a claim that it extends through arbitrarily many constraint levels. [quadratic.py](quadratic.py) checks it, tests the root conditions on 17,680 pairs and triples in four prime fields, and finds full rank on 45 actual visits-5 blocks up to order 64.
