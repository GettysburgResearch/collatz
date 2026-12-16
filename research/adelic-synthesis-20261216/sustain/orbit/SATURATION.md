# Algebraic separation of real tails at distinct times

**Proposed theorem using the classical Subspace Theorem.** The main
application assumes that the limit of the real orbit series is algebraic.
That is an extra hypothesis. The result gives a restriction on this
branch and uses no claim from the December preprints. All logarithms are
natural. It concerns one fixed positive ordinary escape.

Use the odd dates and notation of [Forest](FOREST.md), with
$$
 q_i=2^{T_i}/3^i,\qquad z_i=q_i x_i=x_0+\frac13\sum_{k<i}q_k,
 \qquad
 \xi=\lim z_i,\qquad
 \theta_i=\frac{\xi-z_i}{q_i}=\frac13\sum_{k\ge i}\frac{q_k}{q_i}.
$$
Finiteness of $\xi$ follows from summable reciprocals as in Forest §4.
Since $a_i\ge1$, we have $\theta_i\ge1$. For comparison the integer
and real recurrences read
$$
 2^{a_i}x_{i+1}=3x_i+1,\qquad
 2^{a_i}\theta_{i+1}=3\theta_i-1 .
$$

## 1. Statement

Assume $\xi$ is algebraic. Take any fixed number $r$ of dates
$i_j=i_j(N)$, with $N\to\infty$, for which
$$
 \frac{i_j}{N}\to t_j>0,\qquad
 \frac{\log x_{i_j}}{N}\to\mu_j>0,\qquad
 \log\theta_{i_j}=o(N).                                          \tag{1}
$$
If the $t_j$ are distinct, then for every nonzero polynomial
$H\in\overline{\mathbb Q}[X_1,\dots,X_r]$,
$$
 \boxed{\qquad
      \log |H(\theta_{i_1},\dots,\theta_{i_r})|=o(N).
 \qquad}                                                       \tag{2}
$$
In particular the value is eventually nonzero. Also every fixed nonzero
polynomial in the $z_{i_j}$ with algebraic coefficients is eventually
nonzero. This second conclusion still holds if **one** $t$ is repeated
twice, with distinct dates, and all remaining $t_j$ are distinct from
each other and from that $t$.

A main case of (1) is a positive limiting log speed
$$
                        \log x_i/i\to c>0.                    \tag{3}
$$
Then $q_i=\exp(-ci+o(i))$ and $\log\theta_i=o(i)$ by summing a
geometric majorant for the numerator of $\theta_i$. All positive
scaled times are allowed, including $N,2N,3N,\ldots$. More generally,
if $c=\liminf \log x_i/i>0$, each sequence of dates approaching this
lower speed satisfies the tail bound as well.

A consequence of (2) for (3) is that the maximum length of a block of
the odd exponents $a_i$ occurring at two distinct starts with both
occurrences in $[0,N)$ is $o(N)$. Even when the two starts are close,
overlaps are allowed. A version with edits is given in §5.

## 2. A simultaneous equality case

The argument uses the following [form of the Subspace Theorem][S]
for $S=\{2,3,\infty\}$. Given independent linear forms at each place
with algebraic coefficients and any $\epsilon>0$, integer vectors $u$
in dimension $d\ge2$ satisfying
$$
           \prod_{v\in S}\prod_{j\le d}|L_{v,j}(u)|_v
                              <\|u\|_\infty^{-\epsilon}
$$
lie in a finite union of proper subspaces. Here we only use rational
coefficients at the finite places. Clearing a common power of 3 in the
denominators leaves the product unchanged. In dimension one the product
formula gives the corresponding obstruction to exponential smallness.

For a general vector $v=v(N)\in\mathbb Z[1/3]^k$, suppose there are
weights $w_a,\lambda_a>0$, $\mu_a\ge0$ and fixed real algebraic $b_a$
such that
$$
\begin{aligned}
 \log |v_a|_3&=w_aN+o(N),&
 \log |v_a|_2&=-\lambda_a N+o(N),\\
 \log |v_a-b_a|&=-\mu_a N+o(N),&
                       w_a&=\lambda_a+\mu_a .                  \tag{4}
