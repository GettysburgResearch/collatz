# One dyadic character on the positive trit edge

**PROPOSED.** The alternating sign of the ordinary endpoint gives a
signed test for *every* escaping start, including one with no asymptotic
growth rate. At exponent two its proof is elementary. At exponent one
the same sign gives a sum of primitive ternary Fourier modes with a
single logarithmic kernel. The finite identity and its leading error
in §3 are elementary. Section 4 uses the landing and predecessor inputs
of [Passage](../renewal/PASSAGE.md). The needed signed upper bound
remains **open**. Cycles are invisible to this criterion.

Use odd time as in [Mass](../dual/MASS.md). For an odd integer $y>0$ put
$$
 x_0=y,\quad a_j=v_2(3x_j+1),\quad x_{j+1}=(3x_j+1)/2^{a_j},
 \quad A_j=\sum_{i<j}a_i,\quad H_j=2^{A_j}x_j/3^j,\quad
 \rho_j=H_j^{-u}.
$$
Then $H_{j+1}/H_j=1+1/(3x_j)$. Use
$\gamma=\log_2 3$, $d=2-\gamma$, $D=d\ln 2$.
For real $u\ge1$ let
$$
 h_0(z;u)=1,\qquad
 h_{q+1}(z;u)=
  \sum_{\substack{a\ge1\\2^az\equiv1\bmod3}}
      (3/2^a)^u h_q((2^az-1)/3;u),\qquad
 P_q(u)=\sum_{z\ge1}(-1)^{z-1}h_q(z;u)z^{-u}.
$$
The table $h_q$ has period $3^q$ and total over one period
$\lambda_u^q$, where $\lambda_u=3^u/(2^u-1)$. At one the sum defining
$P_q$ uses the ordinary increasing order. It converges by the zero
mean over a double period of the signed numerator.

## 1. Exact change of variables

For $u>1$ and $q\ge1$,
$$
 \boxed{\quad P_q(u)=\sum_{y>0\ {\rm odd}}(2-a_{q-1})\rho_q.\quad}     \tag{1}
$$
The odd positive endpoint contributes $\rho_q$ once, by the inverse
formula of Mass. If even endpoints are also allowed, the last halving
count in an inverse word can be any $a=1,\ldots,a_{q-1}$. This gives
exactly the endpoints $2^b x_q$ for $0\le b<a_{q-1}$. All preceding
inverse steps from a positive endpoint give odd positive integers and
retain their exact counts. Each contribution after division by the
endpoint power is $\rho_q$, proving (1). Absolute convergence follows
from periodicity for fixed q and $u>1$.

Write
$$
 M_q=\sum_y\rho_q,\qquad
 \Psi_q=\sum_y\rho_q\log_2 x_q,\qquad
 M_\infty=\lim_q M_q .
$$
Here and below source sums use odd positive y. These quantities are
finite since $H_q\ge y$ and $x_q\le(3/2)^q(y+1)$. By [Edge §2](EDGE.md)
and dominated convergence,
$M_\infty=\sum_{y\ {\rm escaping}} H(y)^{-u}$ with $H(y)=\lim_q H_q(y)$.
Since
$$
 2-a_{q-1}=d+\log_2 x_q-\log_2 x_{q-1}-\log_2(H_q/H_{q-1}),
$$
we have
$$
 P_q(u)=dM_q+\Psi_q-\Psi_{q-1}
  +\sum_y(\rho_{q-1}-\rho_q)\log_2 x_{q-1}
  -\sum_y\rho_q\log_2(H_q/H_{q-1}).                              \tag{2}
$$
The last sum is at most $(M_{q-1}-M_q)/(u\ln2)$, by
$\ln r\le (r^u-1)/u$ for $r\ge1$. Therefore
$$
 \liminf_{N\to\infty}\frac1N\sum_{q=1}^N P_q(u)\ge dM_\infty.
$$
With no escape, $P_q(u)\le M_q\to0$ so the averages tend to zero.

There is a stronger conclusion on any escape. Its single term makes
$\Psi_n\to\infty$. Take arbitrarily late n with
$\Psi_n=\min_{j\ge n}\Psi_j$, which exist by this divergence. Then
$$
 \inf_{k\ge1}\frac1k\sum_{q=n+1}^{n+k}P_q(u)
      \ge dM_\infty-\frac{M_n-M_\infty}{u\ln2}.
                                                                    \tag{3}
