# The fourth Fourier moment at bias one third

**Proposed computer-assisted theorem.** Give the binary integer $X$ the unique probability law $\eta$ for which the consecutive shortcut parities are independent Bernoulli variables of parameter $1/3$. With
$$
 T(X)=(3^eX+e)/2,\qquad e=X\bmod 2,\qquad
 F(x)=\mathbb E_\eta\exp(2\pi i xX),\qquad x\in\mathbb Z[1/2]/\mathbb Z,
$$
one has
$$
 \boxed{\displaystyle
     \sum_{x\ne 0}|F(x)|^4<\infty.}                                      \tag{Q1}
$$

Thus $A_4(1/3)=0$ in [Additive][additive]. The sum of **two** independent starts of this law has an $L^2$ density with respect to Haar probability on $\mathbb Z_2$, by Plancherel. The difference of two such starts has the same regularity. This concerns a probability law on binary integers. An individual ordinary launch is still outside the conclusion.

The proof uses the mask and packet identities in §§2–5 of [Six](../bands/SIX.md), including its active mask bound and pure phase recurrence. The main new ingredient is to estimate a whole tail of boundary inputs at once. We use different consequences of those bounds in a finite heat evolution and in the infinite tail. At short lengths, a change of variable puts each grade on a full ordinary Fourier grid. One can then verify all the required fourth powers by integer Fourier transforms.

Run the certificate from this directory with Python 3.10 or later and g++ supporting C++17 and signed 128-bit integers.

```sh
python3 -B check_quartic.py
```

It recompiles [quartic_masks.cpp](quartic_masks.cpp), [quartic_pure.cpp](quartic_pure.cpp) and the mask helper of [check_six.py](../bands/check_six.py). The [main script](check_quartic.py) uses integer and rational comparisons throughout. The C++ helpers use a floating point square-root seed with exact corrective comparisons. The proof and the numerical enclosures are on paper and in executable code. They have not been formalized in Lean.

## 1. Packet reduction

Each parity word of length $t$ gives one starting residue modulo $2^t$, since opposite lifts give opposite next parities. For chronological bits $e_i$ put
$$
 Q_i=\sum_{j<i}e_j,\qquad
 D_t=\sum_{i<t}e_i2^i3^{Q_t-Q_{i+1}},\qquad
 P_{t,q}(x)=\mathbb E[1_{Q_t=q}\exp(-2\pi i\,3^{-q}xD_t)],
 \qquad G_t(x)=\sum_q |P_{t,q}(x)|.
$$
Here division by three on dyadic characters is the unique division in that group. By conditioning on $t$ bits and using independence of the remaining parities,
$$
 F(x)=\sum_q P_{t,q}(x)F(2^t3^{-q}x),\qquad
 |F(x)|^4\le G_t(x)^3\sum_q |P_{t,q}(x)|\,|F(2^t3^{-q}x)|^4 .            \tag{Q2}
$$

Fix a highest level $N_0$ and put $M^4=\sum_{1\le n\le N_0}\sum_{\operatorname{ord}(x)=2^n}|F(x)|^4$. For $n\ge 2$, center $x=v/2^n$ and write
$$
 v=3^r m,\quad 3\nmid m,\quad
 \ell=2+\lfloor\log_2|m|\rfloor,\qquad h=n-\ell,\qquad
 \gamma=\log_2 3,\qquad b_r=\lceil\gamma r\rceil .
$$
Denote the fourth norm over **all** levels $2\le n\le N_0$ with this pair $(h,r)$ by $f_{h,r}$. We take missing entries as zero. The feasible range is $h\ge\lfloor\gamma r\rfloor$. Above the right boundary, for $r>0$ and $h>b_r$, both $2x$ and $2x/3$ stay centered and preserve $m$. Each map is injective on the packet. The image level is at least two. Minkowski in (Q2) at $t=1$ gives
$$
             f_{h,r}\le(2f_{h-1,r}+f_{h-1,r-1})/3 .                  \tag{Q3}
$$

