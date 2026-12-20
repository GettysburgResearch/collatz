# An upper bound from the inverse count at a strict record

**PROPOSED.** The new step is an elementary binary moment bound with an integer certificate. The conclusions for ordinary positive integers use the cited separation and record estimates in [PR 237][gaps]. The critical population statement also assumes [Spectrum](../response/SPECTRUM.md). All asymptotic constants here can be ineffective.

Use the shortcut $T(2u)=u,\ T(2u+1)=3u+2$, with $Q_j$ counting odd departures through $j$ steps. Put $\gamma=\log_2 3$ and $\eta=.08957$.

[The companion paper](RAY.md) proves weighted summability on the displaced ray, a dyadic upper bound in the middle window and lower bounds at the scale of a specified cycle phase. It also identifies a harmonic coefficient on an interval whose endpoints differ by one lap multiplier. It uses the fixed-slope inverse input in Cycles and is independent of the numerical improvement below.

## 1. Results and scope

For any interval $I$ of $2^L$ consecutive positive integers, the proposed translated estimate is

$$
 \#\{x\in I:\ \gamma Q_j(x)-j\ge-10^{-7}L\quad(0\le j\le2000L)\}
       \ll 2^{(1-\eta)L}.                                             \tag{1}
$$

This uses a longer horizon than the $170L$ test in [Gaps (1)][gaps], which gives $.08873$. When asking for an all-time minimum the horizon can be any fixed multiple that works. With the strict inverse cone bound in [Floor §2][floor], (1) gives

$$
 \boxed{\quad
   \sup_{X\ge1}\frac1X\#\{1\le x\le X:\min_{j\ge0}T^j x>M\}
                  \ll M^{-.08957}.\quad}                             \tag{2}
$$

Here and throughout $M$ is a positive integer. Without the cone input the translated count (1) still uses the separation result specified below.

For a uniform integer $X_n\in[2^n,2^{n+1})$, put $k_n=\lfloor n/(1-\gamma/2)\rfloor$ and $Y_n=(k_n-2Q_{k_n}(X_n))_+/\sqrt{k_n}$. Write $b$ for the smallest positive start that never reaches one, using $b=\infty$ if none exists. Then

$$
  0\le\lim_n\left[\mathbb E Y_n^2-\pi(\mathbb E Y_n)^2\right]
                   \ll b^{-.08957}.                                 \tag{3}
$$

In particular, any verified successful floor through $M$ yields an upper bound $O(M^{-.08957})$ on this population excess. We give a version allowing holes in that verification in §5. The power concerns the **floor**. Holding a finite verified floor fixed and increasing $n$ gives no vanishing upper bound. The exponent is well below the point-mass scale in [Flow §1](../basin/FLOW.md), and the argument gives no exclusion of a cycle or an escape.

## 2. A binary moment with separate valuation classes

Use $p=497/800$, $k=10$, $r=26$ and $\lambda=1.00684$ in this section. The letter $k$ here is the order of a difference moment, independent of $k_n$. Let $\mu_n$ on $\mathbb Z/2^n$ be the starting residue of an independent parity word of length $n$ with probability $p$ of an odd departure. The parity bijection follows by composing the inverse affine steps $(2x-b)3^{-b}$, with each step inserting one prescribed low bit. For independent $X,Y$ of law $\mu_n$, set

$$
 A_n(x)=2^n\Pr(X-Y=x),\qquad B_n=2^{-n}\sum_x A_n(x)^k.
$$

We claim

$$
                       B_n\ll\lambda^n.                              \tag{4}
$$

We refine [Sorted §§1–2][sorted]. In that proof, the unknown multipliers after exposing prefixes of the words are units. So they have to preserve **each valuation** of a residue. In particular they cannot move a large entry into the zero residue from a different class.

On the group modulo $2^r$ set $H=A_{r-1}$ by periodic extension and $D=A_r-H$. Group indices by $\gcd(x,2^{r-1})$, including one class for zero modulo $2^{r-1}$. Within each class sort the values of $H$ increasingly and do the same separately for $|D|$. Write the resulting paired arrays as $(b_i,a_i)$ and use

$$
 C =2^{-r}\sum_i
          \frac{(b_i+a_i)^k+(b_i-a_i)^k-2b_i^k}{2}.                \tag{5}
$$

For all $n\ge r$ we have

$$
                    B_n-B_{n-1}\le C B_{n-r}.                       \tag{6}
$$

Here is the proof to check the allowed permutations. Write $F_n(t)=\mathbb E\exp(2\pi i tX/2^n)$. The left side of (6) sums $\prod_{j=1}^k|F_n(t_j)|^2$ over frequencies summing to zero with at least one odd entry. Indeed Fourier inversion gives $B_n$ on all zero-sum tuples, and the all-even part gives $B_{n-1}$ by consistency. Prescribe the set of odd indices, of even size $h\ge2$.

