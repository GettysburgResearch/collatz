# Counting a sparse deadline and reading its schedule

This is an elementary refinement of [OneDeadline](OneDeadline.md) for the ordinary positive shortcut. Write $F_s$ for its unary predicate, $\gamma=\log_2 3$, and
$$
      N_L=\#\{2^L\le x<2^{L+1}:F_s(x)\},\qquad
      Q=\lfloor s(L)/\gamma\rfloor .
$$
No monotonicity is needed for the count. For $s(L)=o(L)$ the following estimates hold.

* If $Q=0$ the only accepted input in the octave is $2^L$.
* For $Q\ge1$,
$$
       N_L=\frac32\frac{(L/3)^Q}{Q!}\,
                          \exp\!\big(O(Q^2/L)\big).            \tag{1}
$$
In particular the relative error tends to zero when $s(L)=o(\sqrt L)$. For every sublinear schedule nearly all accepted inputs have the maximum possible number $Q$ of odd departures if $Q=o(\sqrt L)$ and $Q\ge1$.

An additional consequence is that **every Turing degree occurs** among the predicates with unbounded nondecreasing schedules as slow as $O(\log L)$, and even arbitrarily slower ones. They all define multiplication under the elementary theorem in OneDeadline.

## 1. A direct inverse count

A first arrival at 1 with $q$ odd departures satisfies $q\le Q$. If $q=0$, the only possible launch is the octave's left endpoint. For $q\ge1$ write the successive odd predecessors of 1 in reverse order
$$
        u_0=1,\qquad u_i=\frac{2^{k_i}u_{i-1}-1}{3}
             \quad(1\le i\le q),\qquad k_i\ge1 .
$$
The final odd before 1 must have $k_1\ge4$ since $k_1=2$ gives 1 again. Every $u_i$ with $i<q$ must be prime to 3. These are the only restrictions besides integrality. Positive odd predecessors follow by induction. None can equal 1 since that would force $u_{i-1}=1$ and $k_i=2$. Each takes exactly $k_i$ shortcuts to the next odd site. Thus $K=\sum_i k_i$ is the first hit time from $u_q$. If $u_q<2^{L+1}$ there is a unique $e\ge0$ such that $x=2^e u_q$ is in the octave. Its excess time is
$$
        \tau(x)-L=K-\lfloor\log_2 u_q\rfloor.
$$
Distinct sequences give distinct launches by deterministic forward iteration.

Given the previous odd site, the nonfinal inverse exponent $k_i$ must satisfy $2^{k_i}u_{i-1}\equiv 4$ or $7\bmod 9$, hence has two choices of residue modulo six. At the final inverse step only divisibility by three of the numerator is required, giving three choices modulo six. Write $k_i=6m_i+r_i$ with $1\le r_i\le6$, $m_i\ge0$. For each vector of $m_i$ there are exactly
$$
                     R_q=3\cdot 2^{q-1}
$$
possible residue paths before excluding $k_1=2$. The available residues may change with the earlier path. Their number is constant.

For an upper bound any accepted sequence satisfies $K\le L+s(L)$. Its number for each $1\le q\le Q$ is therefore at most
$$
  R_q\binom{\lfloor (L+s(L))/6\rfloor+q}{q}
     \le \frac32\frac{(L/3)^q}{q!}
             \exp\!\big(O(qQ/L)\big).
$$
The inequality follows by bounding each numerator factor by $L/6+O(Q)$, using $s(L)<\gamma(Q+1)$. For $q\le Q$ the ratio of successive main terms in reverse order is at most $3Q/L$. Summation, including the left endpoint, gives the upper bound of (1).

For a lower bound set $q=Q$, impose $K\le L$ and $k_1\ge4q+4$. These last two conditions guarantee acceptance. Indeed with $K_i=\sum_{j\le i}k_j$,
$$
        \frac{3^q u_q}{2^K}
           =1-\sum_{i=1}^q 3^{i-1}2^{-K_i} =1-E .
