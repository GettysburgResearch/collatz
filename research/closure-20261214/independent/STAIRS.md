# Ceiling compositions, reflections and a test on one Fourier coefficient per scale

**Proposed written results.** Use positive odd Collatz states $2^{a_i}x_{i+1}=3x_i+1$. For an arbitrary tape of positive integers $a_i$ compare the integer staircases
$$
   U_a(k)=\left\lceil\frac{3k}{2^a}\right\rceil,\qquad
   V_a(k)=\left\lceil\frac{3k-1}{2^a}\right\rceil .
$$
A prescribed tape now acts on **all** integer probes $k$, using no parity test on a probe. Write $U^{(n)},V^{(n)}$ for compositions in time order, starting from $a_0$ and using $n$ symbols. Both start with the identity. The centered map $V_a$ fixes $0,1$ and satisfies $V_a(1-k)=1-V_a(k)$, all independently of $a$.

Put
$$
  t_i=\sum_{j<i}a_j,\quad N_i=2^{t_i},\quad
  \lambda_i=N_i/3^i,\quad w_i=\lambda_i/3,\quad
  M_n=\sum_{i<n} w_i,\quad
  R_n=\sum_{i<n} (2^{a_i}-1) w_i=2M_n-1+\lambda_n.
$$
Define the periodic displacements
$$
    B_n(k)=\lambda_n U^{(n)}(k)-k,\qquad
    C_n(k)=\lambda_n V^{(n)}(k)-k,\qquad
    P_n=B_n-C_n.
$$
The period $N_n$ follows by following a shift of the probe by $N_n$. It produces a shift by $3^n$ after the last symbol.

## Finite reflection theorem

There is exactly one class $z_n$ modulo $N_n$ such that
$$
    B_n(z_n+h)=M_n+C_n(h) \quad\text{for every integer }h.              \tag{1}
$$
The $z_n$ are compatible in $n$. For any representative $x$ of this class,
$$
 \begin{split}
 U^{(n)}(x+h)&=U^{(n)}(x)+V^{(n)}(h),\\
 B_n(x+h)+B_n(x+1-h)&=R_n,\\
 U^{(n)}(x+1)-U^{(n)}(x)&=1 .
 \end{split}                                                         \tag{2}
$$
The maximum of $B_n$ is $R_n$ and occurs precisely at $k\equiv2z_n+1\bmod N_n$. The minimum is zero, only at $0\bmod N_n$.

For $n>0$, $x$ represents $z_n$ if and only if the first $n$ equations $2^{a_i}x_{i+1}=3x_i+1$ can be followed integrally from $x$. Every departure is then odd. The parity of the **final** $x_n$ is free here. Consequently an infinite tape describes a positive odd orbit precisely when the coherent center is itself a positive ordinary integer. There is no a priori bound on the digits of that center.

### Proof

Let $b_i(k)$ be the least nonnegative residue of $-3U^{(i)}(k)$ modulo $2^{a_i}$. Then
$$
  2^{a_i}U^{(i+1)}(k)=3U^{(i)}(k)+b_i(k),\quad
  B_n(k)=\sum_{i<n}w_i b_i(k),\quad
  k\equiv-\sum_{i<n}w_i b_i(k)\pmod {N_n},                            \tag{3}
$$
where denominators that are powers of three use modular inversion. Equation (3) gives an injection from $k\bmod N_n$ to digit lists, hence a bijection by cardinality. Therefore the digits are independent uniform in their respective ranges for the uniform probe. In particular $B_n$ has mean $R_n/2$, and the extreme lists are unique.

The center $z_n$ is the input with all digits equal to 1. Integrality of the prescribed affine steps is equivalent to those digits, by the unique residue choice at each step. Substituting an arbitrary integer shift alongside an orbit with digit 1 gives
$$
 U_{a_i}(x_i+h)-x_{i+1}=\left\lceil(3h-1)/2^{a_i}\right\rceil.
$$
Iteration gives (1) and the first identity in (2). Conversely (1) determines the shift because $B_n$ has a unique minimum modulo $N_n$. The reflection follows by pairing $h,1-h$ and using $\lambda_n V^{(n)}(h)+\lambda_n V^{(n)}(1-h)=\lambda_n$. Pairing the minimum with the maximum gives the maximizing residue.

## Escape as an exact symmetry of a nonnegative sequence

Consider any tape satisfying
$$
                          \sum_{i\ge0}\lambda_i<\infty.                  \tag{4}
