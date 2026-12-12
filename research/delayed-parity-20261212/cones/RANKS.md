# Reading the largest ordinary survival quotient from ordered trit entries

**PROPOSED written theorem.** The maximum in [PEAK](PEAK.md)
counts synchronized groups of ordinary precursors. Away from the
very largest few entries the groups separate. A prescribed rank
then recovers the largest *individual* survival quotient. The proof
also characterizes boundedness by the lower-order term in the logarithm
of a count at a moving threshold. These are tests for escape, leaving
both the absence of escape and the exclusion of extra cycles open.

Use [SIBLINGS](SIBLINGS.md) and [PEAK](PEAK.md), including the
analytic inputs specified there and the finite certificate in PEAK §3.
Only the upper comparison SIBLINGS (2), truncations, spacing and the
peak theorem PEAK (1) are needed from the local estimates.
The positive shortcut is \(T(2u)=u,\ T(2u+1)=3u+2\). Define
\[
 M=\sup_{x>0\ {\rm odd}}\frac1x
          \prod_{\substack{n\ge0\\ T^n x\ {\rm odd}}}
              \frac{3T^nx}{3T^nx+1},\qquad
 c=\lim_l (2/3)^l\Delta_l(-1),\qquad A=\tfrac32 c M .
\]
Here \(c\in(1/2,3/4)\). Under the simple-path estimate cited in
SIBLINGS §1, \(M>0\) precisely when some positive orbit escapes.
Use either of the following nonnegative entries on the window
\[
                     3^l\le j<3^{l+1},\qquad 1\le y\le3^j .
\]
\[
   v_l(j,y;s)=(2/3)^l\frac{[\Delta_{j+l}(y+3^j s)]_+}{y},
 \qquad
   v_l^*(j,y;s)=\sup_{p\ge l}(2/3)^p
                         \frac{[\Delta_{j+p}(y+3^j s)]_+}{y}.
\]
The unit s in \(\mathbb Z_3\) is fixed throughout the window.
Taking \(s=1\) suffices throughout.

## 1. Statements

For every fixed \(a>0\), take any integer
\(1\le R\le a\log l\) and put \(D_{l,R}=\binom lR\).
Let \(V_{l,R}(s)\) denote the entry at rank
\(\lceil D_{l,R}/2\rceil\) in decreasing order of \(v_l\),
with one entry per pair and ties counted with multiplicity.
Define \(V_{l,R}^*\) likewise for \(v_l^*\). Then
\[
  \boxed{\qquad
         2^R V_{l,R}(s)\longrightarrow A,\qquad
         2^R V_{l,R}^*(s)\longrightarrow A
       \qquad}                                                    \tag{1}
\]
uniformly over these R and units s. In particular the entry at rank
\(\lceil l/2\rceil\) tends to \(3cM/4\). Any fixed fraction
strictly between zero and one can replace \(1/2\) in the ranks.
The distinct coefficient at the very top is
\(c{\cal M}\) from PEAK (11).

More precisely for any fixed \(\delta>0\), uniformly in this range
for all sufficiently large l, we have
\[
 \begin{split}
 \#\{v_l^*\ge (A+\delta)2^{-R}\}
         &\ll_{\delta} (1+R)^{C_\delta}\binom{l}{R-1},\\
 \#\{v_l\ge (A-\delta)2^{-R}\}
         &\ge (1-o(1))\binom lR\qquad(0<\delta<A).
 \end{split}                                                      \tag{2}
\]
The onset may depend on a and on the underlying ordinary limits.
The first bound is \(o(D_{l,R})\), proving (1) with the second.
For fixed R on escape the count \(N_l(\epsilon;s)\) of
SIBLINGS §6 therefore has order \(l^R\) whenever
\[
                       A2^{-(R+1)}<\epsilon<A2^{-R}.
\]
At fixed thresholds above \(A/2\) the count is bounded in l.
No assertion about exact equality at these boundaries is needed.

