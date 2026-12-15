# A disk, the cycle poles and the escape eigenvalue

**PROPOSED written theorem.** For the positive ordinary shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$, put
$$
           Bf(x)=f(Tx)+\mathbf1_{2\mid x}f(x),\qquad
           \mathcal X=\left\{ f:\mathbb N_{>0}\to\mathbb C:
                       \|f\|=\sup_x |f(x)|/x<\infty\right\}.
$$
This is a bounded linear operator on a weighted copy of $\ell^\infty$. The extra choice to stay at an even state balances the two row sums asymptotically at $3/2$. It also produces the positive differences of [PASCAL](PASCAL.md). Indeed with $a(x)=x$ and $e(x)=x\bmod2$,
$$
                   A_n(x)=B^n a(x),\qquad E_n(x)=B^n e(x).
$$
One can see this directly by enumerating the choices in $n$ steps. A word making $i$ moves has $n-i$ stays distributed among the even states at dates $0,\ldots,i$, precisely the binomial weights in PASCAL §2.

## What the operator separates

1. The Fredholm essential spectrum is **exactly** the closed disk $|\lambda|\le3/2$. Here a bounded operator is Fredholm when it has closed range and finite-dimensional kernel and cokernel.
2. Outside the disk, the spectrum consists of isolated eigenvalues, all simple poles of the resolvent. Each positive ordinary cycle with $q$ odd and $s$ even departures in its least shortcut period supplies the roots outside the disk of
   $$
                            \lambda^q(\lambda-1)^s=1.               \tag{1}
   $$
   The eigenspace dimension counts the contributing cycles. Each cycle gives exactly one positive real eigenvalue greater than $3/2$, with the standard cycle giving $\varphi=(1+\sqrt5)/2$ and every other possible cycle giving a value less than $8/5$.
3. On $|\lambda|=3/2$ only $\lambda=3/2$ can be an eigenvalue. At that point the kernel of $\lambda I-B$ is naturally isomorphic as a Banach space to $\ell^\infty$ of the set of **escaping components**, two launches belonging to one component if their paths ever meet. In particular the kernel is zero if there are no escapes.

Thus the positive ordinary conjecture is equivalent to the point spectrum on $[3/2,\infty)$ containing only $\varphi$. In particular detecting the disk or finding approximate spectral vectors on its entire boundary gives no evidence for an actual escape. Even the deletion of any fixed finite set of states and all edges touching them leaves the disk in the essential spectrum.

## 1. Exterior resolvent

Write $b_x=\mathbf1_{2\mid x}$, $D_x=\lambda-b_x$. To solve $(\lambda I-B)f=g$ outside the disk, iterate
$$
                      f(x)=g(x)/D_x+f(Tx)/D_x .                    \tag{2}
$$
Outside a finite set $F=\{1,\ldots,H\}$ we have
$$
                \frac{Tx}{x |D_x|}\le c<1
$$
uniformly in a neighborhood of any fixed exterior $\lambda$. Indeed the limiting ratios are $(3/2)/|\lambda|$ and $(1/2)/|\lambda-1|$. Iterate until the first visit to $F$ or indefinitely if there is none. All tail contributions are analytic bounded operators locally, by geometric majorization in the weighted norm. In particular for prescribed values on $F$ the tail has a unique bounded solution in this norm.

The residual system on $F$ has for each $x\in F$ an inhomogeneous term plus at most one dependence, on the first **positive** return to $F$, with coefficient the product of the intervening $D^{-1}$ including the departure and excluding the return. Along each directed cycle of this finite graph, solve by dividing by $1-\lambda^{-q}(\lambda-1)^{-s}$. All other coordinates are obtained by substitution along the directed paths. The directed cycles correspond exactly to ordinary cycles meeting $F$, and an ordinary cycle entirely in the tail cannot contribute at this parameter by strict contraction. At a zero of a cycle denominator the associated homogeneous problem has one free scalar. Distinct such cycles are independent since a path cannot feed two cycles. The zeros are simple since $q/\lambda+s/(\lambda-1)$ can only vanish at $q/(q+s)$, inside the disk. No path involves more than one cycle denominator. This proves the exterior assertion, including Fredholmness there by the reduction to a finite system. The positive roots and their bounds were calculated in PASCAL §4.

## 2. The full disk from finite ordinary witnesses

At $|\lambda-1|<1/2$, write $f(x)=x h(x)$ with bounded $h$. Evaluating $(\lambda I-B)f(x)/x$ on the even inputs $x=2y$ gives
$$
                     (\lambda-1)h(2y)-h(y)/2 .
$$
As a map from bounded $h$ to bounded functions of $y$ this is invertible by a geometric series. Thus the full range is the graph of a bounded operator from the even rows to the odd rows. Its codimension is infinite.