\end{aligned}
$$
Both $z_{i_j}$ and $q_{i_j}$ satisfy these hypotheses under (1).
In either case $w_j=t_j\log3$, $\lambda_j=w_j-\mu_j\ge t_j\log2$.
The centers are $b_j=\xi$ for the former and $b_j=0$ for the latter.
Indeed $x_i$ is prime to 6 for $i>0$ and $z_i$ is bounded above and
away from zero.

Pass to a subsequence on which each polynomial with algebraic
coefficients either vanishes eventually or is eventually nonzero.
This uses a diagonal extraction on a countable list. Let $I$ denote
the ideal of eventually vanishing polynomials over
$\overline{\mathbb Q}$. Use increasing $w$-weight as a monomial order,
breaking ties by lexicographic order. Every exponent has finitely many
predecessors. Call a monomial standard if it is independent modulo $I$
of its predecessors. These monomials form a basis, closed downwards
under divisibility, since multiplying a dependence preserves its leading
term. For any finite initial list $B$ of standard exponents, the two
lists
$$
              X^a,\qquad (X-b)^a,\qquad a\in B
$$
give two bases of the same space modulo $I$, by triangular translation.

On the rational vectors $u=(v^a)_{a\in B}$ use the first list at
2 and 3 and the second at infinity. The log of the product in the
Subspace Theorem is $o(N)$ by (4). Multiplication by $3^{O_B(N)}$
clears denominators and gives integer vectors of norm $\exp(O_B(N))$.
Consequently **no replacement by another fixed basis at one place can
lower the log product by $\delta N$ along a subsequence**, for any fixed
$\delta>0$. Otherwise the Subspace Theorem forces a fixed dependence
on a further infinite subsequence, contrary to the choice of $I$.
The argument applies to arbitrary fixed changes of basis with the
indicated coefficient fields. In particular expansion coefficients
at 2 can be taken rational, since a unique dependence expressing a
monomial in terms of earlier standard monomials at rational vectors is
fixed by all automorphisms of $\overline{\mathbb Q}/\mathbb Q$.

## 3. The ideal is homogeneous and has translation symmetries

For each minimal nonstandard monomial $X^m$ under divisibility write
its unique relation
$$
               F=X^m-\sum_{a\in B} d_a X^a\in I,
$$
where $B$ consists of the standard predecessors of $m$. Such relations
generate $I$ by reduction of leading terms. Every proper divisor of
$X^m$ is standard. Hence on substituting $X=Y+b$ one obtains
$$
              F(Y+b)=Y^m-\sum_{a\in B} e_a Y^a
$$
with no further reductions. At 2 replace $X^a$ by $X^m$ if $d_a\ne0$.
At infinity replace $(X-b)^a$ by $(X-b)^m$ if $e_a\ne0$.
The comparison in §2 requires
$$
 d_a\ne0\ \Rightarrow\ \lambda\cdot m\le\lambda\cdot a,
 \qquad
 e_a\ne0\ \Rightarrow\ \mu\cdot m\le\mu\cdot a.                 \tag{5}
$$
For any maximal exponent $a$ of the support of $d$ under divisibility,
$X^a$ cannot divide $X^m$ by the first inequality and positivity of
$\lambda$. Thus $e_a=d_a$ for that exponent. By $w=\lambda+\mu$ and
$w\cdot a\le w\cdot m$, both inequalities in (5) are equalities
there. No nonmaximal exponent of the support can now exist, by the
first inequality. Thus $F$ is homogeneous for each of $w,\lambda,\mu$.

Translation can only lower $\mu$-weight. The second inequality in (5)
implies that $F(Y+b)$ consists solely of its terms of the original
$\mu$-weight. Those terms equal $F(Y+b^0)$ where $b^0$ retains just
the components with $\mu_a=0$. Therefore $F$ is invariant under
translation by $b-b^0$. Polynomiality gives invariance under every
scalar multiple, hence
$$
        \sum_{a:\mu_a>0} b_a\partial_{X_a}F=0.
