# Concentration in constant width by restarting on separations

**Proposed written theorem with two finite Lean checks.** Use the
real base $b>1$ and angular clock
$$
 u_{i+1}=u_i+\alpha+e_i\pmod1,\qquad
 0\le u_i<1,\qquad |e_i|\le C_*/S,\qquad y_i=b^{u_i}
$$
for N dates, assuming $\|h\alpha\|\ge c h^{-B}$ for integers $h\ge1$,
with fixed positive constants and $B\ge1$. The result uses the written
cancellation theorem [COEFFICIENT](../waves/COEFFICIENT.md) for such
clocks, including its stated dependencies. The application to the odd
Collatz clock takes $b=2$, $\alpha=\log_2 3$ and floor S. There is no
upper bound imposed on the states.

Let $e(t)=\exp(2\pi\mathrm i t)$ and suppose for a sequence with
$V\to\infty$, $H=S/V\to\infty$ that
$$
 D(V)=\sup_I \left|\mathbb E_i\,1_I(u_i)e(V y_i)\right|
                                  \ge\epsilon>0.                    \tag{1}
$$
The supremum is over half-open intervals in $[0,1)$, the index i
uniform on the N dates. For a fixed positive A and $0<\eta<1$, let R
be **any** scale with
$$
     R\to\infty,\qquad R\le V,\qquad R\le\exp(H^A),
                     \qquad N\ge R^\eta.                           \tag{2}
$$
For each fixed positive integer r and any fixed signs $s_j=\pm1$,
sample r independent dates and put
$$
                    X=V\sum_{j=1}^r s_j y_{i_j}.
$$
Write $\nu$ for its unconditioned law. There are constants $D_0<\infty$
and $c_0>0$, depending only on the fixed data, such that in **every**
partition into half-open cells C of length R on the real line one
can choose an interval $B_C$ of length at most $D_0$ per cell with
$$
            \boxed{\qquad \sum_C\nu(C\cap B_C)\ge c_0 .\qquad}   \tag{3}
$$
In particular $D_0$ and $c_0$ are independent of R, H, N and V.
This is stronger in scale and width than the elementary
[near-return estimate](LOCAL_PACKETS.md), at the cost of the analytic
input. For $N\ge S^{\eta_0}$ with $\eta_0>0$, one may take
$R=\min(V,\exp(H^A))$ for every fixed A. In the regime of (1),
COEFFICIENT already forces $H=(\log V)^{o(1)}$ under this polynomial
length assumption. Even these choices can therefore leave R far below
any fixed power of V.

The proof samples shifts on an entire arc. A short average of this
kind would test only local separations by angular discrepancy. We use
a much longer average. The **separation itself** follows an imperfect
angular clock on each subinterval where it is large. Restarts on
subintervals of variable lengths allow us to include pairs whose
separation crosses zero.

## 1. A finite formulation of the input

Choose $0<\xi<\lambda<\eta$, put $T=\lfloor R^\lambda\rfloor$ and
$W(z)=\lfloor z^\xi\rfloor$ for $z\ge1$. We need a uniform bound for
any list of $W(z)$ angles $v_t$ with increment
$$
       v_{t+1}-v_t=\alpha+O(1/(Hz))\pmod 1,
$$
where the implied constant is fixed. For $p=0,1$ and either sign,
we claim
$$
 \sup_J\left|\frac1{W(z)}\sum_{t<W(z)}
             1_J(v_t)e(\pm z b^{-p} b^{v_t})\right|=o(1)            \tag{4}
$$
as $H,z\to\infty$, uniformly for $z\le 2R$ and (2). Indeed use the
auxiliary floor $S'=z\min(H,z)$ so that $W(z)\ge (S')^{\xi/3}$
eventually. For $H\ge z$ the frequency is eventually at most
$S'/\log S'$. For $H<z$, we have $\log S'\le 2\log z\ll H^A$ and
the frequency is at most $S'/(\log S')^{1/(2A)}$ eventually.
The written theorem COEFFICIENT applies, proving (4) by the sequence
criterion. The interval discrepancy of these same angles tends to
zero uniformly. This last fact needs only irrationality, using fixed
blocks of an unperturbed rotation as in LOCAL_PACKETS.

