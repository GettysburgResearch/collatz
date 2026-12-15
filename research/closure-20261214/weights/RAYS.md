# One expanding ray in each failing component

**PROPOSED written theorem.** There is an explicit partial injection $G$ on the original positive integers with
$$
       \frac43 y<G(y)<4y
$$
where defined. Every edge stays inside one true Collatz component. Each component failing positive Collatz, whether cyclic or escaping, contributes exactly one maximal infinite ray. There are no others. On each escaping ray **all the vertices are first exits of one fixed ordinary trajectory**. One can evaluate $G$ or its partial inverse in $o(y)$ bit operations with $O(\log y)$ bits of space. In octave $[2^k,2^{k+1})$ there are only $O(k^h)$ vertices for an explicit $h<1$. One may reduce this to any prescribed slowly growing budget as explained below.

Thus a decreasing rank on these edges, or a proof that every maximal path in this explicit sparse graph is finite, would suffice. This last step is **OPEN**. The graph contains arbitrarily long finite segments in principle, and sparsity and expansion alone say nothing decisive about their continuation. No bound on the height of a connecting path for two starts is assumed.

## Construction

Use the shortcut $T(2x)=x$, $T(2x+1)=3x+2$. Components refer to the undirected graph on all positive integers, equivalently eventual meeting at possibly different times. For integer $k\ge2$ put $Y=2^k$. For each start $1\le x\le k$ compute a code $c_k(x)$ by following $T$ up to the first of two events.

* On first exit from $[1,Y)$ take the endpoint $y\ge Y$ as code. Necessarily $y<3Y/2$.
* On a repeat before exit let $P$ be the cycle. For $\{1,2\}$ discard the start, giving code $\bot$. Otherwise take the unique dyadic lift $y=2^r\min P$ in $[Y,2Y)$.

Use one vertex per distinct numerical code, labeled by the **least** start giving that code. The label is written $\ell_k(y)$. A lift coinciding with an exit is treated as just one vertex. For consecutive octaves join $y$ to $z$ if and only if
$$
                       \ell_k(y)=\ell_{k+1}(z).                  \tag{1}
$$
No other edges or vertices are needed. This defines $G(y)=z$ on the sources of edges. For its interpretation as a partial map on all positive integers, the remaining inputs have undefined value.

## Proof of the ray statement

Distinct vertices in one octave have distinct labels. Therefore $G$ is a partial injection. Each numerical code belongs to the same true component as its start, including lifts because $T^r y=\min P$. Every edge therefore stays in one component. If its label gives an exit at the lower octave use $y<3Y/2$ and $2Y\le z<4Y$. Otherwise the same start still enters the same cycle at the higher cutoff and $z=2y$. These facts give the claimed strict bounds.

Once discarded, a start stays discarded. Moreover
$$
      c_k(x)=c_k(v)\quad\Longrightarrow\quad
                        c_{k+1}(x)=c_{k+1}(v).                 \tag{2}
$$
Two trajectories reaching the same exit have identical futures from that point, and both reached it below the new cutoff. If one meets its earlier path again it belongs to a cycle already below the new cutoff, which determines the common code. Two coincident lifts use the same cycle since they are in the same component. In the mixed case the exit $y$ halves down to the minimum of a cycle wholly below the old cutoff. Both paths therefore enter this same cycle below the new cutoff. This proves (2).

It follows that each $x$ occurs as a label on at most one interval of octaves, starting at $\max(2,x)$ if nonempty. Every component $C$ failing Collatz has a least member $m_C$. That start is never discarded or defeated by a smaller one, so supplies one infinite ray. Every other start in $C$ eventually has the same code as $m_C$, since a common point of their orbits is reached by finite paths, both eventually lying below the cutoff. All members of the standard component are eventually discarded. This proves exact uniqueness of the maximal infinite ray per failing component. For an escape every code from $m_C$ is an actual first exit. In a nonstandard cyclic component the ray eventually doubles at every edge, even when the least member of the component is off the cycle.

## Packing, complexity and weight