$$
Since $K_i\ge4q+4$, we have $E<3^q 2^{-4q-4}<2^{-\lceil\gamma q\rceil}$. Write $d=\lceil\gamma q\rceil$. The integer gap $2^d-3^q\ge1$ implies
$$
               2^{K-d}<u_q<2^{K-d+1}.
$$
In particular the octave representative exists and has excess $d\le s(L)$.

It suffices to require $m_1\ge\lceil(4q+4)/6\rceil$ and $\sum_i m_i\le\lfloor L/6\rfloor-q$. Counting these vectors gives at least
$$
        R_q\binom{\lfloor L/6\rfloor-\lceil(4q+4)/6\rceil}{q}
             \ge \frac32\frac{(L/3)^q}{q!}
                        \exp\!\big(-O(q^2/L)\big)
$$
for large $L$, again by the product formula since $q=o(L)$. This proves (1) and the relative concentration assertion.

## 2. Directly reading the effective budget

The lower-bound construction is also an algorithm. For any positive $q$ and $L\ge12q+12$, take $m_1=\lceil(4q+4)/6\rceil$, the other $m_i=0$, and the first allowed residue in each step. Denote the resulting octave representative by $x_{L,q}$. Then
$$
              F_s(x_{L,q})\quad\Longleftrightarrow\quad
              s(L)\ge\lceil\gamma q\rceil .
$$
No real logarithm is required. One can compute $\lceil\gamma q\rceil$ as the bit length of $3^q$. For every sublinear schedule the effective integer $Q(L)=\lfloor s(L)/\gamma\rfloor$ is consequently computable from $F_s$ with finitely many initial values hardwired. This does not recover all possible intermediate values of $s$.

For an arbitrary binary sequence $A$, choose computably increasing integers $L_j\ge 2^{j+6}$ for $j\ge0$ with $L_j+1<L_{j+1}$, increasing faster if desired. Set $s(L)=0$ before $L_0$. Put $q_j=2j+1$. Define $s$ on $[L_j,L_{j+1})$ by
$$
       s(L_j)=\lceil\gamma(q_j+A(j))\rceil,\qquad
       s(L)=\lceil\gamma(q_j+1)\rceil\quad(L_j<L<L_{j+1}).
$$
This is unbounded and nondecreasing. The single query $F_s(x_{L_j,q_j+1})$ gives exactly $A(j)$ because the consecutive ceilings differ. Conversely $F_s$ is computable using $A$ by running the stated finite deadline. Thus $F_s$ has exactly the degree of $A$. The chosen dates can make its schedule grow more slowly than any given computable unbounded nondecreasing bound, by ensuring that bound already exceeds $\lceil\gamma(q_j+1)\rceil$ at $L_j$.

Under the first-order arithmetic conclusion of OneDeadline, the full theory for these examples has the degree of true arithmetic with predicate $A$, namely the join of its finite jumps. The bounded-matrix existential theory has the degree of the first jump of $A$ by the finite trace proof of [InvariantArithmetic](InvariantArithmetic.md). The varying degrees come from the supplied schedule. They are unrelated to any undecidability claim for the actual eventual basin.

## 3. A sharper asymptotic over a larger range

**Proposed strengthening.** For any fixed $0<\epsilon<1$ and $1\le Q\le L^{1-\epsilon}$ we obtain the relative asymptotic
$$
       N_L=\frac32\,3^{-Q}\binom{L+s(L)}{Q}
                    \left(1+O_\epsilon\left(\frac{Q\log L}L\right)\right).             \tag{2}
$$
All but $O_\epsilon(Q/L)$ of the accepted fraction have $Q$ odd departures. This section uses the standard lower bound for a nonzero linear form in $\log 2,\log3$. Sections 1–2 do not. The method is to smooth only a bounded number of end dates so the smaller terms in a generating function become polynomials.

### Inverse words before first-visit restrictions

