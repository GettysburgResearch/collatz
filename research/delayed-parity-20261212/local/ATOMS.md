# Separating all escape masses and the periodic atoms

**PROPOSED written theorem.** Use one central grade at a time.
A bounded clipping operation on the endpoint masses removes
all periodic contributions in a signed sum. Even the joint list
of two weights per escaping component is determined by the
resulting limits. The unsigned square version on the trit counts
alone detects escape with no period check and no choice of
threshold based on a hypothetical counterexample. A different
maximum using ordinary reciprocal weights detects extra cycles.

Use [WORD_LOSS (3)](WORD_LOSS.md) and its inputs.
For even n take $k=n/2$, $p_n=2^{-n}\binom nk$, and
$T(2u)=u,\ T(2u+1)=3u+2$. At $1\le y\le3^k$ form
$$
  R_y=\!\!\!\sum_{\substack{q_n(x)=k\\T^nx=y}}\frac1x,\qquad
  A_y=\frac{3^k N_n(k,y)}{2^n y},\qquad
  r_y=\min(1,R_y/p_n),\qquad a_y=\min(1,A_y/p_n).
$$
Here $N_n(k,y)$ is the trit count from [PEAK](PEAK.md). Each
central word supplies one positive representative $x\le2^n$,
so both rows are finite word calculations. Throughout the note
$r_y$ is a clipped mass. We write $e_j(x)=2q_j(x)-j$ for the
odd excess along a path.

## 1. Clipped moments on one grade

For every pair of nonnegative integers $a,b$ with $s=a+b\ge1$
use the convention $0^0=1$. Then
$$
 \boxed{\displaystyle
 \lim_n p_n\sum_{y=1}^{3^k}(-1)^{y+1} r_y^a a_y^b
      =\frac{\nu^s}{\sqrt s}\sum_{C\ {\rm escaping}} d_C^a\bar U_C^b
       =:J_{a,b}.}                                                 \tag{1}
$$
The means $d_C,\bar U_C$ and the constant
$\nu=\log2-\tfrac12\log3$ are as in WORD_LOSS.
When $s\ge2$ omit the sign and call the resulting finite sum
including $p_n$ the value $S_n(a,b)$. Then
$$
     J_{a,b}\le\liminf_n S_n(a,b)
       \le\limsup_n S_n(a,b)\le\frac{J_{a,b}}{2\log_3 2-1}.       \tag{2}
$$
Thus **one clipped square** gives the positive test
$$
 \boxed{\displaystyle
 \liminf_{k\to\infty}
      \frac{\binom{2k}k}{4^k}
       \sum_{y=1}^{3^k}
       \min\left(1,\frac{3^k N_{2k}(k,y)}
                         {y\binom{2k}k}\right)^2=0
 \quad\Longleftrightarrow\quad
      \text{every positive orbit is bounded}.}                   \tag{3}
$$
There is no exclusion of small addresses, repeated visits or
periodic words. This complements [SQUARE](../harmonic/SQUARE.md),
which uses adjacent grades. The upper bound required on the
left of (3) is open.

The signed limits in (1) with $a\ge1$ give all polynomial
moments of the finite measure
$\sum_{C\ {\rm escaping}}d_C[ (d_C,\bar U_C)]$ on the unit
square, with brackets denoting a unit atom. By polynomial
approximation this determines the measure. Since $d_C>0$,
division by the first coordinate recovers the multiplicities.
Likewise using only $a=0$ determines the multiset of positive
$\bar U_C$ from the trit counts alone. This is a uniqueness
statement and supplies no effective rate of extraction.

## 2. The large terminal atoms

On $y\ge3$ set $R_y=0$ outside the tested grid. For each
extra cycle component C let L be its least period in shortcut
steps and P the number of odd departures per lap. Define
$$
 g(y)=\begin{cases}
   \nu d_C/(2P-L),& y\text{ on the extra cycle of }C,\\
   0,&\text{otherwise}.
 \end{cases}
$$
Then for every $1<p\le\infty$,
$$
                        \|R-g\|_p\longrightarrow0 .               \tag{4}
$$
Thus the maximum $R_y$ over $y\ge3$ tends to zero exactly
when there is no extra cycle. For a positive sequence
$t_n\to0$ with $\sqrt n\,t_n\to\infty$, one also has
$$
       \lim_n\sum_{y\ge3:\ R_y>t_n} R_y
                       =\sum_{C\ {\rm extra\ cycle}}
                                    \frac{\nu d_C L}{2P-L}.       \tag{5}