$$
In particular an arbitrarily small positive limiting mass cannot be
hidden by isolated negative terms in (1).

## 2. The two exponents with no scale factor

Write $L=3^q$, $e(t)=\exp(2\pi i t)$ and
$$
 \phi_q(k;u)=\lambda_u^{-q}\sum_{z\bmod L}h_q(z;u)e(kz/L),
 \qquad K_u(t)=\sum_{z\ge1}(-1)^{z-1} e(zt)z^{-u}.
$$
At $u=1$, $K_1(t)=\log(1+e(t))$ in the principal branch for
$t\notin1/2+\mathbb Z$, by the power series and Abel's theorem.
All our sample fractions have odd denominator. The normalized tables
are consistent with reduction modulo $3^{q-1}$ by their recursion,
so $\phi_q(3k;u)=\phi_{q-1}(k;u)$. At $u=1$ and $u=2$,
$\lambda_u=3$. Finite Fourier inversion and subtraction now give
$$
 P_q(u)-P_{q-1}(u)=
    \sum_{\substack{k\bmod L\\3\nmid k}}\phi_q(k;u)K_u(-k/L).
                                                                    \tag{4}
$$
Thus the alternating test compares genuine new ternary modes with
one fixed kernel. In the spatial formulation, if $r_q$ is the
representative in $[1,L]$ of a sample from the probability table
$h_q(\cdot;u)/L$ at one of these two exponents, then
$$
 P_q(u)=L\,\mathbb E[(-1)^{r_q-1}r_q^{-u}]+O(L^{1-u}).
$$
This error follows by the alternating-series bound within each
residue. At two, (3) therefore demands a persistent excess of
positive odd over positive even reciprocal-square mass.

## 3. An elementary moving boundary at exponent one

Set $u=1$. Use the finite sums
$$
 L_q=\sum_{\substack{1\le z<2\cdot3^q\\z\ {\rm odd}}}h_q(z;1)/z,
 \qquad
 V_q=\sum_{\substack{1\le z<2\cdot3^q\\z\ {\rm odd}}}
                h_q(z;1)(\log_2 z)/z .
$$
We claim the quantitative identity
$$
 \boxed{\quad
    \sum_{q=1}^N P_q(1)=
        d\sum_{q=1}^N L_q+V_N-\tfrac12(\ln3)N^2+O(N^{3/2}).
 \quad}                                                         \tag{5}
$$

For $k=\lfloor\log_2 y\rfloor$ call y present at q if $A_q\ge k$.
Exactly the present sources occur in $L_q,V_q$ by [Trit (5)](../renewal/TRIT.md).
More generally $2^b x_q<2\cdot3^q$ iff $A_q-b\ge k$ for each
$0\le b<a_{q-1}$. For the forward implication use $H_q\ge y$.
For the reverse, if $2^b x_q$ were larger, subtract $2\cdot3^q$ and
take the same inverse steps with last count $a_{q-1}-b$. This gives
the positive source $y-2^{A_q-b+1}$, a contradiction. Equality is
impossible since $3\nmid x_q$ for $q\ge1$.

Let $B_q$ be the total $\rho_q$ of newly present sources
$A_{q-1}<k\le A_q$. Restricting $P_q(1)$ to $1\le z<2\cdot3^q$
costs $O(1)$ as in §2. Previously present sources contribute
$(2-a_{q-1})\rho_q$, whereas new ones contribute
$(1-A_q+k)\rho_q$. Subtracting $dL_q+V_q-V_{q-1}$ gives
$$
 \begin{split}
 P_q(1)-dL_q-V_q+V_{q-1}
  ={}&-\gamma q B_q
      +\sum_{\rm new}\rho_q(1-d+k-\log_2 H_q)\\
    &+\sum_{\rm old}(\rho_{q-1}-\rho_q)\log_2 x_{q-1}
      -\sum_{\rm old}\rho_q\log_2(H_q/H_{q-1})+O(1).
 \end{split}                                                     \tag{6}
$$