Use the left inputs at $(h,0)$, and the two right inputs at $(b_r-1,r),(b_r,r)$ for $r\ge1$. A separate floor input $(b_r-1,r)$ never serves as a parent in (Q3). We can combine the two inputs at index $r$ into their fourth norm, placed at $(b_r,r)$. This preserves the sum of fourth powers of the inputs and can only increase the propagated interior bound.

Temporarily restrict **only the boundary inputs** to levels $n>20$ and divide these norms by $M$. Write $c_h$ for the normalized left input and $d_r$ for the normalized combined right input. We will prove bounds
$$
    \sum_{j\ge h} c_j^4\le A_h,\qquad
    \sum_{k\ge r} d_k^4\le B_r .                                  \tag{Q4}
$$
Take $M>0$, as already follows from the level one parity. On the left union the trit coordinate is a unit and $|x|<2^{-h-1}$. On the right union $v_3(x)\ge r$ and $1/8<|x|<1/2$. The tighter conditions specifying individual packets are unnecessary for (Q4).

Let $v_{h,r}$ be the linear evolution from $c,d$ with left value $c_h$, value $d_r$ at $h=b_r$, zero at $h<b_r$ for $r>0$, and equality in (Q3) elsewhere. We will show
$$
                       \sum_{h,r}v_{h,r}^4\le .847752.              \tag{Q5}
$$
In §6 we restore the omitted levels and conclude (Q1).

## 2. Short cumulative bounds by ordinary Fourier transforms

Take $L=2^{20}$. For either union $\mathcal B$ in §1, apply Minkowski to (Q2) at $t=20$ before summing over lifts. The fourth norm of the boundary, divided by $M$, is at most
$$
   \sum_{q=0}^{20}
     \sup_y \left(\sum_{\substack{x\in\mathcal B\\
                         L3^{-q}x=y}}|P_{20,q}(x)|^4\right)^{1/4}.        \tag{Q6}
$$
Indeed the output $y$ has level $n-20\ge1$ and the fourth-power sum of $F(y)$ is at most $M^4$. The supremum can be taken separately for each $q$.

By negation take $0\le y\le 1/2$. For $-L/2\le j<L/2$ set
$$
            z=(y+j)/L,\qquad x=3^q z-I,\qquad I\text{ the nearest integer to }3^q z.
$$
These are precisely the lifts when $y$ is dyadic. There are no centering ties in $x$ at the levels under consideration. Now $3^{-q}x=z$ in the dyadic group. Therefore $P_{20,q}(x)$ is the ordinary Fourier transform on $j\bmod L$ of the coefficients
$$
        w_q\exp(-2\pi i\,yD_{20}/L),\qquad
        w_q=2^{20-q}/3^{20},
$$
at positions $D_{20}\bmod L$ from the words of grade $q$. These positions are distinct within the grade, by the parity dictionary.

For $q=0$, use at most $L/2^h$ points in the left arc for $0\le h\le20$ and $\lceil L/3^r\rceil$ in the right residue class. For the latter, $x=(y+j)/L$ and $j$ must lie in one class modulo $3^r$. For $q\ge16$ bound the whole grid by its squared maximum times its sum of squares. Parseval gives a contribution to (Q6) of at most
$$
         \sum_{q=16}^{20} w_q\bigg(L\binom{20}{q}^3\bigg)^{1/4}< .000102 .
$$

### Lift restrictions for grades 1 through 15

Take a grid $y_0=m/64$, $m=0,\ldots,32$. At either endpoint of an interval allow all $j$ for which a boundary condition could hold anywhere in that interval. The variable $3^q z$ varies by at most $\delta=3^q/(64L)<1/4$.

