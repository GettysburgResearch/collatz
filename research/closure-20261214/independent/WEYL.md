# Approximate escaping eigenvectors exist unconditionally, including positive ones

**PROPOSED written theorem.** Put $T(x)=(3^e x+e)/2$, $e=x\bmod2$ on positive integers. On $\ell^p(\mathbb N_{>0})$ with counting measure set
$$
    V_s f(x)=(3^e/2)^s f(Tx),\quad 1\le p<\infty,\quad s>0,\quad
                   ps>1,\qquad R=(3/2)^s .
$$
The case $p=2,s=1$ is the operator in [START §3](../START.md), with no cutoff for the moment. We distinguish **right** eigenvectors, satisfying the displayed weighted composition equation, from vectors for the incoming sums in the dual.

* For every $|\lambda|=1$, a nonzero solution of $V_s f=\lambda f$ exists exactly when an ordinary positive escape exists. At $\lambda=1$ the solution may be taken nonnegative.
* For **every** $1\le|\lambda|\le R$, every $L$ and every $\epsilon>0$, there is a finitely supported unit vector $f$ vanishing on $[1,L]$ with
  $$
                            \|V_s f-\lambda f\|_p<\epsilon .         \tag{1}
  $$
  This is unconditional. For positive real $\lambda$ the vector can be nonnegative. Supports can be made successively disjoint. The result persists for any fixed finite cutoff, with killing at the cutoff.
* The spectrum and Fredholm essential spectrum are both the closed disk of radius $R$.

The second assertion is the main point. A single finite path on which the weights have a prescribed product is insufficient for (1). Every **other** incoming branch can leave a large residual. We construct finite paths together with all their side branches to a truncation depth depending on the path. The argument controls the discarded boundary, including arbitrarily long inverse histories through any positive cycles. Thus large-height witnesses to small positive right residual at one do not identify a genuine escape. This says nothing adverse about tests whose forcing vector is fixed, in particular the specific $1/x$ in START.

## 1. Exact solutions on the unit circle

On an escaping component define $K(x)$ as in [SPECTRUM §3](SPECTRUM.md), so
$$
             K(x)\ge x,\qquad K(Tx)=(3^e/2)K(x).
$$
All components here are for the full ordinary map. A component is the set of launches whose forward paths meet a given path. Choose integer dates $d$ increasing by one under $T$ on this component. To do this put successive dates on a reference escaping path, then extend by subtracting the time to first arrival there. Thus
$$
                  f(x)=\lambda^{d(x)}K(x)^{-s}
$$
there, extended by zero on all other components, belongs to $\ell^p$ and solves the equation. On the other hand, a positive cycle of length $t$ with $q$ odd departures has $3^q<2^t$, so a solution at unit modulus vanishes on it by multiplication. It then vanishes throughout its entire basin. This proves the first assertion. At $\lambda=1$, taking $p$-th powers of the magnitude also gives the atomic equation studied in [weights/SPECTRUM](../weights/SPECTRUM.md) at power $ps$.

## 2. An incoming tree with finite mass

First consider all inverse words terminating at a fixed **nonnegative integer** $z$. For this part include zero with its even self-loop. Start with amplitude one at the terminal root. For a child $x$ with $Tx=y$ put
$$
                 f(x)=(3^{x\bmod2}/2)^s f(y)/\lambda .              \tag{2}
$$
Count different words as different vertices even if they give the same integer. At $|\lambda|\ge1$ the sum of $|f|^p$ over the entire tree is finite.

For $z=0$ only even inverses are possible, giving a geometric series. For $z>0$ separate at the first visit to $z$. Each positive launch $x$ has at most one first such word. Its magnitude is at most $(z/x)^s$ since the forward affine map has nonnegative intercept. Summing the $p$-th powers is finite by $ps>1$. Any further visits require $z$ on an ordinary cycle and each added lap multiplies the magnitude by at most $(3^q/2^t)^s<1$. This proves the claim for each $z$, without any uniform cycle bound.

## 3. A model whose side branches reach such trees