Start from an arbitrary odd $u$ prime to three. Count chronological inverse exponents $k_1,\ldots,k_q\ge1$ under the integrality and ternary-unit rules of §1, with $\sum k_i\le M$. For this count allow $k_1=2$ and all repeated visits. We first prove that the count is
$$
       \frac32\,3^{-q}\binom{M}{q}
                         (1+O_\epsilon(q/M))                       \tag{3}
$$
uniformly over $u$ and $1\le q\le M^{1-\epsilon}$. No logarithmic-form estimate is used for (3).

Put $s=z/(1-z)$ in the next calculation only. For functions on units modulo powers of three define
$$
 \begin{aligned}
  (P f)(u)&=3\sum_{k\ge1}z^k\,1_{2^k u\equiv4,7\bmod9}
                 f((2^k u-1)/3),\\
  R(u)&=2\sum_{k\ge1}z^k\,1_{2^k u\equiv1\bmod3}.
 \end{aligned}
$$
The desired count multiplied by $2\cdot 3^{q-1}$ is
$$
            [z^M]\frac{P^{q-1} R(u)}{1-z}.
$$
For an integer $a\ge1$ average functions on units modulo $3^a$ using the uniform probability measure. Enlarging the exponent before averaging changes nothing. For fixed $k$ and each output unit modulo $3^a$, there is exactly one input unit modulo $3^{a+1}$ mapping to it with the allowed residue. Thus $P$ multiplies the average by $s$, and $R$ has average $s$. Moreover, on a centered function $f$ of precision $a$, the rational-in-$z$ matrix $P$ has no pole at 1. Indeed at each $u$ the coefficients before multiplication by $z^k$ are periodic in $k$ of period $2\cdot3^a$ and their sum on a period is zero. This uses that 2 generates the units modulo $3^{a+1}$. The precision of $Pf$ is at most $a+1$.

Write $\mathbf1$ for the constant one, $b=P\mathbf1-s\mathbf1$ and $e=R-s\mathbf1$. Both are centered functions of bounded precision, rational in $z$, regular at 1 with poles only at other roots of unity. In particular, for any fixed integer $d\ge2$,
$$
              B_j=P^{j-1}b,\qquad E_j=P^{j-1}e
                     \qquad(1\le j\le d)
$$
have these same properties with precision bounded in terms of $d$. For the induction, the matrix on centered functions is regular by the periodic argument and these functions remain centered identically in $z$. Choose one polynomial $G$ with nonnegative coefficients and $G(1)=1$ such that $GB_j,GE_j$ for all $j\le d$ are polynomials at every residue. Products of sufficiently high powers of $(1+z+\cdots+z^{t-1})/t$ clear all the nontrivial root-of-unity poles. The degrees and absolute coefficient sums are bounded in terms of $d$.

### A real radius bound

Let $r=1-q/M$ and $S=r/(1-r)$. For the remaining proof take $M$ sufficiently large and choose $d$ depending on $\epsilon$, for instance $d>5/\epsilon+4$. The identity
$$
           P^n\mathbf1=s^n\mathbf1+
                        \sum_{j=1}^n s^{n-j}P^{j-1}b              \tag{4}
$$
is exact. At $z=r$ define $D_n=\|P^n\mathbf1\|_\infty/S^n$. Positivity gives, uniformly for $n\le q$,
$$
       D_n\le 1+C_d\sum_{j=1}^{d-1}S^{-j}
               + C_d S^{-d}\sum_{j=d}^n D_{j-d}.
$$
Indeed for $j\ge d$ write $P^{j-1}b=P^{j-d}B_d$. The finite rational functions $B_j$ stay bounded at $r\to1$. As $qS^{-d}=o(1)$, induction gives $D_n\le2$. This bound avoids iterating any presumed independence of successive inverse residues.

### From the generating function to cumulative counts

We have
$$
          P^{q-1}R=s^q\mathbf1+
             \sum_{j=1}^{q-1}s^{q-j} B_j + E_q,
