# Four terms over the integers and a binary restriction on persistent jumps

**Proposed elementary results.** This gives a different system from the negative first-visit expansion in [PR 238](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/TRANSFORM.md). All changes of variables below use addition and subtraction. The proofs use only the two ordinary affine rules. I do not know how to eliminate every nonzero solution.

## Local equations

Use $T(2j)=j$, $T(2j-1)=3j-1$ for $j\ge1$. Normalize an invariant label $f$ by $f(1)=0$ and extend it by $f(0)=0$. Write $o(j)$ for the odd part of a positive integer $j$. Set
$$
       q(n)=f(2n-1)-f(n-1).
$$
This measures a jump at consecutive integers since $f(2n-2)=f(n-1)$.

**Claim.** Over any abelian group, these labels are in bijection with the solutions of
$$
\begin{aligned}
 q(1)&=0,\\
 q(2r)&=q(3r) &&(r\ge1),\\
 q(4r+3)&=0 &&(r\ge0),\\
 q(4r+1)&=q(3r+1)+q((3v+1)/2)+q(v)-q((v+1)/2)
               &&(r\ge1,\ v=o(r)).
\end{aligned}                                                    \tag{1}
$$
All four indices on the last line are smaller than $4r+1$. The first, $3r+1$, is strictly more than twice the last two and at least twice the second.

*Proof.* Construct $f$ from arbitrary $q$ with $q(1)=0$ by the even rule and $f(2n-1)=f(n-1)+q(n)$. This is an invertible triangular change on the odd values. In particular for a binary expansion of $m$,
$$
          f(m)=\sum_{j:\,\mathrm{bit}_j(m)=1}
                       q(1+\lfloor m/2^{j+1}\rfloor).
$$
Let $D(n)=f(3n-1)-f(2n-1)$ measure the remaining defect. The following identities hold before imposing the odd rule.
$$
\begin{aligned}
 D(1)&=0,\\
 D(2r)-D(r)&=q(3r)-q(2r),\\
 D(4r+3)-D(r+1)&=-q(4r+3),\\
 D(4r+1)-D(v)&=q(3r+1)+q((3v+1)/2)+q(v)-q((v+1)/2)-q(4r+1).
\end{aligned}                                                    \tag{2}
$$
Indeed the even rule gives $f(12r+8)=f(3r+2)$, $f(4r+2)=f(2r+1)$ in the third line. For the last line,
$$
   D(4r+1)=q(3r+1)+f(3r)-f(r)-q(4r+1).
$$
The difference $f(3r)-f(r)$ equals $f(3v)-f(v)$. Insert the two intermediate labels $f((3v-1)/2)$ and $f(v-1)$, using $f((3v-1)/2)=D(v)+f(2v-1)$. This gives (2). All subtracted defects have smaller index, so induction proves the converse. The result holds for finite or infinite coefficient groups. In particular triviality over $\mathbb Z$ suffices for Collatz, since the indicator of missing 1 would be an integer label.

## Admissibility, one large child and exact signs

If $n=2^a b$ with $b$ odd, put $u=3^a b$. The value of $q$ is identical at every $2^{a-i}3^i b$, $0\le i\le a$, and vanishes unless $u\equiv1\pmod4$. To use just one representative, replace every factor of three by two in the index, obtaining a number prime to three. For the surviving $n>1$ prime to three set
$$
   r=(u-1)/4,\qquad p=3r+1.
$$
The correspondence from these $n$ to **all** $p>1$ equal to one modulo three is bijective. Indeed $u=(4p-1)/3$ recovers $n$ by replacing threes by twos. The other three entries in the equation for $q(n)$ are at most $p/2$, also after taking representatives.

For a $\{0,1\}$ label the relation is more constrained than its signed support graph suggests. If $q(n)=\sigma\in\{1,-1\}$ exactly one of
$$
                 q(p),\qquad b(v):=f(3v)-f(v)
$$
is $\sigma$ and the other is zero. They telescope through the single intermediate label $f(3r)$ between $f(r)$ and $f(6r+1)$. This follows from (2) with all defects zero. The second entry is the three-term sum in (1). When all three of its summands are nonzero their signs must alternate in the displayed order, since the sum telescopes through two more binary labels.

