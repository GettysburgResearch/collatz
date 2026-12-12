# Simultaneous digit tests along a moving suffix clock

**PROPOSED written theorem.** We use the large-run packing result
[PR231, MACRO (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/noether/MACRO.md)
including its Subspace Theorem input. The starting idea of §2
is from [BRANCHING §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/noether/BRANCHING.md).
Here the observed powers and observed bit positions both move.
We will need a measure on the active dates, since their number
alone could come from a small cluster. The output is used in
[REACH](REACH.md) through [BRIDGES](BRIDGES.md).

## 1. Statement

Write $\gamma=\log_2 3$, $\alpha=1/\gamma$. There is a fixed
large integer A for which the following holds. Let $M=A^J$
with J large, and let $L$ be an integer tending to infinity
with $L\le M^{1/10}$. On $0\le t\le 6M$, let $b_0=0$ and
let $b_t$ increase by zero or one at every step. Require
$$
       .45r\le b_{t+r}-b_t\le .55r
           \quad\text{on all intervals of length }r\ge L .        \tag{1}
$$
Fix a real $c$ and use $z_i=\lceil\alpha i+c\rceil$,
$0\le i\le M$. Fix $B>0$ with
$$
       e^{-M^{1/4}}\le B\,2^{-i}3^{z_i}\le e^{M^{1/4}}
                      \qquad(0\le i\le M).
$$
At index i we study the numbers
$$
           Y_{i,t}= B\,2^{t-i}3^{z_i-b_t}.
$$
Call a date t active at i when
$\operatorname{dist}(Y_{i,t},\mathbb Z)\ge1/10$.
Consider the scales
$$
       s=A^{j+1},\qquad
       \lceil J/2\rceil\le j\le\lfloor 4J/5\rfloor .               \tag{2}
$$
Comparisons below hold for all sufficiently large L and J,
uniformly in all the other data.

**Claim.** Outside at most $M^{1-\eta}$ indices in $[0,M)$,
for some fixed $\eta>0$, **at least half** the scales (2)
have the following property. There is a probability measure
$\lambda$ supported on active integer dates in $[s/2,5s]$
satisfying, for every real interval I of length at least L,
$$
           \boxed{\quad\lambda(I)\le C_A(|I|/s)^{2/3}.\quad}       \tag{3}
$$
In particular covering those dates by intervals of length
at least L requires the sum of their $2/3$ powers of lengths
to be at least $s^{2/3}/C_A$. The exponent here is convenient
because it exceeds $1/2$.

A first observation is that at every i there is an active
date in $[s,4s]$ for each of these scales. On any interval
of consecutive inactive dates the nearest integers $D_t$
satisfy
$$
           2D_t=3^{b_{t+1}-b_t}D_{t+1}.                           \tag{4}
$$
Indeed the error is below $1/2$ in this integer identity.
If the entire interval were inactive,
$3^{b_{4s}-b_s}$ would divide $D_s$. But
$$
 e^{-M^{1/4}}2^{(1-.55\gamma)s}\le Y_{i,s}\le e^{M^{1/4}}2^s
$$
and $b_{4s}-b_s\ge1.35s$. Thus $0<D_s<3^{b_{4s}-b_s}$,
a contradiction.

We give two elementary estimates used repeatedly below.
First, on inactive dates $[t,t+r]$, $r\ge L$, (4) gives
$$
      |Y_{i,t}-D_t|\le 2^{-r/10}/10,\qquad
                       3^{b_{t+r}-b_t}\mid D_t,                   \tag{5}
$$
since $1-.55\gamma>1/10$.
Second, there is one-sided propagation of activity. For
$R\ge L$, $0\le a\le R$, an active date t at $i+a$
has an active date within $100R$ of t at i, provided the
enlarged interval is in the domain. Otherwise
$$
         Y_{i+a,t}=3^\ell Y_{i,t-a},\qquad
          \ell=z_{i+a}-z_i-(b_t-b_{t-a}),\qquad |\ell|\le R.
$$
Apply (5) from $t-a$ to $t+100R$. Even when $\ell$ is
negative the integer there multiplied by $3^\ell$ is integral
by (1) and (5), and the error is below $1/10$. This proves
the propagation assertion.

## 2. Local branching at a fixed ratio of scales

Fix $\delta>0$ small. In this section we take A sufficiently
large in terms of $\delta$ and consider $R=Ar$ with integer
$r\ge L$. Take a block of dates $I=[w,w+R)$ with enlargement
$I^*=[w-R,w+2R)$, in the domain. Subdivide $I^*$ into $3A$
blocks of length r. A block is called active at i if it has
at least one active date there. On any R consecutive indices
i, at most $\delta R$ indices have both
$$
      I\text{ active},\qquad
      \#\{\text{active subblocks in }I^*\}<A^{9/10}.                \tag{6}
$$
It is enough to treat integer endpoints. All constants in this
section may depend on fixed $\delta$ and A.

Suppose a set S of more than $\delta R$ indices satisfies (6).
There is $i\in S$ for which
$$
    \#(S\cap[i,i+h))\ge\rho h,\qquad
               1\le h\le\delta R/4,\qquad \rho=\delta/4,           \tag{7}
$$
with these intervals inside the index range. Indeed remove
from consideration the last $\lfloor\delta R/4\rfloor$ indices
as candidates, and skip the earliest remaining failing candidate
and its witnessing interval repeatedly. Each skip removes
at most $\rho$ times its length from S. This leaves a successful
candidate.

At i take an active subblock meeting I. From this subblock
through the right end of $I^*$ look at all maximal stretches
of inactive subblocks. There are at most $A^{9/10}$ of them
since each follows an active one, and their lengths sum to
at least $R-A^{9/10}r$. For each let t be one plus the last
active date in the preceding active block. A stretch of length
l supplies inactive dates $[t,t+l)$. Those with $l<rA^{1/20}$
cost at most $R A^{-1/20}$ in total. Grouping the rest into
dyadic lengths, we obtain N stretches of lengths
$U\le l<2U$, with
$$
     r A^{1/20}/2\le U\le 2R,\qquad NU\gg R/\log A.                \tag{8}
$$
The N chosen starting dates t are at least U apart.

At any such t let D be the nearest integer to $Y_{i,t}$.
We have $|Y_{i,t}-D|\le 2^{-U/11}$ for large U by (5).
Moreover D is odd. Otherwise
$Y_{i,t-1}=3^{b_t-b_{t-1}}Y_{i,t}/2$ would also be within
$1/10$ of an integer, contrary to the choice of t.
In particular D is a positive odd integer, regardless of
the scale of $Y_{i,t}$.

Put
$$
          h=\lfloor\delta U/1000\rfloor,\qquad
          K=\lfloor 10^{-12}\rho h\rfloor.
$$
Thus $K\asymp_\delta U$ and $K\ge 1000r$ for large enough A.
At least $\rho h/3$ integers a with $\rho h/2\le a<h$
satisfy $i+a\in S$ by (7). For such a use the K dates
$t+u$ with $1\le j=a-u\le K$. They lie in $[t,t+h)$.
By (1) and the choice of $z_i$,
$$
 \begin{split}
  Y_{i+a,t+u}&=2^{-j}3^\ell D+O(2^{-U/12}),\\
           \ell&=z_{i+a}-z_i-(b_{t+u}-b_t),\qquad 0\le\ell\le h.
 \end{split}                                                       \tag{9}
$$
In fact $u\ge L$ and
$\ell\ge(\alpha-.55)a-1>0$ here. The size of h gives the
error bound.

We claim that among these pairs $(a,u)$ at most $10^9 K^2$
can have $t+u$ in the middle half of an **inactive**
r-subblock at $i+a$. For such a pair, (4) shows that
the nearest integer there is divisible by $2^{\lfloor r/5\rfloor}$,
using the preceding inactive dates. By (9), $3^\ell D$
is within $2^j/4$ of a multiple of $2^{j+\lfloor r/5\rfloor}$.
After multiplying by $3^v$, $0\le v\le\lfloor r/100\rfloor$,
the distance is less than $2^{j+r/32}$. Thus in the binary
row $3^{\ell+v}D$ the bit-change indicator at column
$j+\lfloor r/8\rfloor$ belongs to a run of zeros of
length at least $r/20$, since the bits between the error
scale and the divisibility scale are constant. Bit zero is
the units bit and a change indicator compares a bit to its
predecessor, as in MACRO. These columns can all be kept
inside the first $2K$ positions.

Mark that cell in each of the indicated rows. For fixed j,
the value $\ell$ as a function of a has increments over
distances $d\ge L$ bounded below by $(\alpha-.55)d-1$,
again by (1), since $u=a-j$. Consequently a specified cell
can receive marks from at most $100r$ pairs. Indeed j is
fixed and $\ell$ must be within $r/100$ of the specified
row. Each pair produces at least $r/100$ marks. MACRO (1)
bounds the number of available cells by $512(2K)^2$.
Its time span $h+r+1$ is a fixed bounded multiple of $2K$,
and $r/20$ is at least a fixed positive multiple of $2K$
once A and $\delta$ are fixed. The result is uniform in D.
This proves the claim. Allowing this range of v avoids any
assumption of bounded multiplicity for $(a,u)\mapsto(j,\ell)$.

At each of the selected a the K consecutive dates contain
at least $K/3$ dates in the middle halves of r-subblocks,
since $K\ge1000r$. The claim and $K\le10^{-12}\rho h$
therefore give at least $\rho h K/20$ pairs in active
subblocks for this t. The date strips for the N chosen t
are disjoint. Summing the active date counts and using (6)
would imply
$$
        h A^{9/10} r\ \ge\ N\rho h K/20
                              \gg_\delta h R/\log A ,
$$
impossible for sufficiently large A. This proves (6).

## 3. Reading the index from high digits to low digits

Choose A so large that $A>10^6$ and the following construction
works. All choices of small constants in this section are made
before fixing A. Use the integer $j$ associated to a scale s
in (2). Partition $[0,M)$ into aligned blocks of length
$A^j=s/A$. On each such block take an active date in
$[s,4s]$ at the **right endpoint**, which is allowed to be M.
This is the initial node of a tree. All selections below can
be made with fixed deterministic tie rules.

A node consists of a block of indices $[p,p+R)$ of length
$R=A^a$ and an active date t at its right endpoint.
If $r=R/A<L$, stop. Otherwise consider the A child blocks
of length r. At the right endpoint of each child there
is at least one active date within $100R$ of t by propagation.
For all but a fraction $\epsilon$ of the children we can
choose at least $\lfloor A^{4/5}\rfloor$ active dates
within $200R$ of t, mutually separated by at least $2000r$.
Here $\epsilon>0$ can be arbitrarily small by taking
$\delta$ small enough in §2 and then A large enough.
All needed date intervals are in the domain since the
total drift of chosen dates at this and all subsequent
levels is at most $201R$, with $R\le s/A$.

To check this claim, ignore the last child. If at a child
endpoint the many-date choice fails, its active dates
within $200R$ of t are covered by at most $A^{4/5}$
intervals of radius $2000r$, by taking a maximal separated
set. On each of the next r indices starting there, the
active dates within $110R$ of t are covered by the same
intervals enlarged by $100r$, by propagation. There is
also some active date within $100R$ at each of these
indices by propagation from the parent endpoint.
Cover this last neighborhood by at most 203 blocks of
length R, each enlarged as in §2 inside the $110R$
neighborhood. Their individual enlargements have fewer than
$A^{9/10}$ active subblocks of length r, since an interval
of radius $2100r$ meets at most 4202 such subblocks.
Hence (6) applies to at least one of those 203 blocks at
each of the r indices. The ranges of r indices for different
failing endpoints are disjoint. Thus the fraction of failing
children is at most $203\delta+1/A$, as claimed.

Take exactly $l=\lfloor A^{4/5}\rfloor$ of the separated
dates in every good child, with one successor node for each.
In every other child take one available active date.
Continue this rule. At the terminal length $R_*$, where
$L\le R_*<AL$, for any i in the terminal block choose a
final active date at i within $100R_*$ of its node date.
By propagation this is always possible. The final dates
are in $[s/2,5s]$.

For each fixed i we now have a probability on choices of
a path of dates. Follow the unique child containing i and
give equal probabilities to the available successors for it.
This is auxiliary randomness. Call a step bad when that
child got only one successor. At any level b from 1 to
the terminal depth, the probability $P_b(i)$ of having
more than $b/10$ bad steps among the first b depends only
on the block of i at that level. The path choices made
through that level use only the preceding blocks and that
one, since the date tests in the construction refer to the
fixed full array, independent of which i will be sampled.

If
$$
                     P_b(i)\le 1/(4b^2)
                         \quad\text{at every level b},             \tag{10}
$$
condition the path law at i on having at most $b/10$
bad steps at every level b. This keeps at least half the
mass. Each path prefix of length b has conditional mass
at most
$$
                  2 l^{-9b/10}\le 2 A^{-2b/3}
$$
for A large. Distinct such prefixes have all their
descendant dates separated by at least $A^{j-b}$. Indeed
at the first split into alternatives of child length r the
separation is $2000r$ and the possible drift afterwards is
at most $201r$ per path. Thus the image of this conditioned
law on the final dates satisfies (3). To see the bound
explicitly, take the first b with $A^{j-b}\le |I|$,
starting at zero and clipping at the terminal level. At
most $A+2$ prefixes can contribute. For a clipped level
with $|I|<R_*$ use $R_*\le A|I|$ since $|I|\ge L$.
This only changes the constant depending on A.

## 4. Excluding the indices with many bad scales

Take i uniform on $[0,M)$ and sample the path conditionally
as above. Given its initial block and any past choices and
child blocks, the next child of i is uniform in the parent
and has probability at most $\epsilon$ of being bad.
Indeed the successive base-A digits of i are independent
and the choices of dates up to this point do not see the
unread digits. For a specified set of b-step positions,
the probability that they are all bad is therefore at
most $\epsilon$ raised to the size of the set. A union
bound and then Markov's inequality on $P_b(i)$ show that
within every initial block the probability that (10)
fails at b is at most
$$
             4 b^2 2^b\epsilon^{b/10}\le e^{-1000b},              \tag{11}
$$
on taking $\epsilon$ sufficiently small at the outset.

For a scale j where (10) fails pick one such b. Its test
uses b successive digits of i starting immediately after
the leading $J-j$ digits, with the bound (11) conditional
on those leading digits. For disjoint test intervals of
digits the bounds multiply, by exposing digits in order.
If (10) fails at more than half the scales (2), there
are at least $J/10$ distinct starting positions for large J.
From the corresponding intervals select a disjoint subfamily
of total length at least $J/30$. In fact choosing the longest
remaining interval and discarding any intersecting it covers
the original union by the threefold enlargements. There
are at most $4^J$ possible disjoint subfamilies, by recording
the sets of first and last digit positions. Their total
probability is at most $4^J e^{-1000J/30}$. As $M=A^J$
this proves the stated exceptional bound with some absolute
$\eta>0$.

The constants are ineffective because we use MACRO at a
fixed but possibly very large aspect ratio. The conclusion
concerns many indices on a common deterministic clock. It
does not imply the same claim for a single prescribed i.
