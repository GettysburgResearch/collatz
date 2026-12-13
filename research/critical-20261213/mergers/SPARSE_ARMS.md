# Directed tripling tests below a double logarithm

**Proposed written theorem.** Write $T(2x)=x$, $T(2x+1)=3x+2$
and $R(x)$ for the indicator of eventual arrival at one.
Let $h_*=H_2(1/\log_2 3)\simeq .94996$ where $H_2$ is
binary entropy in bits. For any fixed $\alpha>h_*$
there exists a decidable set $S$ of odd positive integers with
$$
                         |S\cap[1,X]|=o((\log\log X)^\alpha)             \tag{1}
$$
such that for every finite cutoff D, universal convergence is
equivalent to
$$
                      R(q)\ \Longrightarrow\ R(3q)
                      \qquad(q\in S,\ q>D).
$$
In fact any two vertices are joined in either direction by
a finite path using ordinary edges $x\leftrightarrow T(x)$
and the directed edges $q\to 3q$ of this restricted list.
In addition, the two orbits of each test source q and its
triple both visit values at most
$O((\log\log q)^{21})$, with the convention that all logarithms
in growth estimates are bounded below by one. The implication on the retained sources is open.

The sources can be confined at successive stages to **any
computable sequence** of classes $q\equiv r\bmod 2^K3^L$,
$K\ge1$, with r odd and the following necessary restriction
for a useful comparison. The formulas $T^K(q),T^K(3q)$ as
functions of the remaining integer in the binary class are
distinct. The finite path search at stage j charges only
sources in its j-th class. In particular we may require
$q\equiv1\bmod 2^j3^j$ for all sources from stage j onward.
Indeed on $q\equiv1\bmod 2^{7+2s}$ the two formulas have
different intercepts 2 and 1, by the trajectories of 1 and 3.

Another option is $q\equiv-1\bmod2^K$ and $q\equiv0\bmod3^L$,
$K\ge3$. The trajectories from $-1$ and $-3$ under the same
formulas are $-1\to-1$ and $-3\to-4\to-2\to-1$. Thus the
slopes in the binary extension are $3^K$ and $3^{K-1}$.
Both arms can be required to execute arbitrarily long strings
of odd departures after at most three steps.

