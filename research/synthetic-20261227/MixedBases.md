# Periodic digit intervals in bases supported on 2 and 3

**Proposed extension of [Digit bands](DigitBands.md).** Keep its notation, observation sample, threshold $\delta$ and maximality convention. Let $B=2^a3^b>1$ with nonnegative integers $a,b$. Set
$$
        \xi=\frac{a}{\log_2 B},\qquad
        w_t(B)=1-\xi+\xi\gamma e_t .
$$
On every shortcut date inspect the unpadded representation in base $B$. Count all maximal intervals admitting some period at most $P_t$, of length at least $\delta\log_B x_t$. Write $m_t(B)$ for this count. Suppose $P_t\log_2 B=o(h_t)$ uniformly at high dates. Then
$$
          \boxed{\displaystyle
             \sum_t w_t(B)m_t(B)
                      \le (\gamma-1)(1-\delta)N+o(N).}             \tag{1}
$$
For example, in base 6 the weights on even and odd departures are respectively $\gamma/(1+\gamma)$ and $2\gamma/(1+\gamma)$. The endpoints $\xi=1$ and $\xi=0$ give the binary and ternary weights of Digit bands.

There are two simultaneous freedoms.

* Fix finitely many such bases and partition the nonnegative depth axis into a bounded number of intervals, assigning each interval a base. Use the sum on the left of (1) over all these bases, retaining only blocks in their assigned depth ranges. The right side is unchanged. The partition and assignments may be chosen after seeing the observation.
* For each assigned base $B$ at a given date one may inspect a power $B^{k_t}$ instead, with $k_t\ge1$ integral and $k_tP_t\log_2 B=o(h_t)$ uniformly. Use the length and depth in that actual representation. Choose just one such power per base and date, even when the base has several assigned ranges. The weight stays $w_t(B)$. This allows maximization over powers within any prescribed vanishing relative bound.

## Proof

Write $C=B^{k_t}$ for the representation base. Positions, maximal intervals and the integer $Z$ are as in [Digit bands §2](DigitBands.md), replacing the digit base by $C$ and using an allowed period $p$. With $[l,u)$ the interval, $V=\lfloor x_t/C^u\rfloor$ and $A=\lfloor x_t/C^{u-p}\rfloor\bmod C^p$, the construction gives
$$
          Z=((C^p-1)V+A)C^u=(C^p-1)x_t-c,\qquad
          |c|\le (C^p-1)C^l .
$$
For $v_C(Z)=\max\{j:C^j\mid Z\}$, the same digit argument gives $u\le v_C(Z)<u+p$ and $Z>0$. For a composite base, $v_C$ serves only to express divisibility. We use the actual primes for the rank argument.

Assign the record to one prime dividing $B$ that attains the minimum in
$$
       v_C(Z)=\min\left(
                  \left\lfloor\frac{v_2(Z)}{ak_t}\right\rfloor,
                  \left\lfloor\frac{v_3(Z)}{bk_t}\right\rfloor\right)
$$
with absent primes omitted. Resolve ties arbitrarily. In the same high window and scaled notation as [Digit bands §3](DigitBands.md), set $F=\lim (u\log_2 C)/H$, so depth tends to $r=h-F$ after division by $H$. The actual orders satisfy
$$
   \lim H^{-1}v_2(Z)=\xi F\quad\text{if assigned to 2},\qquad
   \lim H^{-1}\gamma v_3(Z)=(1-\xi)F\quad\text{if assigned to 3}.
$$
The rounding errors vanish by $p\log_2 C=o(H)$. The sum of the orders in bits always pays at least $F$ in the limit since $C^u$ divides $Z$, and the correction allowance is $F-\delta h$. Thus the same rank estimate and interval dilation in Digit bands apply.

For the normalized rows $2^t3^{-Q_t}Z$ use labels
$$
               E_2=\tau+\xi F,\qquad E_3=q-(1-\xi)F
$$
at the chosen prime, where $\tau=\lim t/H$ and $q=\lim\gamma Q_t/H$. Let $n_{i,B}(r)$ count the distinct limiting labels at prime $i$ for this assigned base at depth $r$. Labels are finite in number by the rank argument, and the sets of depths are compact by extraction with the base and prime labels retained. At almost every limiting depth only one assigned base occurs, after stabilizing the depth cuts. Consequently the number of distinct labels at prime $i$ there is $n_i(r)=\sum_B n_{i,B}(r)$. [Digit bands (5)](DigitBands.md) gives
$$
            \int\max(n_2(r),n_3(r))\,dr
              \le (1-\delta)\left(h_*+(\gamma-1)\lim Q_L/H\right)
$$
with $h_*$ the initial scaled height.

The counting grid has numerator $W_t=(1-\xi)t+\xi\gamma Q_t$, advancing by exactly $w_t(B)$ at each departure. The limiting depth identities are
$$
 \begin{aligned}
      \xi(r-h_*)&=\lim W_t/H-E_2 &&\text{for assignment to 2},\\
      (1-\xi)(r-h_*)&=E_3-\lim W_t/H &&\text{for assignment to 3}.
 \end{aligned}
$$
Each used multiplier on the left is positive. The maximal-interval argument separates the upper endpoints by $\delta h_t-o(h_t)$ bits at a date for the given base. Hence an observed date contributes at most once per limiting label in its base and prime class. The intervals of widths $w_t(B)/H$ starting at $W_t/H$ have disjoint interiors. Applying the compact covering argument of Digit bands §4 counts the two assignments with factors $\xi$ and $1-\xi$, respectively. The limiting weighted count divided by $H$ is at most
$$
 \int\sum_B \big(\xi_B n_{2,B}(r)+(1-\xi_B)n_{3,B}(r)\big)\,dr
                \le\int\max(n_2(r),n_3(r))\,dr ,
$$
where $\xi_B=a/\log_2 B$ for $B=2^a3^b$. The last inequality again uses the depth partition. Summing windows exactly as in Digit bands proves (1).

The [integer replay](check_mixed_bases.py) checks both divisibilities, including ties, on pure and composite bases. As with the other digit estimates, this is a restriction on a possible escape or cycle.
