# One rational frequency table at both small primes

**PROPOSED.** The same rational functions of the trit residue that give the decreasing real mass in [Mass](MASS.md) have an unexpectedly rigid limit at three and a vanishing limit at two on the positive representative range. We give elementary proofs. No product-formula contradiction is inferred from these two estimates.

Write $h_q(z)=3^q\sigma(z+3^q\mathbb Z_3)$, $h_0=1$, as in [Law](LAW.md). These are functions on $\mathbb Z_3$ with rational values. They vanish on multiples of three for $q\ge1$. Grouping (1) of Mass according to whether the first inverse exponent is one gives
$$
 h_q(2z)=4h_q(z)-9\,{\bf1}_{2z\equiv1\bmod3}h_{q-1}((2z-1)/3)
                                      \qquad(q\ge1).             \tag{1}
$$
At every $z\in\mathbb Z_3$ and $q\ge1$,
$$
 \boxed{\quad h_q(z)-h_{q-1}(z)\in 3^{2q-2}\mathbb Z_3 .\quad}    \tag{2}
$$
On units $v_3(h_q)=1$. For $z$ a positive ordinary integer and $j\ge0$ an integer,
$$
 \boxed{\quad q > \left\lceil\log_3(2z+1)\right\rceil
          + j+(j+1)\log_3(2^{j+1})
       \quad\Longrightarrow\quad v_2(h_q(z))\ge2(j+1).\quad}      \tag{3}
$$
In particular both apply to **the actual endpoint** $z=S^q y$ of any fixed positive odd y. The first term on the right of (3) is at most $(1-\log_3 2)q+O_y(1)$ since $S(x)+1\le3(x+1)/2$. Thus $v_2(h_q(S^q y))\gg\sqrt q$ even on exponential escapes.

## 1. Two ternary orders per trit

Put $E_q=(h_q-h_{q-1})/9^{q-1}$. The sum of $E_q$ over the three lifts of any residue at depth $q-1$ is zero, by consistency of the probabilities. We prove (2) together with
$$
   \sum_{z\bmod3^q} z E_q(z)\equiv0\pmod{3^q}.                     \tag{4}
$$
The base values $h_1(0),h_1(1),h_1(2)$ are $0,3/5,12/5$. Thus $E_1$ is integral at three and constant modulo three, giving (4).

For $q\ge2$ assume both statements at depth $q-1$. Subtraction in (1) gives
$$
 E_q(2z)=4 E_q(z)-f(z),\qquad
 f(z)={\bf1}_{2z\equiv1\bmod3}E_{q-1}((2z-1)/3).
$$
Take any unit z, set $m=2\cdot3^{q-2}$ and $a=4^m$. The three lifts of $z\bmod3^{q-1}$ are $z,2^m z,2^{2m}z\bmod3^q$, since $v_3(2^m-1)=q-1$ by repeated cubing. Write
$$
 U(z)=\sum_{i=0}^{m-1}4^{m-1-i} f(2^i z).
$$
Then $E_q(2^m z)=a E_q(z)-U(z)$, and zero lift sum gives
$$
       (1+a+a^2) E_q(z)=(1+a)U(z)+U(2^m z).                     \tag{5}
$$
The left coefficient has ternary order one. We show $U(2^m z)\equiv U(z)\bmod3$, proving integrality.

For any $r\bmod3^{q-2}$, let
$$
 \Delta(r)=E_{q-1}(r+3^{q-2})-E_{q-1}(r)\pmod3 .
$$
This is independent of the chosen lift of r, since the three values sum to zero and thus form an arithmetic progression modulo three. By (4) at the preceding depth,
$$
  0\equiv \sum_{r\bmod3^{q-2}}\sum_{\ell=0}^2
       \ell E_{q-1}(r+\ell 3^{q-2})\equiv-\sum_r\Delta(r)\pmod3 .
$$
Here we divided the preceding first moment by $3^{q-2}$ after using exact zero lift sums. Among the indices in U with $2^{i+1}z\equiv1\bmod3$, the arguments $(2^{i+1}z-1)/3$ traverse every residue modulo $3^{q-2}$ once, as 2 generates the units modulo $3^{q-1}$. Replacing z by $2^m z$ adds the same nonzero multiple of $3^{q-2}$ modulo $3^{q-1}$ to every such argument. All weights in U equal one modulo three. Therefore the change in U vanishes modulo three as claimed. This proves integrality for units and the nonunits are zero.

It remains to propagate (4). Multiply the recurrence for $E_q$ by z and sum modulo $3^q$, now valid by integrality. If $M$ is the left side of (4), then
$$
 (4-1/2)M\equiv
      \frac12\sum_{y\bmod3^{q-1}}(3y+1)E_{q-1}(y)
                           \equiv0\pmod{3^q}.
$$
The last congruence follows from (4) at depth $q-1$ and the zero total mass. As $7/2$ is a unit, (4) follows. This completes the induction. The first-depth values and (2) give the order one assertion.

Consequently $h_q$ converges uniformly at three to a continuous function $h_\ast$ obeying (1) with both depths replaced by the same function. Its increments on a depth-q trit cylinder have order at least $2q$. Its ternary derivative is zero everywhere, even though $h_\ast$ is nonconstant.

## 2. A second expansion, read in the binary completion

Equation (1) also implies $h_q(z)\in\mathbb Z_2$ for every z. Indeed iterate along the doubling cycle of a unit and solve for its initial value. The denominator $4^{2\cdot3^{q-1}}-1$ is odd and the preceding depth is integral by induction. In the binary completion use
$$
 h_q(z)=-9\!\!\sum_{\substack{j\ge0\\z/2^j\equiv1\bmod3}}
                 4^j h_{q-1}((z/2^j-1)/3).                       \tag{6}
$$
This follows by iterating (1) backwards. The argument $z/2^j$ is computed in $\mathbb Z_3$ and the series of rational values converges at two. Iterating q times gives terms $(-9)^q4^J$ with $J=\sum_{i=1}^q j_i$, one per admissible history. At each bounded J only finitely many terms occur.

Start with an ordinary positive z and put $x_0=z$, $x_i=(x_{i-1}/2^{j_i}-1)/3$ along any such history. These are dyadic rationals by the admissibility test. Set $d_i=1+2x_i$. Then
$$
 d_i=(2^{-j_i}d_{i-1}+1-2^{-j_i})/3,\qquad
 0<d_i\le1+3^{-i}(2z+1).
$$
Positivity follows by induction. The upper bound follows by using $d_i\le(d_{i-1}+1)/3$ and summing. The denominator of $d_i$ divides $2^J$. After $b=\lceil\log_3(2z+1)\rceil$ steps every $d_i$ is at most two. A run of r zero digits after that date divides $d_i$ by $3^r$ and keeps $2^J d_{i+r}$ a positive integer. Hence $r\le\log_3(2^{J+1})$. At most J nonzero digits and $J+1$ zero runs can follow date b. This gives (3) from (6). In contrast, the exceptional ternary point $z=-1/2$ has $d_0=0$ and admits the all-zero history at every depth.

## 3. The remaining cost

The real reading of the same table is [Mass (2)](MASS.md). A nonzero limiting mass forces a moving positive z where $h_q(z)/z^2$ stays bounded below. Equations (2) and (3) apply there too. However (1) provides a common odd denominator dividing
$$
            \prod_{i=1}^q (4^{2\cdot3^{i-1}}-1),
$$
whose logarithm has order $3^q$. The two local precisions do not yet pay for this real denominator. A simultaneous comparison would need to eliminate the denominator or recover matching information at its auxiliary primes. Merely multiplying the local estimates does neither.