There is also a **two-way test at a moving threshold**.
Fix \(b>0\), \(r=\lfloor b\log_2 l\rfloor\) and
\(N=N_l(l^{-b};s)\). Then
\[
 \boxed{\quad
 \text{every positive orbit is bounded}\quad\Longleftrightarrow\quad
      \frac{\log(1+N)-\log\binom lr}{\log l}
                       \longrightarrow-\infty .
 \quad}                                                         \tag{3}
\]
Indeed, on escape (2) with \(R=r\pm O_M(1)\) bounds the quotient
on both sides by finite constants. If \(M=0\), use the upper
bound of (2) with \(R=r-h\) for **every** fixed positive integer h,
and \(\delta=2^{-h-1}\). Since \(2^{-r-1}\le l^{-b}\), this gives
a limsup at most \(-h-1\). The same proof applies to counts for
\(v_l^*\). In (3) one may replace the binomial logarithm by
\[
                  \frac b{\log2}\big((\log l)^2
                                   -\log l\log\log l\big)
\]
by Stirling's formula, since the difference is \(O_b(\log l)\).
Thus the leading two terms in SIBLINGS (25) together with a
bounded remainder in units of \(\log l\) characterize escape.
No bound for convergence rates on moving ordinary inputs is used.

## 2. Isolated extra halvings

In chronological gap words w, let \(r(w)\) count the extra
halvings. Each gap g is represented by a raw one followed by
\(g-1\) zeros. Put \(F_g(z)=(3z+1)2^{-g}\) and write \(F_w\)
for the composition in chronological order. If \(F_w\) has
nonzero extras \(e_1,\ldots,e_t\) at gap distances
\(0\le a_1<\cdots<a_t\) from the output end,
\[
 F_w(-1)+1=\sum_{i=1}^t
     (1-2^{-e_i})2^{-E_{i-1}}(3/2)^{a_i},
                     \qquad E_i=\sum_{h\le i} e_h,\quad E_0=0.    \tag{4}
\]
This is the identity in SIBLINGS §7.

