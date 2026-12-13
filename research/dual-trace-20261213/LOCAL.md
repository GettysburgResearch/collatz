# A sharper computable error for the boundary measure

**Proposed.** This is an independent proof of the convergence of
(3) in the [determinant argument](README.md). It treats the
limiting residue integrals only. In particular it does not use
ordinary paths of unbounded length as a random sample of residues.

Take $\lambda=(1+\sqrt3)/(2\sqrt2)<0.966$. With natural logs,
$$
 \boxed{
 \|b-b_L\|_1
 \le \frac{2\log(3/2)}3
      \lambda^{L+1}\left(\frac{L+1}{1-\lambda}
                       +\frac{\lambda}{(1-\lambda)^2}\right).
 }                                                               \tag{7}
$$

Work with a uniform ternary address modulo $3^J$ for $J>L$,
and fix $1<u<3/2$ off the finitely many endpoints. Compare the
winning words in (3) for lengths at most J and at most L. If
they differ, the longer competition has a winner w of length
$t>L$. Each proper nonempty suffix is admissible since it
satisfies the suffix inequalities and the congruence. Indeed
$C_{pv}=3^{k_v} C_p+2^{|p|}C_v$ for $w=pv$ and two is a unit.
Consequently every nonempty prefix p has $G_p>1$, since a suffix of
higher gain would win and two words of different lengths cannot
have equal gain. This includes w itself. The same holds for the
previous winner, if present.

It follows from the affine recurrence that
$$
 \frac{R_w}{G_w}
    =\sum_{i:w_i=1}\frac{1}{3G_{w[0:i]}}\le t/3,
$$
where the shorter prefix excludes the bit at i. The old
intercept is at most $LG_w/3$. The sum-norm change in the vector
at this point, before integrating against $du/u$, is at most
$2tG_w/3$. The congruence of w holds on exactly $3^{-k_w}$
of the addresses. The resulting bound sums over words without
needing to know which wins. Use
$$
 \sum_{|w|=t,\ G_w>1}3^{-k_w}G_w
    =2^{-t}\#\{w:G_w>1\}
    \le 2^{-t}\sum_{|w|=t}G_w^{1/2}
    =\lambda^t.
$$
Integrating and summing, then sending J to infinity, gives (7).
The calculation pays for removed short winners as well as new ones.
One coefficient is already exact at depth two,
$b_1=\log(3/2)/9$. The only possible last branch at height
$u>1$ is odd. Its inverse has leading height $2u/3$, so it cannot
itself have an even predecessor within the cutoff. The odd predecessor
exists in exactly one third of the admissible residues and then wins
over a one-step word. Otherwise the single step wins permanently,
with trit mass $2/9$ and intercept $1/2$.

## Replay

Run `python -OB check_boundary.py` here. The script compares the
ternary tree integral with direct word enumeration at L from 1 to 7,
the selected paths with brute force at all cutoffs from 2 to 300,
and the cycle products with exact rational determinant quotients at
$z=2/5$ for 2 to 32. The logs in the integral checks are floating point.
The arithmetic of the finite determinant checks is rational throughout.

The following two columns were computed independently. Left columns
use (3) summed over all winning lengths. Right columns use the
observed exit part of $D_N$ with no depth cap. The columns have
different parameters and no row-by-row comparison is implied.

| L | Local sum | N | Observed exit loss |
|---:|---:|---:|---:|
| 4 | 0.126707846284 | 256 | 0.181547587775 |
| 8 | 0.146272286518 | 1024 | 0.215361866710 |
| 12 | 0.153669340394 | 4096 | 0.224685893535 |
| 16 | 0.156803558135 | 16384 | 0.159418393749 |
| 20 | 0.158380644339 | 65536 | 0.161782197395 |
| | | 262144 | 0.160917631524 |

The right column need not decrease with N. The left column is
also not a certified one-sided estimate. At these small depths
(7) is loose. The computations provide no asymptotic verdict.