* For the left union we need $3\nmid I$. The distance of $3^q z_0$ to the nearest integer prime to three, with $z_0=(y_0+j)/L$, must be at most $2^{-h-1}+\delta$. In units of $1/(64L)$ the bound is $2^{25-h}+3^q$. The function `sample` finds the largest allowed $h$ up to 20 and then takes suffix sums.
* For the right union we need $3^{\min(q,r)}\mid I$ and the distance to $I$ must be in $[1/8-\delta,1/2+\delta]$. There is at most one possible multiple of three. If nonzero it has trit order strictly below $q$, since $|z|\le1/2$. Add it through that order using suffix sums.
* For $I=0$ add the whole eligible central arc through index $q$. For $r>q$ only this arc is possible and $j$ must be in one residue class modulo $3^{r-q}$. Take the largest class sum, computing successive smaller moduli by folding the array of class sums.

The two endpoints may use different maximizing classes and different sets of eligible indices. Each endpoint bound holds for the actual index set of every fixed $y$ in the interval. The code uses integer distances after multiplying by $64L$.

### Interpolating a whole column

Take linear interpolation between the two endpoint transforms. For a word with $D=D_{20}$, the error in its coefficient is at most
$$
              E_D=w_q\min\big(2,\ 5D^2/(64L)^2\big).
$$
This follows by the second derivative bound for the scalar exponential, or for all its real projections. The error transform on all $j$ has fourth norm at most the fourth norm of the transform of the positive coefficients $E_D$. Indeed expansion and orthogonality leave only quadruples with the two pair sums equal modulo $L$, to which one can apply the triangle inequality termwise. This comparison uses the even integer exponent four.

By Minkowski, use the larger endpoint norm plus this full-grid error norm, separately for each grade. The C++ helper outputs the fourth powers before taking roots, in units $2^{-116}$. The script `short_bounds` takes all roots upward, adds the omitted grades, and raises the resulting bounds to the fourth power. For instance the fourth roots of $A_0,B_1$ are bounded by $.517198,.435524$, respectively. For indices above 20 we can still use the bounds at index 20 by inclusion.

## 3. Longer boundary unions

Use real and trit phases $(a,u)$ as in §2 of [Six](../bands/SIX.md). On $\mathbb Z[1/3]$ the character of $z$ is $\exp(2\pi i(az-\{uz\}_3))$. For a dyadic $x$ take $a=u=x$. Write $R_t,W_t$ for the suprema of $G_t$ on $(a,0)$ with $1/8\le |a|\le1/2$, and $(0,u)$ with $u$ a trit unit, respectively. Use $R_t^*,W_t^*$ for the **sum over grades of the corresponding suprema** of $|P_{t,q}|$. All four bounds decrease weakly with $t$. For the starred versions this follows by appending one bit and taking a supremum before summing over grades.

