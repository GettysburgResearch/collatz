# Every permutation at one primitive denominator

**PROPOSED.** We use [the finite-state compiler](STREAMS.md) to close a family of orbits exactly on positive rationals. For the conversion from rational cycles to integer maps with a different additive constant, see [Lagarias, *The set of rational cycles for the 3x+1 problem*](https://matwbn.icm.edu.pl/ksiazki/aa/aa56/aa5614.pdf). We prove the needed identities here. The result allows a common large denominator. It supplies no nontrivial positive cycle at denominator one.

For a positive odd integer $d$ write
$$
      T_d(x)=\begin{cases}x/2&x\text{ even},\\(3x+d)/2&x\text{ odd}.\end{cases}
$$
Then $T_d(x)=d\,T(x/d)$ for the shortcut $T=T_1$ on rationals of odd denominator.

## The result

Fix $m\ge2$. There is an even $h=h(m)$ such that for every sufficiently large odd prime $n$, with
$$
                K=nh,\qquad d_K=2^K-3^{K/2},
$$
the following holds simultaneously for **every** permutation $\pi$ of $m$ letters. There are $2^{\Omega_m(K)}$ disjoint realizations by positive integers $x_0,\ldots,x_{m-1}$, all coprime to $d_K$, satisfying
$$
       T_{d_K}^{K}(x_i)=x_{\pi(i)}.
$$
Each $\ell$-cycle of $\pi$ gives a distinct orbit of **least period $\ell K$** containing its $\ell$ designated integers, with exactly $\ell K/2$ odd departures on each lap. We can require disjointness of the full physical orbits across realizations. The constants and initial cutoff may depend very badly on $m$.

Even $h$ fixed, using the usual denominator of an arbitrary $\ell K$-step word with half odd departures would allow $2^{\ell K}-3^{\ell K/2}$. Here the exact reduced denominator for each rational orbit is already $d_K$, shared by all the cycle lengths and all the permutations.

## 1. Finding a recurrent template

Prescribe a round of neighboring switches with the following parts.

1. A fixed sequence reversing the list by swapping each pair of occupants once, followed by its inverse. Such a sequence is obtained by moving the first occupant to the end and repeating on the shorter list. Distinct incoming labels are selected as an active pair somewhere in the common first reversal.
2. One spare adjacent switch, which may be left off or used.
3. A fixed network that can realize any permutation. For example reverse the schedule of a bubble sort network and choose settings undoing the sort of the desired permutation.

Repeat the round. By [STREAMS §1](STREAMS.md), the finite compiler state at the start of a round evolves independently of the settings. Choose a state on its eventual cycle and a period of whole rounds returning to that state. We start at that recurrent state. Let $h$ count the physical steps in this template. The state includes the centered positions, so $h$ is even by (2) there. Write $Z$ for the normalized slot-zero variable at this boundary and $X_i=3^{e_i}Z+c_i$ for the slots, with $e_0=c_0=0$, $e_i\ge0$, $c_i\in\mathbb Z$.

By composing (1) of STREAMS, a template of settings $\omega$ acts in reverse as
$$
         Z=\alpha(\omega)+r Z',\qquad r=2^h3^{-h/2}.                     \tag{1}
$$
Indeed the exponents $a_0$ in the slopes telescope so their sum is $h/2$. The constant $\alpha$ is in $\mathbb Z[1/3]$. Flipping the spare switch of the first round, with other choices unchanged, changes $\alpha$ by a signed $2^a3^{-b}$ with nonnegative integral $a,b$. This follows from the two seven-step choices in PHYSICAL and the slopes of the preceding substitutions. The change is a unit modulo every integer coprime to six.

## 2. Closing $n$ templates

Put $n=2s+1$. In each of the first $s$ pairs of templates leave the permutation network off and choose a common bit $\eta_j\in\{0,1\}$ for the first spare switch of each template in the pair, $0\le j<s$. All other spare switches are off. Each pair induces the identity. The final template realizes $\pi$ by its last network, leaving all spare switches off. Repeat these $n$ templates indefinitely with the same settings. The unique solution to the inverse equation is
$$
 Z=\frac{\sum_{a=0}^{n-1}r^a\alpha(\omega_a)}{1-r^n},\qquad
 d_K Z=-3^{K/2}\sum_{a=0}^{n-1}r^a\alpha(\omega_a).                     \tag{2}
$$
It belongs to $\mathbb Z_2\cap\mathbb Q$. All $X_i$ are then rational and $T^K(X_i)=X_{\pi(i)}$. For an $\ell$-cycle of slots the total odd count over $\ell K$ steps is $\ell K/2$ by telescoping (2) of STREAMS. The branch formula gives
$$
              (2^{\ell K}-3^{\ell K/2})X_i=G_i
$$
with a positive integer $G_i$, positive since at least one branch is odd. Thus every $X_i$ is positive with denominator coprime to six. By (2) and the integer slot relations, $d_K X_i\in\mathbb Z[1/3]$. Coprimality to three now implies that $x_i=d_K X_i$ is an ordinary integer.

All slots give distinct rationals. For any two different indices the fixed first reversal eventually selects them as the active pair. Their residues at that switch differ modulo 128. The two slot values could not have been equal at the start. This even distinguishes different slot indices across different settings because the entire first reversal is the same. For the same index in two different settings the distinctness of $Z$ follows from the first differing bit in (1) of STREAMS. In particular no designated point is duplicated among the words considered for one $\pi$.

## 3. Keeping the denominator primitive

In the next argument $h$ and the recurrent state are fixed. Put $D=2^h-3^{h/2}$, a divisor of $d_K$. By the unit change in Section 1, as a function of the independent fair bits $\eta_j$ the integer $x_0$ has the form
$$
               x_0=a_0+\gamma(1+r)\sum_{j=0}^{s-1}r^{2j}\eta_j,         \tag{3}
$$
where $\gamma$ is a signed product of powers of two and three, possibly negative exponents. The formula can be reduced modulo any divisor of $d_K$ because all denominators are units.

For primes dividing $D$, work jointly modulo $D$. There $r=1$ and $2\gamma$ is a unit. The binomial sum of $s$ independent bits tends to uniform modulo fixed $D$ by the finite Fourier formula, since every nonconstant character has expectation of modulus strictly less than one on a single bit. Multiplication by the unit and translation preserve the error bound. Thus the probability that $\gcd(x_0,D)=1$ is $\varphi(D)/D+o(1)$, including the trivial case $D=1$.

For every prime $p\mid d_K$ with $p\nmid D$, the order of $r\bmod p$ is exactly $n$, since $n$ is prime. In particular $p\equiv1\bmod n$ and $1+r$ is nonzero. The coefficients of the $s$ bits in (3) are pairwise distinct modulo $p$. The estimate below gives
$$
                 \Pr(p\mid x_0)\le 1/p+O(s^{-3/2}).
$$
There are at most $K/\log_2(n+1)$ such primes, since their product is at most $2^K$. A union bound costs $O_h(1/\log n)=o(1)$. A positive fraction of the $2^s$ settings therefore have $\gcd(x_0,d_K)=1$. The other integers $x_i=3^{e_i}x_0+d_K c_i$ are then coprime to $d_K$ as well.

### The distinct-coefficient estimate

We give an elementary finite-field version of the Sárközy–Szemerédi concentration argument. For distinct coefficients $v_1,\ldots,v_s$ modulo prime $p$, Fourier inversion bounds the probability of any value of the fair bit sum by
$$
 \frac1p\sum_{j\bmod p}\prod_i|\cos(\pi jv_i/p)|
 \le \frac1p\sum_{j\bmod p} e^{-2R(j)^2},
 \qquad R(j)^2=\sum_i\|jv_i/p\|_{\mathbb R/\mathbb Z}^2.
$$
The inequality follows from $|\cos(\pi z)|\le e^{-2\|z\|^2}$. Write $S(u)=\{j:R(j)\le u\}$ and $u_0=\sqrt s/(2\pi)$. For $j\in S(u_0)$ the real part of $\sum_i\exp(2\pi\mathrm i jv_i/p)$ is at least $s/2$. Orthogonality and distinctness give $|S(u_0)|\le4p/s$. For $0<u\le u_0$ the sum of $k=\lfloor u_0/u\rfloor$ copies of $S(u)$ lies in $S(u_0)$ by the triangle inequality. For $s>4$, Cauchy–Davenport gives
$$
                  |S(u)|\le1+O(pu/s^{3/2}).
$$
Indeed $k(|S(u)|-1)+1\le|S(u_0)|<p$. Integrating $4u e^{-2u^2}|S(u)|/p$ on $[0,\infty)$ with the trivial bound past $u_0$ proves the estimate. Bounded small $s$ are absorbed in the absolute constant.

For completeness, Cauchy–Davenport for nonempty $A,B\subseteq\mathbb F_p$ says $|A+B|\ge\min(p,|A|+|B|-1)$. If $|A|+|B|>p$ this follows by intersecting $A$ with $t-B$ for each $t$. Otherwise, if $A+B$ were contained in a set $C$ of size $a+b$ for $a=|A|-1,b=|B|-1$, the polynomial $\prod_{c\in C}(X+Y-c)$ would vanish on $A\times B$ but have nonzero coefficient $\binom{a+b}a$ at $X^aY^b$. For total degree at most $a+b$ this coefficient is the sum of values over $A\times B$ weighted by the products of the univariate Lagrange leading coefficients. This follows on monomials, since powers below either threshold contribute zero. This proves the needed bound by contradiction and iteration.

## 4. Exact periods and disjointness

Suppose $T^t(X_i)=X_j$ for $t\ge0$ in one retained realization. By the integer offsets and common denominator,
$$
              2^t\equiv3^{Q_t(X_i)+e_i-e_j}\pmod {d_K},
$$
where the cancellation of $x_0$ uses primitivity. Write $t=aK+b$, $0\le b<K$. Since $2^K\equiv3^{K/2}$, this implies
$$
   2^b\equiv3^v\pmod {d_K},\qquad
   v=Q_t(X_i)+e_i-e_j-aK/2=b/2+O_m(1).                                \tag{4}
$$
The count bound is uniform in $n,t$ and the controls by the fixed-width position telescoping and one partial gate. For $v\ge0$ both sides of (4) lie strictly between zero and $d_K$ for sufficiently large $K$, since $b\le K-1$ and $3^{K/2+O_m(1)}=o(2^K)$. Equality of the integers forces $b=v=0$. For $v<0$ both $b$ and $|v|$ are bounded, and $2^b3^{-v}\equiv1$ is impossible for large $K$. Thus every such meeting has $K\mid t$. It follows that two slots meet along an orbit precisely according to their permutation cycle, with least period exactly $\ell K$.

Each realization now contains at most $mK$ physical points in its full cycles. Another realization sharing an orbit has a designated point on those cycles. All designated points for different settings are distinct, so greedy selection loses at most a factor $mK$. To impose disjointness even between different permutations, use a fixed unique network setting for each permutation. The same first-reversal and first-difference arguments separate all designated points. Cycling through the finitely many permutations when choosing disjoint realizations still leaves $2^{\Omega_m(K)}$ per permutation.

The resulting long rational cycles use an additive constant that grows exponentially in $K$. In the positive-integer $3x+1$ problem such a construction would need to eliminate the entire denominator. Here the argument explicitly preserves it.
