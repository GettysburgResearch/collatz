# The odd clock at a maximum of relative loss

**Explore · PROPOSED.** This is a second application of the moving
price in [Quarter](../geometry/Quarter.md). Here both contestants must
be odd and coprime to three. We synchronize their number of odd steps
and compare their **different** halving counts. The proof uses
[PR 251, Winner pairs §§1–3][pairs], [PR 266, Corners][corners] and
the explicit adaptation of [PR 228, Odd clock occupation][occ] below.

## 1. The two cases

Use $g(v)=v_2(3v+1)$, $Sv=(3v+1)/2^{g(v)}$ and
$B_n(v)=\sum_{j<n}g(S^j v)$ on positive odd units. Let $m(v)$
be the smallest admissible positive gap for a unit predecessor.
By reduction modulo nine
$$
  m(2,8)=1,\quad m(1,4)=2,\quad m(5)=3,\quad m(7)=4,
       \qquad P(v)=(2^{m(v)}v-1)/3 ,
$$
where grouped arguments denote residue classes. Units are in the
same component if their futures meet, and in the same phase if
they meet after equal numbers of odd steps. In every phase the
permanent winner minimizes $y/2^{B_n(y)}$ among competitors having
the same endpoint after n steps, for every n from that launch.
Existence, uniqueness and the phase indexing are from [Winner pairs][pairs].
Write $z_i$ for these winners in forward phase order.

Every component avoiding 1 has one of the following two properties.

* **Coherent path.** $Sz_i=z_{i+1}$ for every i. Then $z_i=P(z_{i+1})$
  for all i. This is either a full primitive cycle or an injective
  path indexed by all integers tending to infinity at both ends.
* **Order reversal.** There are unit edges $u\to x$ and $P(z)\to z$
  with $u<P(z)$ and $x>z$, in the same respective phases.
  Both $P(z)$ and z are permanent winners. Put $g=g(u), m=m(z)$.
  For some $n\ge1$,
  $$
   S^n x=S^n z,\qquad
   \Delta=B_n(x)-B_n(z)\in\{0,1,2\},\qquad
   0\le\Delta<m-g\le3,\qquad
   2^\Delta z < x < 2^{\Delta+1} z.                             \tag{1}
  $$
  On a cycle component we can require the first edge to lie on
  the cycle. On an escape we can require it to lie forward from
  a permanent winner whose image loses. There are further inequalities
  in §4.

The second alternative uses no estimate for irrationality or
asymptotic height threshold. **Neither case is ruled out.** A
single nonstandard permanent winner already implies failure. The
point is to obtain restrictions on the path and the rival together.

## 2. Relative prices

Take a reference $x_i$ following S. Use the cycle itself when
there is one. On an escape start at a permanent winner, when
needed choosing one whose image loses. For y in the phase of
$x_i$, let $h_i(y)=B_n(x_i)-B_n(y)$ at any equal-depth meeting.
It is independent of the meeting. Put
$$
 V_i=2^{h_i(z_i)}z_i=\min_y 2^{h_i(y)}y,\quad
 R_i=x_i/V_i,\quad g_i=g(x_i).
$$
By oddness $R_i=1$ exactly when $x_i=z_i$. Also
$$
 h_{i+1}(Sy)=h_i(y)+g(y)-g_i,\qquad
 \min_y 2^{h_i(y)}(y+1/3)=2^{g_i}V_{i+1}/3.                     \tag{2}
$$
The latter follows from the first identity and surjectivity on
unit phases. It explains the endpoints of the shifted price in
[Envelope](Envelope.md).

For every such reference in a failure component
$$
                            1\le R_i<2.                         \tag{3}
$$
Indeed with $\alpha(y)=\log(1+1/(3y))$, multiplication up to
the *first* meeting gives
$$
 \log R_i=\sum_{j<n}\big(\alpha(S^j z_i)-\alpha(S^j x_i)\big).
$$
The first trajectory before meeting is simple. For an escape this
is automatic. If the reference is a cycle, a rival that enters
it and ever meets synchronously must meet at that entry, since
S is bijective on the cycle. All these states exceed $2^{22}$,
and §5 bounds the sum on the first arm by $0.61<\log 2$.

On an escape $R_i\to1$ as $i\to+\infty$. In fact the phase
minima $p_i$ have summable reciprocals by [Winner pairs §2][pairs],
and $\log R_i\le\sum_{j\ge i}1/(3p_j)$. On a cycle the ratios
are periodic. If some winner's image loses, the escape reference
chosen above has $R_0=1<R_1$, or the cycle reference has
$R_i>1$ somewhere since otherwise every cycle state is the winner.
In either case there is an **interior global maximum** $R_i>1$.
If no image loses, the depth-one test gives the first alternative
in §1, since every permanent winner is its image's least-gap
predecessor.

## 3. What must happen at the maximum

Abbreviate $x=x_i,z=z_i,u=x_{i-1}$ and $\Delta=h_i(z)$.
Testing $Sz$ as a candidate at $i+1$, and $P(z)$ at $i-1$, gives
$$
 1\ge\frac{R_{i+1}}{R_i}\ge
        \frac{1+1/(3x)}{1+1/(3z)},\qquad
 1\ge\frac{R_{i-1}}{R_i}\ge
        \frac{1-2^{-g}/x}{1-2^{-m}/z}.
