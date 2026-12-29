# Even shortcuts after a biased parity prefix

**Explore · PROPOSED.** This is an elementary estimate for the
next few departures once an entire binary octave has been used
to specify an initial parity word. [SmallRepresentatives](SmallRepresentatives.md)
uses it to bound moments right at an endpoint. It does not assert
independence of later letters.

## 1. Which starts are sampled

Put $\gamma=\log_2 3$ and fix $1/2<\theta<1$. Write $T$ for the
ordinary shortcut, $J_b(x)$ for its number of odd departures in
the first $b$ steps and $E_b(x)=b-J_b(x)$. For fixed $j\ge0$ put
a law $\pi_j$ on positive integers. A start $x$ in the octave
$[2^b,2^{b+1})$ has probability
$$
 \pi_j(x)=\mathbf1_{J_b(x)=j}\ \theta^{j+1}(1-\theta)^{b-j}.   \tag{1}
$$
There is exactly one start in this octave for each binary word
of $b$ departure parities. Indeed a change by $2^i$ preserves
the first $i$ parities and changes $T^i x$ by the odd number
$3^{J_i(x)}$. This proves the coding by induction.

Thus an equivalent sampler reads iid Bernoulli$(\theta)$ bits
until just before the $(j+1)$st one, reverses the obtained word,
and uses the corresponding $x$ in that octave. In particular
the last $l$ parities before date $b$, read backwards, are iid
up to this stopping rule. There are always at least $j$ bits.
For later use, if $\mu(w)$ denotes iid word probability,
$$
                    \sum_{w:\,\#1(w)=i}\mu(w)=1/\theta         \tag{2}
$$
for each $i\ge0$, summing over all lengths.

## 2. Statement

For fixed $t>0$ put
$$
    F(j,m)=\mathbb E_{\pi_j}\,2^{-t E_m(T^b x)},\qquad
                              r=\min(j,m).
$$
Here $b$ depends on the sample $x$. For $\theta\ne1/\gamma$
there are positive constants $c,C$ depending only on $t,\theta$
such that
$$
                          F(j,m)\le C e^{-cr}.                  \tag{3}
$$
For $\theta=1/\gamma$ the following suffices. Fix the diagonal
$j+m=n$ and a dyadic range $R\le r<2R$. At all but
$O(\log^3(2R))$ pairs in the range,
$$
                       F(j,m)\ll_A (1+r)^{-A}                  \tag{4}
$$
for every $A>0$. Even at the exceptional pairs,
$$
                       F(j,m)\ll \log^3(2r)/\sqrt r .           \tag{5}
$$
These bounds hold uniformly in $n$.

## 3. Looking for a short rational congruence

Assume $r$ large and take $L=\lfloor r/4\rfloor$. We bound the
probability of seeing any one prescribed word of length $L$
immediately after the initial $b$ parities. This prescribes
$T^b x\equiv c_0\bmod2^L$. Choose
$$
 k=\begin{cases}
       \lfloor\delta r\rfloor &\theta\ne1/\gamma,\\
       \lceil\log^3(2r)\rceil &\theta=1/\gamma
   \end{cases}
$$
where $\delta>0$ is sufficiently small depending on $\theta$.

For $l\le b$ fix the initial $b-l$ bits and write
$x=u+2^{b-l}a$ with $0\le u<2^{b-l}$ fixed and
$2^l\le a<2^{l+1}$. Put $z=T^{b-l}u$, using $T(0)=0$.
The last $l$ bits form a word $v$ with $q$ ones, where
$q$ is determined by $j$ and the initial bits. Then
$$
          2^l T^b x=3^q z+3^j a+D_v,\qquad
          0\le D_v<3^l,                                        \tag{6}
$$
where $D_v$ is the ordinary affine numerator in
[Patterns §1](Patterns.md). For fixed length and count, $D_v$
determines $v$. In fact when it is nonzero its binary valuation
is the position of the first one. Remove that term with odd
factor $3^{q-1}$ and continue.

Suppose first that with $l=k$ there is never more than one
successful suffix for a fixed prefix and length. Here success
means the prescribed word follows at date $b$. The mass of
success is at most $(k+1)\theta^k$ by summing over the suffix
count and applying (2) to the prefixes. More generally, at a
fixed $l\ge k$, any condition allowing **at most one first
$k$-bit part of $v$** per fixed prefix and fixed last $l-k$
bits has mass at most $(l+1)\theta^k$. Indeed the first part
costs at most $\theta^k$, all possible last parts have total
iid mass one and there are at most $l+1$ possible suffix counts.

Otherwise take two successes with the same prefix through $b-k$
and the same $b$. By (6),
$$
           3^j(a-a')+D_v-D_{v'}\equiv0\pmod{2^{L+k}} .
$$
Since $0<|a-a'|<2^k$, reduction of
$-(D_v-D_{v'})/(a-a')$ gives coprime odd integers $P,Q$
with $Q>0$, and
$$
       \max(|P|,Q)\le3^k,\qquad
       L\le M=v_2(Q3^j-P)\le1+\gamma(j+k).                     \tag{7}
$$
Equality $Q3^j=P$ is impossible since $j>k$.
The ratio $P/Q$ is unique even if we vary the prescribed
future word. Indeed cross multiplication of two candidates
gives a difference divisible by $2^L$ and bounded by
$2\cdot3^{2k}<2^L$. Thus we can use the same congruence for
all further nontrivial tests at this pair $j,m$.

## 4. Positive or zero mean of the reversed walk

For $l\le b$ write $q_l$ for the number of ones in the final
$l$ letters of the initial word. Suppose that for some
$l\le N=\lfloor L/4\rfloor$,
$$
                         \gamma q_l-l\ge 4k .                  \tag{8}
$$
Then $l>k$. Fix this $l$ and the preceding prefix. From (6)
and (7), all successes satisfy
$$
                 Pa+Q D_v\equiv Q(2^l c_0-3^q z)\pmod{2^L}.
$$
The left sides vary by less than $2^L$ since
$3^k(2^l+3^l)<2^L$. Thus they are equal over the rationals.

Fix also the last $l-k$ letters of $v$. A difference between
two numerators $D_v$ is a multiple of $3^{q_{l-k}}$, since
$D_{uv}=3^{\#1(v)}D_u+2^{|u|}D_v$. But
$$
           3^{q_{l-k}}\ge 2^{l+4k-\gamma k}>3^k 2^l .
$$
The exact equality above gives
$|D_v-D_{v'}|\le 3^k|a-a'|<3^k2^l$. Consequently $D_v$ is
unique, hence so is $v$. Summing over $l$ and using §3 bounds
the success mass on (8) by $O(L^2\theta^k)$ per prescribed
future word. This bound also absorbs the unbranched case of §3.

The complementary event is independent of the choice of future
word in the sense that **one and the same exceptional set of
initial words** suffices for all these tests. For
$\theta>1/\gamma$, failure of (8) already at $N$ costs
$O(e^{-c r})$ by a binomial tail bound for small fixed $\delta$.
For $\theta=1/\gamma$, the chance of avoiding (8) through $N$
is $O(k/\sqrt N)$. To see this stop the centered walk
$\gamma q_l-l$ on exiting $(-\sqrt N,4k)$. The increments are
bounded by one and have variance $\sigma^2>0$. The chance of
exiting on the left is at most $(4k+1)/\sqrt N$ by zero mean.
The mean exit time is at most
$(\sqrt N+1)(4k+1)/\sigma^2$. Indeed stop first also at a
fixed finite time and use the martingales of position and
squared position minus $\sigma^2$ times time. A centered variable
in $[-a,b]$ has second moment at most $ab$. Pass to the limit
and apply Markov's inequality. One may run the iid bits forever
for this argument since the first $N$ are present.

## 5. Negative mean of the reversed walk

Suppose $\theta<1/\gamma$ and (7) holds. With exceptional
probability $O(e^{-c r})$ at most, all of the following are true,
for a sufficiently small $\epsilon>0$ depending on $\theta$:
$$
         b\ge M,\qquad
         2\epsilon M\le q_M\le (1-2\epsilon)M,\qquad
         D_v\le 2^{M+k}\quad (l=M).                            \tag{9}
$$
Indeed $M\le1+\gamma(j+k)<(1/\theta-c)j$ for fixed $c>0$
and large $r$, by small $\delta$. Reading the first $M$ iid
bits backwards, the event that these are unavailable requires
at least $j+1$ ones there. This and the count bounds follow
from binomial tails. For the numerator bound, in the infinite
iid sequence the random sum
$$
                     \sum_{i\ge0} 3^{q_i}2^{-i}
$$
has a finite positive moment of some order $a\le1$. Indeed
$\mathbb E(3^{q_i}2^{-i})^a=
((1-\theta+\theta 3^a)2^{-a})^i$ has base less than one
for small $a>0$ by the negative drift. Apply subadditivity
and sum. The sum dominates $D_v/2^M$ whenever $b\ge M$, by
the ordinary numerator formula. This proves (9), again with
the same exceptions for every future word.

Now use (6) with $l=M$ exactly. Write $Q3^j=P+2^M u_0$ for
an **odd** integer $u_0$. At successes,
$$
           u_0 a\equiv Q c_0-
                \frac{Q3^q z+Pa+Q D_v}{2^M}\pmod{2^L}.
$$
The quotient is an integer. Given the prefix through $b-M$
and $b$, the integer quotients allowed by (9) lie in an interval
of length $O(3^k 2^k)$. Thus there are at most $O(6^k)$
possibilities for $a\bmod 2^L$. Each fixes the first $L$
parities of $v$ by the same coding as in §1.

Conditional on that prefix and $b$, without conditioning on the
numerator bound, the suffix is uniform among $M$-bit words with
$q$ ones. When the count bounds of (9) hold, the probability of
any specified initial $\lfloor\epsilon L\rfloor$ bits is at most
$(1-\epsilon)^{\lfloor\epsilon L\rfloor}$ by sequential
sampling without replacement. Thus the success mass on (9) is
$O(e^{-cr})$ per future word, taking $\delta$ sufficiently small
after choosing $\epsilon$. The unbranched case of §3 satisfies
the same estimate.

## 6. Summing the tests

For $\theta\ne1/\gamma$ test every future word of length $L$
with at most $\rho L$ even departures. Their number is at most
$\exp(L[-\rho\log\rho-(1-\rho)\log(1-\rho)])$ for
$0<\rho<1/2$. Take $\rho$ small relative to the exponential
savings just proved. On the complementary event the discount
is at most $2^{-t\rho L}$. This proves (3).

For $\theta=1/\gamma$ use instead $A'\log(2r)$ even departures,
where $A'$ can be chosen arbitrarily large. There are
$\exp(O_{A'}(\log^2(2r)))$ such tests. The savings $\theta^k$
absorb this factor. The discount handles the complement as in
the preceding paragraph. This gives (4) whenever (7) fails,
and (5) even if (7) holds, counting the exceptional set of §4
just once.

Finally count the pairs allowing (7). On the specified
diagonal and dyadic range, $j$ lies in at most two intervals
of length $R$. Divide each into a bounded number of subintervals
of length $R/20$. For any two candidates with $j'\ge j$ in
one subinterval,
$$
                P'Q-3^{j'-j}P Q'\equiv0
                     \pmod{2^{\lfloor R/4\rfloor}} .
$$
Its absolute value is below the modulus for large $R$ since
$k,k'=O(\log^3(2R))$. Therefore $j'-j=O(\log^3(2R))$ by
nonvanishing of $P,Q'$. This is the required count.

## 7. Local arithmetic checks

Run `python -B check_postfix.py` here. On binary octaves
zero through eleven it checks the affine equation and all
parity codings. With deliberately short congruences it tests
9,095 successful pairs, including 9,002 for which the recut
at $l=M$ lies in the same word. It also tests 21,543 rational
moment terms in [SmallRepresentatives](SmallRepresentatives.md)
at $s=2$, $p=0,1,2$. These verify local identities and
inequalities independently of the asymptotic probability bounds.