$$
where for indices above $d$ the definitions continue by powers of $P$. Multiply by $G/(1-z)$ and take coefficient $M$, or $M+\deg G$. The main term is $\binom Mq(1+O_d(q/M))$ at either date, since $G$ averages fixed shifts. Terms of index $j<d$ are bounded by $O_d(\binom Mq (q/M)^j)$ using the polynomial factors. This includes $E_q$ when $q<d$.

For $j\ge d$, $GB_j=P^{j-d}(GB_d)$, and likewise for $E_j$. Absolute coefficients are majorized by replacing the polynomial's coefficients by their absolute values, because the matrix $P$ has nonnegative series coefficients. At $r$ the radius bound thus gives at most
$$
        O_d\left(q\,r^{-M}(1-r)^{-1}S^{q-d}\right)
$$
for all these coefficient contributions together, also at the shifted date. The extra fixed power of $r^{-1}$ is harmless. By the binomial mass at its mean or Stirling's formula,
$$
        r^{-M}S^q/\binom Mq=O(\sqrt{q+1}).
$$
Our choice of $d$ makes the preceding error $O_\epsilon((q/M)\binom Mq)$. Finally the cumulative count without $G$ is nondecreasing. The two **smoothed** values at $M$ and $M+\deg G$ sandwich its unsmoothed value at $M$, proving (3).

### Removing invalid or overly early inverse endings

Take $q=Q$, $M=L+s(L)$ and use (3) with a slightly smaller exponent parameter if necessary. A word gives an accepted representative when $k_1\ge4$ and
$$
         K\le L+\lceil\gamma q\rceil,\qquad
         E<1-3^q/2^{\lceil\gamma q\rceil},
$$
with $E$ as in §1. Indeed the excess is then exactly $\lceil\gamma q\rceil$. The first inequality on $K$ removes at most an $O_\epsilon(q/L)$ fraction by (3), since $0\le s(L)-\lceil\gamma q\rceil\le1$.

By the classical [logarithmic form bound of Matveev](https://doi.org/10.1070/IM2000v064n06ABEH000314) applied to $\lceil\gamma q\rceil\log 2-q\log3\ne0$, the right side of the second inequality exceeds $(q+1)^{-A}$ for some fixed $A$. Impose
$$
          k_1\ge C\log L,\qquad
          \sum_{i=2}^{j+1} k_i\ge 2j
                     \quad(1\le j\le q-1).
$$
Then $E\le4\cdot2^{-k_1}$ by the geometric sum, sufficient for large fixed $C$. The first restriction costs $O_\epsilon(q\log L/L)$ by applying (3) to the remaining $q-1$ steps with the full budget. A zero-step suffix has one choice.

For completeness, the cost of the other restrictions is $O_\epsilon(q/L)$. At a failed index $j$ the middle $j$ exponents have at most $4^j$ possibilities by stars and bars. Write $a=q-j-1$ for the remaining length. At fixed $k_1$, overcount that suffix with budget $M-k_1$. For $k_1\le M/2$, (3) bounds the sum of those suffix counts over $k_1$ by $O_\epsilon(3^{-a}\binom M{a+1})$, using the hockey-stick identity. For $k_1>M/2$ use the bound at budget $\lceil M/2\rceil$ and multiply by $M$. This is of the same order, since
$$
 M\binom{\lceil M/2\rceil}{a}/\binom M{a+1}
          =O\big((a+1)(3/5)^a\big)
$$
for $a=o(M)$. Both arguments include $a=0$. The bound (3) is uniform in the actual suffix seed, so allowing the seed to vary with the chosen prefix causes no loss. After division by the main term in (3), summing the resulting geometric bound $O_\epsilon((12q/(M-q))^j)$ gives the claimed cost.

All smaller odd counts together cost at most $O_\epsilon(q/L)$ of the top main term by (3) and the ratio of successive binomial coefficients. This proves (2). The argument gives a relative count of fast successes, not a large-time estimate for failures.
