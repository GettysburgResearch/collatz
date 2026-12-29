# A signed Hankel criterion for all positive starts

**Proposed, 29 December 2026.** This argument is self-contained and independent of the finite tables.
The idea of translating into long intervals and making a triangular array
already occurs in the project's [PR 200, §4](https://github.com/GettysburgResearch/collatz/blob/eb91086951b66923787f696801f0c3ca52a0077d/research/regularity-rigidity-20261124/global-trace-20261125/FOURIER_RIGIDITY.md).
[PR 146](https://github.com/GettysburgResearch/collatz/blob/f431078244e868dc699fad011044f0d5e7f76437/research/upper-bit-mergers/WHOLE_INTERVAL_SYNCHRONIZATION.md)
has much stronger quantitative synchronization aims. Here is a separate
qualitative proof and a spectral consequence for finite-time parity itself.
No claim of priority is made.

## Dichotomy

Write $T$ for the shortcut. Define
$$
 s_t(x)=2(T^t(x)\bmod 2)-1,\quad b_N(x)=N^{-1}\sum_{0\le t<N}s_t(x),
 \quad H_{N,M}=(b_N(i+j))_{1\le i,j\le M}.
$$
If every positive integer reaches 1 then each fixed section tends to zero.
Otherwise for **every** integer $r\ge1$ and real $C>0$, there exist
$M_0,N_0$ such that for **all** $M\ge M_0$ and $N\ge N_0$,
the matrix has at least $r$ eigenvalues below $-C$ and at least $r$
above $C$. In particular, an upper bound on the number of eigenvalues
below one fixed negative threshold along even one sequence of leading
sections with both size and time going to infinity implies Collatz.
Such a sequence exists under convergence by a diagonal argument.
The two cutoffs in the failure case are not effective from $r,C$ alone.

### Long intervals reach a common target

Call two starts equivalent if their paths meet, allowing different dates.
Given any fixed positive $q$ coprime to 6, its class contains arbitrarily
long consecutive intervals arbitrarily far out. Here is the proof.

On a common binary cylinder the current endpoints are affine functions
of a free parameter $w$, with slopes powers of 3. Refining by one bit
amounts to replacing $w$ by $2w'+e$ and advancing one step.
To merge two endpoints, first equalize their exponents. Write the larger
as $Y=3^s X+d$ in terms of the smaller-slope arm, $s>0$.
Force $X$ odd on successive steps. This is possible since its slope
is odd. While both are odd the new constant satisfies
$d'-(3^s-1)=3(d-(3^s-1))/2$. Unless that difference is zero,
integrality forces an eventual even step of $Y$, reducing $s$ by one.
In the exceptional case first force $X$ even. Then both are even,
$d$ halves, and the exception disappears. Repeat to equality.

For equal slopes the gap is fixed. One can use [Pairs §6](Pairs.md)
for this part, but the following elementary descent suffices. For a
nonzero even gap force the first arm even and halve both. For an odd
gap of magnitude greater than one, exchange arms if needed to make
the signed gap $d$ equal to 3 modulo 4. Force $X=2\bmod 4$.
The two parity words are then 01 and 10. The new gap is $(3d-1)/4$,
strictly smaller in magnitude with slopes still equal. At distance one,
put the lower input at $2\bmod 16$. The launches 2 and 3 both reach 2
in four shortcuts with two odd steps. Thus the arms agree on the whole
lifted cylinder. All refinements are possible by the odd free slope.
Merge finitely many starts one at a time, preserving all
previous equalities. Force one more odd step, so the common endpoint is
$3^a w+b$ with $a\ge1$ and $b$ a unit modulo 3. Choose arbitrarily
large $j$ with $2^j q\equiv b\pmod{3^a}$. Indeed 2 generates the units
since it has order 2 modulo 3 and $v_3(4^{3^i}-1)=i+1$ by cubing.
Solve for the positive lift and halve to $q$. This proves the claim.

### From a single exception to large negative directions

Success has $b_N(x)\to0$ by the alternating cycle. Any bad path stays
at least 3. If it has $p$ odd steps then
$3\le T^N(x)\le x(10/3)^p2^{-N}$, so
$$
 \liminf b_N(x)\ge\beta=2/\log_2(10/3)-1>0.
$$
Any two fixed equivalent starts have $b_N$ differing by $O(1/N)$
by removing their finite initial segments. A bad orbit gives a bad
odd unit $q$ by taking an odd step and removing powers of two.

Fix $d=r+1$ and a block size $L$. Pick $2d$ successive groups of
$L$ indices in order $A_1,B_1,\ldots,A_d,B_d$.
For each group choose the next index far enough inside an interval of
the class of 1 for A, or $q$ for B, to fit that index and all its sums
with previous indices into that interval. Repeat within a group.
Each double also has the right class since $T(2x)=x$. Thus the later
group determines the color of each sum, including within groups.

Order the groups by type and compress onto their normalized indicator
vectors. For fixed choices and $N\to\infty$ the compression is
$$
 L b_N(q)\begin{pmatrix}0&U\\ U^t&J\end{pmatrix}+o(1),
 \qquad U_{ij}=1_{i\le j},\quad J_{ij}=1.
$$
The error tends to zero in norm because the compression is fixed.
The inverse of U is a first difference of norm at most 2.
With $J$ removed there are $d$ eigenvalues on each side of zero of
magnitude at least $1/2$ before scaling. Restoring a positive rank-one
matrix removes at most one of the negative directions at this threshold.
Take $L>3C/\beta$ and use the min-max principle, first in the compression
and then in all larger leading sections. This proves the dichotomy.

## The analytic question

Let $e(x)=\exp(2\pi i x)$, $Q=2^{t+1}$. The signed parity $s_t$
is $Q$-periodic and changes sign on translation by $Q/2$, by the
odd slope of each $t$-step branch. Write
$s_t(x)=\sum_{r\text{ odd mod }Q}v_t(r)e(rx/Q)$. Start at $v_0(1)=-1$.
For odd $r$ modulo $2Q$, put $a=3^{-1}r\bmod Q$. Then
$$
 v_{t+1}(r)=\tfrac12\{v_t(r\bmod Q)+e((4a-r)/(2Q))v_t(a)\}.
$$
Split the Fourier sum at $2y$ and $2y+1$ and use the images $y,3y+2$.
The two lifts of r give a sum and difference, preserving the squared
norm 1. For real coefficients and $P(z)=\sum_{j=1}^M c_jz^j$ the
exact form is
$$
 c^t H_{N,M} c=N^{-1}\sum_{t<N}\sum_{r\text{ odd mod }Q}
           v_t(r)P(e(r/Q))^2.
$$
The square here is crucial. Parseval does not give the desired sign.

A sufficient goal is to decompose this form along one cofinal sequence
as a positive form plus a symmetric operator of bounded norm and an
arbitrary symmetric form of bounded rank, both bounds absolute.
Equivalently one can aim for fixed bounds and arbitrarily large times
for each fixed section. A more specific experiment is to pair the two
lifts before averaging and search for a telescoping boundary form whose
norm divided by N stays bounded along a slowly growing sequence of M.
Testing only real parts, or replacing the square by an absolute square,
would change the problem. There is **no such decomposition proved here**.
[inertia.py](inertia.py) checks normalization and one quadratic pairing
numerically through time 12. The proof above is algebraic.

## A restricted test with an absolute numerical gap

There is a much smaller family on which to attempt the analytic
estimate. It removes every prescribed finite number of early Fourier
levels exactly, and permits an error proportional to the window length.

Fix any positive integers $L,R$. Let $a<b$ be positive multiples
of $2R$ with $b-a\ge 2L$. Test only polynomials
$$
 P(z)=\frac{z^a-z^b}{\sqrt{2L}}\sum_{i=0}^{L-1} z^{2i}.
$$
The coefficient vector has norm one, is supported on two translates
of the same window and has zero mean. If $R$ is divisible by $2^t$,
the test vanishes on the entire frequency grid at time $t$.
For fixed $L,R$ define
$$
 D(L,R)=\inf_{a,b}\liminf_{N\to\infty}
       \frac{1}{L}\,c^t H_{N,b+2L} c.
$$
Under convergence $D(L,R)=0$. Under failure, **for every** $L,R$,
$$
              D(L,R)\le -\beta/2 < -0.075.
$$
Indeed, choose $a$ with $[a,a+2L]$ good. Then choose $b$ in a
sufficiently long interval of the bad class of $q$ so that
$[b,b+a+4L]$ has that class. Both congruence conditions are possible
by taking longer intervals. The first diagonal block samples
$2a+2i+2j$, which halves into the good interval. The second samples
$2b+2i+2j$, which halves into the bad interval. The cross block is
already in the bad interval. Thus after division by $L$ the three
terms are $0, b_N(q)/2,-b_N(q)$ up to vanishing error.

This gives a concrete sufficient inequality. Show $D(L,R)\ge-0.07$
for even one choice of $L,R$, or get a lower bound tending to zero
on any sequence of choices. On the Fourier side the normalized
test multiplier is exactly
$$
 \frac12 (z^a-z^b)^2\left(\frac{1}{L}\sum_{i=0}^{L-1}z^{2i}\right)^2.
$$
It is small away from $z=\pm1$ for large L, but small pointwise
values do not bound the total contribution of all signed modes.
The two frequency lifts have the same multiplier since a and b are
even. Pairing them once simply halves the indices and drops one
time step. **This first cancellation alone gives no gain.**
The desired bound concerns fixed translates before the time limit.
Replacing it with a typical-translate statement loses the implication.