$$
The quantities L and P in the sum are those of the indicated
cycle. This counts heavy addresses without classifying their
trajectories. The exclusion of 1 and 2 in this section removes
the standard pair. In §1 even these addresses are allowed
because of clipping.

## 3. Proof of the clipped laws

The two excluded addresses in WORD_LOSS cost at most $2p_n$
in (1)–(2). On the rest use its decomposition (3), with
$H_n$ common to both coordinates. The map
$$
       (x,y)\mapsto p_n\min(1,x/p_n)^a\min(1,y/p_n)^b
$$
is s-Lipschitz on the nonnegative quadrant in sum norm, so a
sum-norm error $o(1)$ is harmless for either test. By the
uniform kernel bound there, one can first truncate the
component sum to any finite list with arbitrarily small
omitted total density.

For $s\ge2$ the common H term contributes $o(1)$ on its own.
On $y\le3^{2u}$ use WORD_LOSS (4), and beyond use (6) there
to bound the clipped expression by $3^{-u}H_n(y)$.
Here $u=\lfloor n^{1/4}\rfloor$.
For $s=1$ in the signed sum, $y H_n(y)$ is periodic with
odd period $3^u$. On each residue class the signs alternate
and the clipped H term decreases, giving total absolute error
at most $\sum_{1\le y\le3^u}H_n(y)=o(1)$ after summing the
classes.

The interaction of H with the other terms also costs $o(1)$.
In fact the clipped expression on a sum differs from the sum
of the expressions by at most $2s$ times the smaller input
norm, by the Lipschitz bound. For each retained component
truncate its path at $D\sqrt n$ steps, for large D, by the
Gaussian tail in WORD_LOSS §2. Any set of $O_D(\sqrt n)$
addresses has H mass $o(1)$ by the same split at $3^{2u}$
and (6) there. Send D to infinity after n. Distinct
components use disjoint addresses. Each retained extra cycle
component contributes $o(1)$ after clipping as its entire
forward path visits finitely many points.

For an escaping C, write $e_j=e_j(m_C)$ and $y_j=T^j m_C$,
with $m_C$ its least member. Its addresses are all distinct.
They lie on the grid for $j\le D\sqrt n$ for large n.
On such a date the two normalized entries from this component
are
$$
       (1+O(n^{-1}))\,\nu(d_C,\bar U_C)\, e^{-e_j^2/(2n)}
$$
by Stirling. Neither entry needs clipping for large n since
$\nu<1$. The sign $(-1)^{y_j+1}$ is $e_{j+1}-e_j$. Therefore
the signed factor after removing $\nu^s d_C^a\bar U_C^b$ has
limit
$$
 \lim_n p_n\sum_{j\ge0}(e_{j+1}-e_j)e^{-s e_j^2/(2n)}
       =\sqrt{2/\pi}\int_0^\infty e^{-s v^2/2}\,dv=1/\sqrt s .
$$
Indeed telescope the primitive at $e_j/\sqrt n$ through
$\lfloor D\sqrt n\rfloor$ steps. The total Taylor error is
$O_s(D/\sqrt n)$ after scaling. Use
$(2\log_3 2-1)j-O_C(1)\le e_j\le j$ by
[CURRENT §4](../harmonic/CURRENT.md), and let D grow.
The same bounds without signs give (2) by comparison with
the Gaussian integrals at the two slopes. Summability and
the finite-list approximation prove the assertions.

## 4. Proof of the large-atom laws

By (4) and (6) of WORD_LOSS the H term has sum $o(1)$ up
to $3^{2u}$, supremum $\ll 3^{-u}p_n$ beyond, and total
mass $O(\sqrt n)$. It tends to zero in every indicated
norm. The escaping terms together have bounded sum and
supremum $O(n^{-1/2})$ by distinctness of their addresses.
For each fixed extra cycle component,
$e_j=(2P/L-1)j+O_C(1)$, and the times on a given phase
eventually form one progression of step L. Its weighted
kernel converges on that phase to
$$
     \frac2L\int_0^\infty \phi((2P/L-1)t)\,dt=\frac1{2P-L}.
$$
Only finitely many addresses are involved, so convergence
for this component holds in sum norm. The uniform total mass
bound and summability of $d_C$ give sum-norm convergence
over all extra cycle components. This proves (4).

For (5) the preceding estimates express R as $g+E_n+F_n$
where $\|E_n\|_1=o(1)$, $F_n\ge0$ and
$\|F_n\|_\infty=o(t_n)$. The sum of R on $R_y>t_n$
is at most $(\|g\|_1+o(1))/(1-o(1))$ by moving the $F_n$
term to the left there. Conversely every finite selection of
positive atoms of g is eventually included. This proves (5).
