# Removing exact powers by a summable slope test

**D3, PROPOSED written theorem.** For any fixed positive odd X,
consider $2^{a_i}x_{i+1}=3x_i+1$, $A_i=\sum_{t<i}a_t$,
$C_i=2^{A_i}x_i-3^iX$. Fix $0<\delta\le1$. Mark any set
of at least $\delta N$ dates in $[1,N]$ with $\log x_i\le H$
on the marks, $H\ge1$. All logs are binary. Then, for all large N,
the rank of their offset prime valuation vectors satisfies
$$
      \boxed{\qquad \operatorname{rank}\{v(C_i):i\text{ marked}\}
          \gg_{X,\delta}\max(N^{2/3},N/H).\qquad}               \tag{1}
$$
The result applies in characteristic zero even after deleting
any $c_{X,\delta}N/\log(2N)$ prime coordinates. As in
[Minrank §4](MINRANK.md), after halving the constant it holds
in all but $O_X(\log(2N))$ prime characteristics for each
choice of the data.

No abc or Subspace Theorem is assumed. The proof uses
[Minrank](MINRANK.md) and the elementary approximation from
[Private][P], as used for [Low rank][L]. To address exact
power coincidences, we do not have to exclude proper powers of
individual normalized states. On a trajectory with no repetitions
one can discard the left ends of **every** exact relation between
two of them at finite total harmonic cost. This is the point
of §1.

## 1. Removing the first dates of all exact relations

Put
$$
 U_i=2^{A_i}x_i/(3^i X)=1+C_i/(3^i X),\quad c=v_3(X),
 \quad b_i=\log U_i,\quad \Delta_i=b_{i+1}-b_i .
$$
Then $U_0=1$, $\Delta_i=\log(1+1/(3x_i))>0$, and
$v_3(U_i)=-(i+c)$ for $i\ge1$.

Suppose the trajectory is simple, meaning its states are distinct.
Then $\sum\Delta_i<\infty$. For completeness this follows from
[Regular §2][R] by the following argument. Expand into shortcut
steps $T(y)=y/2$ for even y and $T(y)=(3y+1)/2$ for odd y.
All shortcut states are distinct. For large M take
$k=\lfloor\log M\rfloor$ and $1/2<u<1/\log 3$.
Each departure parity word of length k fixes the state modulo
$2^k$ by the affine formula, so among the states at most M only
$O(M^{h_2(u)})$ can have more than $uk$ odd departures in those
k steps. Here $h_2$ is binary entropy, and the count follows
by summing binomial coefficients above $uk$.
The others have distinct images under $T^k$ bounded by
$3^{uk}(M/2^k+1)$ from the affine formula. Both exponents are
strictly below one. Summing over dyadic shells gives
$\sum 1/x_i<\infty$, as required.

Let E be the set of $i\ge1$ for which some $j>i$ satisfies
$$
               \frac{b_j}{j+c}\ge\frac{b_i}{i+c}.
$$
Then
$$
                        \sum_{i\in E}\frac1i<\infty .             \tag{2}
$$
Indeed on a dyadic shell $m\le i<2m$, choose one witness for
each such i. As $0<b_1\le b_i\le b_\infty<\infty$,
all witnesses have $j\le K_X m$ for a fixed $K_X$. Also
$$
            \sum_{i\le t<j}\Delta_t
              \ge\frac{b_1(j-i)}{(2+c)m}.
$$
Select a maximal disjoint subfamily of $[i,j)$ by taking
a longest remaining interval each time and removing everything
meeting it. Each removed interval is covered by the triple
dilate of the interval which removed it. Consequently
$$
      |E\cap[m,2m)|\le
            \frac{3(2+c)m}{b_1}
                   \sum_{m\le t<K_Xm}\Delta_t .
$$
Divide by m and sum over powers of two. The bounded overlaps
on the right prove (2). In particular $|E\cap[1,N]|=o_X(N)$.

If $U_i^a=U_j^b$ with $1\le i<j$ and positive integers $a,b$,
then $a(i+c)=b(j+c)$ by the three-orders, so
$b_j/(j+c)=b_i/(i+c)$. Thus $i\in E$. Every $i$ outside E
is multiplicatively independent of **all** later normalized states.

## 2. Small heights give small common divisors

Discard E and marks before $\delta N/2$, retaining
$\gg_\delta N$ marks. Assume $H\le N^{1/3}$, since otherwise
[Minrank (1)](MINRANK.md) suffices. At the remaining dates
$A_i=i\log 3+O_X(H)$ by the formula for $U_i$.

