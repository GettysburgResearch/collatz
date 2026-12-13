# An exact depth-24 moment for parity differences

**PROPOSED, written proof with an integer certificate.** We use the shortcut
$T(x)=(3^b x+b)/2$ for $b=x\bmod 2$, with $x\ge0$.
Let $\mu_j$ be the probability on $\mathbb Z/2^j$ obtained by drawing
j independent departure bits of bias $p=13/21$ towards one and taking
their unique initial residue. Put $Q_j=\mu_j*\check\mu_j$ for the
difference law. Then
$$
 \sum_x Q_j(x)^{10}\ll 2^{-9j}\lambda^j,\qquad
             \lambda=1.006965.                                      \tag{1}
$$

This uses the rearrangement method of
[PR 237, SORTED](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/tensor/SORTED.md).
The new choices are the moments and bias, the depth, and an integer
autocorrelation calculation using seven different prime fields. We
include the proof so (1) can be checked without the earlier numerical
estimates. The use of several representations was suggested by
[Lichtman's two trace calculations](https://github.com/primitiveprime/TwinGoldFqt).
Here the finite fields certify a single exact integer convolution.
There is no claim of a weight bound on the dynamical system.

## Passing from depth 24 to all depths

Write $A_j=2^j Q_j$ and $B_j=2^{-j}\sum A_j^{10}$, with $A_0=1$.
The parity law is consistent under truncation since
$$
                 T^s(x+2^s y)=T^s(x)+3^{q_s(x)}y
$$
for nonnegative integers, where $q_s$ counts odd departures. This
also proves bijectivity of the length-s parity code by induction.

At a fixed depth r let $H=A_{r-1}$ lifted periodically and
$D=A_r-H$. Sort H and $|D|$ **separately** in nondecreasing order
to give lists $b_i,d_i$ of length $2^r$. Use
$$
 C_r=2^{-r}\sum_i
      \frac{(b_i+d_i)^{10}+(b_i-d_i)^{10}-2b_i^{10}}2.
$$
For $j\ge r$ we have
$$
                   B_j-B_{j-1}\le C_r B_{j-r}.                     \tag{2}
$$

Indeed, denote the Fourier transform of $\mu_j$ by $F_j(t)$ with
character $\exp(2\pi itx/2^j)$. Orthogonality expresses the left side
of (2) as the sum of $\prod_{\ell=1}^{10}|F_j(t_\ell)|^2$ over
$\sum t_\ell=0\bmod2^j$ with at least one odd frequency, since even
frequencies give the previous depth. Specify the even positive
number h of odd frequencies and their positions.

Expose each of the 20 independent initial words of length $j-r$.
If its starting residue is u and grade is a, its full starting
residue has the form
$$
              u+2^{j-r}3^{-a}(Y-T^{j-r}u)\pmod {2^j},
                     \qquad Y\sim\mu_r .
$$
Thus each exposed pair gives fresh factors $F_r(U_\ell t_\ell)$ and
$\overline{F_r(V_\ell t_\ell)}$ for odd units U,V, times phases.
Writing $t_\ell=u_\ell+2^rv_\ell$ fixes $\sum v_\ell$ modulo
$2^{j-r}$ once the $u_\ell$ are chosen with sum zero modulo $2^r$.
Orthogonality in the v variables forces all ten exposed pair
differences to agree modulo $2^{j-r}$. The factor is $2^{9(j-r)}$
times a phase. This magnitude times the probability of agreement
is $B_{j-r}$.

For each such exposure the remaining absolute sum is bounded by
$$
 \sum_{\boldsymbol u}\prod_\ell
             |F_r(U_\ell u_\ell) F_r(V_\ell u_\ell)|,
$$
with sum zero and prescribed parities as before. Cauchy–Schwarz
reduces this to the geometric mean of two sums with identical
multipliers on both sides. For one such sum, orthogonality at r
gives
$$
 2^{-r}\sum_x\prod_{\ell\ {\rm even\ slot}} H(U_\ell^{-1}x)
                  \prod_{\ell\ {\rm odd\ slot}}D(U_\ell^{-1}x).
$$
Indeed inversion over even frequencies gives H and the rest gives D.
Every multiplier permutes the entries. Taking absolute values bounds
this by $2^{-r}\sum_i b_i^{10-h}d_i^h$, since a common increasing
order maximizes products summed over indices. To see this last fact,
expand nonnegative entries as integrals of indicators above thresholds.
Each intersection of threshold sets has size at most that of the
smallest set, attained by the common order. Summing all positive even
h with their binomial multiplicities gives (2).

At $r=24$ the checked bound is
$$
              C_r\le 0.008164855 <(\lambda-1)\lambda^{23}.
$$
Induction using (2), enlarging the constant for $0\le j<24$, gives
$B_j\ll\lambda^j$ and hence (1).

## Certificate

Run `python -B check_moment.py` here with Python 3 and a C++17
compiler supporting unsigned 128-bit arithmetic. The
[wrapper](check_moment.py) checks the constants, compiles the
[integer transform](moment.cpp) and verifies the final moment by
rational arithmetic. No third-party Python packages are needed.

Let $N=2^{24}$ and $w_x=13^{q_{24}(x)}8^{24-q_{24}(x)}$ for
$0\le x<N$. Put $t_x=\sum_y w_y w_{y+x\bmod N}$. Then
$A_{24}(x)=Nt_x/21^{48}$. Compute the circular autocorrelation
modulo each prime in the program by a Fourier transform in that
field, multiplying opposite frequencies and inverting. The inverse
factor $N^{-1}$ is included at the next step. Primality and divisibility
of each $p-1$ by N are checked, and the root raised to $N/2$ is
verified to be $-1$. The transform uses bit reversal followed by
radix-two butterflies. Splitting the defining sum into even and odd
indices gives, at j and $j+h$ for a transform of length $2h$, the
two values $U_j\pm\omega^j V_j$ using the two length-h transforms
and the corresponding primitive root. This proves the recursive
algorithm. Unsigned 32-bit sums are safe as every prime is below
$2^{31}$, and modular products use 64 bits. Direct iteration for
the weights fits in 64 bits since $T^j(x)+1\le (3/2)^j(x+1)$.

For the product M of the seven primes, define
$c_p=[t_x(M/p)^{-1}]_p$ in $[0,p)$. Then
$\sum c_p/p\equiv t_x/M\bmod1$ by the Chinese remainder theorem.
Since
$$
 7\,2^{-64}M < N8^{48}\le t_x\le21^{48}<M,
$$
the unsigned 64-bit sum of the seven $\lfloor2^{64}c_p/p\rfloor$
gives an integer $a_x$ satisfying
$$
                    0\le2^{64}t_x/M-a_x<7.
$$
There can be no wrap past the integer part of the exact sum during
rounding. The wrapper verifies $NM/21^{48}<218513996$.
For $x<N/2$ put $y=x+N/2$. The values of H on this pair are
the half-sum of $A_{24}(x),A_{24}(y)$, and the two D values are
opposite half-differences. Thus upper bounds in millionths are
$$
 1+\left\lfloor\frac{(v+14)\,218513996\,10^6}{2^{65}}\right\rfloor,
 \qquad v=a_x+a_y\ \text{or}\ |a_x-a_y|.
$$
The numerator fits in 128 bits. The program checks the result fits
in 32 bits. Sorting these two arrays of length $2^{23}$ and using
the same average as on the full array can only increase the bound
because the polynomial defining $C_r$ has nonnegative coefficients
on expansion. The wrapper checks the sorted histogram and evaluates
that polynomial exactly. On replay the upper coefficient rounded up
in billionths was 8164855.

## Intercept version

All logarithms below are binary. Write $\gamma=\log 3$,
$d=\log(13/8)/\gamma$, $\theta=9/20$ and
$$
 B=\log(21/8)+(\log\lambda)/20-d<0.95088985,\qquad
             (20/11)(1-B)>.089291.                                \tag{3}
$$
The wrapper checks (3) with the odd-power expansion of
$\log_e x=2\operatorname{atanh}((x-1)/(x+1))$ and a geometric tail.

Let W range over any list of distinct l-bit words of the same grade g.
Write $2^l T^l x=3^g x+D_W$ on W. If $P(t)$ counts ordered pairs
of words with $D_W-D_{W'}=t$ as integers, then
$$
 \frac1{10}\log\sum_t P(t)^{10}
                     \le -\frac9{10}l+2Bl-2d(\gamma g-l)+O(1).      \tag{4}
$$
In fact reduction modulo $2^l$ can only increase the moment, and
$D_W\bmod2^l$ is the starting residue times the fixed unit $-3^g$.
Each word has mass $(8/21)^l(13/8)^g$ under the reference law.
Apply (1) with these weights removed. This proves (4) for arbitrary
subsets without a conditional independence assumption.
