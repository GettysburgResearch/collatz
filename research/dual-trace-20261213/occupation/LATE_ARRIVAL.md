# Two stationary arms at an odd target after the standard return scale

**Proposed written theorem.** Let $U,V$ be independent copies
of the fair stationary pair on $\mathbb R\times\mathbb Z_3$ as
in [PHYSICAL_PAIR](PHYSICAL_PAIR.md). For every integer n,
every integer $g\ge0$ and every odd positive integer D, set
$$
   J_{n,g}(D)=\operatorname{density}(V+2^{-n}3^g U)(D,D),
                    \qquad W_j(x)=J_{j,0}(x).
$$
Use the continuous version of each density. On positive odd
integers put $Sx=(3x+1)/2^{v_2(3x+1)}$ and let $S_*$ denote
pushforward of weights by S. Write $L_g(x)$ for the elapsed
number of shortcut steps from x through g next-odd steps.
Let f be the real stationary density in
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md),
evaluated also as weights on the positive odd integers, and put
$$
                            w=(3f-S_*f)/2 .
$$
These weights are strictly positive, of total mass $1/2$.
For fixed $2<a<b<\infty$ we have
$$
 \boxed{\displaystyle
 \left\|\frac1g\sum_{ag\le n<bg}J_{n,g}
                -(b-a) S_*^g w\right\|_{\ell^1(\text{positive odds})}
                         \longrightarrow 0.}                       \tag{1}
$$
The norm allows any family of odd targets depending on g.
In particular
$$
      \lim_{g\to\infty}\frac1{(b-a)g}
                   \sum_{ag\le n<bg} J_{n,g}(1)
          =\sum_{x:\ \exists j,\ S^j x=1} f(x).                   \tag{2}
$$
All x in an odd-state sum are positive odd. The right side
is $1/2$ exactly in case of universal convergence. The same
mass appears by one-sided sampling of a single stationary arm
in [PR 229, DIAGONAL](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DIAGONAL.md).
The second arm here changes the launch distribution, with an
explicit subtraction of one S step. Below scale two the answer
can change. See [EARLY_ARRIVAL](EARLY_ARRIVAL.md).

Our inputs are [INTEGER_LAW](INTEGER_LAW.md) and its cited
arguments, and the real stationary density facts above. The key
to the use of an *absolute* error on the integer weights is to
sum over different dyadic scales before taking the limit.

## 1. Exact positive decompositions

Write $h_s(D)=J_{0,s}(D)$, using even integers as well, and
$B_r(y)=\sum_{|u|=r}h_{q(u)}(y-C_u)$, as in
[LAUNCH_PROFILE](LAUNCH_PROFILE.md). Then for $r\ge0$
$$
                 W_{-r}(x)=2^{-r}B_r(x),\qquad
                 W_r(x)=B_r(2^r x).                               \tag{3}
$$
For the first identity expand the first r letters u of U in
$V+2^r U$. At fixed u what remains is $V+3^{q(u)}U'+C_u$,
with prefix weight $2^{-r}$. For the second multiply the
variable by $2^r$, interchanging arms. The volume factor is
$2^r$. This also gives continuous densities at all points.
For general n and g one may expand the first n letters of V
if $n\ge0$, or the first $-n$ letters of U otherwise.
For $n\ge0$, after factoring out $2^{-n}$ the coefficients
are powers of three. Their minimum can be factored out,
with a clopen divisibility test, and the remaining law is one
of the continuous densities of PHYSICAL_PAIR. This proves the
claimed regularity.

For each positive odd D we have the pointwise formula
$$
 \boxed{\displaystyle
       J_{n,g}(D)=\sum_{x:\ S^g x=D} W_{n-L_g(x)}(x).}              \tag{4}
$$
For $g=0$ it is immediate. Otherwise stop V at its g-th one in
outermost-first order. At a stopped word v of length l the
input to the remaining density is $(2^l D-C_v)/3^g$. It must
be an integer by the ternary condition. PHYSICAL_PAIR §4 gives
a bijection with positive odd x, and since D is odd the length
is necessarily $L_g(x)$. The probability $2^{-l}$ cancels the
volume factor $2^{-l}$ from $3^g/2^l$. The remaining variable
is $V'+2^{l-n}U$, proving the stated summand.

To see pointwise convergence of the expansion, stop temporarily
at a fixed length $l>\max(n,0)$ on paths with fewer than g ones.
After cancellation of the prefix probability their remaining
density, up to translation and division by the common ternary
factor, is that of $V'+2^{l-n}3^{g-q(v)} U$. Expand the first
$l-n$ bits of U. The density is bounded by
$C(1+l-n)2^{-(l-n)}$ everywhere, since at each fixed count
the shifts of the residual density are distinct integers and
the full periodization is uniformly bounded by PHYSICAL_PAIR
(6). There are only polynomially many unfinished v for fixed g.
Thus the remainder tends to zero, justifying (4).