Expose the first $n-r$ bits in each of the $2k$ words. An input is $a+2^{n-r}U X'$ modulo $2^n$, where $U$ is a unit, $X'$ is a fresh $\mu_r$ input and $a$ is fixed by the exposed bits. Write $t_j=u_j+2^r v_j$ with $0\le u_j<2^r$. The $u_j$ sum to zero modulo $2^r$ and the sum of the $v_j$ is prescribed modulo $2^{n-r}$. Summing over $v$ forces the $k$ exposed differences to agree modulo $2^{n-r}$. It contributes $2^{(k-1)(n-r)}$ in absolute value on agreement. Its expected absolute contribution is $B_{n-r}$.

For each surviving exposure, the remaining absolute sum is bounded by

$$
  \sum_{\substack{\sum u_j=0\bmod 2^r\\\text{given parities}}}
                    \prod_j |F_r(U_j u_j) F_r(V_j u_j)|.
$$

Cauchy–Schwarz over tuples reduces this to the geometric mean of two expressions with the same multiplier on each pair. For $U$ that expression by inversion is

$$
  2^{-r}\sum_x
     \prod_{j\text{ even frequency}}H(U_j^{-1}x)
     \prod_{j\text{ odd frequency}}D(U_j^{-1}x).
$$

Take absolute values inside the sum and rearrange **within the classes**. The product sum is bounded by $2^{-r}\sum_i b_i^{k-h}a_i^h$, as each multiplier permutes every such class separately. For nonnegative arrays this follows by writing the entries as integrals of indicators of superlevel sets. The intersection within each class has at most the size of the smallest participating set there, attained by sorting. Summing over all choices of positive even $h$ proves (6).

Section 3 gives $C<.008102<(\lambda-1)\lambda^{25}$. Induction in (6) proves (4), absorbing the finitely many initial values into the implied constant.

## 3. Computing the coefficient with integer operations

We can form the arrays directly by propagating the relative powers of three. For $d\ge0$ put

$$
   L_{j,d}(x)=2^j\Pr(3^d X-Y=x\bmod 2^j),\qquad X,Y\sim\mu_j
$$

independently. Then $A_r=L_{r,0}$ and $L_{0,d}=1$. For $W_d=L_{j-1,d}$ and $q=1-p$, conditioning on the two first bits gives

$$
 \begin{aligned}
 L_{j,d}(2u)&=2q^2 W_d(u)
      +2p^2 W_d\big(3u+(3^d-1)/2\big),\\
 L_{j,d}(2u+1)&=2pq\left[
      W_{d+1}(3u+1)+W_{d-1}\big(u+(3^{d-1}+1)/2\big)\right].
 \end{aligned}                                                       \tag{7}
$$

For $d=0$ replace the last summand by $W_1(-3u-2)$ by swapping the two fresh inputs. To see the shift, if the first bits are $b,c$, multiply $3^d X-Y=x$ by $3^c$ and substitute $X=(2X'-b)3^{-b}$, $Y=(2Y'-c)3^{-c}$. The new difference is $3^{d+c-b}X'-Y'=(3^c x+3^{d+c-b}b-c)/2$. No negative power is needed after the swap. Only $0\le d\le r-j$ is required at depth $j$, so the total number of entries calculated is $O(2^r)$.

[check_valuation.py](check_valuation.py) rounds down after multiplying these densities by $10^8$. In those integer units, if the previous error is at most $e$, the new error is at most $\lceil2(p^2+q^2)e\rceil+1$ because the coefficients are nonnegative and $4pq\le2(p^2+q^2)$. Starting at zero gives $85$ at depth $26$. The true $H,|D|$ over index $x$ are half the sum and half the absolute difference of the two exact entries over $x\bmod 2^{r-1}$. Hence before dividing by two, the integer sum requires an upward adjustment of at most $170$ and the absolute difference at most $85$. Round both resulting bounds up to multiples of $10^{-5}$ in density units and use integer histograms per class. Each sorted entry is then bounded from above, and the summand in (5) is increasing in each nonnegative argument by the binomial expansion.

The resulting upper numerator over $2^{26}(10^5)^{10}$ is

~~~
54370021215950851937672974074377995846489393572446356678
~~~

Run the following in this directory with Python 3.10 or newer. The first command tests small cases, the recorded comparison and the scalar inequalities. The second recomputes the entire numerator, with a larger memory requirement.

~~~sh
python3 -B check_valuation.py
python3 -B check_valuation.py --full
~~~

## 4. Applying the translated estimate

The inputs here are [Balance §2, (5)][balance] and [Gaps §§1–3][gaps] with their separation hypothesis. In particular we use the rational S-adic Subspace Theorem through the cited argument. In the notation of those sections, our (4) is precisely the needed estimate

$$
 \sum_x(\mu_n*\check\mu_n)(x)^k \ll 2^{-(k-1)n}\lambda^n.
$$

To make the parameter change checkable, set

