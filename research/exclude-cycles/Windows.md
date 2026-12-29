# A sharp information law for overlapping binary and ternary windows

**Explore · PROPOSED, written proof.** Use binary logs,
$\gamma=\log 3$, $p_t=\lfloor\gamma t\rfloor$ and
$c_t=3^t 2^{-p_t}$. Thus $1\le c_t<2$, also at negative dates.
We use the classical finite-place [Subspace Theorem][st].
The proof builds on the greedy bases in [Packing §4][packing] and
the scalar separation in [Sampling][sampling]. We permit arbitrary
overlaps, different linear forms in different observations,
binary and ternary digits together, and any errors of size
$2^{o(N)}$ in the observed integers. We get matching bounds for
both the number of possible outputs and the largest fibre, at
the exponential scale.

[Application](Application.md) gives consequences for ordinary
positive Collatz trajectories. Having one full period at an
unknown, potentially very large height is still possible under
these bounds.

## 1. Formula

Fix $d,r\ge1$ and integer row vectors $v_1,\ldots,v_r$ in
dimension $d$. Let $X$ range over integer points of an arbitrary
translate of $[0,2^N)^d$. For $1\le i\le r$, fix an integer date
$t_i$ and integers $m_i,n_i\ge0$, all $O(N)$ in absolute value.
Read
$$
       R_i=y_i\bmod 2^{m_i}3^{n_i},\qquad
       y_i\in\mathbb Z,\qquad |y_i-c_{t_i}v_i X|\le 2^{o(N)}.       \tag{1}
$$
The errors are uniform and need not be deterministic. The fibre of
an output counts distinct $X$ which can give that output.
Attach to this reading the real interval
$$
                   I_i=[\gamma(t_i-n_i),\gamma t_i+m_i).
$$
For rational linear subspaces $W\le\mathbb Q^d$ define
$$
 \begin{aligned}
      \Lambda(W)&=\int_{\mathbb R}
          \operatorname{rank}_{\mathbb Q}
                  \{v_i|_W:z\in I_i\}\,dz,\\
      Q&=\min_W\{(d-\dim W)N+\Lambda(W)\}.
 \end{aligned}                                                    \tag{2}
$$
The zero subspace is allowed. The minimum can be taken over a fixed
finite list of subspaces since only the dimension and the ranks for
subsets of the fixed rows matter. Then uniformly
$$
 \boxed{\quad
    \log \#\{\text{outputs}\}\le Q+o(N),\qquad
    \log \max_R\#\{\text{fibre over }R\}\le dN-Q+o(N).
       \quad}                                                    \tag{3}
$$
If each input has at least one allowed output and $N$ is integral,
both bounds are attained up to $o(N)$, by counting $2^{dN}$ inputs.
For a uniform input even the min-entropy of the output is at least
$Q-o(N)$, irrespective of how the errors are chosen.

For one input and nonzero forms, $Q$ is simply the lesser of $N$
and the length of the union of the intervals. For several inputs
a rank loss can come either from overlap or from too few observations
of some input directions, even if total length is plentiful.

### Changes of scale

One may replace $c_{t_i}$ in (1) by $a_i c_{t_i}/b_i$ if $a_i,b_i$
are positive integers at most $2^{o(N)}$. Given one of the two
residues with the same modulus, the other has $2^{o(N)}$ possibilities.
Indeed $b_i y_i^{\rm new}-a_i y_i^{\rm old}$ has that many possible
integer values. Multiplication by a nonzero integer $a$ modulo an
integer has kernel size at most $|a|$. This proves the transfer
of both bounds. In particular the theorem allows any
$p_t=\gamma t+o(N)$ taking integer values.

## 2. Encoding the output