The elementary bound
$$
                        2^{L_g(x)} S^g x\le4^g x                  \tag{5}
$$
follows from $3z+1\le4z$ at positive odd z.
[Arrival.lean](Arrival.lean) checks it for every legal finite
shortcut word including any even steps.

## 2. Averaging the weights at positive indices

We claim
$$
       \boxed{\displaystyle
          \frac1N\sum_{0\le j<N}W_j\ \longrightarrow\
                  w\quad\text{in }\ell^1(\text{positive odds}).}   \tag{6}
$$
Use $\rho_m(D)=3^m\Pr(Z\equiv D\bmod3^m)$ with Z the stationary
ternary coordinate, $m\ge1$. For fixed m consider the comparison
$$
                   b_{s,m}(D)=3^{-s} f(D/3^s)\rho_m(D)
                           \qquad (D\in\mathbb Z).
$$
We use the left-continuous version of f, zero on nonpositive
arguments. We have
$$
        \lim_{m\to\infty}\limsup_{s\to\infty}
                          \|h_s-b_{s,m}\|_{\ell^1(\mathbb Z)}=0 .  \tag{7}
$$
Indeed start with INTEGER_LAW at $k=\lfloor\sqrt s\rfloor$.
Replace the ternary law on k digits by the first m followed
by uniform digits. This costs $O_A((1+m)^{-A})$ in sum norm
by LAUNCH_PROFILE (4) as soon as $k\ge m$. At $D=3^k z+a$,
$0\le a<3^k$, the result is $3^{-s}\rho_m(D)$ times the
average of f on $[3^{k-s}z,3^{k-s}(z+1)]$. Replacing the
average by $f(D/3^s)$ costs $o_m(1)$ in sum norm. On compact
intervals this follows by Riemann integrability, since f is
bounded and continuous off a countable set. Its decaying
envelope $C(1+|x|)^{-2}$ controls the tails. This proves (7).

Define $\widetilde W_{j,m}(x)$ by replacing $h_s$ by $b_{s,m}$
in the second formula of (3). The important bound is
$$
 \sum_{j<N}\|W_j-\widetilde W_{j,m}\|_1
                      \le\sum_{s<N}\|h_s-b_{s,m}\|_1 .             \tag{8}
$$
At each fixed s, a positive integer D occurs **at most once**
in the entire sum over words u of count s, lengths j and
positive odd targets x with $2^j x=D+C_u$. Indeed the signed
rational input $D/3^s$ has its chronological parity word forced
by this identity, by reducing modulo two and iterating. After
the s-th odd departure an extension using only even steps
has just one possible endpoint that is odd. This includes
$s=0$ with ordinary initial halvings only.
[Arrival.lean](Arrival.lean), theorem unique, proves the
injection even across different lengths. Nonpositive D have
zero weight. This proves (8), avoiding any local limit
conditional on a prescribed single count.

For fixed m let $\mathcal V_m$ be the words stopped on their
m-th one, and for v of length l put
$$
          y_v=(2^l x-C_v)/3^m,\qquad z_v=C_v/2^l .
$$
The real stationary density identity in DIAGONAL (3),
iterated m times, gives the pointwise formula
$\sum_{v\in\mathcal V_m}3^{-m} f(y_v)=f(x)$.
Define the periodic sequence in j
$$
         P_{j,m}(x)=\sum_{v\in\mathcal V_m}
                3^{-m} f(y_v)\rho_m(2^j(x-z_v)).                   \tag{9}
$$
The trit argument uses the inverse of two. We have
$$
                \|\widetilde W_{j,m}-P_{j,m}\|_1\to0
                                  \qquad(j\to\infty,\ m\text{ fixed}).
$$
In fact in $\widetilde W_{j,m}$ group the words reaching the
m-th one by that stopped prefix. The trit condition uses just
this prefix and the total length. The real weights of all
the extensions sum exactly to $3^{-m} f(y_v)$ by the pointwise
density equation $f(t)=f(2t)+f((2t-1)/3)/3$.
Without trit weights the total at x is f(x). Thus the omitted
part in both expansions is bounded by $3^m$ times the tail of
the stopped real sum at lengths $l>j$, tending to zero in
$\ell^1$ since $\sum_{x\ {\rm odd}} f(x)=1/2$ by DIAGONAL (4).

