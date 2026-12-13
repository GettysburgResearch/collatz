# Recovering a fractional part from either direction of the odd clock

**PROPOSED.** These are written results about laws obtained by rescaling
successive odd states of the shortcut map
$T(2x)=x$, $T(2x+1)=3x+2$. The scale may approach the units arbitrarily
slowly. In a nonuniform ergodic component of a limiting law, **each**
of the two residue observations below recovers the omitted fractional
part almost surely. Furthermore, integer translates of either residue law
are mutually singular when the angle is retained. An explicit family of
stationary examples shows why an entropy lower bound alone cannot rule out
these components.

The frequency question comes from
[PR 234, COEFFICIENT](https://github.com/GettysburgResearch/collatz/blob/85e0e791ee2021a2570f1882660a49d38cb4b568/research/integer-fibres-20261212/waves/COEFFICIENT.md),
which gives cancellation down to a fixed positive multiple of the log of
the bit length from the units. The arguments here do not use its estimates.
The idea of comparing two orbits after removing a translation in a neutral
direction is related to the study of the central foliation in
[Lindenstrauss and Schmidt](https://arxiv.org/abs/math/0303121).
We give the argument for this specific rotation with variable powers of
two below. No rigidity theorem for an action with two independent
generators is assumed.

## 1. The observation at an intermediate scale

Let $x_0,\ldots,x_{M-1}$ be successive positive odd states,
$2^{a_i}x_{i+1}=3x_i+1$, and suppose $x_i\ge S$, with $M,S\to\infty$.
Put $\gamma=\log_2 3$ and
$$
 u_i=\{\log_2(x_i/S)\},\qquad
 Y_i=S2^{u_i}=2^{g_i}x_i,\qquad
 c_i=2^{g_i}\in(0,1].
$$
Thus $2^{b_i}Y_{i+1}=3Y_i+c_i$ with
$$
 b_i=\lfloor u_i+\gamma+\epsilon_i\rfloor,\qquad
 \epsilon_i=\log_2(1+1/(3x_i))=O(1/S).
$$
For all sufficiently large $S$ one has $b_i\in\{1,2\}$.
Choose any $0<t=t_S\to0$ and record
$$
 r_i=\{tY_i\},\qquad m_i=\lfloor tY_i\rfloor,\qquad
 z_i=r_i\pmod 1 .
$$
In particular if $S=2^n$ and $t=2^{-j}$, the binary digits of $m_i$
are precisely the bits from the leading one through the final retained
bit of the leading $n+1-j$ bits of $x_i$.

Use a uniformly chosen time origin, keeping the angle at that time and
all the $z_i$ relative to it. Any weak subsequential limit on
$\mathbb T\times\mathbb T^{\mathbb Z}$ is a stationary law of
$$
 u_i=\{u_0+i\gamma\},\qquad b_i=b(u_i)=\lfloor u_i+\gamma\rfloor,
 \qquad 2^{b_i}z_{i+1}=3z_i\quad\text{in }\mathbb T .               \tag{1}
$$
Here and below $u_i$ has its representative in $[0,1)$ and
$\mathbb T=\mathbb R/\mathbb Z$. Indeed, padding the time list outside
the given segment has a vanishing effect on each fixed observation
window. Stationarity follows by shifting the origin by one. The angle
marginal is invariant under addition of the irrational $\gamma$, hence
uniform. Thus the cut points of $b$ have zero limiting mass, and (1)
follows since the error in the circle equation is $t c_i$.

For any solution of (1) take $r_i\in[0,1)$ representing $z_i$ and put
$$
 q_i=3r_i-2^{b_i}r_{i+1}\in\mathbb Z .
$$
For $n\ge1$ write $B_{i,n}=\sum_{j=i}^{i+n-1} b_j$ and
$$
 Q_{i,n}=\sum_{j=0}^{n-1}3^{n-1-j}2^{B_{i,j}}q_{i+j}
      =3^n r_i-2^{B_{i,n}}r_{i+n},
      \qquad B_{i,0}=0 .
$$
Define $U_i\in\mathbb Z_2$ and $V_i\in\mathbb Z_3$ by the compatible
congruences
$$
 3^n U_i\equiv-Q_{i,n}\pmod{2^{B_{i,n}}},\qquad
 2^{B_{i-n,n}}V_i\equiv Q_{i-n,n}\pmod{3^n}.                       \tag{2}
$$
Compatibility follows by extending the first sum at its right end and
the second at its left. The first observation uses the future, the second
the past. They obey $2^{b_i}U_{i+1}=3U_i+q_i$ and the same relation for
$V$.

There is a small endpoint issue when interpreting (2) on integer paths.
If the limit gives no mass to $z_0=0$, the finite residues of $m_i$ at
two and three converge jointly with the indicated observables to $U_i,V_i$.
In fact, on the original segment
$$
       2^{b_i}m_{i+1}=3m_i+3r_i-2^{b_i}r_{i+1}+t c_i .
$$
The last three terms form an integer and converge in distribution on
each fixed window to $q_i$. This follows by rounding, since the
representative map is continuous off zero. If zero has mass, pass
instead to a joint limit using representatives in the compact interval
$[0,1]$ and the actual residues. Writing its representatives as
$r_i+k_i$ with $k_i\in\{0,1\}$ gives actual limiting residues
$U_i-k_i,V_i-k_i$ by the same telescoping. In (2) we always use the
canonical representatives.

## 2. Uniform conditional law or recovery from either observation

Call the law **uniform** when, conditionally on $u_0$, every interval
$[i,i+n]$ of circle coordinates is uniform on its compact group of
solutions of (1), meaning Haar probability. This prescription is
consistent. For fixed windings, the solution group on $[0,n]$ is the
image of the circle by
$$
 v\longmapsto (3^j 2^{B_{0,n}-B_{0,j}}v)_{0\le j\le n}.            \tag{3}
$$
To see surjectivity, given $z_0,z_n$ choose $v$ with
$2^{B_{0,n}}v=z_0$ and $3^n v=z_n$ using coprimality and
$2^{B_{0,n}}z_n=3^n z_0$. At an intermediate site the two endpoints
then determine its multiples by $2^{B_{0,j}}$ and $3^{n-j}$, which
also determine the site. The same description works for any initial
index. The corresponding Haar probabilities project to one another.

**Claim.** Let $\mu$ be any ergodic law of (1). Either it is uniform
or the following conclusions hold.

* Given $(u_0,U_0)$, the value $r_0$ is determined almost surely.
  Given $(u_0,V_0)$, the value $r_0$ is also determined almost surely.
* For every nonzero $a\in\mathbb Z$, the laws of $(u_0,U_0)$ and
  $(u_0,U_0+a)$ are mutually singular. The analogous assertion holds
  for $V_0$.

The ergodicity qualification matters. The claim applies separately to
the ergodic components of a subsequential limit. The original path need
not have an ergodic limit.

For the proof, let $R_s$ preserve the angle and add $s2^{u_i}$ modulo
one at each site $i$, for fixed $s\in\mathbb R$. This transformation
commutes with the time shift and preserves (1) because
$2^{b_i+u_{i+1}}=3\cdot 2^{u_i}$. If $\mu$ is invariant under some
$R_s$ with $s\ne0$, then it is uniform. Indeed, conditionally on the
angle, the translation parameter in (3) is
$s2^{u_0-B_{0,n}}$, irrational for almost every $u_0$. Invariance
under this one translation gives uniform measure on the circle. The
same reasoning applies to every integer interval, and a countable
intersection suffices.

Now use the set of points generic for $\mu$ in both time directions.
It has full measure by the ergodic theorem, tested against a countable
dense family of continuous functions on the compact product. If two such
points have the same angle and
$U_0-U'_0=a\in\mathbb Z$, equation (2) implies
$$
 z_n-z'_n=3^n2^{-B_{0,n}}(r_0-r'_0+a)\pmod1\quad(n\ge0),           \tag{4}
$$
where the negative exponent denotes real division. Indeed,
$Q_{0,n}-Q'_{0,n}+3^n a$ is an integer multiple of $2^{B_{0,n}}$.
The two future paths therefore agree after translating the primed
one by $R_s$ with $s=2^{-u_0}(r_0-r'_0+a)$. Their forward empirical
measures coincide after that translation, so $\mu=(R_s)_*\mu$.
The genericity assertion works for every real $s$ simultaneously.
For each fixed $s$ the discontinuities of the translated test functions
lie over a countable set of angles of measure zero, so weak convergence
at the original generic point suffices.

For $V_0-V'_0=a\in\mathbb Z$ the same proof in reverse time uses
$$
 z_{-n}-z'_{-n}=2^{B_{-n,n}}3^{-n}(r_0-r'_0+a)\pmod1 .
$$
In a nonuniform law the translation must have $s=0$ in either case.
Since $r_0,r'_0\in[0,1)$, this forces $a=0$ and $r_0=r'_0$.
Disintegration over $(u_0,U_0)$ or $(u_0,V_0)$ gives the recovery
claims. The projection of the generic set and each nontrivial integer
translate of that projection are disjoint, proving singularity. One can
take the generic set Borel, so its projections are universally measurable.

For instance the first recovery assertion implies that for each fixed
$\delta>0$ and $\epsilon>0$, some finite number of bits of $U_0$ and
some finite partition of the angle into intervals suffice to predict
$r_0$ to error $\delta$ with failure probability below $\epsilon$.
This follows by conditional expectation on successively finer finite
partitions. The proof supplies no uniform relation between this required
precision and $\delta$.

## 3. Entropy available from a finite integer path

Here assume also $S\le x_i\le C S$ for fixed $C$, with the odd states
distinct and $M\ge S^\beta$ for fixed $0<\beta\le1$. Use binary logs.
If $t=S^{-d+o(1)}$ with $0\le d<\beta$ and $t\to0$, every limiting
law in §1 has time entropy at least
$$
                        \gamma\,\frac{\beta-d}{1-d}.               \tag{5}
$$
This bounds the entropy of the whole measure. It makes no claim about
each ergodic component separately.

Partition $z_i$ into finitely many arcs of length at most $1/16$ with
endpoints null for the limiting circle marginal, and record $b_i$ too.
Set $K=\lceil\log_3(8St)\rceil+1$. If two length-$K$ names in the
original segment agree, write
$$
             t(Y_j-Y'_j)=h_j+e_j,\qquad h_j\in\mathbb Z,
                    \qquad |e_j|\le 1/16
$$
using local indices. For $0\le j<K-1$ the integer
$2^{b_j}h_{j+1}-3h_j$ has magnitude at most $7/16+t<1$, hence is
zero. Therefore $2^{B_{0,K-1}}\mid h_0$. The winding sum on the
original segment satisfies
$B_{0,K-1}\ge (K-1)\gamma-1$, so $h_0=0$ by the choice of K.
Distinct folded labels have spacing at least
$2^{-\lceil\log_2 C\rceil}$ since each is an odd integer times a
power of two with this common denominator bound. Thus each full name
has at most $O_C(1/t)$ starting positions.

For windows contained in the segment, the entropy of a uniform
length-$K$ name is at least $\log M-\log(1/t)-O_C(1)$. For any fixed
$k$ tile each such window by $k$-blocks, with all $k$ offsets averaged.
Subadditivity and concavity bound the entropy per date above by
$H_k/k+O(k/K)+o(1)$, with $H_k$ the entropy of the empirical $k$-block
law. Indeed the two end fragments cost $O(k)$ symbols and the empirical
block weights differ from uniform by total variation $O(K/M)$.
By the null boundary choices $H_k$ tends to the corresponding entropy
for the limiting system. Take $S\to\infty$ and then $k\to\infty$ to
obtain (5).

## 4. The exact limiting equations allow biased laws with high entropy

Fix $0<\rho<1$. At angle $u$ and circle position $z$, choose the next
position among all $2^{b(u)}$ roots $y$ of $2^{b(u)}y=3z$ with
probabilities
$$
                 2^{-b(u)}(1+\rho\cos(2\pi y)).
$$
They are positive and sum to one. Advance the angle by $\gamma$.
There is a stationary Markov law. To construct it, start with a uniform
angle and any initial circle distribution, average the successive laws
and pass to a weak subsequential limit on the compact product. For each
continuous test the action of the kernel is continuous off the winding
cut points, because the whole set of roots is used. Those cuts have
zero measure under the preserved uniform angle. Hence the limit is
stationary and gives a two-sided process.

The time entropy is at least
$\gamma-\log_2(1+\rho)$, by the largest conditional root probability.
More explicitly, partition the circle into arcs of length below $1/4$
so all roots fall into distinct cells. Conditional on the full past
including the current position and angle, the next cell has entropy at
least $b(u)-\log_2(1+\rho)$. Conditioning just on past cells can only
increase this. The bound persists on ergodic components since the
invariant sets are measurable, modulo null sets, from the past by
backward time averaging. Thus the transition kernel is unchanged in
almost every component, and the irrational rotation still has uniform
angle. Equivalently one can average the bounded function of the next
root and its conditional law backwards against past events to verify
the componentwise assertion.

The uniform law in §2 has uniform conditional probabilities for the
roots by (3), first for each finite past and then for the whole past.
The displayed kernel is nonuniform whenever $b(u)=2$, which has
positive angular length. Hence almost every component of the example
is nonuniform. Such laws can have entropy arbitrarily close to
$\gamma$. They are examples for (1) only. No realization by a
rescaled positive integer Collatz trajectory is asserted.

**Open.** One would need an extra consequence of the integer paths that
excludes prediction of the discarded part in nonuniform components, or
that forces overlaps with the nonzero integer translates above. Even
control of these limits at $t\to0$ leaves the actual fixed bottom
residues to address. Neither general convergence nor cycle exclusion
follows from the arguments here.