For any chosen tolerance $\tau>0$, there is therefore an $M\ge1$
so that both (4) and this discrepancy are bounded by $\tau$ whenever
$M\le z\le 2R$ and H is sufficiently large. Constants for (4) will
be chosen to cover exactly the estimates in §3. The argument below
also works with an arbitrary growing cutoff R satisfying
$R\le V$ and $N\ge R^\eta$ if these two uniform estimates hold on
$[M,2R]$. This gives a reduction to smaller amplitudes with the same
relative error parameter H up to constant factors.

## 2. Pairing within cells before a shift

By subdividing a witnessing interval for (1) into at most eight
intervals, choose J of length at most $1/8$ with
$|\mathbb E_i 1_J(u_i)e(V y_i)|\ge\epsilon/16$.
Take $U=[1/16,3/16)$ and $p=0$ if $\inf J\ge3/8$.
Otherwise take $U=[13/16,15/16)$ and $p=1$. Thus U is separated from
J. Put $\rho=(\epsilon/16)^r$.

Use sampled date tuples $a=(i_1,\ldots,i_r)$, and translate all
components together by an integer $0\le h<T$. Let $X_h(a)$ denote
the shifted sum and $A_h(a)$ the event that all shifted angles lie
in J. We omit a tuple in **every** translated test if any original
date is at least $N-T$ by setting its test to zero. This costs
$O_r(T/N)=o(1)$ in expectations. For each h, including this convention,
$$
       \left|\mathbb E_a 1_{A_h(a)} e(X_h(a))\right|\ge \rho-o(1),
