# Counting the changes of integer colour

**Explore · PROPOSED.** We keep the notation and elementary
ingredients of [Colours](Colours.md). Recording the intervening
**changes** of the centered integer gives a quantitative version
of the character estimate. Write
$$
                  D(n)=\frac{(\log n)^2}{\log\log n}
$$
for sufficiently large n, with natural logs. For some absolute
$c>0$ the left side of [Colours (1)](Colours.md) is
$$
                             O(e^{-c D(n)}).                     \tag{1}
$$
This holds with the arbitrary bounded mark of the total.
The corresponding error in [Predecessors (2)](Predecessors.md)
is $O(e^{-c D(m)})$ as well, with possibly smaller c. We give
details since a fixed-power estimate with unspecified dependence
on the power would not suffice.

## 1. An interval

Use [Colours §2](Colours.md), with
$$
     H=\left\lfloor h\frac{\log R}{\log\log R}\right\rfloor,
         \qquad J=100H,
$$
where h is a sufficiently small positive absolute constant to
be chosen below. We claim
$$
                \Pr(W_{\rm interval}\le H)\ll e^{-cH},          \tag{2}
$$
uniformly in the allowed data at the start of the interval.

Continue to define $k_i$ and $a_i=2^{s_i}k_i$ even on whites,
always using the centered integer representative. The tests,
trials and runs themselves are unchanged. Except at cost
$O(e^{-cH})$ the following hold on the event of at most H whites.

* There are at most J trials. The sum of their overshoots
  and of all increments $B_i$ departing whites is at most
  $C H$, for a sufficiently large absolute C.
* All increments are at most $C\log R$ and (4) of Colours
  holds.

Indeed the trial count follows from the binomial upper bound
in Colours §2. For the sum, the first J trial overshoots have
uniformly bounded conditional exponential moments at a small
positive parameter, as do the first H increments at white
indices by predictability. The exponential moment of each
stopped sum is at most a fixed constant to the number of
allowed terms. For trials, at each index one first reveals
whether the threshold is reached, then its overshoot if it
is reached. Multiplying by the exponential of the revealed
overshoot divided by its conditional moment at each of the
first J occurrences gives a mean-one product. Use the same
argument at whites, then Markov and a union bound. The second
item costs $O(R^{-2})$ by the exponential tail and the proof
of (4) of Colours.

There are at most $L=J+H+1$ runs. As in Colours take
$\delta=1/(100L)$. There are still two runs of length at
least $\delta R$, since no run has length exceeding $0.85R$.
The proof of (5) in that note gives the bound $2^{-c\delta R}$
there, since $\sqrt R\log R=o(\delta R)$.

## 2. The change record after the first long run

Consider a run of length at least $\delta R$ with a later
such run. Condition at its start i as in Colours §3, by testing
each of the first L run starts separately. Write a for its
colour and $V=v_2(a)$. On the event being estimated the run
ends exactly at the crossing, so for its last index $t-1$
we have
$$
      s_t=V+p,\qquad 1\le p\le C H+2,\qquad
      t-i\ge\delta R .
$$
Take $l=\lfloor(\log_2 R)/32\rfloor$. Let $i'=t+d$ be the
start of the next run of length at least l, skipping shorter
ones and whites. We have $0\le d\le H+Ll=O((\log R)^2)$.
The integer colour $a'$ there has valuation at least
$s_{i'}+2l-2$.

As in Colours (8) write
$$
                  a'-a=2^V3^{m_{i'}} b
$$
with b odd. This time the size of b may be large. Instead
we bound the **number** of possible b, uniformly over all
unknown exit times t.

The first change $a_t-a$ contributes
$$
            \frac{a_t-a}{2^V3^{m_t}}\,3^{2d}
$$
to b. The quotient is an integer of magnitude at most
$2^p+1$, using the long-run bound on $a$ at $t-1$.
For every subsequent index $t\le u<i'$ put
$r_u=\min(B_u,v_2(k_u))$. We have
$$
     a_{u+1}-a_u=2^{s_u+r_u}3^{m_{u+1}}c_u,\qquad
               |c_u|\le 5+2^{B_u-r_u}