There is exact cancellation even among directed cycles in the support. For example, after removing inadmissible terms and normalizing indices, the $289$ and $217$ equations are
$$
    q(289)=q(217)+q(14)+q(4)-q(5),\qquad
    q(217)=q(41)-q(14).
$$
The two routes to $14$ cancel. This matters because $14$ reaches $289$ in the support graph by
$$
      14,16,61,46,52,88,56,142,80,152,385,289 .
$$
Thus descent of every path in the four-term graph is false. The equations also give $q(5)=q(4)$.

## Which finite determinant is being taken?

Use the matrix $M_N$ of (1) in indices $2\le n\le N$, written with $q(n)$ on the left and all other terms subtracted. Here terms above $N$ are discarded and no replacement of factors is performed before truncation. It is important that discarding those terms represents a particular boundary condition. Let
$$
         J_N(n)=1+\left\lfloor o(y)/2\right\rfloor,
    \qquad y=\begin{cases}
         3n-1 & 3n-1\le2N,\\
         \lfloor(3n-1)/2\rfloor & 3n-1>2N .
       \end{cases}
$$
Then $\det M_N$ equals either zero or one and is one exactly when every $2\le n\le N$ reaches 1 under $J_N$.

Indeed $q(j)=0$ above $N$ extends $f$ by $f(k)=f(\lfloor k/2\rfloor)$ for $k>2N$. At most one such extension step is needed for $3n-1$ with $n\le N$. In the coordinates $c(n)=f(2n-1)$ the negated defects are $c(n)-c(J_N(n))$. The map from $q$ to $c$ and the row subtraction map in (2) are both unit lower triangular. If every vertex reaches 1, order by first arrival to see determinant one. If another cycle occurs, its basin gives a kernel vector. More precisely, the nullity over every field counts the cycles away from 1. This test can detect an artificial cycle involving a discarded high index, so invertibility at every $N$ would be stronger than excluding ordinary cycles. The simultaneous singular values or an inverse bound would need a separate argument.

## Persistence on a binary interval

The tail restriction and the dimension bound here were obtained earlier by [PR 223, Dyadic addresses of a persistent unlike pair](https://github.com/GettysburgResearch/collatz/blob/f8602319553c29b7ed11d180369f7ef381fb0c5e/research/astra-nine-hour-resolution-20261128/wild/DYADIC_BOUNDARY_ADDRESSES.md). That proof even gives a strict improvement of the dimension and analyzes transport to the tripled address. Here is the short derivation from (1).

Suppose an invariant binary label has $f(n)\ne f(n+1)$. Write $L=f(n)$ and $R=f(n+1)$. There is exactly one choice $e\in\{0,1\}$ for which $2n+e$ and $2n+e+1$ carry $L,R$ in that order. This simply compares the midpoint $f(2n+1)$ with the two endpoints. Continue indefinitely, getting a binary ray of digits. The following restriction uses the odd rule.

**After the first occurrence of 10, all subsequent zeroes occur at the same parity of digit positions as the zero of this 10.** Following a digit zero immediately after a one leaves the left endpoint $m$ equal to two modulo four. For an exact check at every length, write $x=m+1$. Taking $j$ successive ones gives endpoints $2^j x-1$ and $2^j x$. Switching to zero at this point means
$$
        f(2^j x-1)=L,\qquad f(2^{j+1}x-1)=R,
$$
so $q(2^j x)\ne0$. Since $x\equiv3\pmod4$, the residue test requires $j$ odd. Then the new left endpoint is $2^{j+1}x-2\equiv2\pmod4$, as required. This last argument alone proves the restriction.

Consequently the real number coded by the digits has, up to a finite prefix and alignment, only the base-four digits 2 and 3, or is dyadic. The family of possible tails has Hausdorff dimension at most $1/2$ by covering to depth $k$ with $2^k$ intervals of length $4^{-k}$. At a digit away from the fixed parity there are further obstructions whenever the corresponding consecutive pair merges by its common low binary digits. The tail restriction by itself cannot exclude a jump. Even a binary label satisfying the rules only above a fixed cutoff induces these rays for jumps sufficiently far above that cutoff.