Take the exact vector $Y_t=\lfloor c_t X\rfloor$ componentwise.
Replacing $y_i$ by $v_iY_{t_i}$ costs $o(N)$ bits in total, since
the integer differences are $2^{o(N)}$. Use a minimizer $W$ in (2)
from the fixed finite list, and an integral matrix $H$ of full
row rank with kernel $W$. Send $HX$ at cost
$(d-\dim W)N+O(1)$ bits, also for arbitrarily translated boxes.

Replace the right endpoint of each $I_i$ by $\gamma(t_i+l_i)$
with $l_i=\lceil m_i/\gamma\rceil$. This adds $O(1)$ to the
integrated ranks, and $p_{t_i+l_i}-p_{t_i}\ge m_i$.
Partition at all endpoints and all $\gamma t_i$.
For each resulting piece $[\gamma a,\gamma b)$ of positive length
use the integral column
$$
                     D_{a,b}=2^{p_b-p_a}Y_b-3^{b-a}Y_a .
$$
Its entries have size $O(2^{\gamma(b-a)})$ by cancellation of
the terms in $X$. At all cut dates $a$, send $HY_a$, which
costs $O(1)$ bits since $HX$ is known. On each piece choose
active rows $v_i$ whose restrictions to $W$ are a basis for
the active restrictions. Send $v_iD_{a,b}$ for these basis rows.
The cost is $\gamma(b-a)+O(1)$ bits per row. The decoder now
knows $v_iD_{a,b}$ for every active row, by linear algebra and
the values of $HD_{a,b}$.

The identity
$$
             D_{a,c}=3^{c-b}D_{a,b}+2^{p_b-p_a}D_{b,c}
$$
holds also for $a=b$ or $b=c$ with empty offsets zero. Use it
to combine the pieces from $t_i$ forward to $t_i+l_i$, and
from $t_i-n_i$ forward to $t_i$, separately. The first projected
offset determines $v_iY_{t_i}\bmod 2^{m_i}$ because three is
invertible there. The second determines $v_iY_{t_i}\bmod 3^{n_i}$
because two is invertible there. This recovers all outputs at
the claimed cost.

## 3. Saturation in every subspace

First suppose for some fixed $\delta>0$ that
$$
          \Lambda(W)\ge(\dim W+\delta)N
                      \qquad(0\ne W\le\mathbb Q^d).              \tag{4}
$$
We show that every fibre has size $2^{o(N)}$. If this fails,
among fixed rational subspaces $W$ choose one of smallest dimension
such that some translate of $W$ contains at least $2^{\rho N}$
points in a single fibre along a subsequence, for some fixed
$\rho>0$. Translates and outputs can vary. Write $w=\dim W\ge1$.
In this family the largest fibre of any fixed integer form $h$
nonzero on $W$ has size $2^{o(N)}$, by minimality. For any finite
list of such forms, choose two of the points whose difference
$\Delta\in W$ has $|h\Delta|\ge 2^{\rho N/2}$ on the whole list.
Indeed once the first point is chosen, the total excluded by the
strips is at most $2^{\rho N/2+o(N)}$. By exhausting the countable
list and passing to a further subsequence, arrange this for every
fixed such form eventually.

The difference in (1) is $2^{m_i}3^{n_i}k_i$ for some integer
$k_i$. Set
$$
       z_i=2^{p_{t_i}+m_i}3^{n_i-t_i}k_i
              =v_i\Delta+O(2^{o(N)}).
$$
Thus $z$ has rational coordinates with denominators supported at
two and three, of height $2^{O(N)}$ after clearing denominators,
independently of the location of the input box. Pass to a fixed
rational subspace $U\le\mathbb Q^r$ of smallest dimension containing
infinitely many of the $z$, and keep those points. Then
$$
                  U\supseteq\{(v_i x)_i:x\in W\}.
$$
In fact any rational equation of $U$ gives an integer combination
of the $v_i$ of size $2^{o(N)}$ when evaluated on $\Delta$,
after clearing fixed denominators. By the choice of the pairs
this combination vanishes on $W$. The displayed image has
dimension $w$, by (4) on the common kernel of all rows inside
$W$. Write $D=\dim U\ge w$.