The powers of two run uniformly through the units modulo
$3^m$ over their period $2\cdot3^{m-1}$. For instance
$v_3(4^{3^t}-1)=1+t$ follows inductively by cubing.
The stationary Z is a unit almost surely, so the period
average of $\rho_m(2^j(x-z_v))$ is $3/2$ if $x-z_v$ is a
unit and zero otherwise. In (9) the excluded mass before
multiplying by $3/2$ is exactly
$$
          \frac13\sum_{a\ge1:\ 3\mid2^a x-1}
                           f((2^a x-1)/3)=\frac13(S_* f)(x).
$$
Indeed the first gap a fixes the first trit, and the remaining
m minus one gaps sum out by real stationarity. This proves
that the period average of (9) is w, independent of m.
It is strictly positive at every x, since there is a first
gap of either parity, and f is positive at every positive real
argument. It sums to $1/2$ by conservation under pushforward.
Average (8), then send m to infinity in (7). This proves (6).

## 3. Moving the launch index by the actual elapsed time

In (4), sum first over $ag\le n<bg$ with $j=n-L_g(x)\ge0$.
Before pushforward the resulting weight at x after dividing by g
is
$$
       \frac1g\sum_{\substack{ag-L_g(x)\le j<bg-L_g(x)\\j\ge0}}W_j(x).
$$
For fixed x both endpoints grow linearly by (5). Thus this
converges to $(b-a)w(x)$ by (6), also when the shift varies
with g. The sum over $x>M$ is bounded by the corresponding
tail of $g^{-1}\sum_{0\le j<bg}W_j$, which is tight by (6).
This proves convergence in sum norm, preserved as an upper
error bound after pushforward by $S^g$.

For negative j write $j=-r$. We need two bounds, uniform in
$r\ge1$:
$$
       \|W_{-r}\|_\infty\ll (r+1)2^{-r},
     \qquad \sum_{x>2^r Y} W_{-r}(x)\ll Y^{-\eta'}\qquad(Y\ge2) .  \tag{10}
$$
The first follows from (3) and PHYSICAL_PAIR §4. For the second
the sum is at most the average over uniform words u of length r
of the mass of $h_{q(u)}$ on $D>2^r Y-C_u$.
The portion with $C_u>2^{r-1}Y$ costs $O(Y^{-1/2})$ by the
uniform half moment and bounded mass. The portion with
$3^{q(u)}>2^r\sqrt Y$ costs $O(Y^{-1/2})$ by
$\mathbb E 3^{q(u)}=2^r$. For the rest use the periodized tail
bound of PHYSICAL_PAIR §2. This gives (10) for some $\eta'>0$.

For $r\le100g$, the relation $L_g(x)=n+r$ implies
$x\ge2^r 2^{(a-2)g}$ by (5). Thus (10) gives an exponentially
small total, since for each r and x there is only one n.
For $r>100g$ remove $x>2^{1.1r}$ by (10), now summably small
in r. All remaining contributing x have at most g odd
departures in their first r shortcut steps. By the parity
bijection on every binary period there are at most
$$
       (1+2^{.1r})2^r\Pr(\mathrm{Bin}(r,1/2)\le r/100)
$$
such starts. The first bound in (10) makes the sum over these r
exponentially small in g as well, by the binomial tail.
This proves (1).

For D equal to 1 the $S^g$ preimages increase to its full basin.
This set is invariant under S in both directions, hence w and f
have the same mass there. Every positive integer has a positive
odd part. The strict positivity at all odd starts now proves (2)
and the equivalence. No evaluation of the unknown basin mass by
these identities alone is asserted.

## 4. Two extra identities

The time scale two in this result is the standard cycle length
per odd departure. Directly at that scale, for $g\ge1$,
$$
                  J_{n,g}(1)-J_{n-2,g-1}(1)=J_{n-2,g}(4),         \tag{11}
$$
where the last density uses an even target. Expand the outer
letter of V at 1. Only its zero branch is possible by the trit.
At 2 both branches are possible and have preimages 4 and 1,
with ternary exponent reduced by one on the latter. The bit
probability and Jacobian cancel. In particular $J_{2g+j,g}(1)$
is increasing in g for each fixed j in the non-strict sense.

For a nonconstant primitive positive cycle C the same (1) gives
$$
       \lim_{g\to\infty}\frac1{(b-a)g}
                     \sum_{ag\le n<bg}\sum_{D\in C}J_{n,g}(D)
               =\sum_{x:\ S^i x\in C\ {\rm for\ some}\ i} f(x).
$$
For a fixed nonperiodic odd D the corresponding limit at D is
zero. Indeed each fixed trajectory visits D at most once, and
w is summable.

Run the finite checks from this folder with
`lean -DwarningAsError=true Arrival.lean`.
The Lean checks use Std on 4.36.0 and only propext and Quot.sound
among the printed axioms. The analytic statements are written.