Take a finite spine of length $J$ with formal values
$$
                 y_j=(3/2)^j-1,\qquad 0\le j\le J .
$$
Its forward steps are prescribed odd, including the step from zero. These are **formal dyadic rational labels**, not an ordinary orbit. On these labels the allowed inverse branches are
$$
              z\longmapsto2z,\qquad
              z\longmapsto(2z-1)/3\quad(z\equiv2\bmod3).
$$
The congruence uses inversion of powers of two. Give each spine vertex all its incoming branches, omitting the odd child at $j\ge1$ which is already the preceding spine vertex. Every other child starts its own tree. Distinct vertices remain distinct in the abstract construction even if their rational labels coincide. Assign $f(y_j)=(\lambda/R)^j$ and extend by (2) using the branch bit for the parity.

For the tree attached at $y_j$, every legal path of $j$ inversions reaches a nonnegative ordinary integer. Indeed if the forward word $W$ has $q$ ones and affine formula $(3^q u+C_W)/2^j$, its inverse starting at $y_j$ ends at
$$
                       u=(3^j-2^j-C_W)/3^q .                      \tag{3}
$$
Legality gives a dyadic rational, hence an integer in (3). The all-odd word has maximal intercept $3^j-2^j$, by monotonicity of both forced forward maps on nonnegative reals. Thus $u\ge0$. At $j=0$ the spine root itself is zero. After this bounded initial part each tree is an ordinary inverse tree covered by §2. Consequently, for fixed $J$ the total $p$-th mass of all side branches is finite.

One can also identify the integer sites in (3) with the negative tree of [global/ATOMS](../global/ATOMS.md). If $k=j-q$, replacing $u$ by $u-3^k$ gives forward endpoint $-1$. Clearing the denominator forces the prescribed shortcut parities of the integer input by reduction modulo two and successive peeling. The final step of a side branch into $y_j$ is even. In the translated word it gives a first hit of $-1$ since subsequent steps from $-1$ are odd. Thus $u=3^k-m$ for a member $m$ of the negative tree's $P_k$ with first hitting time $j$. The proof needs only nonnegativity and integrality in (3).

## 4. Realizing every needed finite neighborhood

Truncate the side trees after $D$ inverse steps from their respective attachment points, retaining all spine vertices. Also record the omitted children at distance $D+1$, for use in the residual. There are only finitely many vertices to realize. Take an ordinary positive $x_0$ satisfying
$$
                      x_0\equiv-1\pmod{2^J},\qquad
                      x_0\equiv0\pmod{3^{D+1}}.                   \tag{4}
$$
This gives $J$ genuine odd steps to
$$
                      x_j=(3/2)^j(x_0+1)-1.
$$
Each $x_j$ agrees with $y_j$ modulo $3^{D+1}$. Hence the entire list of legal and forbidden inverse branches agrees through the required depth, since each inversion uses at most one trit of precision. Inversions on ordinary inputs give positive integers, with even and odd predecessors having exactly the required shortcut parities.

Take $x_0$ sufficiently large along the class (4). All realized vertices exceed $L$. They are distinct, with the only identifications being the spine edges included in the construction. Here is a direct check. For attachment depth $k$ at spine date $j$ assign date $j-k$. The affine formula in $x_0$ for a vertex has positive slope of binary valuation $k-j$. Different dates therefore collide at at most one launch per pair. If two vertices of equal date coincide, follow their deterministic forward paths to the later attachment point. The one with earlier attachment would arrive there along an odd spine edge, while a path attached there from the side arrives along an even edge. If the attachments agree, uniqueness of the forward path forces the same inverse word. This also handles coincidences with spine vertices. The forward image of $x_J$ can be kept outside the recorded vertices as well. Either parity of that step gives slope of valuation $-J-1$. In all cases only finitely many choices must be avoided.

Copy the amplitudes to their ordinary sites and set the function to zero elsewhere. The equation holds exactly on the retained sites except at the last spine point. The only other residuals occur on the recorded omitted children, because both incoming possibilities have been checked at every retained point. The residual norm to power $p$ is therefore
$$
        |\lambda|^p\left((|\lambda|/R)^{pJ}
                +\sum_{\text{omitted children}}|f_{\rm model}|^p\right).
                                                                    \tag{5}
