# Arbitrarily fast convergence at the integer 8 would control every finite stopping time

**Proposed written theorem using [PR 237, VARIATION][v] and its [TAO][t] input.** The raw and geometric trit rows converge pointwise at every positive integer. Their rate at **one prescribed trit address** captures an ordinary worst-case growth problem. This also gives a criterion in terms of ordinary derivatives of finite biased trit laws, and an exact family of weighted variation thresholds.

**Relation to prior work.** [PR 237, ARRIVAL §3][a] already gives an integer-order weighted residual criterion for the ordinary reciprocal row at first visits to one. [CRITICAL][c] tests subpower delay to periodicity with finitely many cycles via derivatives of an aggregate positive series. Here the test uses the unrestricted affine trit row at one fixed address. The comparison applies to all real positive orders, both physical and geometric clocks, and derivatives with respect to the Bernoulli bias.

Let $T x=(3^e x+e)/2$ with $e=x\bmod2$. For any fixed integer $y\ge1$, consider
$$
  R_n(y)=2^{-n}\sum_{x\ge1:T^n x=y}3^{Q_n(x)},\qquad
  \tau_y(x)=\min\{n\ge0:T^n x=y\},
$$
where $Q_n$ counts odd departures, and use $\infty$ for a miss. This first formula just evaluates a trit function at y. In particular only $y\bmod3^n$ enters $R_n$. Write $D(y)=\lim_n R_n(y)$.

**The following are equivalent for each fixed y.**

1. $R_n(y)-D(y)=O_{y,A}((1+n)^{-A})$ for every $A>0$.
2. The same assertion holds for $W_n(y)$, the density of the geometric-gap law on the first n trits at y.
3. For each integer $k\ge1$, the derivatives of order k at zero of the polynomials
   $$
      R_n(y;z)=\sum_{x:T^n x=y}
        (3(1+z)/2)^{Q_n(x)}((1-z)/2)^{n-Q_n(x)}
   $$
   are bounded as n varies.
4. On **all** inputs reaching y, $\tau_y(x)\ll_{y,\epsilon} x^\epsilon$ for every $\epsilon>0$.

At $y=8$ this is exactly a subpower bound for **every finite stopping time to one**. The only starts reaching one without passing eight are $1,2,4$. Indeed the inverse chain from 1 through 2, excluding a return from 1, continues uniquely through 4 to 8. From 8 it takes three steps to 1. Thus an estimate on a finite trit law, with no search for a worst starting integer, would have a uniform implication. At $y=1$ the same equivalence holds even with subsequent laps counted in $R_n$. These estimates do not test the existence of starts missing one.

## 1. Quantitative statement on arbitrary trits

Use chronological binary words w, composing $F_e(x)=(3^e x+e)/2$. Write $l(w)$ for length, $q(w)$ for grade (one count), $a_w=3^{q(w)}2^{-l(w)}$. A word is legal at $y\in\mathbb Z_3$ when its affine inverse $I_w y$ is a trit integer, a condition on the first $q(w)$ trits. Put
$$
 a_w(z)=a_w(1+z)^{q(w)}(1-z)^{l(w)-q(w)},\qquad
 R_n(y;z)=\sum_{l(w)=n} a_w(z),\qquad
 W_n(y;z)=\frac{1+z}2\sum_{q(w)=n}a_w(z),                         \tag{1}
$$
summing legal words only. Use $R_n,W_n$ without z at zero. At each fixed grade one can differentiate termwise near zero by geometric decay with length. The prefactor removes leading zeros, so $W_n$ is the geometric density with success probability $(1+z)/2$. For a positive integer target, each legal word inverts to a positive integer with exactly those parities, proving the ordinary form above.

Set $\beta=11/20$. A **root** v has every nonempty prefix of odd fraction at least $\beta$. Take
$$
 M_r(y)=\sum_{v\ {\rm legal\ root}} a_v(1+l(v))^r,\qquad r\ge0 .
$$
Assume $D(y)<\infty$, equivalently $M_0(y)<\infty$ by [VARIATION §§3–4][v]. For either $U_n=R_n$ or $W_n$, and every real $r>0$,
$$
\begin{split}
 M_r(y)<\infty
 &\iff \sum_{n\ge0}(1+n)^r |U_{n+1}(y)-U_n(y)|<\infty\\
 &\iff \sum_{n\ge0}(1+n)^{r-1}|D(y)-U_n(y)|<\infty .                \tag{2}