Set $\kappa=\log_3 2$ and $h=H_2(\kappa)<1$, binary entropy in bits. For $Q_n(x)$ the count of odd steps among the first $n$, the elementary affine bounds are
$$
          2^{-n}3^{Q_n(x)}x\le T^n x
             \le 2^{-n}3^{Q_n(x)}x+(3/2)^n-1 .                 \tag{3}
$$
The $n$ parities give a bijection from residue classes modulo $2^n$ to binary words of length $n$, by the odd numerator multiplier at each step. Hence among $x\le H$, for $n=\lfloor\log_2 H\rfloor$ only $O(H^h)$ satisfy $Q_n(x)\ge\kappa n-1$. Indeed there are at most two complete periods to count, and weighting the binomial sum by $(\kappa/(1-\kappa))^q$ gives the bound.

A label $x$ in octave $k$ satisfies $T^i x\ge x$ until first exit, or forever if it reaches a cycle below the cutoff. Otherwise a smaller start would have the same code. For $n=\lfloor\log_2 x\rfloor$ its first $n$ steps stay below $Y$ for all large $k$, since
$$
           T^i x+1\le (3/2)^n(x+1)\le (3/2)^{\log_2 k}(k+1)
                  \ll k^{\log_2 3}.
$$
Thus (3) forces $Q_n(x)\ge\kappa n-1$ for all sufficiently large $x$. Counting in dyadic shells of starts gives at most $O(H^h)$ starts $x\le H$ **ever** used as labels. In particular the vertex count in octave $k$ is $O(k^h)$.

For complexity, a simple trajectory segment, with all sites distinct, visits $[1,H]$ at most $O(H^h)$ times. To see this, let $M(H)$ be the supremum of this count over such segments. Ignore the last $n=\lfloor\log_2 H\rfloor$ sites if present. Among the remaining sites $x\le H$, all except the $O(H^h)$ high odd counts above have $T^n x\le H/3+(3/2)^n\le H/2$ for large $H$. Those images occupy distinct positions of the same segment. Consequently
$$
                        M(H)\le M(H/2)+O(H^h)
$$
and dyadic summation proves the bound. This argument also applies to segments that leave and reenter $[1,H]$.

Compute each code with a constant number of counters and states by cycle detection, making sites at or above $Y$ fixed for this computation. Following a second copy twice as fast meets the first after $O(Y^h)$ steps since both the transient length and the period are bounded by the simple segment estimate. Inspect one lap for its minimum, or take the fixed exit. Scanning the two octaves finds the label and checks that it remains least at the other octave. This costs $O(kY^h)$ steps on $O(k)$-bit integers, or $o(Y)$ bit operations, and uses $O(k)$ bits. The same scan works in reverse.

For a numerical trace put
$$
 V_k=\sum_{y\text{ in octave }k}\frac1{\ell_k(y)},\qquad
 V=\sum_{C\text{ failing}}\frac1{m_C}.
$$
The uniform summable tail over all ever-used labels and the interval property give
$$
             V_k\longrightarrow V,\qquad
       V\le V_k+\sum_{i\ge k}(V_{i+1}-V_i)_+
                 \le V_k+O(k^{h-1}).                           \tag{4}
$$
The last bound charges only newly added labels $x>k$. This trace uses elementary inputs only. For the complementary interpretation via the sizes of components at a height cutoff see [EXIT](EXIT.md).

One can replace $k$ in the **start budget** by any nondecreasing integer $K_k\to\infty$ with $1\le K_k\le2^{ck}$ and $0<c<1-h$. For small $k$ the original rule may instead be used up to a finite adjustment. The proof is unchanged since $K_k^{\log_2 3}=o(2^k)$, and labels start at the first octave admitting them. The count becomes $O(K_k^h)$ and the future increase in (4) is $O(K_k^{h-1})$. The scanning cost remains sublinear in $Y$ for budgets computable within the same bounds. Sparse budgets suppress the number of labels but still allow a single ray to persist forever. The missing argument is to force an actual loss at some finite octave for **every** fixed label.

[check_rays.py](check_rays.py) replays the construction, nesting, expansion and partial inverses on finite octaves. A separate synthetic finite check exercises the mixed exit and cycle lift collision, which need not occur on ordinary tested data.