On the left union apply (Q2) with $t=h$. For fixed $q$ the output map is injective, since $2^h(x-x')$ would be an integer of absolute value below one in case of equality. All input levels exceed $h$. The real perturbation from $(0,u)$ increases either trit bound by at most
$$
 \delta_h=.63(7/9)^h,
$$
using $2\pi\,2^{-h-1}\mathbb E(D_h/3^{Q_h})$ and $\mathbb E(D_h/3^{Q_h})=((14/9)^h-1)/5$. For the starred estimate use the expectation restricted to the individual grade before summing. By (Q2) we may take
$$
             A_h=(W_h+\delta_h)^3(W_h^*+\delta_h).
$$

On the right union take $t=\lfloor3r/2\rfloor$. Each input level exceeds $t$, and the output map for each grade is injective since $2^t(x-x')$ would be an integer divisible by $3^r$ of magnitude below $2^t<3^r$. For $q\le r$ the phase is purely real. Use the binomial probabilities for the remaining grades, with total $\epsilon_r=\Pr(Q_t>r)$. Thus we may take
$$
             B_r=(R_t+\epsilon_r)^3(R_t^*+\epsilon_r).
$$
Use exact binomial tails for $t<90$ and Hoeffding's upper bound $\exp(-2t/9)$ afterwards. In particular, retaining grade maxima improves both bounds even when only the unstarred estimate decays with $t$.

The helper `quartic_pure.cpp` gives the following bounds, rounded upwards, after interpolation as detailed in §7.

| Region | $t$ | Peak | Sum of grade maxima |
|---|---:|---:|---:|
| Pure trit | 27 | .002970 | .003296 |
| Pure real | 28 | .018946 | .025487 |

The full output includes real lengths $16,18,\ldots,28$ and trit lengths $22,27$. Starting at 16, take a mesh from $n$ to $n+\max(1,\lfloor n/30\rfloor)$ until at least $32768$. Use all preceding applicable estimates, the new direct estimates where available, and the recurrence (9) of [Six](../bands/SIX.md) with the same certified active bound $.37$ and rounding rules as in that proof. Apply that recurrence only to the unstarred estimates. Between mesh points use monotonicity. The routine `budgets` takes the smallest applicable bounds through index $16384$ and then their prefix minima.

For later use, for $j\ge 16384$ we may take
$$
               A_j^{1/4},B_j^{1/4}\le 3j^{-9/10}.
$$
Indeed (10) of [Six](../bands/SIX.md) gives $R_t,W_t\le(10/t)^{6/5}$. Both perturbations at index $j$ are at most $j^{-2}$ by their exponential estimates, checked at $16384$ and then by monotonicity of the ratios. Thus the two unstarred factors including perturbations are at most $(11/j)^{6/5}$ and $(8/j)^{6/5}$, respectively. The starred factors including perturbations are at most $.005,.027$. The script checks $11^{18/5}\cdot .005<81$ and $8^{18/5}\cdot .027<81$.


## 4. Charging the finite heat sum

Here are two useful rules for nonnegative inputs $x_i$ in a finite consecutive range, with cumulative bounds $\sum_{k\ge i}x_k^4\le U_i$. Take $U_i=0$ immediately after the range and put $z_i=U_i-U_{i+1}\ge0$. We can use this convention on any truncated prefix of an infinite input. For any nonnegative prices $\lambda_i$,
$$
      \sum_i\lambda_i x_i^4\le \sum_i z_i\max_{k\le i}\lambda_k.
$$
This follows by increasing the prices to their prefix maxima and summing by parts.

**Rule for a nonnegative matrix.** Let $P$ be such a matrix and let $a$ be any strictly positive test vector. By Hölder in each row,
$$
  \sum_j(Px)_j^4
     \le \sum_i \frac{\big[P^\top(Pa)^3\big]_i}{a_i^3}\,x_i^4,       \tag{Q7}
$$
where the cube is entrywise. The coefficients on the right can be used as prices separately on each input sequence. This retains their common effect on the interior rows.

**Rule for a weighted first moment.** For $g_i>0$ take weights $w_i\ge g_i^{4/3}$. Partition the range into consecutive blocks $I$ with $Z_I=\sum_{i\in I}z_i>0$, $W_I=\sum_{i\in I}w_i$, and $Z_I/W_I$ nonincreasing from left to right. Then
$$
            \sum_i g_i x_i\le \sum_I (Z_I W_I^3)^{1/4}.             \tag{Q8}
$$
Indeed Hölder on a block gives $(X_I W_I^3)^{1/4}$, where $X_I=\sum_{i\in I}x_i^4$. Linearize the concave fourth root at $Z_I$. The slopes $(W_I/Z_I)^{3/4}/4$ are nondecreasing, so the sum of the linear terms in $X_I-Z_I$ is nonpositive by the cumulative bounds. The algorithm `groups` starts with singletons and pools consecutive blocks whenever the ratio on the left is at most the one on the right. The merged ratio is their weighted mean, and the last budget is positive here. This gives the required partition.

Apply (Q7) with $P$ the map from the two input sequences to all entries of $v$ at $0\le h<H=4096$. Truncate each input at its last appearance in this range. For a test vector take the blocks from the second rule on each sequence with all $w_i=1$, and use the fourth root of $Z_I/|I|$ throughout each block, rounded upward. No feasibility condition on this test vector is needed.

To compute $Pa$, first write the left input of row zero. At each subsequent row write the new left value and update the old positive indices by $(2v_r+v_{r-1})/3$. Append the new right value exactly when the row has index $b_r$ for some $r>0$. The dates come from the bit lengths of $3^r$. In the reverse sweep add each forward row cubed to the current adjoint. Record the adjoint at the left input and zero it, and if applicable record and remove the last entry corresponding to a new right input. Propagate the rest by $(2u_r+u_{r+1})/3$ with $u$ extended by zero. This implements $P^\top$ since the overwritten positions do not depend on the preceding row.

The script uses $S=10^{15}$. Fourth-power budgets are in units $S^{-4}$, the forward sweep in $S^{-1}$, and the transpose sweep in $S^{-3}$. Round all nonintegral divisions up. The prices in (Q7) are rounded upward in units $S^{-1}$ before the prefix maxima. The two charges through $H-1$ are at most $.173094$ on the left and $.242744$ on the right.

## 5. Infinite heat tail

For the unrestricted binomial kernel $K_n=\operatorname{Bin}(n,1/3)$ we use
$$
           \|K_n\|_4^4\le \frac1{3n^{3/2}},\qquad n\ge2048 .          \tag{Q9}
$$
To verify this let $\phi(\theta)=(2+\exp(i\theta))/3$. By Fourier inversion the fourth-power sum is at most the integral with normalized measure on $[-\pi,\pi]^3$ of
$$
 |\phi(\theta_1)\phi(\theta_2)\phi(\theta_3)
                       \phi(\theta_1+\theta_2+\theta_3)|^n .
$$
We have $|\phi(\theta)|^2=1-(8/9)\sin^2(\theta/2)$. For $|\theta|\le1/2$ this is at most $\exp(-.217\theta^2)$, by $\sin^2(\theta/2)\ge(\theta/2)^2(1-\theta^2/12)$. If any of the four arguments has distance from $2\pi\mathbb Z$ above $1/2$, the integrand is at most $\exp(-n/40)$. Otherwise the sum of the first three has no wrap. Extending the Gaussian integral to $\mathbb R^3$ gives an upper bound of $(2\pi\cdot .217 n)^{-3/2}/2$, since the quadratic form $\sum\theta_i^2+(\sum\theta_i)^2$ has determinant four. The exceptional contribution is below $.001 n^{-3/2}$ by checking at 2048 and using monotonicity. As $(2\pi\cdot .217)^3>12/5$, this proves (Q9).

### Early and late inputs to one row

Fix a row $h\ge H$ and a cutoff date $J$ with $h-J-16\ge2048$. Let $k$ be the largest index with $b_k\le J$. Consider the map from inputs to row $h$. It is nonnegative and has both row and column sums at most one. The row assertion follows by running the averaging recursion on unit inputs. A column starts as a single unit, then under a homogeneous step its mass is preserved or lost through deletion or a boundary overwrite.

For a right input at $b_r$, let $\sigma_r$ be the column mass after 16 further rows. This is evaluated exactly by starting with a singleton and applying the homogeneous updates, appending zero at each new right endpoint. No mass moves to the left of that starting coordinate. One has $\sigma_r\le2/3$ from the first step, since its rightward move is either outside the wedge or overwritten by a new right input. Similarly a left input has at most $1/3$ of its mass after the first step, since the left value is overwritten.

For the inputs through $J$ define
$$
       m_J=\tfrac13\sum_{i=0}^J c_i+\sum_{r=1}^k\sigma_r d_r .
$$
After 16 rows from each input, dropping all further deletions or overwrites can only increase its contribution. By (Q9), convolution and the triangle inequality, the fourth norm at row $h$ from these earlier inputs is at most $m_J/(3(h-J-16)^{3/2})^{1/4}$. For the remaining inputs use the row and column sum bounds. Jensen on each row followed by the column bound gives fourth-power sum at most $A_{J+1}+B_{k+1}$. Thus
$$
    \|v_h\|_4\le
    \frac{m_J}{(3(h-J-16)^{3/2})^{1/4}}
                         +(A_{J+1}+B_{k+1})^{1/4}.                  \tag{Q10}
$$
Use (Q8) on each input prefix for $m_J$. The weights $g_i^{4/3}$ are rounded upward in units $S^{-1}$ by integer cube comparisons. Each fourth root in (Q8) is rounded up in the same units.

### Summing the tail

For $4096\le h<10^{12}$ cover the dates by intervals starting at $t=4096$ and stepping to $\min(t+\lfloor t/10\rfloor,10^{12})$. On each interval including the left endpoint and excluding the right one, choose
$$
         J=\min(16383,\lfloor 5\sqrt t/2\rfloor).
$$
Use (Q10) with the time in its denominator replaced by $t$, and floor the square root there. Both terms are rounded upward in units $S^{-1}$. Summing the fourth powers over the intervals gives at most $.374792$.

For the remaining rows take $J=\lfloor h/4\rfloor$. A single bound for $m_J$ suffices. Up to index $D=16384$ in **each** sequence, (Q8) gives weighted mass at most $2.803422<3$. For either sequence the total unweighted mass from index $D$ onwards is at most
$$
             \sum_{a\ge0}3(2^aD)^{-3/20}<33/4.
$$
This follows by Hölder on dyadic blocks and the estimate at the end of §3, using $D^{-3/20}<1/4$ and $2^{-3/20}<10/11$. The weights on the two tails are bounded by $1/3$ and $2/3$, respectively. Therefore $m_J<12$. Here $h-J-16\ge h/2$ and both $J+1,k+1$ exceed $h/8$. The late term of (Q10) is at most $3\cdot 2^{1/4}(h/8)^{-9/10}\le h^{-3/8}$. We obtain
$$
 \sum_{h\ge10^{12}}\|v_h\|_4^4
    \le 13^4\sum_{h\ge10^{12}}h^{-3/2}
    \le 2\cdot13^4/\sqrt{10^{12}-1}\le .057123 .
$$
Summing the four charges in the certificate before rounding to millionths gives (Q5).

## 6. Restoring the small levels

Use the same folding of the two right inputs on the levels $2\le n\le20$ without normalizing, and denote the corresponding linear heat evolution by $w$. There are only finitely many nonzero inputs, bounded uniformly in $N_0$. By comparison with undeleted binomial kernels and (Q9), each individual input has uniformly bounded fourth norm on all rows together. Thus $\|w\|_4$ is uniformly bounded by the triangle inequality. In fact each unit impulse contributes a fourth-power sum of at most $2048+\sum_{n\ge2048}(3n^{3/2})^{-1}$.

The combined boundary at each index for all the levels is at most the sum of the two corresponding norms for low and high levels. After folding, the heat bound therefore dominates the total fourth-power sum at levels at least two by $\|Mv+w\|_4^4$. Level one adds at most one. Consequently
$$
          M\le1+\|w\|_4+(.847752)^{1/4}M .
$$
This bounds $M$ independently of $N_0$ and proves (Q1).

## 7. Numerical enclosures

### Pure phases

The recurrence in §2 of [Six](../bands/SIX.md) appends one bit. In the real calculation the angle for the incoming one at grade $q$ and date $t$ is $-2^t a/3^q$ in turns. Use all mesh points $a\in[1/8,1/2]$ with denominator $2^{24}$. Negation gives the other half. The grid index is split into its high and low 12-bit parts to reuse rotations. The maxima for the sum of norms and for each grade are taken separately. For interpolation, the error in either type of bound is at most
$$
             5\cdot 2^{-48}\,\mathbb E[(D_t/3^{Q_t})^2] .
$$
For the sum of grade maxima use the corresponding separate errors restricted by $Q_t=q$, then sum over $q$. The script checks the second moment below $107000000000$ at all lengths through 28 by appending bits in exact rational arithmetic.

For the trit calculation use all unit residues modulo $3^{13}$, with smaller grades using the reductions they need. For grades above 13, split by the date of the fourteenth one. Its preceding prefix of length $l$ has grade 13, and the remaining bits have total absolute weight one. For a fixed final grade $q$ the bound is
$$
  \sum_{l=13}^{t-1}\tfrac13\sup_{u\ {\rm unit}} |P_{l,13}(0,u)|
                                      \Pr(Q_{t-l-1}=q-14).
$$
This follows by conditioning on the remaining bits and using the fixed prefix grade. The sum over $q>13$ is bounded by the sum of the first two factors over $l$. This single bound `spill` is added to both the peak over unit residues and the sum of separate grade maxima.

The arithmetic in `quartic_pure.cpp` uses the fixed-point bounds of §7 of [Six](../bands/SIX.md) with $U=2^{29}$. The complex error after $t$ steps is at most the iterate from zero of $e\mapsto(1+110/U)e+120/U$, below $10000/U$ through length 28. Each computed norm adds these 10000 units after an exact integer ceiling square root. The angle denominator is now as large as $3^{28}2^{24}$ and uses signed 128-bit arithmetic. Four times the numerator is below $2^{55}$, so the residual after rounding to the nearest quadrant fits in a signed 64-bit integer. The other products obey the same bounds as in that proof.

### Lift transforms

In `quartic_masks.cpp` all coefficient and transform calculations use $V=2^{51}$ units per one. For an angle in turns reduce to the nearest quadrant and compute cosine through degree 16 and sine through degree 17 on $[-\pi/4,\pi/4]$. The script verifies $\lfloor V\pi/2\rfloor=3537118876014220$ by Machin's identity and alternating-series bounds. The angle error is at most $2/V$ and each Taylor remainder is at most $1/V$. The squared argument has magnitude below one. Each exact intermediate Horner polynomial has absolute value below two by summing its coefficient magnitudes. A truncation of the squared argument thus costs at most $2/V$ per Horner step, and the coefficient and multiplication truncations at most $2/V$ together per step. Counting also the final multiplication in the sine gives complex error below $128/V$.

The word enumeration stores $D_{20}$ in a bit-reversed slot modulo $L$. It starts at zero, leaving $D$ fixed for a zero and replacing it by $3D+2^t$ for a one at index $t$. For each grade, the array at the ordinary grid point $m/64$ is initialized with $w_q$ rounded down and the fixed-point rotation for $-mD/(64L)$. This costs at most $(3+128w_q)/V$ per coefficient. For the interpolation error transform the input is a truncated approximation of $E_D$ with error at most $3/V$, since the factor multiplying $w_q$ is at most two. The butterfly procedure is the radix-two discrete Fourier transform with negative sign, unnormalized. Each complex multiplication uses integer truncation in the two coordinates.

For one final output its butterfly tree has disjoint input subtrees at each depth. The exact sum of input magnitudes is at most two. Thus, in units $1/V$, all twiddle-factor errors applied to exact subtree values at any one depth contribute at most $256$ together. Each butterfly multiplication contributes an additional truncation error below two units. Previously incurred errors propagate by at most $1+128/V$ per depth. The resulting absolute error is bounded by
$$
  (1+128/V)^{20}\big(3L+128+20\cdot256+2(L-1)\big)/V < 3/2^{29}.
$$
The same bound holds for intermediate values, so all transformed complex coordinates have magnitude below $3V$ in integer units. The code `pow4` takes a ceiling norm in units $2^{-29}$, corrects the square-root seed by exact comparisons, then adds three units for these errors.

The word integer satisfies $D_t\le3^t-2^t$ by induction. Angle numerators, factorials through $18!$, coefficients and intermediate complex coordinates fit in signed 64 bits. Complex products and the coefficient products for interpolation fit in signed 128 bits. For the fourth-power accumulators, Parseval on either exact grid gives an upper bound $4L(5/9)^{20}<34$ on the sum of squares, since error coefficients are at most twice the word probabilities. The rounded upper norm at each of the $L$ places differs from the exact norm by at most $7/2^{29}$. The sum of their squares is then below 36 and their maximum below three. Hence the sum of their fourth powers is below $324$, or $324\cdot2^{116}<2^{127}$ in integer units. All partial sums used for each boundary are subsums of such a total.

[additive]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/ADDITIVE.md
