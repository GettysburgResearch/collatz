# All lags of a single path as a family of nested intervals

**PROPOSED, elementary except for the standard irrational rotation theorem.** Consider the odd map for any odd $b\ge3$,
$$
 U_b(x)=\frac{bx+1}{2^{a(x)}},\qquad a(x)=v_2(bx+1),\qquad
 \gamma=\log_2 b,\qquad e(x)=\log_2(1+1/(bx)).
$$
We use positive odd integers. Each distinct state x gets a half-open arc on the circle,
$$
 I_x=[\log_2 x,\log_2(x+1/b))\pmod 1 .
$$
These arcs form a laminar family, meaning that any two are disjoint or one contains the other. For distinct x,y with distinct images put $C(x,y)=1$ if $I_x$ contains $I_y$, put $C(x,y)=-1$ for reverse containment and put zero otherwise.

For a trajectory $x_i$ let $E_{r,q}=\sum_{r\le j<r+q}e(x_j)$ and $E_r=\sum_{j\ge r}e(x_j)$. The following two statements have no hypothesis on the ratio of the largest and smallest states.

* On a primitive cycle of p odd steps, for **each** $0<q<p$ there are equally many strict inclusions in both directions among $(I_{x_i},I_{x_{i+q}})$ as i runs around the cycle. If $\delta=\sum_{i<p}a(x_i)-p\gamma<1$, their nonzero signs alternate. Any lag with an inclusion requires
$$
             0<\lceil q\gamma\rceil-q\gamma<\delta.
$$
In particular when p gives a record low upper error, with the total halving count equal to $\lceil p\gamma\rceil$, **all the arcs are disjoint** and the cycle is a rank rotation even at unbounded spread.
* On any escaping path with $E_0<\infty$, form the signed counts
$$
 B_r(q)=\sum_{i\ge r} C(x_i,x_{i+q}),\qquad q\ge1 .
$$
For each q this is a finite sum. Simultaneously at every r we have
$$
 \boxed{\quad B_r(q)=\lfloor \{q\gamma\}+E_{r,q}\rfloor,\qquad
              \lim_{Q\to\infty}\frac1Q\sum_{q\le Q} B_r(q)=E_r .\quad}       \tag{1}
$$
Thus the **containment relations alone**, with the time indices, determine every $x_r$ by subtracting successive means and inverting e. When $E_r<1$, the count is binary. Its ones have density $E_r$ and bounded gaps. For $b=3$ the summability hypothesis follows on every escape, as shown below.

Earlier work on the crossing at an upper approximation includes [Rotation](https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/law/ROTATION.md) and [Crossings](https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/sc/CROSSINGS.md). [High](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/HIGH.md) uses interval containment on multiple clocks. Here we keep the entire directed containment table, including the reversals. We give direct proofs.

## The order calculation

Represent each arc by a real interval in $[1,2)$ on dividing x and $x+1/b$ by the same power of two. Neither crosses the endpoint 2, by integrality. If $x<y$ the second interval has at most the width of the first. Use the scale of y. A meeting of the interiors is possible only if
$$
                  y=2^d x+v,\qquad d\ge1,\quad 0<bv<2^d .
$$
Indeed in that scale the first interval starts at an integer. The second starts at an odd integer, has length less than one and cannot start at the same place. For $d=0$ they are disjoint. As $bv+1\le2^d$, the second interval is contained in the first. Conversely any such representation gives containment, with d necessarily the difference in binary lengths. Equality $bv+1=2^d$ is exactly coincidence of the two right endpoints, which is equivalent to $U_bx=U_by$ since the right endpoints become the left endpoints of the images on rotation by $\gamma$. These equalities are excluded in C.

Write $L(x,y)=\lfloor\log_2(y/x)\rfloor$. If $x<y$, the ratio $(by+1)/(bx+1)$ is smaller than $y/x$. Its binary log crosses a whole number exactly in the strict containment case, and then crosses just once. Reversing x,y negates the difference because neither ratio is a power of two. Hence
$$
 C(x,y)= L(x,y)-L(U_bx,U_by)+a(x)-a(y).
$$
In particular along the same path this is
$$
 C(x_i,x_{i+q})=
    \lfloor q\gamma+E_{i,q}\rfloor-\lfloor q\gamma+E_{i+1,q}\rfloor .       \tag{2}
$$
Both floors have nonintegral arguments for distinct odd states at the two ends of each window.

On a cycle (2) telescopes to zero. If $\delta<1$ the windows take only two adjacent floor values at most, yielding the alternation and the upper-error test. When all arcs are disjoint their left and right endpoints have the same circular order. The right endpoints rotated by $\gamma$ are their successor left endpoints. Thus the successor is a cyclic shift in sorted order. The shift modulo p is $\sum a(x_i)\bmod p$, by summing the lifts $\log_2 x_i\mapsto\log_2 x_i+\gamma+e(x_i)$, which preserve order including across the last gap.

On the escape, $E_{i,q}\to0$ at fixed q, so eventually the floor is $\lfloor q\gamma\rfloor$. This proves the finite sum and (1) before averaging. To take the mean squeeze $E_{r,q}$ for all large q between $E_r-\epsilon$ and $E_r$. The fractional parts of $q\gamma$ are uniformly distributed, and the integral over $[0,1)$ of $\lfloor t+c\rfloor$ equals c. Any open interval strictly within $(1-E_r,1)$ is visited with bounded gaps when $0<E_r<1$, by compactness and density of each forward orbit of the irrational rotation.

## Why summability costs nothing for three

In a shortcut escape $T(2v)=v,\ T(2v+1)=3v+2$, all states are distinct. Count the states in $[2^k,2^{k+1})$ by looking k shortcut steps ahead. Their images are distinct too. At most $3^k 2^{-3k/5}$ of the inputs have more than $3k/5$ odd departures by weighting words by two to the number of odd departures. A given word fixes the input modulo $2^k$, by subtraction of the two affine paths. All remaining images are at most $2\cdot 3^{3k/5}+(3/2)^k$, by bounding every additive contribution at the maximal gain. Each bound is $O(\rho^k)$ with a fixed $\rho<2$. Dyadic summation gives $\sum 1/x_i<\infty$ also for the odd subsequence, hence the required result.

## What is missing

For $b=3$ the existence of a tail on which every lag has as many inclusions in each direction would contradict (1) on an escape. The proof does not furnish such a tail. Disjoint arcs still allow a transitive rotation on a finite set, and the record case by itself gives no lower bound on the number of inclusions.
