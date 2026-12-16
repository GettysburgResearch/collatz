# One positive, decreasing scalar detects every escape

**PROPOSED full-sum variant of a prior criterion.** [Weaver 176 §5.1](https://rstation.ai/problems/collatz/papers/176) already gives the reciprocal-square limit using one representative per trit class. See [prior work](PRIOR.md). The limiting law in [Law](LAW.md) contains a second test. At each trit depth take its density relative to the uniform measure and integrate it against the reciprocal squares of the **positive odd integers**. The result decreases with depth. Its limit is exactly the total reciprocal-square mass of corrected heights of escaping odd launches. This turns the zero-frequency estimate into a precise assertion of uniform integrability. Whether the limit vanishes is OPEN.

## 1. A stationary measure independent of the launches

For $u>1$ put $r=2^{-u}$, $p=1-r$, $\lambda_u=3^u/(2^u-1)$. Write $F_a(z)=(3z+1)/2^a$ for $a\ge1$. The probability measure $\sigma_u$ on $\mathbb Z_3$ satisfying
$$
 \sigma_u=\sum_{a\ge1}p r^{a-1}(F_a)_*\sigma_u
$$
exists uniquely by successive independent contractions. At $u=2$ this is the very $\sigma$ of Law, grouping each one with the zeros that follow it in forward time. Write
$$
 h_q(z;u)=\lambda_u^q\sigma_u(z+3^q\mathbb Z_3),\qquad h_0=1 .
$$
In particular $h_q(\cdot;2)$ is a probability density relative to the uniform depth-$q$ law. For any $z\in\mathbb Z_3$,
$$
 h_{q+1}(z;u)=
 \sum_{\substack{a\ge1\\2^a z\equiv1\bmod3}}
 (3/2^a)^u h_q((2^a z-1)/3;u).                                 \tag{1}
$$
For $q\ge1$ the finite periodic functions are computable without infinite summation. The summands apart from $2^{-au}$ repeat when a increases by $2\cdot 3^q$, so one geometric series suffices for each valid residue. At $u=2$ all values are rational.

## 2. The positive odd sampling identity

Use the next-odd map $S(y)=(3y+1)/2^{v_2(3y+1)}$. For positive odd $y$ write $x_j=S^j y$, $T_j=\sum_{i<j}v_2(3x_i+1)$,
$$
 g_j=3^j2^{-T_j},\qquad H_j(y)=x_j/g_j
     =y+\frac13\sum_{i<j}g_i^{-1}.
$$
For positive odd $z$ an inverse step in (1) produces a positive odd integer, and its exact halving count is a since the endpoint is odd. Each odd launch has just **one** endpoint after $q$ odd steps. Thus
$$
 h_q(z;u)=\sum_{\substack{y>0\ {\rm odd}\\ S^q y=z}} g_q(y)^u,
\qquad
 \boxed{\quad M_q(u):=\sum_{z>0\ {\rm odd}}\frac{h_q(z;u)}{z^u}
       =\sum_{y>0\ {\rm odd}} H_q(y)^{-u} .\quad}                \tag{2}
$$
All sums converge by comparison on the right with $(1-2^{-u})\zeta(u)$. Changing variables by one step at the endpoint gives the exact loss
$$
 M_q(u)-M_{q+1}(u)
 =\sum_{z>0\ {\rm odd}}h_q(z;u)
               \big(z^{-u}-(z+1/3)^{-u}\big)>0.                 \tag{3}
$$
The expression in parentheses is comparable to $z^{-u-1}$ with constants depending on u. In particular
$$
 \sum_{q\ge0}\sum_{z>0\ {\rm odd}}h_q(z;u)z^{-u-1}<\infty .
$$
For every fixed positive odd integer $z$, $h_q(z;u)\to0$ and the series over q converges. At two the density martingale thus vanishes pointwise at every such integer, a stronger statement on this countable set than Haar almost-everywhere vanishing.

## 3. What can survive

The initial-height sum in (2) has a summable majorant independent of q. By [Edge §2](../rigid/EDGE.md), $H_q(y)$ tends to a finite limit $H(y)$ on escape and diverges on every eventually periodic path. Hence
$$
 \boxed{\quad \lim_q M_q(u)
    =\sum_{y>0\ {\rm odd,\ escaping}} H(y)^{-u}. \quad}          \tag{4}
$$
At any one $u>1$, no positive escape is equivalent to $M_q(u)\to0$. At $u=2$ let $\rho$ be the probability on positive odd $z$ proportional to $1/z^2$. By (3) this is equivalently **uniform integrability** of $h_q(\cdot;2)$ under $\rho$. It is also equivalent to any subsequential limit zero, since the sequence of masses is decreasing. Every integer test individually tends to zero unconditionally. Only mass moving to larger positive integers can remain.

For any fixed odd launch, its individual term on an escape puts asymptotically positive mass at one moving odd endpoint. Consequently if $M_q(u)$ has a positive limit then
$$
 \liminf_q\max_{z>0\ {\rm odd}}\frac{h_q(z;u)}{z^u}>0 .
$$
For fixed q the maximum exists by summability. The converse is immediate from (2). A counterexample would therefore have an atom of mass bounded below at **every sufficiently late depth**, even if its escape were arbitrarily slow.

## 4. The finite trit edge

Write $L=3^q$ and let $b_q(z)$ be the unique odd representative of $z\bmod L$ in $[1,2L)$. For $Z$ of law $\sigma_u$,
$$
 M_q(u) = \lambda_u^q\, \mathbb E[b_q(Z)^{-u}]
                    + O_u((2^u-1)^{-q}).
$$
Indeed the other positive odd representatives are $b_q+2jL$, $j\ge1$. The decay of the error requires $u>1$. In particular, at $u=2$ absence of escape is equivalent to
$$
                  \mathbb E[b_q(Z)^{-2}]=o(3^{-q}).
$$
For uniform ternary digits this expectation has order $3^{-q}$. Replacing the singular law by uniform digits loses precisely the improvement that is needed. Even the unconditional $O(3^{-q})$ from (2) is insufficient.

This is a statement about escape only. Any positive cycle, including a nontrivial one, loses mass at every lap in (3).
