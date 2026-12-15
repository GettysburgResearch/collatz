# Cancellations synchronized by odd and even time

**Proposed written theorem.** Put independent variables O and E on the binary elimination of [LEADING](LEADING.md). An edge uses $O^i$ for i multiplications by $3/2$, and $E^j$ for total elimination grade j. Sum the resulting path coefficients over $\mathbf F_2$, keeping both exponents. This gives an exact cancellation after the physical convergence time, up to a logarithmic allowance for smaller inputs. It applies also on setting $O=E$, or on keeping only E. The inverse formula below shows why the unweighted number of binary iterations in [DETOUR](../coordinator/DETOUR.md) and [MASKED](../coordinator/MASKED.md) can be misleading.

The synchronization uses a weighted version of [PR 238, TRANSFORM](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/TRANSFORM.md) and an identity for arbitrary defects as in [FILTERED](FILTERED.md). It does not require simple paths, estimates for parity statistics or trit cancellation.

## 1. A finite-prefix equivalence

Write $T(2n)=n,\ T(2n+1)=3n+2$ and let $Q_i(s),B_i(s)$ count the odd and even departures in the first i steps from s. Let $\mathcal B$ consist of positive even integers prime to three and $\mathcal B_*=\mathcal B\setminus\{2\}$. Use $P_j$ for the positive integers first hitting one under
$$
       S_-(m)=\begin{cases}
            m/2 & m\ \text{even},\\
            (3m-1)/2 & m\ \text{odd}
         \end{cases}
$$
with exactly j even departures. Then $P_0=\{1\}$, $m\le2^j$ on $P_j$, by reversing the steps.

For arbitrary coordinates $h_y$ on $\mathcal B$, extend to all positive indices. Set $h_n=0$ at odd indices prime to three and use
$$
       h_n=\sum_{\substack{j\ge1,\ m\in P_j,\ d\ge2\\
                           2^j d-m+1=n}} E^j h_d
                   \qquad(3\mid n).                                 \tag{1}
$$
Here $d=\lceil n/2^j\rceil<n$. For $x=2^a b\in\mathcal B$ with b odd put
$$
        (Kh)_x=\sum_{i=1}^a O^i h_{(3/2)^i x},\qquad D_x=h_x+(Kh)_x .
$$
Thus K is a row-finite matrix of polynomials. Its row at 2 consists of $OE$ in column 2. Restrict K to $\mathcal B_*$ by deleting row and column 2, calling the result $K_*$. Define
$$
                 \boxed{ J=(I+K_*)^{-1}=\sum_{p\ge0} K_*^p . }         \tag{2}
$$
Each step in a contributing path has both exponents positive. This sum makes sense by E degree, and at every bounded E degree each row has finite support and finite O degree.

**Theorem.** At every finite Y the following are equivalent.

1. Every $r-1$ with $r\in\mathcal B_*$, $r\le Y$, reaches 1.
2. Every row $J_y$ with $y\le Y$ is a finite polynomial row, having only finitely many nonzero coefficients in all degrees and columns together.
3. The same polynomiality holds upon setting $O=E$.
4. The same polynomiality holds upon setting $O=1$.

For a start s reaching one let $L(s)$ be the first such time and $B(s)=B_{L(s)}(s)$. Under condition 1 put
$$
  H(y)=\max_{\substack{r\in\mathcal B_*\\r\le y}}
        \left(B(r-1)+\left\lfloor\log_2\frac{y-1}{r-1}\right\rfloor\right).
$$
If column d of $J_y$ has a nonzero coefficient at $O^g E^h$, then
$$
   \boxed{\qquad 2^h(d-1)\le 2^{H(y)},\qquad
            g+h\le\max_{r\le y}
            \left(L(r-1)+\left\lfloor\log_2\frac{y-1}{r-1}
                                      \right\rfloor\right).\qquad}   \tag{3}
$$
The maximum has the same restriction on r. In particular all paths together at fixed E degree $h\ge H(y)-1$ cancel, including after summing their different O degrees.

This is an equivalence for every prefix, without deleting intermediate terms below y. The only deleted index is 2. Taking all Y gives the ordinary Collatz conjecture: if those starts all reach 1, every odd s with $3\mid s+1$ is the image of the smaller odd number $2(s+1)/3-1$, and even starts immediately decrease.