$$
 \rho=\frac{2k}{k+1},\quad \theta=\frac{k-1}{2k},\quad
 d=\log_3\frac{p}{1-p},\quad B=-\log_2(1-p)+\frac{\log_2\lambda}{2k}-d .
$$

Take $C_0=2000$, $\epsilon=10^{-7}$. The integer checker uses rational logarithm intervals to verify

$$
        d<1,\qquad d(1-\rho/C_0)>\theta,\qquad
                \rho(1-B)-2\epsilon>.08957.                          \tag{8}
$$

The middle inequality matters for paths with rising pieces. A smaller bias can improve the last comparison while failing the middle one.

For clarity, use mesh $\delta L$ and cut each piece at its minimum of $\gamma Q_j-j$. The retained length in Gaps is $L+m\in[\rho L,(\rho+\delta)L]$. If $U$ is the total rise and $D_-$ is the sum of drops on the retained pieces, selection in Gaps (3) gives $D_-\le(\rho+\delta)(U+\epsilon L)/C_0$. The local collision inequality of Balance uses the displayed moment with this $p,k$ and price $B l_i-d s_i+\theta R_i$ on a piece of length $l_i$, net rise $s_i$ and rise from its minimum $R_i$. Only the local norm inequality in Balance (3) is used here. Its proof for the price in (5) applies at every grade. On the given grade the intercept modulo $2^{l_i}$ is a fixed unit multiple of the launch residue. Reducing integer differences modulo $2^{l_i}$ can only increase their power sum. Dividing the resulting bound from (4) above by the common pair probability to the power $k$ gives the stated price, even at small grades. The separate balancing constraint of Balance (4) is replaced in Gaps by its prefix barrier and the selection of pieces. Thus the last bound of Gaps §3 on the base-two logarithm of the number in one class is

$$
 -m+B(L+m)-(d-\theta)U+dD_-+\epsilon L+O_k(\delta L)+o(L).
$$

All parameters and the number of pieces are fixed before taking $L$ large. By (8) one may choose $\delta>0$ sufficiently small for a negative coefficient of $U$ after substitution, with the total rate strictly less than $1-\eta$. The number of classes is polynomial in $L$, proving (1).

## 5. The inverse count and the population excess

Choose $1/2<\beta<1/\gamma$ so close to $1/\gamma$ that $2000(1-\gamma\beta)<10^{-7}$. Let $D_j=\beta j-Q_j$. If all vertices from $x$ exceed $M$, the real step correction gives

$$
  j(\log 2-\beta\log 3)+D_j\log 3
           \le\log(x/M)+j/(3M)
$$

with natural logs. For sufficiently large $M$, $D_j\to-\infty$. Let $y$ be the vertex at the first global maximum of $D_j$. The incoming path realizes a strict record there, including the empty path. On the rest of the trajectory $Q_j(y)\ge\beta j$ for every $j$. Thus each octave $[2^L,2^{L+1})$ contains $O(2^{(1-\eta)L})$ possible $y$ by (1).

For each such $y$, [Floor (4)][floor] gives $O_\beta(X/y)$ launches through $X$ with a strict record there. This is the inverse estimate that makes the octave count useful for all larger source sizes. Summing first on each octave and then from $\lfloor\log_2 M\rfloor$ to infinity proves (2). Bounded $M$ is absorbed in the constant.

Let $H$ be the component coefficient of [Spectrum §1](../response/SPECTRUM.md), equal to one in the usual basin, zero for escape and in $[0,1]$ in all cases. Under that note's inputs, the excess in (3) equals $\operatorname{Var}(H)/2$, at most $\mathbb E(1-H)^2/2$. The latter is at most half the limiting fraction of launches missing one. Every such launch avoids $[1,b-1]$. Taking $M=b-1$ in (2) proves (3) in the finite case. The case $b=\infty$ follows directly.

More generally let $\delta_M$ be the fraction relative to $M$ of integers in $(M/2,M]$ with no certified visit to one, allowing any sound collection of finite verifications. In [Entrance §§2–4](../basin/ENTRANCE.md) replace $170$ by $2000$ and the translated bound there by (1), with the same cone input and the choice of $\beta$ above. The short translated interval there requires $2000\lceil\log_2(2+(j+1)2^{(1-\gamma\beta)j})\rceil\le j$ eventually, which follows from that choice. Every missed launch from above $M$ either avoids the floor or lands in the uncertified set. Consequently

$$
   \lim_n\left[\mathbb E Y_n^2-\pi(\mathbb E Y_n)^2\right]
    \ll \delta_M\log^{\,2-\eta}(e/\delta_M)+M^{-\eta}
$$

with the first term zero for an empty set. These estimates leave open the essential step of ruling out even a single non-descending unit above the usual cycle.

[gaps]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/GAPS.md
[sorted]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/SORTED.md
[balance]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/BALANCE.md
[floor]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/FLOOR.md