$$
Let $M=\lim M_n$, $R=2M-1$. We have $M\ge1$ by $a_i\ge1$. Both $B_n,C_n$ converge uniformly to continuous functions $B,C$ on the binary integers $\mathbf Z_2$. In fact the omitted part of $B_n$ costs at most $R-R_n$ by (3). For $C_n$ one can use the shifted digits of (1), or note that the step translation belongs to $[-1,2^{a_i}-2]$. Let $P=B-C$ and write $z$ for the coherent center in $\mathbf Z_2$. Equations (1) and (2) give
$$
    P(k)=M+B(k)-B(k+z),\qquad
    B(2z+1-k)=R-B(k).                                                  \tag{5}
$$
Here $P\ge0$ because $U_a\ge V_a$ and both are nondecreasing.

Put $W(k)=1+B(k+1)-B(k)$, defined on the whole of $\mathbf Z_2$. It is nonnegative, as is seen by taking the limit of the nonnegative scaled integer widths at each ordinary $k$ and then using density. Its Haar mean is one.

**Equivalent conditions for a tape with (4)**

1. It comes from a positive odd orbit.
2. $B$ attains its maximum at some positive integer greater than one.
3. There is a positive integer $x$ such that $W(x+h)=W(x-h)$ for all integer $h$.

Each describes escape, even if the rate of growth is zero on the logarithmic scale. In (3) the only possible center is $x=z$. In particular $W(x)=0$. If $x$ exists, the unscaled widths in (2) remain exactly one. For every pair of integers $a<b$ we then have
$$
 \left|\sum_{k=a}^{b-1} (P(k)-M)\right|\le x R.                         \tag{6}
$$

Indeed the extreme values of $B$ occur only at the respective all-zero and all-maximum digit addresses, since all weights are strictly positive. The maximum is at $2z+1$. If this is an ordinary positive integer greater than one then $z$ is an ordinary positive integer. Equation (5) gives the symmetry of $W$ about $z$. If there were a second center $x$, then $W$ would have a nonzero period $u=2(x-z)$ in $\mathbf Z_2$, by composing reflections on the dense ordinary integers and extending continuously. Hence $k\mapsto B(k+u)-B(k)$ is invariant under $k\mapsto k+1$, so constant. Its mean is zero and a nonzero period of $B$ contradicts the unique minimum. Equation (6) follows by telescoping (5).

For the choice of tapes, any ordinary escape has (4). The proof is short. A simple positive shortcut orbit has $\sum 1/x_i<\infty$ even if one keeps all its states. In $[2^j,2^{j+1})$ the length-$j$ parity words run once through all binary strings by unique lifting. At most $3^j2^{-3j/5}$ have more than $3j/5$ odd departures, by summing two to the odd count. The other starts have $j$-step images at most $2\cdot 3^{3j/5}+(3/2)^j$, by the affine recursion. Images are distinct on a simple infinite orbit, so both contributions are summable on division by $2^j$. Along the odd states,
$$
     \lambda_n x_n=x_0+M_n
        =x_0\prod_{i<n}\left(1+\frac1{3x_i}\right),
$$
so $M_n$ is bounded. Conversely (4) forces $\lambda_n\to0$, so any ordinary orbit with (4) has $x_n\to\infty$. This packing argument is also used in [ENVELOPE](../coordinator/ENVELOPE.md).
## A coefficient test that removes the unknown positive start

Use $e(v)=\exp(2\pi i v)$ and the Fourier convention $\widehat B(r/2^j)=\int B(k)e(-rk/2^j)\,dk$ with Haar probability. For every primitive dyadic frequency $\theta=r/2^j$, $j\ge1$ and $r$ odd, $\widehat B(\theta)$ is **nonzero**. More precisely, take $i$ with $t_i<j\le t_{i+1}$, let $D_l=2^{a_l}$ and set
$$
 \theta_l=\frac{r\,2^{t_l}\,3^{-(l+1)}}{2^j}\bmod1
            \quad(0\le l\le i),
$$
using the inverse modulo $2^j$. Then
$$
 \widehat B(\theta)=-\frac{w_i}{1-e(\theta_i)}
       \prod_{l<i}\frac{1-e(D_l\theta_l)}{D_l(1-e(\theta_l))}.          \tag{7}
$$
In particular this is a finite computation. In (3) terms earlier than $i$ have too short a period to contribute. Later digits have mean independent of all earlier digits, which already specify the frequency. At date $i$ the character factors as $\prod_{l\le i} e(\theta_l b_l)$. The last average of $b_i e(\theta_i b_i)$ is $-1/(1-e(\theta_i))$. The other factors follow by geometric summation. Nonvanishing holds since $t_{l+1}<j$ for $l<i$. The same argument works for any finite $B_n$ with $t_n\ge j$ and no summability hypothesis.

For $j\ge1$ form
$$
        E_j=\frac{\widehat P(1/2^j)}{\widehat B(1/2^j)}.