$$
Hence $1<x/z<2^{m-g}$. The first endpoint is excluded because
$R_i>1$, the second by oddness and the first strict inequality.
In particular $g<m$ and $u<P(z)$. Combining (3) with
$x/z=2^\Delta R_i$ proves (1).

It remains to prove $P(z)$ actually wins. Normalize the previous
price by multiplying it by $3\cdot2^{-g-\Delta}$. The price of
$P(z)$ becomes $z-2^{-m}$. By the adjacent rule in
[Winner pairs][pairs], any improvement is an integer
$3\cdot2^r w=z-e$ with $r\ge1$ and $1\le e<2^r$.
This would give
$$
       R_{i-1}/R_i=(1-2^{-g}/x)/(1-e/z)>1,
$$
which contradicts maximality. This also shows why simply guessing
a pair of consecutive phase minima would not justify the conclusion.

## 4. The whole past and future

Let $D_d(v)=\sum_{j<d}2^{B_j(v)}3^{-j-1}$, so
$2^{B_d(v)}S^d v=3^d(v+D_d(v))$. For every $d\ge1$ one has
$$
                    D_d(x)/x\le D_d(z)/z.                         \tag{4}
$$
Indeed testing $S^d z$ bounds $R_{i+d}/R_i$ below by
$(1+D_d(x)/x)/(1+D_d(z)/z)$. The inequality is automatic after
the meeting once $R_i>1$ because the two propagated candidates
then coincide. Beforehand it constrains the entire comparison.

In the other direction let $v=x_{i-d}$ for any earlier available
reference date, and take any unit w with $S^d w=z$. Put
$E_d(w)=3^d 2^{-B_d(w)}D_d(w)$. This is the additive intercept
at the endpoint. Then
$$
                    E_d(w)/z\le E_d(v)/x.                        \tag{5}
$$
Use $h_{i-d}(w)=\Delta+B_d(v)-B_d(w)$ to get the lower ratio
$(1-E_d(v)/x)/(1-E_d(w)/z)$. In particular (5) can be tested by
maximizing the intercept into z with the polynomial time update
of [Winner pairs][pairs]. On a cycle it holds at *all* depths.

For a direct consequence use $d=2$ on a cycle. Let
$b=g(x_{i-2})$ and $c=m(P(z))$. Substituting $P^2(z)$ gives
$$
           2^{g+\Delta-m}R_i
             \le (1+3\cdot 2^{-b})/(1+3\cdot 2^{-c}).
$$
This can exclude some short patterns. In general neither replacing
$P^d$ for the maximizer nor ignoring $R_i$ in these formulas is
an equivalence.

## 5. An explicit floor, without a large external verification

Run `python3 -B check_floor.py`. This is an adaptation of
[PR 228's explicit occupation certificate][occ], with a smaller
floor $B=2^{22}$ and a weaker upper. Its inner count is unchanged.
The first part checks descent of every odd $3\le v\le B$ with
at most 141 odd returns, using arbitrary precision. This proves
convergence there by strong induction. The second part gives
$$
   \sum \alpha(v) \le 0.602695460693<0.61
$$
on **every** simple finite segment of unit odd departures above B.
It uses rational comparisons. Here are the details to check the
change of parameters.

Let F(t) count those departures below t. At grid values h below t,
discard the last k places ($1\le k\le512$) and charge those with
$S^k v<h$ to $F(h)$ by injectivity along the segment. The remaining
ones with $s=B_k(v)$ satisfy
$$
      B<v<t,\qquad 2^s h\le 3^k (1+2k/B)v.
$$
Indeed the extra relative factor is at most
$(1+1/(3B))^k\le(1-k/(3B))^{-1}\le1+2k/B$.
Each positive composition of s into k gaps fixes one source
residue modulo $2^{s+1}$ by successive parity lifting.
In the indicated interval, of every three consecutive representatives
only two are units. This gives the count in `outside_count`.
Minimize the resulting bounds for $F(t)$ on the half-octave grid
using previously established upper bounds for $F(h)$. Integrating
$F(t)/t^2$ by upper rectangles through $2^{512}$ and accounting
for the last endpoint bounds the reciprocal sum there.

In each further octave $[2^j,2^{j+1})$ use
$k=\lfloor3j/5\rfloor$. This corrects a rounding issue in applying
the geometric estimate with the ceiling in the cited note. The
factor $(3+1/B)^{\lceil3j/5\rceil}$ cannot simply be replaced
by $(3+1/B)^{3j/5}$ in an upper bound. The script only uses the
resulting geometric series. Discard up to k final departures.
If $B_k(v)\ge j$, endpoints are distinct and below
$2(3+1/B)^k$. If $B_k(v)<j$, the first j shortcut parities contain at least
$k+1>3j/5$ ones because the endpoint is odd. The complete octave
has every parity word once by triangular lifting. Exponential
weighting by $(3/2)^{\#\text{ones}}$ bounds the number with that
many ones by $(5/2)^j(3/2)^{-3j/5}$. After dividing by $2^j$
the two contributions are bounded by $2(0.967)^j$ and
$(0.981)^j$ respectively, by the checked fifth powers.
The tail of the discarded dates costs at most
$(2\cdot512+2)/2^{512}$. The script retains an unnecessary $1/B$
for a possible initial nonunit. Divide by three for the log bound.
Finally $\log 2>2/3$ by the positive odd-power series at $1/3$.

[pairs]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/Collatz-Winner-Pairs.md
[corners]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/adversarial/Corners.md
[occ]: https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/escape/ODD_CLOCK_OCCUPATION.md