Here are the bounds needed to sum (6). At a fixed positive rank k,
the first k shortcut bits of the odd sources are uniform with first
bit one, by the parity bijection. Presence at q is the event that
the first k bits have at most q ones. In particular the sum of $1/y$
over sources present by N is $O(N)$, with $O(\exp(-cN))$ from
$k>4N$ by the binomial tail. Each new source occurs once. Since
$(1+\ln r)/r$ is bounded on $r\ge1$, its residual in the first line
of (6) is $O(1/y)$, summing to $O(N)$. Likewise the final sum over
old sources costs $O(N)$ by (2) and telescoping for each source.
For the penultimate sum, if $x_{q-1}\le N^2$ take $2\log_2 N$
outside and telescope, for $O(N\log N)$ total. Above $N^2$ use
$\rho_{q-1}-\rho_q\le\rho_{q-1}/(3x_{q-1})$ and
$\sum_{q\le N}L_{q-1}=O(N^2)$, for $O(\log N)$ total when $N\ge2$.

Finally
$$
                   \sum_{q=1}^N B_q=N\ln2+O(\sqrt N).             \tag{7}
$$
At first presence, replacing $\rho_q$ by $1/y$ costs $O(1)$ in
total. Indeed for all except $O(\exp(-ck))$ of a rank-k shell,
there are at least $k/8$ ones among its first $\lfloor k/2\rfloor$
bits for all large k. At any odd departure $i<q$ before first
presence, $A_i<k$. Either $A_i\le k/2$ and $x_i\ge2^{k/2}$, or
$i\ge k/8$ and $x_i\ge3^{k/8}$. Also $q\le k$. Thus $H_q/y$ differs
from one by $O(\exp(-c'k))$ on these good sources. The initial
source 1 was already present at zero. For the resulting harmonic
sum replace presence at N by $k\le2N$. On $1\le k\le4N$ the fraction
of disagreements is $O(\exp(-c(k-2N)^2/N))$ by the binomial tail,
and each shell has harmonic mass $(\ln2)/2+O(2^{-k})$. This proves
(7). Partial summation gives $\sum_{q\le N}qB_q=(\ln2)N^2/2+
O(N^{3/2})$. Equation (5) follows from (6) and $V_0=0$.

## 4. Which part of the signed Fourier sum would certify an escape?

With the same inputs as [Trit (4)](../renewal/TRIT.md), write
$\delta_C$ for the relative odd mean of the limiting weight $y/H(y)$
on escaping component C, zero off C. Let $\delta=\sum_C\delta_C$,
$Z_{C,i}$ a reference odd trajectory in C, and
$r_N(s)=\lfloor N(1-s/D)\rfloor$. Then
$$
 \boxed{\quad
 \frac1{N^2}\sum_{q=1}^N (N+1-q)
   \sum_{\substack{k\bmod3^q\\3\nmid k}}\!
      \phi_q(k;1)\log(1+e(-k/3^q))
   =\frac{dD}{4}\delta+
      \frac12\sum_C\delta_C\int_0^D
           \frac{\log_2 Z_{C,r_N(s)}}N\,ds+o(1).
 \quad}                                                         \tag{8}
$$
To verify, (4) converts the left side to $N^{-2}\sum_{q\le N}P_q(1)$
up to $O(1/N)$. In (5), [Trit (2)](../renewal/TRIT.md) gives
$N^{-2}\sum_{q\le N}L_q=(\ln3+D\delta)/4+o(1)$.
Apply Trit (4) to $V_N/N^2$ using the test $s/\ln2$ capped above
$\ln3+1$ in its argument. Its ordinary main term is
$(\ln3)^2/(4\ln2)$, which cancels the two remaining baseline
terms of (5). For each fixed C the cap is eventually irrelevant as
$Z_{C,i}+1\le(3/2)^i(Z_{C,0}+1)$. To discard the cap over all C
one may choose the **least odd member** for $Z_{C,0}$.
The component tail $\sum_{C:Z_{C,0}>Y}\delta_C$ is at most the
first-landing failure probability of [Passage (2)](../renewal/PASSAGE.md),
which is $O(Y^{-c})$ for some $c>0$. Hence
$\sum_C\delta_C\ln Z_{C,0}<\infty$, justifying the displayed sum.
Equivalently keep the capped test for arbitrary choices of representatives.

Both terms on the right are nonnegative, and the first is strictly
positive for even one escape under the predecessor-density input.
Thus an upper bound $o(1)$ on the left along any subsequence would
exclude all positive escapes. This bound has not been obtained.
The kernel at one is signed and logarithmic, with its singularity at
one half. Size estimates on isolated Fourier coefficients do not
supply the cancellation in (8).

[check_balance.py](check_balance.py) checks the tagged inverse sums,
the moving boundary and the primitive-mode identity at both exponents.