\end{split}
$$
When the last sum diverges even the partial sums **without** the absolute values, in the displayed sign, tend to positive infinity. For each integer $k\ge1$ we also have
$$
 \boxed{\quad
    \partial_z^k U_n(y;0)\longrightarrow
        \begin{cases}
           D_k(y)\in\mathbb R,& M_k(y)<\infty,\\
           +\infty,&M_k(y)=\infty.
        \end{cases}\quad}                                         \tag{3}
$$
The two clocks have the same finite derivative limit. There is no assumption of differentiability of the unrestricted pointwise limit in a neighborhood.

## 2. The strict kernels

A word is strict if every nonempty suffix has odd fraction $<\beta$. For the empty word both conditions hold. Cut a word at the **first** maximum of $11i-20Q_i$ over its prefixes, including the empty prefix. This splits it uniquely into a strict word followed by a root v. For $U=R,W$ let $A_n^U(y;z)$ denote its strict version in (1). Put $m(v)=l(v)$ for R and $m(v)=q(v)$ for W. Then
$$
     U_n(y;z)=\sum_{m(v)\le n} a_v(z)
                   A_{n-m(v)}^U(I_v y;z)                          \tag{4}
$$
over legal roots. On roots $\beta l(v)\le m(v)\le l(v)$.

For each fixed derivative order $k\ge0$, both strict sequences converge at zero after differentiation with error $O_{k,A}((1+n)^{-A})$ for every A, uniformly over trit sites, to the same bounded function $A_k$. Write $A=A_0$. It is uniformly positive at units and zero on nonunits. Moreover the undifferentiated strict terms at zero are uniformly bounded below on units at **every** n. Here we use [VARIATION (5)–(6)][v]. In detail, write $L^*(t,q)$ for the strict sum at length t, grade q, bias zero. The cited signed recurrence is
$$
 L^*(t+1,q)=\tfrac12(L^*(t,q)+L^*(t,q-1))+E(t,q-1),\qquad
            \sum_q|E(t,q)|\ll_B(1+t)^{-B}
$$
for every B, with zero at negative grades. Multiply by $(1+z)^q(1-z)^{t+1-q}$. Summing over q, the change from t to $t+1$ of the strict R row is
$$
               \sum_q E(t,q)(1+z)^{q+1}(1-z)^{t-q}.
$$
Summing instead over t at grade $q+1$ gives the very same terms summed over t for the change from q to $q+1$ of the strict W row. The two initial rows equal one. Each derivative costs $O_k((1+t)^k)$ at zero. Absolute summation proves all the assertions about convergence. At a nonunit the strict R row is $((1-z)/2)^n$ and the W row vanishes for $n\ge1$.

### Removing nonunit inputs in the root sum

Write $M_r^*(y)$ for the part of $M_r(y)$ with $I_v y$ a unit. We need, uniformly in $N\ge1$,
$$
 \sum_v a_v\min(1+l(v),N)^r
       \ll_r 1+\sum_{I_v y\ {\rm unit}} a_v\min(1+l(v),N)^r .       \tag{5}
$$
Indeed remove the first bit of each nonempty root. It is a one, so the remaining word starts at a trit unit. Split that word into its strict part w and root u. The input $I_u y$ is a unit because both forward affine branches preserve units. The score at the end of w is at most nine, by the original root condition. The original word is determined by w and u, with weight $(3/2)a_w a_u$.

At a fixed trit target the total weight of strict words of length h with terminal score at most nine is $O(e^{-ch})$ uniformly. This is the low-score estimate in [TAO §4][t]. Directly, fix the grade q and choose any sufficiently large positive representative of the target modulo $3^q$. All the integer inputs are in an interval of length $O(L)$ with $L=2^h3^{-q}$ by summing the strict affine offsets. Here $L\ge2^{(1-\beta\gamma)h}$, $\gamma=\log_2 3$. Each input has $Q_i\ge\beta i-9/20$ through h by the low terminal score and strictness. Use $i=\lfloor (1-\beta\gamma)h/2\rfloor$ and the binomial tail on complete parity periods, paying at most $2^i$ for an incomplete period. After multiplication by $1/L$ and summing grades this gives the exponential bound. Sum w using $\min(1+l(v),N)\le(2+l(w))\min(1+l(u),N)$ to prove (5), including the empty root separately.