Now let $|\lambda|\le3/2$, $|\lambda-1|\ge1/2$ and $\lambda\ne0$. Write $\epsilon_x(f)=f(x)/x$. These functionals have exactly the $\ell^1$ norm on finite linear combinations of distinct indices. In the complex linear dual,
$$
               (B-\lambda I)^*\epsilon_x=-D_x\epsilon_x
                                       +(Tx/x)\epsilon_{Tx}.
$$
For each $N$ choose a parity word of length $N$ as follows. Keep the products of successive factors
$$
             (3/2)/|\lambda|\quad\text{on odd steps},\qquad
             (1/2)/|\lambda-1|\quad\text{on even steps}
$$
between fixed positive constants. One factor is at least one, the other at most one. Use the former when the cumulative product is at most one and the latter otherwise, or repeat a factor equal to one.

Realize the word by a positive ordinary launch with all $N+1$ states $x_j$ distinct and greater than $N^2$, and disjoint from previously chosen finite supports. Any word is realizable on a full residue class modulo $2^N$, by peeling off the first parity and lifting successively. All states grow without bound as the launch grows on the class. An equality of two positions rules out at most one launch since the slopes have different binary valuations.

Let $a_0=1$ and $a_{j+1}=a_j(x_{j+1}/x_j)/D_{x_j}$. Their magnitudes are bounded above and below independently of $N$ since the correction to each odd factor used in selecting the word is $1+1/(3x_j)$, with bounded total product. For
$$
                   \ell_N=\sum_{j=0}^{N-1}\frac{a_j}{D_{x_j}}
                                                     \epsilon_{x_j}
$$
we have $\|\ell_N\|\asymp_\lambda N$ and
$$
                  (B-\lambda I)^*\ell_N=-\epsilon_{x_0}
                                               +a_N\epsilon_{x_N}.
$$
The normalized functionals have vanishing residual and pairwise distance two. This precludes Fredholmness. In fact for a Fredholm map the dual kernel is finite dimensional and distance to that kernel is bounded by a constant times the dual residual. To see the latter bound, the original map has a bounded inverse from its closed range into a closed complement to its kernel. Thus restriction of a functional to the range is controlled by the dual residual. Extend that restriction by Hahn–Banach, leaving a member of the dual kernel after subtraction.

Finally at zero there is even an infinite-dimensional dual kernel. Write $\delta_x(f)=f(x)$. For $y\equiv2\bmod3$ define $z_y=(2y-1)/3$, the odd predecessor. The functionals
$$
                \delta_{z_y}-\delta_{2y}+\delta_{4y}-\delta_{z_{4y}}
$$
are killed by $B^*$, by direct substitution. Choose $y$ increasing sufficiently fast to make the supports disjoint. The preceding arguments survive deletion of a finite set. For the even-row argument one can simply adjoin back the deleted rows and columns with zero entries. Finite-rank changes preserve Fredholmness, or one may observe directly that adding finitely many dimensions and changing finitely many rows cannot rectify infinite codimension. Each integer has at most two incoming shortcut edges.

## 3. Exact eigenvectors at the boundary

An eigenfunction satisfies $f(Tx)=D_x f(x)$. A cycle can support it only at a root of (1). Such a root is an algebraic integer, and none can have absolute value $3/2$, since the product with its complex conjugate would be the nonintegral rational $9/4$. Thus an eigenfunction at a boundary parameter vanishes throughout every eventual cycle basin.

On an escaping path,
$$
            \frac{|f(Tx)|}{Tx}
                 =\frac{|D_x|}{Tx/x}\frac{|f(x)|}x.
$$
At $|\lambda|=3/2$ the product of the odd factors on the right is bounded away from zero by the reciprocal packing estimate of PASCAL §3. Every positive path has infinitely many even steps, since $l$ consecutive odd steps would require $2^l\mid x+1$ at their start. If $\lambda\ne3/2$ each even step contributes the same factor $2|\lambda-1|>1$. Boundedness therefore forces vanishing on this path as well.

For an escaping $x$ define
$$
         K(x)=x\prod_{i\ge0,\ T^i x\ {\rm odd}}
                                  \left(1+\frac1{3T^i x}\right).
$$
Then $x\le K(x)\le C x$ with an **absolute** constant, since the dyadic packing bound is independent of the chosen simple path. We have $K(Tx)=(3/2-b_x)K(x)$. Thus a bounded scalar on each escaping component times $K$, extended by zero elsewhere, is an eigenfunction at $3/2$ if nonzero. Every member of the kernel is obtained this way by constancy of $f/K$ along each path. Both maps between the bounded families and the kernel are bounded.

**Open step.** This determines the essential spectrum and gives exact tests for the two failures. It provides neither a proof of injectivity at the distinguished boundary point nor an exclusion of additional exterior poles. Those questions concern full ordinary paths. The approximate dual vectors in §2 use only freely chosen finite parity words.
