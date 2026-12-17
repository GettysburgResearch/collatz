# Critical negative moment on a simple trajectory

**P3, PROPOSED written proof.** Use the shortcut T, $\rho=\log2/\log3$ and $H=h_2(\rho)$ in [Floor](FLOOR.md). On any finite segment of distinct positive states, uniformly in the segment and $Y\ge2$,
$$
                 \#\{i:x_i\le Y\}\ll Y^H(1+\log Y)^{-3/2}.        \tag{1}
$$
In particular $\sum_i x_i^{-H}$ is absolutely bounded. This also holds for an entire escape or one period. The elementary estimate sharpens the simple-path bound used in [Center §4](../nine/CENTER.md).

## Curved ballot estimate

Let $W_j$ be the walk with independent Bernoulli increments of parameter $\rho$ centered by subtracting $\rho$, or the walk with the negatives of these centered increments. For fixed $b>0$ and $a\ge0$,
$$
     \Pr(W_j\ge-a-b\log(1+j),\ 1\le j\le n)\ll_b(1+a)n^{-1/2}.
$$
Suppose $a\le\sqrt n$. Stop on crossing the lower boundary, reaching $\sqrt n$, or at n, whichever comes first. By [Floor §2](FLOOR.md) with the worst constant boundary through time j, the stopping time satisfies $\Pr(\tau>j)\ll (1+a+b\log(1+j))/\sqrt j$ for $j\ge1$. Hence
$$
   \mathbb E\log(1+\tau)\le\sum_{j=0}^{n-1}\Pr(\tau>j)/(1+j)\ll_b1+a.
$$
This bounds the expected negative part of $W_\tau$ by $O_b(1+a)$ and the positive part has the same expectation. Hitting the upper barrier thus costs $O_b((1+a)/\sqrt n)$. Also $|W_\tau|\ll_b\sqrt n$, so $\mathbb E\tau=\mathbb E W_\tau^2/(\rho(1-\rho))\ll_b(1+a)\sqrt n$. This bounds the probability of reaching time n and proves the claim.

Consequently the number of length-k strings with centered heights
$$
    W_j\ge-a-b\log(1+\min(j,k-j))\quad (0\le j\le k)
$$
is $O_{a,b}(2^{Hk}k^{-3/2})$. Fix final centered height $v\ge-a$. On the outer thirds use the survival bound forward with intercept a and in reverse with negated increments and intercept $a+v$. The middle sum is prescribed, costing $O(k^{-1/2})$. Divide by the individual string probability $2^{-Hk}(\rho/(1-\rho))^v$ and sum over v spaced by one.

## Charging low visits to smaller scales

Let $M(Y)$ denote the count in (1). For large Y put $k=\lfloor\log_2 Y\rfloor$ and discard the last k indices. Fix a large constant D. Call an index i with $x_i\le Y$ exceptional if for any $0\le j\le k$,
$$
     x_{i+j}<Y_j:=Y/\big(D(1+\min(j,k-j))^3\big).
$$
At each j this costs at most $M(Y_j)$ since shifting the index is injective. For a nonexceptional i and $j\le k$,
$$
 x_{i+j}=x_i 3^{Q_j(x_i)-\rho j}
       \prod_{r<j:\ x_{i+r}\ {\rm odd}}\left(1+\frac1{3x_{i+r}}\right)
        \le 2Y\,3^{Q_j(x_i)-\rho j}
$$
since the log of the product is at most $Dk(1+k)^3/(3Y)$. Thus the curved estimate applies with $a=\log_3(2D)$ and $b=3/\log3$. Distinct states and the parity bijection give at most two starts per string. Therefore
$$
 M(Y)\le k+O_D(Y^H k^{-3/2})+\sum_{j=0}^k M(Y_j).
$$
For all large Y, $\log Y_j\ge(\log Y)/2$. Choose D first so that
$2^{5/2}D^{-H}\sum_{s\ge1}s^{-3H}<1/2$. The sum of the majorants at $Y_j$ then costs at most half the majorant at Y. Induction on dyadic scales proves (1), enlarging the constant at bounded Y using $M(Y)\le Y$.

## The real and ternary diagonal

Using [Diagonal (7)](../nine/DIAGONAL.md) with its inputs, the nonperiodic integer fibres satisfy
$$
    \sum_{Y\le y<2Y,\ y\ {\rm nonperiodic}}
               \frac{\mathcal F^y(\mathbb R)}{y}
                  \ll Y^H(1+\log Y)^{-3/2},\qquad
    \sum_{y\ {\rm nonperiodic}}\frac{\mathcal F^y(\mathbb R)}{y^{1+H}}<\infty .
$$
Indeed write $d_y$ for the density of starts ever hitting y. The cited formula and support give $\mathcal F^y(\mathbb R)/y\le\nu d_y$. Sum over the finite octave, interchange with the finite average over starts and apply (1) before taking the limit. A cyclic trajectory cannot see a nonperiodic state after a repeat. The last assertion follows by dyadic summation.

On an escape starting at a unit prime to three, all later $d_y$ are bounded below by the positive density visiting this start, using the [arrival estimate](../nine/TRANSFER.md). The uniform relative gap in Diagonal then gives a positive lower bound for $\mathcal F^y(\mathbb R)/y$ along the ray. Thus the estimate still allows a single escaping path. Escape exclusion remains open.