Use three bases of forms restricted to $U$. At infinity choose
$D-w$ independent rational forms annihilating the displayed
image, and complete the basis. The first forms have evaluations
of size $2^{o(N)}$, the others at most $2^{N+o(N)}$. The log
cost is at most $w N+o(N)$.

At two take the coordinate forms greedily by decreasing right
endpoints $r_i$ of the $I_i$, and at three by increasing left
endpoints $l_i$. Take a subsequence on which the bases are
fixed. At two the log cost of a coordinate is at most
$-r_i+O(1)$, at three at most $l_i$. A zero evaluation of a
selected form can occur only finitely often, by minimality of
$U$. For a generic cut $s$ the two ranks on $U$ of the form sets
with $r_i>s$ and $l_i<s$ count the selected elements with those
properties. Their sum is at least
$$
    D+\operatorname{rank}\{v_i|_W:s\in I_i\}.
$$
Indeed together the sets span all coordinate forms, and their
common part restricts on the displayed image to the active
forms on $W$. Integrate over a finite interval containing every
endpoint and subtract the integral of $D$. The sum of the
selected right endpoints minus the sum of the selected left
endpoints is at least $\Lambda(W)$.

Consequently the log product of the three bases of evaluations
in the respective absolute values is at most
$wN-\Lambda(W)+o(N)\le-\delta N+o(N)$. Use independent coordinate
parameters on $U$. Clear the common two- and three-power
denominators without changing this product. The resulting
integer vectors have size $2^{O(N)}$. The finite-place
[Subspace Theorem][st] therefore forces a further fixed proper
rational subspace recurring infinitely often, contrary to
minimality. In dimension one the product formula gives the
contradiction directly. This proves the assertion under (4).

## 4. Arbitrary amounts of information

Put $R=dN-Q\ge0$. For any fixed $\epsilon>0$ append a sufficiently
large fixed number $J$ of extra binary readings of equal length
$\lceil(R+\epsilon N)/J\rceil$, on pairwise disjoint new
intervals beyond the old ones. This is possible at dates
$O_{d,J,\epsilon}(N)$ times a constant depending on the original
horizon, using (1) with nearest-integer errors for the extra
readings. Choose fixed integral directions with every $d$
independent, for instance Vandermonde rows. At most $d-1$ of
them vanish on any nonzero subspace. Since $R\le dN$, taking
$J$ large enough increases $\Lambda(W)$ by at least
$R+\epsilon N/2$ simultaneously on every nonzero $W$. This
gives (4) for the enlarged list. Within an old fibre the
extra readings take at most $2^{R+\epsilon N+O(J)}$ values.
Each resulting fibre has size $2^{o(N)}$. Let $\epsilon$ tend
to zero after taking the upper limit to obtain (3).

## 5. Why the horizon matters

The theorem can fail with unrestricted dates. Take $d=1$,
even $N$, and read $N/2$ low binary bits at zero and at a very
large positive date $t$ with
$0<\gamma t-p_t<2^{-N-3}$. Such dates exist by irrationality.
Choose $y_1=y_2=X$ on $[0,2^N)$, since $|c_t X-X|<1$.
The intervals are disjoint and (2) gives $Q=N$, but the two
readings coincide. This check uses arbitrary admissible errors
in (1), without asserting that any given orbit realizes them.

The fixed number of observations and the bound $O(N)$ on all
dates are essential to the proof. The constants are ineffective.
No estimate on the least admissible $N$ is obtained.

[st]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
[packing]: ../scattered/Packing.md
[sampling]: ../scattered/Sampling.md

### Local finite checks

Run `python3 -B check_windows.py` in this directory with Python 3.9
or later and assertions enabled. The script checks the two
greedy rank sums against the active ranks in 3,216 examples,
and offset recombination and both modular readings in 1,716
examples including negative dates and signed inputs. It
does not verify the asymptotic proof.