## 3. The summability and derivative tests

The first implication in (2) follows by differencing (4), extending each strict sequence by zero at negative indices. Its increments at zero bias have uniformly bounded weighted absolute sum of every fixed order, including the initial jump. The second implication follows by summing differences from n to infinity.

Conversely compare the signed residual with a nonnegative tail:
$$
 D(y)-U_n(y)=\sum_{m(v)>n} a_v A(I_vy)
          +O_B\left(\sum_{m(v)\le n}a_v(1+n-m(v))^{-B}\right).
$$
This follows by dominated convergence in (4). Sum for $0\le n<N$ against $(1+n)^{r-1}$. The first term is bounded below by a positive constant depending on r times the truncated unit sum in (5), apart from the empty term. The total absolute error is at most
$$
        O_r\left(\sum_v a_v
                 \min(1+l(v),N)^{\max(0,r-1)}\right)
$$
by choosing B large. If $M_r=\infty$, this is little-oh of the full truncated r-sum by splitting at any fixed length and then increasing it. By (5) the unit sum has comparable divergent size. This proves (2), including the signed assertion.

In the kth derivative of (4), the derivative falling entirely on the root has coefficient
$$
      a_v^{(k)}(0)=a_v\big((2q(v)-l(v))^k+
                                      O_k((1+l(v))^{k-1})\big).
$$
Expand by selecting k ordered distinct factors, bounding all repeated choices by the error. Thus for a unit input the contribution after all product-rule terms is at least $c_k a_v l(v)^k$ for sufficiently large lengths. This uses the uniform strict lower bound, $2q-l\ge l/10$ and bounded derivatives on the strict factor. For a nonunit input the W term is zero or just the root. For R the term equals the kth derivative of $a_v(z)((1-z)/2)^j$ with $j=n-m(v)$. If $j\le l(v)/20$ the linear coefficient of the normalized product is at least $l(v)/20$, giving the same eventual sign. Otherwise $2^{-j}(1+l(v)+j)^k\ll_k1$. Hence the total negative part is $O_k(M_0)$ uniformly. If $M_k$ diverges so does the unit k-sum by (5), proving divergence in (3). If it converges, dominated convergence of all terms follows from the uniform derivative bounds and gives the same limit for both clocks.

## 4. Ordinary stopping times

Take $y\ge1$. Each inverse word corresponds to a start x reaching y, with possible extra laps if y is periodic. Through first arrival the weight $a_v\le y/x$ by the affine formula. Each extra lap contributes a fixed factor $\rho<1$ by strict positivity of the odd affine correction around a positive cycle. A root requires
$$
               Q_i(x)\ge\beta i\quad(1\le i\le\lfloor\log_2(x/y)\rfloor)
$$
since no path can shrink faster than halving. Thus $M_0<\infty$ by the power sparsity in [CLOCKS §2](CLOCKS.md). If the subpower time bound holds, summing the laps with polynomial weights and using the same sparsity gives $M_r<\infty$ for every r. For instance the contribution for x is at most $O_{r,y}(x^{-1}(1+\tau_y(x))^r)$, summable on that sparse set when the subpower exponent is sufficiently small.

Conversely, for an arbitrary x reaching y, cut the first-visit word at the first score maximum as in §2. Its strict piece of length h ends at u. By the simple-path product bound in [SPECTRUM §3](SPECTRUM.md),
$$
               1\le u\ll x\,2^{-(1-\beta\gamma)h}.
$$
Thus $h\ll1+\log x$, $u\ll x$. The remaining word v is a legal root with $a_v\gg y/u$ by the same product bound. Finiteness of $M_r$ gives $(1+l(v))^r\ll_{r,y} x$. All orders give the subpower bound. Finally convergence faster than every inverse power is equivalent to all the weighted residual sums in (2) being finite. This proves the four-way equivalence.

[v]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/VARIATION.md
[t]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[a]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/ARRIVAL.md
[c]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/CRITICAL.md