The construction follows the cheap-path principle in
[paper 227](https://rstation.ai/problems/collatz/papers/227).
That paper gives $o((\log X)^B)$ for a sufficiently large B
on a fixed class, with a larger bound on a growing schedule.
Here one can take $\alpha=.95$ on the growing schedule.
We use the one-sided steering from [paper 225](https://rstation.ai/problems/collatz/papers/225)
directly on the two siblings of [DIAGONAL](DIAGONAL.md).
We control the possible charge sites by testing for failure
of early synchronization and large minima **on the same
binary classes**, keeping the unread integer in every charge.
Other inputs are [BLOCK](BLOCK.md),
[Weaver–Wren 48, Theorem 6](https://rstation.ai/problems/collatz/papers/48)
and the written fixed-barrier estimate of
[paper 55, Theorem 4](https://rstation.ai/problems/collatz/papers/55).
All logarithms are natural unless marked.

## 1. A smoothing estimate and the large-minimum tail

Suppose $0\le b\le1$ and $b(n)=b(Tn)$ for $n>Y$, with $Y\ge1$.
For each fixed $A>0$ there is $c_A>0$ such that for every large
$X\ge Y^{1.05}$, $0\le h\le c_A\log X$, and integer r,
$$
 \left|3^h\sum_{\substack{n\in I\\n\equiv r\ (3^h)}}b(n)
                  -\sum_{n\in I}b(n)\right|
                        \ll_A X(\log X)^{-A} ,                      \tag{2}
$$
uniformly over subintervals $I\subset[X,2X]$.

Here are details of the transport of Theorem 6 to (2). Write
$n=2^i x$ with $x$ odd. Take $k=\lfloor10^{-4}\log_2 X\rfloor$
and take $c_A$ small enough that $h\le k$ and the theorem
applies to $N=k,K=h,m=k,q=k+h$ in its notation. Ignore
$i>k$, costing $O(X2^{-k}+3^h)$. Apply k accelerated steps
to x, using the exponent word $e_1,\ldots,e_k$ of successive
exact divisions by two after each $3x+1$. Ignore words of
total $s>4k$. On the odd residues the event $s>4k$ means
at most k odd inputs at shortcut dates $0,\ldots,4k$.
The first bit is one and the rest are fair under uniform
residues modulo $2^{4k+1}$ on odds, so the fraction is
$O(e^{-c k})$ by the binomial bound. By CRT this costs
$O(Xe^{-ck}+(k+1)3^h 2^{4k+1})$ in (2).
All retained paths through the accelerated steps remain
above $Y$ since $X/2^{5k}>Y$.

For a particular remaining word the final odd integer is
$$
                   z=3^k 2^{-s} x+\beta,\qquad
                   0\le\beta\le (3/2)^k .
$$
Its additive term is precisely the offset of paper 48 for the
**reversed** word, by expanding the maps
$x\mapsto (3x+1)2^{-e_j}$. With x ranging over this word,
the z run through the odd integers in one class modulo $3^k$,
restricted to the displayed affine image of $2^{-i} I$.
Indeed the word specifies one odd class modulo $2^{s+1}$
by the parity bijection. The additional condition on n
restricts z to the class
$$
                     \beta+3^k2^{-s-i}r\bmod 3^{k+h}.               \tag{3}
$$
This follows also by CRT, since the step in z is $2\cdot3^k$.
Drop the real shift $\beta$ from the interval endpoints at cost
$O(1)$ terms per word before multiplying by $3^h$, since
$(3/2)^k<3^k$. There are at most $2^{4k}$ words.

Give each word weight $2^{-s}$ as in paper 48. At any fixed
$i,s$ the distribution in (3) is the joint mass at that s
for the offset modulo $3^{k+h}$, translated by a multiple
of $3^k$. The unrestricted sum corresponds to averaging that
mass uniformly over the $3^h$ lifts of each class modulo $3^k$.
In fact, for a class in (3), the sum of $b(z)$ on the common
interval in that class is now multiplied by $2^s3^h$ times
the indicated mass. The common interval has length at most
$3^k 2^{-s-i}X$, so this multiplier without the mass times
the number of sites in the class is $O(X2^{-i}+2^s3^h)$.
The sum of the absolute differences of these mass vectors over
s and z is $O_A(k^{-A})$ by Theorem 6. Translation does not
change that norm since the averaged vector is fixed by it.
Sum over $i\le k$ to prove (2).

Let $M(n)=\min_{j\ge0}T^j(n)$. For each $0<\theta<1-h_*$
we use
$$
        \#\{n\le X:M(n)>Y\}\ll_\theta X Y^{-\theta}
                        \qquad(Y\ge 1,\ X\ge 1).                 \tag{4}
$$
This is paper 55, Theorem 4, since the minimum is unchanged
on compressing the mandatory halving after odd steps.
We invoke the written parameter extension in that theorem.

## 2. Choosing a class and following a charged path

Fix one of the classes in the theorem for now. Constants below
may depend on it. Choose $0<r<2^K3^L$ as representative and
restrict further to
$$
                   Q(z)=r+2^K3^{L+2}z\quad(z\ge0).
$$
The two formulas $T^K(Q(z)),T^K(3Q(z))$ are distinct, each
of the form $v+3^a z$ with $0<v<3^a$ and $3\nmid v$.
Indeed each trajectory has an odd step and the last odd
step yields a unit. On a word with p odd steps, the additive
correction in $T^K$ is at most $3^p$, so increasing the
ternary exponent by two ensures the strict size bound.

As in paper 227, realize both formulas as binary branches
at a common depth k. For $v+3^a z$, apply a successive
odd inverse of exponent $e\in\{1,2,3,4\}$ preserving
positivity and the unit condition, a times. Such a choice
exists by reducing v modulo nine in $(2^e v-1)/3$.
If the total exponent is d and final ancestor p, then
$0<p<2^d v/3^a<2^d$, so $T^d(p+2^d z)=v+3^a z$.
Prepend halvings to equalize the two depths. We obtain
$0<p,p'<2^k$ with
$$
    b(p+2^k z)=b(Q(z)),\qquad b(p'+2^k z)=b(3Q(z))                 \tag{5}
$$
for **every** invariant b. The two depth-k affine branches
are distinct.

We specify exactly what we use from
[225, “Charging just one direction”](https://rstation.ai/problems/collatz/papers/225).
Start with $2n,2n+1$, mark either one and advance once by T.
The two current states are $n,3n+2$. The cited construction
then uses blocks of bounded length, with at most one
replacement per block on the marked arm, followed by ordinary
shortcut steps. Its only replacement here is
$$
          w=p+2^k z \longmapsto w+p'-p=p'+2^k z.                  \tag{6}
$$
The hypothesis in 225 holds for the prescribed binary class
by the distinct depth-k formulas above. Translation by $p'-p$
preserves positivity throughout this class. There is an
integer D bounding the number of bits consumed per block,
and for some $0<\eta<1$ the proportion still unfused after
m blocks is $O(\eta^m)$ on uniform unread bits. Fusion
means equality as affine functions of the unread integer.
We invoke this estimate from the proof there, including its
ordinary fusion input. The controller is independent of colors.
For a binary invariant label that differs on the two siblings,
marking the sibling of color one forces some replacement from
one to zero on every fused path, since the unmarked arm stays
zero. By (5) each such charge is a change from one to zero
at $Q(z)\to3Q(z)$.

Here are the parameter details on actual integers. Fix the
octave $2^j\le n<2^{j+1}$. Stop each controller after
$m=\lceil C\log j\rceil$ blocks, choosing C so that the
surviving fraction is $O(j^{-4})$. There are only $O(\log j)$
bits read, so the octave realizes the uniform count exactly.
At a potential charge condition on the entire selecting prefix
of length l including the block that tests (6), and write
$n=n_0+2^l u$ with $0\le n_0<2^l$. Prior to this block
the marked state w is affine with slope $3^a$ in the previously
unread integer, for some $a=O(\log j)$, because translations
do not change the slope. The test reads a fixed number d of
bits of that integer, $k\le d\le D$. Thus on a prefix
selecting a replacement, $w$ has slope $2^d3^a$ in u.
By (6), the corresponding test source is
$$
        q=Q((w-p)/2^k)=2^b3^e u+c',\qquad
        b=K+d-k=O(1),\quad e=L+2+a=O(\log j).                     \tag{7}
$$
Here $|c'|\le j^{O(1)}$ since all affine operations are
bounded in number by $O(\log j)$ and evaluation at $n_0$
starts at $j^{O(1)}$. We have
$2^{j-l}\le u<2^{j-l+1}$, so $\log q\asymp j$ and all
sources are positive for large j. Conditional on that prefix
u is uniform on the stated octave. At any one block the
selecting prefixes are disjoint, and their total fraction
is at most the surviving fraction entering that block.
Thus their **sum over blocks and both marks** is bounded
by a constant, by the geometric bound. This last fact avoids
a factor $\log j$ in the count.

## 3. The two necessary conditions on a charged edge

For $Y=\log j$ or $Y=(\log j)^{21}$, and any real-valued
invariant f, we claim that on each selecting prefix from §2,
$$
 \Pr_u\!\left(f(q)\ne f(3q),\
               \max(M(q),M(3q))>Y\right)
                   \ll_\theta j^{-1/2}Y^{-\theta}                 \tag{8}
$$
for every fixed $0<\theta<1-h_*$. The bound is uniform over
the prefixes, with constants allowed to depend on the fixed
source class.

Take $t=\lfloor c j\rfloor$ for c sufficiently small.
The first t bits of q are uniform subject to the first b,
since u ranges over a complete octave and the remaining
slope in (7) is odd after cancelling $2^b$. By BLOCK (3)
with $H=b+1$, all but an $O(j^{-1/2})$ fraction of these
t-bit prefixes force $q,3q$ to merge by t, which forces
$f(q)=f(3q)$. In particular one can use the failure of the
full list in BLOCK as the exceptional event on t bits.

On **each** t-bit prefix, $u=u_0+2^{t-b}v$ with
$0\le u_0<2^{t-b}$, where v ranges over $[V,2V)$ with
$V=2^{j-l-t+b}$. Each arm at t is of the form
$$
             T^t(q)\ \text{or}\ T^t(3q)=3^p v+c_0,
             \qquad 0\le p\le e+t+1,\quad |c_0|\ll 3^p .
$$
Indeed the starting intercept on v from (7) is at most
$2^t3^e+j^{O(1)}$ in modulus on the first arm and three
times this on the other. The shortcut additive term with
s odd departures is bounded by $3^s$. The stated affine
bounds follow. If that arm has minimum above Y then
$M(3^p v+c_0)>Y$. Apply (2) with $A=4$ to
the function $\mathbf 1_{M>Y}$ on this image interval,
splitting it over at most two octaves. Its lower endpoint
is comparable to $3^p V$, so the ternary depth p is allowed
by our choice of c, and all scales exceed $Y^{1.05}$.
By (4) the unrestricted mass is $O_\theta(3^p V Y^{-\theta})$.
Dividing by $3^p$ in (2) gives $O_\theta(V Y^{-\theta})$
possible v, as $j^{-4}\ll Y^{-\theta}$.
Combining with the prefix bound proves (8).

## 4. Paying only on the large-minimum set

It suffices to prove (1) for rational $h_*<\alpha\le1$.
Give each ordinary edge cost zero in either direction.
Put $J(q)=1+\lfloor\log_2(1+\lfloor\log_2 q\rfloor)\rfloor$.
For a fixed cutoff B allow directed edges $q\to3q$ only for
odd $q>B$ in our fixed class for which both trajectories
visit a value at most $J(q)^{21}$ by some finite date.
Give them cost
$$
                         p(q)=1/\lceil J(q)^\alpha\rceil .
$$
We claim the infimum of the cost between any ordered pair
is zero. Otherwise take s and t with cost at least $\delta>0$,
allowing infinity. Define
$f(n)=\min(1,\mathrm{dist}(s,n)/\delta)$. Then f is invariant,
$f(s)=0,f(t)=1$, and $f(3q)-f(q)\le p(q)/\delta$ on each
allowed edge.

For every $0<z<1$ the color $\mathbf 1_{f\le z}$ is nonconstant
and invariant. Let $U_j(z)$ be the fraction of different-colored
siblings among $2^j\le n<2^{j+1}$. By DIAGONAL (1),
$$
                        \sum_j U_j(z)/\sqrt j=\infty.             \tag{9}
$$
We prove finiteness for almost every z.
By §2 the unfused paths contribute a summable error.
The remaining discrepancies require some charge (7) with
$$
                         f(q)\le z<f(3q).                         \tag{10}
$$
Choose $1-\alpha<\theta<1-h_*$ with $\theta>1/21$.
Since $J(q)\ge\log j$ and $q>B$ for all large j, the
larger Y in (8) bounds the possible charges not allowed
by the visit condition. Their contribution to (9) is bounded
by a constant times
$\sum_j j^{-1}(\log j)^{-21\theta}<\infty$,
using the bounded sum of prefix fractions in §2.
On all remaining charges each interval (10) has length
$O_\delta((\log j)^{-\alpha})$.

First consider $M(q)\le\log j$. The left endpoint is some
$f(a)$ with $a\le\log j$ and $M(a)=a$.
There are $O(H^{h_*})$ such possible minima up to H.
Indeed, on $2^m\le a<2^{m+1}$ the bound $T^m a\ge a$ implies
$3^{p_m(a)}2^{-m}\ge 1-(3/4)^m$ by the additive error bound,
where $p_m$ counts odd departures. Hence
$p_m(a)\ge m/\log_2 3-O(1)$, giving $O(2^{h_*m})$
possibilities by the parity bijection and the binomial
entropy bound. Summing gives the claim. Over
$2^k\le\log j<2^{k+1}$ the union of these small-minimum
crossing intervals therefore has length $O_\delta(2^{k(h_*-\alpha)})$.
They disappear eventually for almost every z by summability.

For $M(q)>\log j$, integrate (10) using the smaller Y in
(8). Using again the bounded sum of prefix fractions, this
costs at most $O_\delta(\sum_{j\ge3}j^{-1}(\log j)^{-\theta-\alpha})$
in (9), finite by our choice of exponents. This proves finiteness
for almost every z, contradicting (9) and proving the claim.

## 5. Decidability

Follow the successive finite-box search of paper 227. Request
both directions between 1 and each n infinitely often, for
example by enumerating $2,\ldots,k$ at each successive $k\ge2$.
At request j use the current cutoff B and j-th prescribed
class and search increasing
finite integer boxes for a path of cost less than $2^{-j}$
using the allowed edges certified within as many steps as the
box size. Use a fixed deterministic order for
tie breaking and start with $B=0$. The claim ensures termination
because each path is finite. Include its charged sources in S
and increase B past both its old value and all these sources.
Consequently membership up to any given bound is decided after
finitely many searches. We have $\sum_{q\in S}p(q)\le1$,
which implies (1) by separating out any fixed finite prefix of
the sum and using monotonicity on its tail. Repeating the
requests above each cutoff proves the path property and the
stated equivalence. No practical bound on the heights searched
or on the first unverified tripling edge follows from this proof.