$$
for an integer $c_u$, by comparing the two centered
representatives. Indeed their absolute values are at most
half their moduli and $m_u=m_{u+1}+2$. At black indices
without a trial this difference is zero, even if the next
index is white, by the division argument of Colours §2.
At a black trial $B_u-r_u$ is at most two plus the
overshoot. At a white index use $B_u-r_u\le B_u$.

Thus there are at most $J+H$ nonzero changes in this last
range. Their contributions to b are
$$
                    c_u 2^{s_u+r_u-V}3^{2(i'-u-1)} .
$$
The first exponents are nonnegative and $O((\log R)^3)$,
by $s_t=V+p$, the bound on d and the individual increment
bound. The second exponents are $O((\log R)^2)$.
The total bit length of the signed coefficients, including
the initial quotient, is $O(H)$ by the first item in §1.
Consequently the number of possible b is at most
$$
                          \exp(C' H\log\log R).
$$
For instance record each exponent in a fixed-width field
of $O(\log\log R)$ bits, and each signed coefficient using
its bit length in unary followed by the digits. Also give d
and the list length. All constants here can be taken absolute
for $0<h\le1$. In particular the exponent bound uses absolute
offsets relative to V and $i'$, so the list does not require
knowing t.

## 3. Counting possible exits

Choose h so small that the last count is at most $R^{1/100}$.
The necessary congruence is still
$$
             3^{M-2i'} b\equiv -a/2^V\pmod {2^{2l-2}} .
$$
For each odd b the possible $i'$ lie in one class modulo
$2^{2l-5}\gg R^{1/16}$. Also t lies within $O(\sqrt R\log R)$
of $i+(V-s_i)/4$ by (4) of Colours. Given the data at i,
each candidate t and p has probability
$O((\delta R)^{-1/2})$ of $s_t=V+p$ by the same point
probability estimate as in Colours §3. Hence even summing
over all d, p and up to L starts the cost is bounded by
$$
   (\log R)^{O(1)} R^{1/100}
                 (1+\sqrt R\log R\, R^{-1/16}) R^{-1/2}
                      \ll R^{-1/25}.
$$
This uses the restrictions on the event to be bounded, without
conditioning the point probability on their occurrence. The
cost is smaller than $e^{-cH}$, proving (2).

Use the successive intervals of Colours §4, numbering
$\asymp\log n$ with every $\log R\asymp\log n$. If the
total W is less than $c' D(n)$ for sufficiently small
$c'>0$, at least half of them have $W_{\rm interval}\le H$
using their own H values. The conditional bounds (2) and
the binomial union bound give $O(e^{-c D(n)})$ for this
event. The predictable factor estimate of Colours (2)
now proves (1).

## 4. Smoothing one more trit

In [Predecessors §1](Predecessors.md) put $u=\epsilon D(m)$
for a small fixed $\epsilon>0$. Use the good conditions
$g_i\le u$, $s_j\ge1.9j-u$ and $s_m\le4m$. They fail with
probability $O(e^{-c u})$ by the same exponential moments.
Now $Z_j\ll2^u$. Stop at total $\log_2 Q-4u$ and retain
the stopping indices $k\le0.9m$ with total
$\log_2 Q-4u\le s_k\le\log_2 Q-3u$ and $Z_k\le2^{2u}$.
As there, these retain all good words for large m. The
factor $\sqrt{Q2^{-s_k}}$ in the smoothing step is at most
$2^{2u}$. Since $D(m-k)\gg D(m)$ at the retained stops,
the saving of (1) absorbs this loss and the polynomial
number of choices by taking $\epsilon$ sufficiently small.
This proves the claimed smoothing rate.

The ordinary trit test of Predecessors (3) therefore holds
with $m^{-A}$ replaced by $e^{-c D(m)}$. The same holds
for the cone differences there and in [Branches (5)](Branches.md),
since all smaller smoothing horizons used in those proofs are
fixed positive fractions of the original length up to integer
rounding. The other errors are exponential in that length.
Splitting at half the depth as in [Local (2)](Local.md)
also gives
$$
              \mathbb E|h_{r+1}(Z)-h_r(Z)|\ll e^{-c D(r)}
$$
at a Haar trit address. These are average or cone results.
No uniform estimate on unrestricted inverse rows at ordinary
positive addresses follows.