For distinct remaining marks $i<j$ set
$Q=\lceil\sqrt{N/H}\rceil$. Pigeonholing the fractional parts
of $h i/j$ for $0\le h\le Q$ gives
$1\le a\le Q$, $0\le b\le a$ and $|ai-bj|\le j/Q$.
The rational
$$
   V=U_i^a/U_j^b
    =2^{aA_i-bA_j}3^{bj-ai}\frac{x_i^a}{x_j^b X^{a-b}}
$$
differs from one by §1, also when $b=0$. The log of the
larger of its reduced numerator and denominator is
$O_X(N/Q+QH)=O_X(\sqrt{NH})$. A prime power $p^s$ with
$p\nmid6X$ dividing both offsets gives $U_i,U_j\equiv1$
modulo $p^s$. Thus the full common prime power divides the
nonzero difference of this numerator and denominator. We have
proved
$$
 \sum_{p\nmid6X}\log p\min(v_p(C_i),v_p(C_j))
                   \ll_X\sqrt{NH}.                              \tag{3}
$$

Delete the primes of $6X$ as well as the given list. By the
one-prime estimate in [Minrank §2](MINRANK.md) with
$h=\delta N/4$, all but at most $\delta N/8$ remaining marks
can be kept with retained log mass at least $h/2$ by choosing
$c_{X,\delta}$ small enough. Apply Minrank (2) to this entire
collection using (3). There are $\gg_\delta N$ columns and
the normalized overlaps are $O_{X,\delta}(\sqrt{H/N})$.
This proves (1) on simple trajectories.

## 3. The periodic alternative

If a state repeats, choose a fixed phase of the eventual odd
period p carrying $\gg_{X,\delta}N$ marks after $\delta N/2$.
Writing $j=j_0+lp$ on that phase, we have
$$
                    U_j=u v^l,\qquad v=2^B/3^p>1,
$$
where $B$ is the period clock and $u=U_{j_0}>1$ for a chosen
positive $j_0$. If $u,v$ are multiplicatively independent then
so are the $U_i,U_j$ on two distinct dates of the phase.
Since $A_i=(B/p)i+O_X(1)$ there, the proof in §2 applies
with bounded state heights and gives rank $\gg_{X,\delta}N$.

Otherwise $u=w^r$, $v=w^s$ for a rational $w>1$ and positive
integers r,s, by taking the primitive common valuation vector.
Write $w=R/S$ in lowest terms. As $w^s=2^B/3^p$, R is a power
of two and S a power of three. For every sufficiently large
$m=r+sl$ there is a prime q with $R/S$ of order m modulo q.
Such q exceeds m and does not divide $6X$ for late dates.
Consequently it divides $C_j=3^jX(U_j-1)$ and none of the
earlier offsets in the selected phase. The resulting triangular
minor has nonzero diagonal. Distinct dates give distinct q, so
deleting the allowed list costs only $o(N)$ of these pivots.

Here is an elementary verification of the order assertion.
For $m>1$ the homogeneous cyclotomic value satisfies
$$
   \Phi_m(R,S)\ge(RS)^{\varphi(m)/2}\Phi_m(1,1)
                     \ge (RS)^{\varphi(m)/2},
$$
by $|R-\zeta S|^2=(R-S)^2+RS|1-\zeta|^2$ at primitive roots.
Every prime q of this value is odd and prime to $RS$. Let f be
the order of $R/S$ modulo q. It divides m. For an integer $a>0$,
$$
   v_q(R^{fa}-S^{fa})=v_q(R^f-S^f)+v_q(a),
$$
by the binomial expansion for an odd prime, first for a
multiplier prime to q and then for each factor q. Möbius inversion
in the factorization of $R^m-S^m$ shows that if $f<m$ its order
in $\Phi_m(R,S)$ is one when $m/f$ is a positive power of q
and zero otherwise. Thus the nonprimitive factors have product
at most m. Since $\varphi(m)\ge\sqrt{m/2}$ by the prime-power
formula, the cyclotomic lower bound exceeds m eventually.
This completes the proof.

[Finite checks](check_minrank.py) cover examples of (3) and the
periodic pivots. The estimates require no density hypothesis
beyond the marking condition. They give no upper bound on offset
rank for an escaping orbit and no preferred prime characteristic.

[P]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/offsets/PRIVATE.md
[L]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/states/LOW_RANK.md
[R]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/offsets/REGULAR.md