$$
by independence of the original dates and comparison of the
translated population with the full one. At date zero partition the
original X into cells C of length R. Put $p_C=\nu(C)$ for each
occupied cell. Write $\mathbb E_C$ for two **independent** original
tuples $a,a'$ both conditioned on that same cell. Cauchy over the
cells gives
$$
 \begin{split}
 &\sum_C p_C\,\mathbb E_C\frac1T\sum_{h<T}
   1_U(\{h\alpha\})1_{A_h(a)}1_{A_h(a')}
                    \Re e(X_h(a)-X_h(a'))\\
 &\qquad\ge |U|\rho^2-o(1).                                       \tag{5}
 \end{split}
$$
Here and in the proof below an omitted tuple contributes zero. In
(5) we used irrational rotation equidistribution for the h-count.
No independence between the cell of the initial sum and any later
phase has been assumed.

## 3. Cancellation away from small separations

Fix two non-omitted tuples in one cell and put $Z=X(a)-X(a')$.
Thus $|Z|\le R$. Write $t_h=\{h\alpha\}$ and
$\delta_{i,h}=\sum_{i\le l<i+h}e_l$. On $t_h\in U$ and when both
tests $A_h$ hold, all $2r$ wraps use the same extra integer p in the identity
$$
                   u_{i+h}=u_i+t_h+\delta_{i,h}-p.
$$
Indeed $|\delta_{i,h}|\le C_*T/S=o(1)$ and J is separated from U in
the direction chosen in §2. The integer p is the same for every
date in these tuples. Therefore
$$
 X_h(a)-X_h(a')=b^{t_h-p}(Z+E_h),\qquad E_0=0,
                \qquad |E_{h+1}-E_h|\ll_{b,r,C_*} 1/H.             \tag{6}
$$
Here $E_h$ is defined for **every** h by replacing $y_i$ with
$y_i(b^{\delta_{i,h}}-1)$ in the original signed difference Z.
The bound follows from $V/S=1/H$ and the derivative of the exponential.
In particular $|Z+E_h|\le 2R$ eventually.

At a date $h_0$ with $z=|Z+E_{h_0}|\ge M$, take a block of length
$W(z)$, provided it fits before T. Let $s$ be the sign of
$Z+E_{h_0}$. Throughout the block set
$$
 v_h=\left\{h\alpha+\log_b((Z+E_h)/(s z))\right\} .
$$
The ratio is positive and differs from one by $O(W(z)/(Hz))$.
The successive errors in the angles $v_h$ are $O(1/(Hz))$ by (6).
For $t_h\in U$ the logarithm shifts $t_h$ inside $[0,1)$, and the
phase difference equals $s z b^{-p} b^{v_h}$ whenever both tests hold.

The combined tests can be replaced on this block by membership of
$v_h$ in the single interval
$$
       U\ \cap\ \bigcap_{i\text{ in }a,a'} (J-u_i+p).
$$
Indeed on U each shifted-angle test is exactly membership of
$u_i+t_h+\delta_{i,h}-p$ in J. Outside U the combined test vanishes.
The replacement can err only a distance $O(T/S+W(z)/(Hz))$ from a
bounded number of endpoints on the circle. By the discrepancy of
$v_h$ this costs $O_r(\tau)+o(1)$ in the block average. Thus (4) gives
an upper bound $O_r(\tau)+o(1)$ on the average of the real summand
in (5). The error is uniform in the pair of tuples and the start.

Use a single date instead whenever $|Z+E_h|<M$, bounding its summand
above by
$$
 1_U(t_h)1_{A_h(a)}1_{A_h(a')}
                1_{|X_h(a)-X_h(a')|\le bM} .                      \tag{7}
$$
The last incomplete block can be charged trivially at cost
$O(R^\xi/T)=o(1)$ in the full average. Thus (5) still holds after
replacing the summand by (7), with right-hand side at least
$|U|\rho^2/2$ for sufficiently small fixed $\tau$ and large parameters.
In particular for a **single** h with $t_h\in U$ the close pairs
in (7) have weighted probability at least $|U|\rho^2/2$.

## 4. Returning to the original population

Fix that h. For each input cell C choose a center from the shifted
samples in C so that among samples from C the fraction passing the
shifted mask within $bM$ of this center is at least the conditional
pair probability in (7). This is possible by averaging the choice of
the second sample. Ignore cells with zero contribution. For every
passing sample the **one-tuple** analogue of (6) gives
$$
           X_h(a)=b^{t_h-p}(X(a)+O_{b,r,C_*}(T/H)).
$$
The implied constant here is uniform over the input cells. Thus for each input cell the selected
outputs lie in the chosen interval of length $2bM$ and also in that
cell scaled by $b^{t_h-p}$ and enlarged by $O(T/H)=o(R)$ on each side.
Any output cell of length R can meet only $O_b(1)$ of these enlarged
cells since the scale factor is between $b^{-1}$ and b. At the chosen
shift the map on non-omitted tuples is injective and preserves the
mass per tuple. In each output cell keep the interval receiving most
of this mass. The loss is a factor at most $O_b(1)$, proving (3) with
$D_0=2bM$ and $c_0\gg_b \rho^2$.

[AllReturns.lean](AllReturns.lean) verifies the finite restart
inequality `adaptive` and the bounded-overlap summation `regroup`.
For `adaptive` use the real summand of (5) as f, (7) as w and
$\lceil(2R)^\xi\rceil$ as the maximum block length. In `regroup`,
$P_i$ is the weighted close pair probability of an input cell,
$b_{ij}$ the captured mass transferred to output cell j, and $A_j$
the mass of the best interval there. Lean 4.36.0 with Mathlib and
warnings as errors reports only `propext`, `Classical.choice` and
`Quot.sound` for the printed results. The analytic proof is written.

## 5. Global consequences and remaining obstruction

For example choose all signs positive. The $O_{b,r}(V/R)$ occupied
cells and Cauchy in (3) give, for independent X and $X'$,
$$
      \Pr\{|X-X'|\le D_0\}\gg R/V.
$$
Enlarge $D_0$ to at least one. Integrating against a triangular test
as in LOCAL_PACKETS (9) gives, with $F(t)=\mathbb E_i e(t y_i)$,
$$
    \int_{|t|\le V/(4D_0)} |F(t)|^{2r}\,dt \gg R.                 \tag{8}
$$
All constants may depend on the fixed data including r. The same
argument works at any larger width $W\ge D_0$, giving a lower bound
$\gg R/W$ on the integral through $V/(4W)$.

If one could cover $R=V^{1-\delta}$ in (4) for every sufficiently
small fixed $\delta>0$ at polynomial N, already (3) with one summand
would contradict (1). In fact the elementary angular discrepancy
bound of COEFFICIENT gives mass $O(1/V+S^{-a})$ in each of the
$O_b(V^\delta)$ chosen intervals of bounded width for some fixed
$a>0$, and $V\le S$. Taking $0<\delta<\min(a,1)$ makes their total
mass tend to zero. The present proof establishes (4) only under (2).
A direct iteration of the reduction would have to handle a loss of
order $\rho^2$ in the required tolerance. Neither the larger-scale
estimate nor the individual Collatz conclusion is proved here.
