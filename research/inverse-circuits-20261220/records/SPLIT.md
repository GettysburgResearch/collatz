# Separate other cycles from escape in the same layer

**PROPOSED, SOURCE-QUALIFIED.** Use [Ballot](BALLOT.md) with its written inputs. The finite implication in §1 is elementary and independent of those inputs. This is for $T(2v)=v,\ T(2v+1)=3v+2$ on positive integers. Let $p_C$ be the natural density eventually on a cycle other than $1,2$, and $p_E$ the density escaping to infinity. These invariant marks have natural means by [PR 248, Renewal (2)][renew]. A path that never repeats leaves every finite set.

Take $t=m^3,h=m^2,q=(t+h)/2$, and the **same** ballot words and positive representatives as in Ballot (1). Split the sum at the rational number
$$
                          R/t=\frac{2^t}{t\,3^q}.
$$
Then
$$
 \boxed{\begin{aligned}
      \sum_{x(w)< R/t}\frac1{x(w)}&\longrightarrow p_C\log(4/3),\\
      \sum_{x(w)\ge R/t}\frac1{x(w)}&\longrightarrow p_E\log(4/3).
 \end{aligned}}                                                  \tag{1}
$$
No speed class is assumed on escaping paths. Each limit is positive if even one orbit of its type exists. The first sum has an additional finite guarantee. Every word below the threshold has a nontrivial cycle already in its path. The second sum need not be made entirely of escaping paths at any finite date.

## 1. The finite check

For any $t\ge2$ with an eligible positive h, take a counted word and its ordinary launch x. If all t inputs are distinct then
$$
  \frac{T^t x}{x/R}=\prod_{i<t:\ T^i x\ {\rm odd}}
               (1+1/(3T^i x))\le\exp((1+\log t)/3)< t .
$$
Indeed the largest possible sum of t distinct positive reciprocals is the harmonic sum, and $1<2\log t$ for $t\ge2$. Thus $x<R/t$ would give a positive integer below 1. If the inputs repeat, the path is cyclic from the first repeat. It cannot have repeated on the known cycle. After first visiting 1 at time u the maximum centered count on the remaining path occurs already at $u+1$, and a first visit to height h must therefore occur by $u+1$. Repeating in the first t inputs on that cycle would place the start of the cycle too early. More explicitly, the only possible earlier cycle input is 2 at $u-1$ and a repeat requires $u+1<t$. The case starting at 1 is immediate. This proves the finite conclusion. For $t=1$ the lower interval has no positive representative.

## 2. Why every failed cyclic terminal contributes below the cutoff

Use the terminal decomposition from Ballot §2 with $11/20,L=2$. At fixed failed terminal y and level $k\in[h/2,2h]$ in that proof the final state of the counted trajectory is $T^{s_k(y)} y$. If y reaches another cycle, these states are bounded by a fixed constant $C_y$. The last $s_k(y)\ge h/2$ steps spend all but a fixed number of dates on that cycle. Every lap contains an odd input and hence contributes a factor strictly greater than one to the product in §1. For fixed y the product is at least $\exp(c_y h)$ for some $c_y>0$ and all sufficiently large m. It follows that
$$
            x/R\le C_y\exp(-c_y h)<1/t.
$$
Thus the full limiting contribution $2H(y)$ of that terminal belongs to the first sum. If y escapes, the first sum is impossible by §1. Successful terminals contribute zero in the limit by Ballot (7). The omitted levels and earlier prefix hits cost $o(1)$ in total, and the retained incoming rows summed over k are bounded by $C/y$ by the proof of Ballot (7). This is summable over the terminal set. No uniform bound on cycle lengths or on the time a terminal takes to enter its cycle is needed.

Flux §4 applies separately to these two invariant colors by summing their terminal weights. Their logarithmic densities are their natural densities. Any one failed path can be advanced to a unit, and the record chain reaches a unit terminal of the same color, whose H is strictly positive. This proves (1) and the positivity claims.

## 3. A constant split has the same limits

One can replace $R/t$ by $aR$ for **any fixed** $a>0$ in the limits, losing the general finite guarantee. For this use the elementary distinct-orbit estimate [PR 248, Gap §2][gap]. For completeness, on a finite segment of distinct states, the number of visits up to $2^n$ is $O(2^{h_0n})$ for $h_0=h_2(1/\gamma)<1$. Ignore the final n positions. Among the remaining small inputs, those with $Q_n>n/\gamma-2$ number $O(2^{h_0n})$ by the parity bijection on a complete period and the binomial tail. All others map n steps later to distinct states at most $2^{n-1}$ since $T^n v\le 3^{Q_n}+(3/2)^{Q_n}$ for $v\le2^n$. This last inequality follows by placing the odd additions as late as possible. Sum the resulting recursion over smaller n. Dyadic summation now bounds the product in §1 by a fixed constant on distinct paths.

For an escaping terminal $T^{s_k(y)}y\to\infty$ uniformly over the retained k at fixed y. Hence $x/R\to\infty$ by this product bound. Cyclic failed terminals still have $x/R\to0$. The same domination proves the assertion. In particular every fixed band $aR\le x\le bR$ with $0<a<b$ has vanishing harmonic mass, even without knowing which of the two exterior limits vanish.

[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
[gap]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/signed/GAP.md