## 2. The exact inverse formula

Work with formal power series in E with coefficients Laurent polynomials in O over $\mathbf F_2$. Only the auxiliary changes of coordinates need negative powers of O. Write
$$
       \mathcal R_E(H)=\sum_{j\ge0}\sum_{m\in P_j}
                              E^j X^{-m}H(X^{2^j})
$$
on series starting in X degree at least two. Substitution acts on X only. Put
$$
 \begin{split}
        H(X)&=\sum h_n X^n,\qquad
        g_s=\sum_{\ell=0}^{v_3(s)} O^{-1-\ell}h_{2s(2/3)^\ell},
                    \qquad G(X)=\sum_{s\ge1} g_s X^s,\\
        F(X)&=\mathcal R_E(G(X^2))=\sum_{s\ge1} f(s)X^s,\qquad
        U(X)=H(X)+O G(X^2)+G(X^3).
 \end{split}
$$
At even n the coefficient $U_n$ vanishes by telescoping, and it vanishes at odd n prime to three. At $n=3^a b$ odd with $a\ge1$ and $3\nmid b$,
$$
                            U_n=O^{-a}D_{2^a b}.                       \tag{4}
$$
Indeed multiplying by $O^a$ gives all the terms from $h_{2^a b}$ through $O^a h_{3^a b}$ with the indicated powers.

Every even m in the negative tree is twice an entry one grade lower. Hence $f(2s)=E f(s)$. Also for each positive odd s, with $n=Ts+1=3(s+1)/2$, we have
$$
 \begin{split}
       f(s)+O f(Ts)&= W_s D,\\
       W_s D&=\sum_{\substack{j\ge0,\ m\in P_j,\ t\ge2\\
                   2^j t-m+1=n\\ t\ {\rm odd},\ 3\mid t}}
                    E^j O^{-a}D_{(2/3)^a t},\qquad a=v_3(t).
 \end{split}                                                         \tag{5}
$$
To see this, the coefficient at $X^{n-1}$ in $\mathcal R_E(H)$ is zero by (1). The term from $O G(X^2)$ gives $O f(Ts)$. In $\mathcal R_E(G(X^3))$ the relevant m satisfy $m\equiv1\bmod3$. The map $m\mapsto(2m+1)/3$ takes these bijectively to the odd members of the same grade, including the loop at 1. Thus this term gives $f(s)$, with exactly the same E powers. Apply (4) to $\mathcal R_E(U)$ to get (5).

Now set $D_2=0$, hence $h_2=0$. In every $W_s$ delete the term at 2. In particular $W_1=0$. On $\mathcal B_*$ form the matrix M by
$$
                           (Mh)_y=O f(y-1).
$$
Its leading term is $O g_{y/2}=h_y$. Every additional term uses some $j\ge1$, an odd $m\in P_j$ and an even $t=\lceil y/2^j\rceil$ with $2^j t-m+1=y$, before applying $O g_{t/2}$ and (1). Thus M is unit lower triangular. The following budget applies to each monomial $E^u O^{-\ell}$ at column r of M and also of $M^{-1}$:
$$
                u,\ell\ge0,\qquad
                r-1\le 2^{-u}(2/3)^\ell (y-1).                      \tag{6}
$$
Indeed a ceiling division by $2^j$ multiplies the shifted bound by $2^{-j}$, and multiplication by $(2/3)^\ell$ contracts that bound by at least the indicated factor. This applies through the whole elimination (1). The estimates multiply along decreasing chains, giving (6) for the row-finite triangular inverse.

Iterating the ordinary trajectory in (5) and the even rule now gives
$$
 \boxed{\quad
 J_y=\sum_{r\le y}(M^{-1})_{y,r}
     \sum_{\substack{i\ge0,\ s=T^i(r-1)\\s\ {\rm odd}}}
        O^{1+Q_i(r-1)} E^{B_i(r-1)} W_s .
       \quad}                                                        \tag{7}
$$
Here $r\in\mathcal B_*$. Every positive trajectory has infinitely many even departures, since a consecutive odd run from s has length $v_2(s+1)$. Thus the infinite sum is legitimate in E degree. For each arbitrary D the vector h given by (2) satisfies all the definitions, so the identity holds as a matrix identity. All negative O powers on the right cancel since the left has none.
## 3. Location and size of the support