$$
The terms split by their pair of weights $(w,\lambda)$, so the
identity holds separately for each group of variables with the same
$(w_a,\lambda_a)$.

## 4. Deductions for the orbit

Apply this argument to the joint variables $(z_{i_j},q_{i_j})$ with
distinct $t_j$. In each group there is exactly one variable with
nonzero center. Every generating relation in §3 is therefore independent
of all $z$ variables. Relations among the $q$ variables are allowed.
It follows immediately that no nonzero polynomial solely in the
$z$ variables vanishes. To see the extension to one repeated pair,
apply the argument just to the $z$ variables. Each generator can
depend at most on the **difference** of the two repeated coordinates,
by translation invariance. The difference tends to zero and is
nonzero at every tuple by strict monotonicity. Thus no such generator
exists. An initial infinite family of vanishing tuples could have
been preserved throughout extraction, proving eventual nonvanishing.

For (2), write $Z,Q$ for the two groups of variables. Choose $D_j$ at
least the degree of $H$ in $X_j$ and set
$$
 A(Z,Q)=Q^D H\left(\left(\frac{\xi-Z_j}{Q_j}\right)_{j=1}^r\right).
$$
This is nonzero modulo $I$. In the variables $Z-\xi$ its distinct
monomials have coefficients that are nonzero constants times monomials
in $Q$. None vanish modulo the relations in $Q$. Each term has
$\mu$-weight $M=\sum_j D_j\mu_j$, with both kinds of variables given
the same respective weights. Reducing the $Q$ factors to standard
monomials preserves that weight by §3. Since all minimal nonstandard
monomials involve only $Q$, the resulting expression is a nonempty
linear combination of translated standard monomials of weight $M$.
Take $B$ large enough to include them all. If
$|H(\theta_{i_1},\dots,\theta_{i_r})|<\exp(-\delta N)$, then
$|A(z,q)|\le\exp(-(M+\delta)N+o(N))$. Replacing one translated
standard monomial with nonzero coefficient by $A$ at infinity
contradicts §2 along any such infinite subsequence. This proves the
lower bound in (2), and (1) gives the upper bound.

## 5. Repeated blocks, including a bounded number of edits

Under the algebraicity hypothesis and (3), for every $\varepsilon>0$,
two equal-length blocks of exponents inside $[0,N)$ at distinct starts
and of length at least $\varepsilon N$ must have Hamming distance
tending to infinity, uniformly as $N\to\infty$. A bounded number of
insertions and deletions is also impossible when the matching pieces
include a linear length piece at **distinct** dates. Deleting the
single nonoverlapping endpoint of a one-date shift is an example where
that proviso matters.

Indeed bounded Hamming distance leaves an exact common contiguous piece
of length $\gg N$ at the same nonzero displacement. A common piece at
displacement $o(N)$ gives a periodic interval and hence two common
pieces with displacement $\gg N$, by taking a multiple of the
displacement between one quarter and one half the original length.
After discarding a fixed fraction of the beginning and passing to a
subsequence we may assume the starts $i<j$ have distinct positive
scaled limits, and the common length $L$ satisfies $L/N\to h>0$.
Iteration of the real recurrence gives
$$
       \theta_i-\theta_j
          =\frac{q_{i+L}}{q_i}(\theta_{i+L}-\theta_{j+L}).
$$
The right side is $O(\exp(-chN+o(N)))$ by (3), contradicting (2).
The same argument works directly on any common piece with (1) at its
starts, subexponential terminal tails and exponentially decreasing
relative $q$ along the piece.

This does not exclude ordinary escape. Random-looking words without
macroscopic repetitions are consistent with this obstruction. Both the
positive speed and the algebraicity assumptions in the block conclusion
matter to the proof.

[S]: https://www.numdam.org/item/AST_2008__317__1_0.pdf#page=7