$$
The vector norm to power $p$ is at least $\sum_{j=0}^J(|\lambda|/R)^{pj}$. First increase $J$ to make the normalized last-spine contribution as small as desired. This works also at $|\lambda|=R$ because the lower bound on mass is then $J+1$. At that fixed $J$, increase $D$ using §3 to make the omitted sum arbitrarily small. Realization and normalization now give (1).

## 5. The disk

For each fixed endpoint and length $n$, group the legal incoming words by their number $k$ of even departures. The scaled intercept $C_W/3^{n-k}$ is between zero and $2^k$ exclusively at the upper end, by summing the odd contributions bounded by $2^k 2^j/3^{j+1}$, $0\le j<n-k$. Thus the possible initial integers occupy a half-open interval of length $2^k$ with at most $2^k$ sites. Distinct words give distinct initial integers by determinism. The column sum of $p$-th powers gives
$$
            \|V_s^n\|_{p\to p}^p
                 \le R^{pn}\sum_{k=0}^n (2/3^{ps})^k .
$$
The series in $k$ is bounded. Hence the exterior of the disk is in the resolvent by the geometric operator series.

For $|\lambda|<2^{-s}$, the even rows of $(V_s-\lambda I)f$ are $2^{-s} f(y)-\lambda f(2y)$, an invertible map onto all even-row data by a geometric series. Thus the full range has infinite codimension. For $2^{-s}\le|\lambda|\le R$ the dual construction of [SPECTRUM §2](SPECTRUM.md) applies with factors $R/|\lambda|$ and $2^{-s}/|\lambda|$. Explicitly, choose a word of length $N$ keeping their prefix products bounded above and below by positive constants, selecting the larger factor when the current product is at most one. Realize its finite path at distinct high ordinary sites. For $c_0=1$ and $c_{j+1}=c_j(3^{e_j}/2)^s/\lambda$, take in the linear dual the finite row
$$
                  \sum_{j=0}^N c_j\,\sin(\pi j/N)\,\delta_{x_j}.
$$
Adjacent terms cancel up to a sine difference $O(1/N)$, with both terminal coefficients zero. In the dual norm $\ell^{p'}$, including $p'=\infty$ for $p=1$, the relative residual is $O(1/N)$. Normalize and take disjoint supports. As in SPECTRUM this precludes Fredholmness. This dual argument alone would not yield the right vectors of §4.

## 6. The Pascal operator on ordinary Hilbert space

For $B$ of [SPECTRUM](SPECTRUM.md) now acting on **unweighted** $\ell^2$, take any complex $\mu$ with
$$
           |\mu|=(2/3)^s,\qquad |\mu-1|=2^s,\qquad s>1/2 .
$$
For example at $s=2/3$ the two circles intersect off the real line at algebraic points. An actual eigenvector for $B$ at even one such $\mu$ is equivalent to an escape. Also every such $\mu$ admits arbitrarily accurate right approximate eigenvectors of finite support arbitrarily far out, unconditionally.

Indeed $B f=\mu f$ requires $f(Tx)=(\mu-\mathbf1_{2\mid x})f(x)$. The required absolute values along all edges are exactly those for $V_s f=f$. On an escaping component choose any unit phase at one vertex and propagate the prescribed phases along the edges in either direction. This is consistent since the component has no cycles. The same is possible on the realized finite tree in §4. The absolute errors at the boundary and terminal row differ from those for $V_s$ by at most a fixed factor on each row. On any actual positive cycle the magnitude product of the required multipliers is $(2^t/3^q)^s>1$, excluding a nonzero value.

**Finite replay.** [weyl.py](weyl.py) tests (3)–(5) with $p=2$, $s=1$, $\lambda=1$ by exact rational arithmetic, computing the residual directly from ordinary incoming edges. The proof of decay with truncation depth is the argument in §§2–4, independent of the rate seen in finite samples.