Here is the key separation fact. Fix \(C_0\ge1\).
Take a word w with R single extra halvings, at distances
\(a_1,\ldots,a_R\) as in (4). Assume
\[
                  a_1\ge G,\qquad a_{i+1}-a_i\ge G,\qquad
                  G=\lceil C_1 R^2\rceil                        \tag{5}
\]
for \(C_1\) sufficiently large in terms of \(C_0\).
Consider a word \(w'\) of the same gap length with
\(r(w')\le C_0 R\), and suppose
\[
       F_{w'}(-1)+1 = 2^d(F_w(-1)+1)+m,\quad
       0\le d\le C_0 R,\quad m\in\mathbb Z,\quad |m|\le2^{C_0 R}.  \tag{6}
\]
Here d is integral. Then **\(d=0,\ m=0\)** and the only choices
for \(w'\) are w and the following word of excess \(R+1\).
At the earliest chronological extra replace the two successive
gaps \((2,1)\) by \((1,3)\). This preserves the image of \(-1\)
since \(F_1(F_2(-1))=F_3(F_1(-1))=-1/4\).

To prove it, insert (4) on both sides and include position zero
for the integer term. Partition the positions into groups by
starting a new group after every gap larger than \(H=C_2 R\),
with \(C_2\) sufficiently large in terms of \(C_0\).
Each group must satisfy the identity separately. Indeed take
a partial difference through a group ending at position h.
Its terms are dyadic multiples of \((3/2)^u,\ u\le h\),
with coefficients of magnitude and denominator at most
\(2^{O_{C_0}(R)}\). Clearing denominators by \(2^{h+O_{C_0}(R)}\)
gives an integer of magnitude \(<3^{h+H}\), divisible by
\(3^{\lceil h+H\rceil}\) by (6) and the later positions.
Thus every such partial difference vanishes, including the
full difference.

Take \(C_1\) large enough that each group contains at most one
of \(0,a_1,\ldots,a_R\), since there are \(O_{C_0}(R)\) positions
in all. Every group containing some \(a_i\) has a positive
term from \(w'\). No group without one of the listed positions
can contain a term from \(w'\). Let \(p_i\) be the total number of
extras from \(w'\) in groups at lower positions than the group
of \(a_i\). We have \(p_i\ge i-1\). Retain in \(w'\) only the
extras in the group of \(a_i\), setting all other gaps to one.
For the resulting word u, the group identity multiplied by
\(2^{p_i}\) says
\[
         F_u(-1)+1=2^{t_i}(3/2)^{a_i}/2,\qquad
                        t_i=d+p_i-(i-1)\ge0.
\]
The right side has exact denominator \(2^{a_i+1-t_i}>1\).
By the elementary maximum after the first raw zero in
PEAK §4, the left side is at most
\((3/2)^{a_i-t_i}/2\). Thus every \(t_i=0\).
This forces \(d=0\), no extras at the origin group and \(m=0\),
and exactly one extra in each group except possibly that of
\(a_R\). The fixed-denominator maximum forces every raw step
after the first two from the first zero to be one, with only
the second step free. Consequently a single extra must occur
at the original position, and a double extra at position
\(a_R-1\) is the only other possibility for the last group.
This proves the separation fact.

[Finite controls](check_ranks.py) invert short examples with a
cap on the excess. Some separation is needed. For instance
taking the single position 6 gives the same shifted output
after subtracting 4 as the two lists of positions
\((0,2,4)\) and \((0,2,3,3)\). In (4) this is
\(3^6/2^7-4=217/128\).

## 3. Upper bound

Fix \(\delta>0\). We give the argument retaining a small error
parameter \(0<\eta<1\), chosen sufficiently small in terms of
\(\delta\). Constants with subscript \(\eta\) are independent of
R and l. For a pair counted on the first line of (2), choose
a witness \(p\ge l\) at threshold \((A+\delta/2)2^{-R}\).
Use the expansion of PEAK §4 at depth p, with
\(\lambda=3^j2^{-n_0}/y\), \(n_0\) the shortest precursor time.
By SIBLINGS (2) we may assume
\[
                  \lambda\gg_\delta 2^{-R}.
\]
Here and below take the arbitrary decay power in SIBLINGS
§§3–4 larger than \(a\log2+2\), since \(R\le a\log l\).
At all these pairs also
\[
                        \lambda\le M+o(1)                         \tag{7}
\]
uniformly, by SIBLINGS §5.

Truncate \(d=n-n_0\le D\) and inner excess \(r(u)\le R_0\),
with \(D,R_0=O_\eta(R)\) sufficiently large. The cost is at most
\(\eta2^{-R}\) for large l by SIBLINGS §3 and (6), (9).
Indeed the first truncation costs \(O(2^{-D})+o(2^{-R})\),
all remaining x satisfy \(x\le 2^D/\lambda\le2^{O_\eta(R)}\),
and the second costs \(O(e^{-c'R_0}\sum_{x\le 2^D/\lambda}1/x)\)
for an absolute \(c'>0\). Each retained word uv has unsigned
weight \(\lambda 2^{-d-r(u)}\), with v the outer j-gap word of
the precursor. The signed factor \(b_0\) is bounded by one.

Choose \(H=O_\eta(R)\) with \(3^H>2^{R_0+D+3}/\lambda\).
Take disjoint H-blocks near the beginning of u, starting after
a fixed \(b_0'\) with \(|c_b-c|\le\eta\) for \(b\ge b_0'\).
Use \(\lceil R_0/\eta\rceil+1\) such blocks.
Some block consists entirely of gaps one except on words of at
most an \(\eta\) fraction of the retained unsigned weight.
This follows as in PEAK §4 by averaging, since each word has
at most \(R_0\) extra halvings. Let b be the end of this block,
\(k=p-b\), \(u=u_0 w\) with \(|u_0|=b\). We have
\[
                      b=O_\eta(R^2),\qquad k\ge l/2 .
\]
Retain all suffixes wv having at least one such good prefix and
allow **all previously retained prefixes** for these suffixes.
As in PEAK §4, \(F_{wv}(-1)\) is common across the family and
there is at most one suffix at each
\[
                        e=d+r,\qquad r=r(w).
\]

### Which suffixes require a counting bound?

Put \(\rho=\min r(u_0)\) among the previously retained prefixes
for a given suffix. The total retained unsigned weight at e
is at most
\[
       C\,2^{-e}\min(1,2^d/x)e^{-c'\rho},
\]
by SIBLINGS (6) and \(\lambda2^{-d}\le1/x\).
When \(r\le R\) put \(q=R-r\). The weight divided by \(2^{-R}\)
is then at most
\[
          C\,2^{(R-e)/2+q/2}
                     \exp(-c''(\rho+\log x)),                   \tag{8}
\]
using \(\min(1,u)\le\sqrt u\) and \(c''=\min(c',1/2)>0\).
Consequently the total weight of all \(r\le R\) suffixes failing
\[
                       \rho+\log x\le C_\eta(1+q)                \tag{9}
\]
is at most \(\eta2^{-R}\), for \(C_\eta\) sufficiently large.
In (8) use \(q\ge R-e\) for \(e\le R\) and sum geometrically
in \(R-e\) and \(e-R\) on the two sides.

Call a pair exceptional if at least one of its selected suffixes
satisfies (9) and either
* \(r<R\), or
* \(r=R\) and its extras fail the separation condition (5),
  including the case of a repeated position.

Take the constant in (5) large enough to apply §2 for the
present bounds on \(R_0,D,x\). We claim that the number of
exceptional pairs is at most
\[
                  O_\eta\!\left((1+R)^{C_\eta'}
                                      \binom l{R-1}\right).      \tag{10}
\]
Indeed choose a minimizing prefix for the suffix in (9). Keep
the final l gaps h of \(u_0 w\). Legality gives
\[
                       x+2^n s\in F_h(\mathbb Z_3).
\]
Thus x and h specify n in at most one class modulo \(2\cdot3^{l-1}\)
since s is a unit. There are \(O(1)\) choices in the required
range \(n\ll3^l+R\). Each n and x give just one pair j,y.
This uses no enumeration of p.

The possible x and the extra positions from \(u_0\) in h
together have at most \((1+R)^{O_\eta(1+q)}\) choices by
(9), since those positions are among the first \(O_\eta(R^2)\)
of h. The remaining extras, from w, can be encoded by a multiset
of at most \(R-q\) positions among l, in at most
\(\binom{l+R-q}{R-q}\) ways. Together the multisets determine h.
For \(q\ge1\) this gives (10) after summation. Indeed
\(\binom{l+R-1}{R-1}\ll\binom l{R-1}\) since \(R=O_a(\log l)\),
and each further decrease in \(R-q\) saves a factor at most
\(R/l\), absorbing any fixed power of \(1+R\).
For \(q=0\), if any w-extra has been omitted in h, the count
again uses at most \(R-1\) positions. Otherwise a failure of
(5) lets us omit one extra and specify it by its distance
less than G from the output end or from another extra.
This costs at most \(O((1+R)G)\) choices. The distances from
the output are unchanged in h. This proves (10).

### Bounding the other entries

On a nonexceptional pair the total unsigned weight at \(e<R\)
is at most \(\eta2^{-R}\). At \(e\ge R\) it is \(O(2^{-R})\)
by (6) of SIBLINGS and one suffix per e. Thus the omitted
fraction from the choice of common block costs \(O(\eta2^{-R})\)
as well, using \(\eta\le1/2\). This argument controls the
averaging error relative to the threshold even for growing R.

If there is no suffix at \(e=R\) with \(r=R\) satisfying (9),
the entire weight through \(e=R\) can be dropped at cost
\(\eta2^{-R}\) by (8). For the higher indices restore all prefixes,
losing at most the original truncation error. The signed bound
then uses \(c_b\) by PEAK (1), giving at most
\[
                  (c+\eta)\lambda \sum_{e>R}2^{-e}
                            =(c+\eta)\lambda 2^{-R}
\]
in addition to the errors.

Otherwise we have a suffix with \(e=r=R,\ d=0\), satisfying (5).
For every retained suffix \(w'v'\), the common dyadic value gives
\[
    F_{w'}(-1)+1=2^{d'}(F_w(-1)+1)+x'+1-2^{d'}(x+1).
\]
The hypotheses of (6) hold with \(C_0\) depending on \(\eta\).
Therefore there are at most the two suffixes of §2, with
\(e=R,R+1\), respectively. After restoring prefixes their signed
contribution is bounded above by
\[
                      \tfrac32(c+\eta)\lambda 2^{-R}.
\]
All errors are \(O(\eta2^{-R})\) with absolute constants.
Using (7) and choosing \(\eta\) sufficiently small in terms of
\(\delta\), neither case allows the witness threshold. This proves
the first line of (2).

## 4. Lower bound

Assume \(0<\delta<A\), and choose an odd x maximizing the ordinary
survival quotient M. As in SIBLINGS §5, \(x+1\) is a ternary
unit and x is a shortest precursor at every sufficiently late
endpoint of its escaping orbit, with \(\lambda\ge M\).
Take \(D,R_0,H=O_\eta(R)\) as in §3, increasing them to have
\(R_0\ge R+1\) and
\[
                   3^H> 10\cdot2^{D+R_0}/M .
\]
Here \(0<\eta<1/2\) will be sufficiently small in terms of
\(\delta\). Put \(b=(R_0+1)H\), \(k=l-b,\ m=k-R-1\), enlarging
H to ensure \(|c_b-c|\le\eta\).

In m gaps select R distinct positions satisfying (5), with
\(C_0\) large enough for the bounds as in §3.
Use one extra halving at each selected position, and write
\(z=F_w(-1)\) for the resulting word w. The number of choices is
\[
                       (1-o(1))\binom lR                         \tag{11}
\]
uniformly in R. Among R random distinct positions from l,
excluding \(O_\eta(R^2)\) sites at the ends and pairs within
\(O_\eta(R^2)\) of each other discards at most
\(O_\eta((1+R)^4/l)\) of the choices.
We have \(z\equiv-1\bmod3\), \(2^{m+R}z\in\mathbb Z\)
and \(|z|\le(3/2)^m\). All z are distinct modulo \(3^{l+1}\)
by fixed grade and duration injectivity and
\(2^{R+1}3^m<3^{l+1}\), as in SIBLINGS §8.

Choose t in the interval of \(2\cdot3^l\) raw dates starting
with the first date of odd grade \(3^l\) so that
\[
                      x+2^t s\equiv z\pmod{3^{l+1}} .
\]
These choices are possible and distinct by the primitive-root
property of 2. They yield distinct pairs \(j=Q_t(x),\ y=T^t x\)
in the window, since the orbit escapes.

For each such pair truncate (7) of PEAK exactly as in §3 here
with \(p=l,\ n_0=t\). For a retained precursor with source
\(x'\) and duration \(t+d'\), the inner trits can be represented
by
\[
                 z'=x'+2^{d'}(z-x),\quad 2^{m+R}z'\in\mathbb Z,
            \qquad |z'|\le 3\cdot2^D M^{-1}(3/2)^m .
\]
All retained inner words have a final k-gap suffix \(w'\) with
\(F_{w'}(-1)=z'\) exactly. Indeed among their first b positions
there are H consecutive gaps one. The suffix v after this block
has length \(i\ge k\) and \(F_v(-1)\equiv z'\pmod{3^{i+H}}\).
Multiplying by \(2^{i+r(v)}\) clears both denominators. The
absolute difference then is at most \(4\cdot2^{D+R_0}M^{-1}3^i\),
forcing equality by the choice of H. Any extras in v are within
the last \(m+R\) raw steps by the denominator argument of
PEAK §4. Thus its final k gaps also yield \(z'\).

Pad w on the left with gaps one to length k. By (6) the only
possible suffixes now have \(d'=0,\ x'=x\), and are precisely
this padded word and the alternative of §2. Both occur, since
prefixes consisting of gaps one give legal words and \(R_0\ge R+1\).
For each suffix its inverse address agrees with \(-1\) modulo
\(3^{b+1}\), by the trit congruence used to choose t. Hence,
restoring prefixes at a cost bounded by the excess truncation,
the total entry before taking the positive part is
\[
                   \tfrac32 c_b\lambda 2^{-R}
                                      +O(\eta2^{-R}).
\]
This is at least \((A-\delta)2^{-R}\) for a sufficiently small
choice of \(\eta\). Now (11) proves the second line of (2).

The lower estimate uses a single ordinary source throughout the
window. The upper estimate allows the source, depth and elapsed
time to vary from pair to pair. The unresolved issue in (1)–(3)
is to obtain the saving through ordinary large depths without
already knowing \(M=0\).