$$
Take just $P_n,B_n$ with any $t_n\ge j$ to compute these coefficients. Equations (1) and (5) give the same values. There is a dichotomy:
$$
\begin{array}{ll}
 \displaystyle\limsup_{j\to\infty}|E_j|\ge\sqrt2
              & z\notin\mathbf Z,\\[2mm]
 \displaystyle 2^j E_j\longrightarrow-2\pi i z
              & z\in\mathbf Z .
\end{array}                                                            \tag{8}
$$
In fact $E_j=1-e((z\bmod 2^j)/2^j)$. If $z$ is not an ordinary signed integer, its digits change infinitely often. At a cutoff right after a change the top two retained bits differ, giving the first alternative. The second follows by expansion.

Thus one open way to exclude escape is to show, for **every** tape satisfying (4), either $|E_j|\ge1$ infinitely often or $\operatorname{Im}E_j\ge0$ infinitely often. The sign cannot be discarded. The tape $a_i=1$ has $z=-1$ and (4), so an argument forcing large moduli alone fails. The exact phase identity also cautions against computing only the absolute size of a product such as (7).

## A relation between real digit laws

For independent digits $\xi_i$ uniform on $\{-1,0,1\}$, the random variable
$$
                Y=\sum_i w_i \xi_i
$$
has the same law under (4) as $B(k)-R/2+J$, with $k$ Haar in $\mathbf Z_2$ and $J$ an independent uniform variable on $[-1/2,1/2]$. Thus $Y$ has a density bounded by one. For the finite version add an independent $\lambda_n J$ to $\sum_{i<n}w_i\xi_i$ and use $B_n,R_n$ on the right. The identity follows by replacing at each $i$ a uniform interval of length $\lambda_i$ by three adjacent subintervals of length $w_i$, or an interval of length $\lambda_{i+1}$ by $2^{a_i}$ subintervals of length $w_i$. Explicitly, writing $J_h$ for the centered interval law of length $h$ and $\delta_{i,d}$ for the centered uniform digit law on $d$ sites of spacing $w_i$,
$$
       \delta_{i,3} * J_{\lambda_{i+1}}
       = \delta_{i,3} * \delta_{i,2^{a_i}} * J_{w_i}
       = \delta_{i,2^{a_i}} * J_{\lambda_i}.
$$
Iterate this identity backwards. The product of the binary digit laws is the centered law in (3). Let $n\to\infty$. The continuous marginal carries no information about whether the maximizing address is an ordinary integer.

## Cycles from the same two roundings

For a nonempty word of $n$ gaps with $\lambda_n>1$, put $c=M_n/(\lambda_n-1)$. This is its positive rational periodic starting value. The word occurs from a positive periodic integer precisely when the map $U^{(n)}$ has a fixed point $h$ with
$$
                    h=1+2c.
$$
In that case $h$ is its **greatest** fixed point, and
$$
              U^{(n)}(h-k)=h-U^{(n)}(k)\quad(k\in\mathbf Z).           \tag{9}
$$
Indeed $(\lambda_n-1)h=B_n(h)\le R_n$ at any fixed point. Equality requires the all-maximum digits. Conversely if $1+2c$ is integral, then $c$ is integral since its reduced denominator divides the odd integer $2^{t_n}-3^n$. Clearing denominators in the period equation gives $c\equiv z_n\bmod N_n$, so (1) produces the period with endpoint $c$. This also gives (9).

In the opposite direction define $F_a(h)=\lfloor 2^a h/3\rfloor$ and $G_a(h)=\lfloor(2^a h+1)/3\rfloor$, composing in reverse chronological order to obtain $F,G$. If an ordinary orbit segment starts at $x$ and ends at $y$, then for all integer probes $h$
$$
                 F(y+h)=x+G(h),\qquad G(-h)=-G(h).
$$
Each step follows from $2^a y=3x+1$. In particular $F^{-1}(x)=\{y\}$ since $G(1)\ge1$. Also $F(2y)=2x$ and $F(2y-h)=2x-F(h)$. For an ordinary cycle this gives a reflection of **all** fixed points of $F$ in the interval $[0,2x]$, interchanging its least and greatest fixed points. Indeed $F$ lies between $\lambda_n h-2M_n$ and $\lambda_n h$, so no fixed points outside that interval are possible. These tests by themselves do not exclude a cycle. They supply the exact centering condition a contraction or reflection argument would have to address.
## Replay

Run [stairs.py](stairs.py) with ordinary Python 3. It checks 214 gap words and 35,146 complete-period probes for the displacement, reflection and inverse formulas, and compares (7) at the first and last primitive frequency at each depth. The Fourier comparison uses floating point. The other checks use integer and rational arithmetic. No formal verification is claimed.