The factor $E^j O^{-a}$ at column d in $W_s$ satisfies
$$
    d-1\le 2^{-j}(2/3)^{a-1}s .                                     \tag{8}
$$
Indeed $t-1\le(n-1)/2^j$ and $n-1=(3s+1)/2$. Multiplying the former by $(2/3)^a$ leaves an extra $(2/3)^a2^{-j}/2$ from the constant $1/2$ in $n-1$, covered by the saving $1-(2/3)^a$ on passing from t to d.

Every surviving coefficient of $J_y$ is accounted for by a term of (7), with
$$
                   h=u+B_i+j,\qquad g=1+Q_i-\ell-a.                 \tag{9}
$$
Under condition 1, we need only $i<L(r-1)$ since at one the terms of the normalized formula are zero. Also $s\le 2^{B(r-1)-B_i}$ since odd steps increase their input and the even steps halve. Formulas (6), (8) and (9) imply (3). For the second bound use $g\le Q_i$ and $j\le B(r-1)-B_i$ by (8).

Without any convergence hypothesis, put
$$
    \lambda=(3/2)^g 2^{-h},\qquad
    \Delta_i(w)=\prod_{\substack{k<i\\T^k w\ {\rm odd}}}
                     \left(1+\frac1{3T^k w}\right).
$$
Then some r and i in (7) satisfy
$$
             \boxed{\qquad \lambda y\le d,\qquad
                       d-1\le\lambda(y-1)\Delta_i(r-1).
                         \qquad}                                    \tag{10}
$$
The lower bound uses (2) directly: multiplication by $3/2$ is exact, and elimination rounds up after division by $2^j$. The upper bound follows from (6), (8), (9) and $s=(3/2)^{Q_i}2^{-B_i}(r-1)\Delta_i(r-1)$. Also $d\le s+1$ by (8). Thus even when a single path in (2) overshoots the physical trajectory, the **sum at the two fixed exponents** requires a physical witness of at least its endpoint size minus one.

## 4. The converse and an uncancelled residual

Condition 1 implies 2 by (3), hence 3 and 4. Suppose 3 or 4 holds. At that specialization each polynomial row $J_y$ can be multiplied by $I+K_*$ and then evaluated at one, giving the coordinate row at y. Every normalized invariant binary label therefore has $h_y=0$ through Y by the exact equations of TRANSFORM. Equivalently (7)'s variable change $O f(y-1)=(Mh)_y$ at one gives $f(y-1)=0$ through Y. Taking f to indicate failure to reach 1 proves 1. This use of the variable change at one only concerns its finite rows, and the finite rows identifying the label and its coordinates in TRANSFORM. It does not evaluate any infinite tail.

If the conjecture fails, take the least $y\in\mathcal B_*$ for which $y-1$ fails. The part of (7) with $r<y$ is polynomial by the same argument as for (3). Beyond that finite part the terms for $r=y$ have **no internal cancellation** at fixed $(g,h,d)$. Indeed $u=\ell=0$ there, and the terminal $t$ in (5) is odd, so
$$
                     a=v_2(d),\qquad Q_i=g+v_2(d)-1.                \tag{11}
$$
The odd count determines i among the odd departures. Now $j=h-B_i$ is known and so are t and m. In particular every last odd departure s immediately preceding an even step gives a symbol at $j=0$, since $Ts+1$ is then odd and divisible by three. The resulting column is above two since $s>1$. These departures occur infinitely often. Their E degrees go to infinity and (11) also shows that any negative O degree would have to occur within the finite part where cancellation is still possible.

For these residual terms (10) uses the single physical start $y-1$. On an escaping orbit staying above $2^{71}$ this places them in bands with distortion strictly below $4/3$ by [SEPARATION](SEPARATION.md). This is a restriction on the weighted inverse of the binary equations. Proving polynomiality without first knowing convergence remains open.
## Replay

Run [synchronized.py](synchronized.py) under Python 3.10 or later. Through $y=5000$ it checks 1,666 rows and 24,473 monomials, computing the inverse formula by triangular substitution. It verifies the support bounds (3), (6) and (8), the lower inequality in (10), the uniqueness (11) for each single physical contribution, the exact polynomial product $J_y(I+K_*)$ and independent path sums through E degree nine. This is a finite check. The equivalence and cancellation beyond the tested range are written arguments.
