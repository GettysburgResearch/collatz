# The exact asymptotic price of reproducing the test matrix

**PROPOSED.** This handles a stronger goal than the scalar rank profile of [the initial note](Collatz-Tate-rank-test.md). It works even with **one cell**. An arbitrary matrix approximating the global test can be dense and the field can have characteristic two. Nonetheless low-trit disclosure followed by majority is asymptotically optimal under the hypotheses below. The finite estimates use no analytic inputs. For the limiting function we use [PR #239, Distortion §§1,3][curve] with its stated hypotheses.

Let $n\ge2$, $U=(\mathbb Z/3^n)^\times$, $A=\mathbb Z/3^{n-1}$, $F:U\to\{0,1\}$. On the workspace indexed by $u\in U,r\in A$, put
$$
 D_z(u,r)=\mathbf1_{F(u)=F(u4^{rz})}
$$
on the diagonal. Allow any number of extra identical copies. Write $\rho$ for normalized rank. Let $E_h F$ be the conditional mean given the residue modulo $3^h$, and put
$$
  J_h=\mathbb E\min(E_h F,1-E_h F),\qquad 1\le h\le n .
$$

## 1. Simultaneous rounding

For every square matrix V there is **one** Boolean diagonal P such that
$$
           \rho(P-D)\le\rho(V-D)
        \quad\text{for every Boolean diagonal D of the same size}. \tag{1}
$$
In each row choose between the rows of $V$ and $I-V$ so that the chosen rows are linearly independent. This is possible by multilinearity of $\det(V+(I-V))=1$ in the rows. Set $P_{ii}=1$ for a row from V, zero otherwise. Where $P_{ii}\ne D_{ii}$, row i of $V-D$ is the selected row up to sign. These rows give the required rank. In particular arbitrary changes of basis inside the estimator cannot beat coordinatewise Bayes prediction under rank distance to such targets.

## 2. A lower bound from one cell

Use the separate-input model in [POSTERIOR §1](POSTERIOR.md), with independent uniform input symbols $a_i\in A$, $z=\sum a_i$. Define the full matrix distortion
$$
               e=\mathbb E_a\,\rho(T(a)-I\otimes D_z).
$$
Here I acts on all local memories. Only **one** cell need have a restricted list, and the other inputs can be revealed completely. Let $L$ be the number of types at this cell, $\xi$ its error. For direct sums with common-kernel perturbations use the original template count and $\xi=\eta$. Under [FLAGS §1](FLAGS.md) use the simple types including a null symbol if needed and the loss there. For every $1\le h\le n$,
$$
       \boxed{\qquad e\ \ge\ J_h-\sqrt{L/3^{h-1}}-\xi.\qquad}   \tag{2}
$$

Indeed the restriction to the selected cell's diagonal blocks gives a lower bound on rank distance, less at most $\xi$ for discarded or perturbed parts. The target is scalar on this cell and so survives conjugation. Use the sampled type $Y$ of that cell and reveal the other inputs. Call its input $X$ and the sum of the revealed inputs $c$. On each block the candidate matrix depends only on the type and revealed inputs, so (1) bounds its expected distortion below by the Boolean prediction error given these data and $u,r$. All other diagonal indices merely repeat this target. Missing mass can be filled by a free guess at cost at most $\xi$. Since $F(u)$ is known, we are predicting $F(u4^{r(X+c)})$.

Write $R=F-E_hF$. For independent posterior draws $X,X'$ given $Y$, the residual conditional mean has squared norm
$$
 \mathbb E_{Y,u,r}\big|\mathbb E_{X\mid Y} R(u4^{r(X+c)})\big|^2
     =\mathbb E_{Y,X,X',u,r}R(u)R(u4^{r(X'-X)})
     \le \Pr(X=X'\bmod 3^{h-1})\le L/3^{h-1}.                  \tag{3}
$$
After shifting the uniform $u$, multiplication by $4^{r(X'-X)}$ averages over a subgroup containing the entire reduction kernel at $h$ whenever $3^{h-1}\nmid X'-X$. This kills $R$ exactly. In the remaining case bound by one. The collision estimate follows by guessing a uniform quotient from one of L outputs as in [POSTERIOR (2)](POSTERIOR.md).

Replacing F by $E_h F$ inside the conditional mean therefore costs at most $\sqrt{L/3^{h-1}}$ for the 1-Lipschitz loss $\min(p,1-p)$. Concavity bounds the resulting risk below by $J_h$, using uniformity of the shifted address. This proves (2) without any restriction on the number of letters or the other memory dimensions. The argument works for arbitrary $c$ independent of $X$.

## 3. Matching upper bound and two endpoints

With $3^l$ types at every cell, $0\le l<n$, disclose $a_i\bmod 3^l$ by scalar indicator letters. The sum determines $u4^{rz}\bmod 3^{l+1}$. Report the majority prediction there for the shifted mark, then compare with $F(u)$. This gives
$$
                  \rho(T(a)-I\otimes D_z)=J_{l+1}               \tag{4}
$$
for **every** input. The uniformity follows by averaging over $u$ at each fixed $r,z$. This construction need not give the identity at zero. Section 4 handles that requirement.

For the landing test at $n=2k$ of the note (or any fixed Boolean landing mark), let $\log_3 L/n\to\theta\in(0,1)$ with vanishing error costs. Assume the pinned inputs in [Distortion][curve]. Then (2) with $h=\lceil\log_3 L+\sqrt n\rceil+1$ and (4) with $l=\lfloor\log_3 L\rfloor$ squeeze the optimum **mean**, and also the optimum **worst-case**, to
$$
                  J_0(\theta)=\mathbb E\min(P_\theta,1-P_\theta)
$$
in that source's notation for the Brownian conditional prediction. The subscript 0 here means zero fractional bits in that paper, unrelated to our finite depth h. We compare common list budgets, allowing the scalar construction as well as the looser lower-bound model. At $\theta=0$ the limit is $\min(p,1-p)$ and at $\theta=1$ it is zero, by the variance limits at the endpoints. These follow also by monotonicity and comparison with interior values.

In particular, under failure and those inputs, vanishing distortion requires essentially **all $2k$ trits** in the log list budget, even for one cell. The rank-only charged profile takes $k$ trits by direct disclosure. Conditioning on charged sums in the **mean** version changes the distortion by at most $3^{-k}$ since the sum is uniform. This is one reason to distinguish the original rank test from reproduction of a shared matrix.

## 4. Exact identity at zero

For actual direct sums with **no errors**, assume $T(a)=I$ whenever the input sum is zero and consider the supremum of the rank distance over charged sums. At any one cell two distinct symbols $x,y$ that both use a type $t$ must give the **identical identity block** on that type when the other inputs sum to $-y$. This forces an error on the share of type t at x. A bound on the number of types alone does not give a large overlap at one pair.

A useful special case is deterministic template selection (one type per symbol) with $d\ge2$. For $L<3^k$ let $l=\lfloor\log_3 L\rfloor$. Two symbols distinct modulo $3^{l+1}$ must select the same template. Choose the other inputs to cancel one of them. On the other input the test is still the identity, so the error is at least $G_{l+1}$ in [POSTERIOR](POSTERIOR.md). Revealing $l$ trits and reporting the exact matrix at a lifted sum attains that bound since $\rho(D_z-D_{z'})=g(z-z')$ by translating u. Thus in this case the finite optimum on charged sums with perfect identity at zero is exactly $G_{l+1}$. For randomized type selection the general lower bound (2) still applies, and [POSTERIOR](POSTERIOR.md) gives a separate many-cell bound.

[Replay](check_diagonal.py) checks rounding over all binary $3\times3$ matrices, and the finite posterior calculations at small depth. The gap between a scalar rank inequality and a rank-distance approximation is real. Nothing here constructs the weaker test at small list cost.

[curve]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/ranks/DISTORTION.md
