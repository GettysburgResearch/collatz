# Polynomial peaks from one-sided differences at distance two

**Proposed elementary criterion.** Write $S(x)=(3x+1)/2^{v_2(3x+1)}$ on positive odd integers. For this note require the height inequality of [HEIGHT](HEIGHT.md) on every edge $x\to y=S(x)$ with $x,y>1$:
$$
                 H(y)\le\frac{3y}{3x+1}H(x),\qquad H(x)>0.           \tag{1}
$$

The following statements are equivalent.

1. Every positive orbit reaches 1, and the maximum odd value on the orbit of $x$ is $O(x^\gamma)$ for some fixed $\gamma$.
2. Some $H$ satisfying (1) has
   $$
             \log H(x)-\log H(x+2)\le Cx^{-\beta}
   $$
   for some $\beta>0$, at all large odd $x$.
3. Some $H$ satisfying (1) has $H(x)=x+O(x^{1-\beta})$ for some $\beta>0$.

In (2) and (3) the same exponent works for either implication when $0<\beta<1$. Such an exponent gives $\gamma=1/\beta$ in (1) of the list. The list's first assertion can use the full shortcut orbit as well, since values between odd states are at most twice the preceding odd state. In the other direction we obtain some exponent, with a loss. The bound $\beta\le\log_3 2$ follows from HEIGHT.

There is also an exact qualitative criterion. **Ordinary Collatz alone is equivalent to the existence of an $H$ satisfying (1) with $H(x)/x\to1$.** A one-sided bound as in the second item with $Cx^{-\beta}$ replaced by a nonincreasing nonnegative $\omega(x)$ for which $\sum_{j\ge1}\omega(2^j)<\infty$ suffices. No converse with a prescribed modulus of continuity is asserted.

## The cost of reaching a high endpoint

For each odd $y>1$, let $G(y)$ be the supremum, allowing infinity, of
$$
            \sum_{i=0}^{n-1} h(x_i),\qquad
            h(s)=\log(1+1/(3s)),
$$
over all finite odd orbit segments $x_0,\ldots,x_n=y$ avoiding 1. Include the empty sum. This is the odd-endpoint version of the affine envelope in [ENVELOPE](../coordinator/ENVELOPE.md) and [LINEAR](../weights/LINEAR.md). At odd $y>1$ it equals the supremum over shortcut depths of the quantity $L_r(y)$ in LINEAR, since initial even steps have zero cost and the rest of the path groups into complete odd steps. This function satisfies
$$
                       G(Sx)\ge G(x)+h(x)
$$
on the indicated edges by appending one move. Thus if all values are finite, $H(y)=y\exp(-G(y))$ satisfies (1).

Conversely suppose $D(x)=\log(H(x)/x)$ tends to a finite limit, which we normalize to zero by multiplying $H$ by a constant. Then $D(Sx)\le D(x)-h(x)$. Every $y>1$ coprime to three has arbitrarily high odd predecessors $(2^a y-1)/3$, since one parity of the exponent gives integrality. Hence $D(y)\le0$ at all these $y$. In an arbitrary nonempty segment ending at $y$, we have $D(x_1)\le0$. Therefore
$$
          \sum_{i=1}^{n-1}h(x_i)\le -D(y).
$$
If $n\ge2$ then $x_1\le2x_0$ and $h(x_0)\le2h(x_1)$. If $n=1$ then $h(x_0)\le 2/(3y)$. Consequently $G(y)$ is finite everywhere and
$$
                    G(y)\le3|D(y)|+2/(3y).                          \tag{2}
$$
This includes odd multiples of three, which have only the empty incoming segment.

A nontrivial cycle would give $G=\infty$ on that cycle. A simple infinite trajectory would have $G(x_n)\ge h(x_0)>0$ at arbitrarily high $x_n$. Thus $G(y)\to0$ with all values finite implies convergence. A bound $G(y)=O(y^{-\beta})$ gives $y=O(x_0^{1/\beta})$ on every such segment by $h(x_0)\gg1/x_0$.

## Why the converse works

The only counting input needed is the uniform reciprocal estimate from the proof in [STAIRS](STAIRS.md). For clarity, on a simple finite shortcut trajectory, the number of states in $[2^j,2^{j+1})$ is at most
$$
     3^j 2^{-3j/5}+2\cdot 3^{3j/5}+(3/2)^j+j+1.
$$
There are at most the first term with more than $3j/5$ odd departures in their next $j$ steps. This follows by the bijection between residues and parity words and summing two to the odd count. The other $j$-step images are bounded by the next two terms by affine expansion, and distinct. Discard the last $j$ states if necessary. All exponential bases in this estimate are below two. Therefore for some absolute $\rho>0$ the reciprocal sum over the states at least $U$ is $O(U^{-\rho})$.

Assume every orbit reaches 1. The segments defining $G$ give simple shortcut trajectories, so $G$ is finite. For any fixed $U$ only finitely many $y$ admit a path visiting any odd $s\le U$, since there are finitely many such starts and each reaches 1. All paths to the remaining $y$ thus have cost $O(U^{-\rho})$ by the estimate, using just the odd states. This proves $G(y)\to0$. If in addition every peak is bounded by $Cs^\gamma$, every state $s$ on any such path is at least $(y/C)^{1/\gamma}$. This gives $G(y)=O(y^{-\rho/\gamma})$ and proves the third item in the list.

## Local differences

The third item implies the second directly. For the reverse implication use the comparison lemma of HEIGHT with $m=1$, for which the starting and ending residues are unrestricted. At $u=(x+1)/2$ its displacement is $D(x)+\log(2-1/u)$. Interchanging the endpoints in the comparison gives
$$
                 |D(x)-D(y)|\ll x^{-\beta}+y^{-\beta}
$$
for high odd $x,y$ and $0<\beta<1$. This gives a limit and convergence at the claimed rate. The same proof with the summable modulus gives a limit without assuming a power bound. After normalizing, (2) completes the argument. Thus local downward differences have a specific global consequence even if no upward difference bound or prior growth estimate is given.

This criterion is a reduction. No construction of such a height without assuming convergence has been found here.
