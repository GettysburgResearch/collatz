# An unweighted two-date test on the first J multiples

**Proposed consequence of [HARMONIC_BAND](HARMONIC_BAND.md) and its inputs.** The sampling weights and all source cutoffs except an upper bound can be removed for the late two-date escape test. In particular **just count integers** in each of two histograms. Under the stated inputs their total variation converges to the linear density of escapes. We do not prove vanishing.

## 1. Results

Take $J\to\infty$ and a positive odd integer $M\le J^C$ whose part outside a fixed finite prime set is $J^{o(1)}$. Use each of the J starts
$$
                x=M j,\qquad 1\le j\le J,
$$
once. More generally use all members of any one class modulo M in $[1,MJ]$. Let $P_t$ be the empirical probability distribution of $T^t x$, with $T(2x)=x,\ T(2x+1)=3x+2$. Use $X=MJ,\ L=\ln X,\ b=\ln3,\ \nu=\ln2-b/2,\ \sigma=b/(2\nu^{3/2})$. Assume
$$
                  (t-L/\nu)/\sqrt L\to+\infty .
$$
Let $d_{\rm e}$ denote the natural density of escapes and $d_{\rm f}$ that of all starts not reaching one. For integers $h\ge0$,
$$
 \boxed{\begin{aligned}
       P_t\{y>2\}&\to d_{\rm f},\\
       h/\sqrt L\to\infty\quad&\Longrightarrow\quad
                       d_{\rm TV}(P_t,P_{t+h})\to d_{\rm e}.
 \end{aligned}}                                                    \tag{1}
$$
At arbitrary separations satisfying $\operatorname{dist}(h\log_3 2,\mathbb Z)\to0$ we also have
$$
       d_{\rm TV}(P_t,P_{t+h})
           =d_{\rm e}\big[2\Phi(h/(2\sigma\sqrt L))-1\big]+o(1).   \tag{2}
$$
Here $\Phi$ is the standard normal distribution function. This phase condition is sufficient, with no assertion that it is necessary. [HARMONIC_BAND (2)](HARMONIC_BAND.md) uses the factor-of-three harmonic sample to allow all h without such a condition.

For example fix any positive integer k. Use $M=3^{km}$, $J=3^m$, $t=10(k+1)m$, $h=(k+1)m$. If $N_t(y)$ counts the endpoints y at date t, then
$$
         \frac1{2J}\sum_y |N_{t+h}(y)-N_t(y)|\longrightarrow d_{\rm e}.
$$
This uses the first J multiples of $J^k$. Every component has positive density under the inputs. A zero lower limit suffices for boundedness of every positive trajectory, including the possibility of other cycles.

## 2. The periodic weight on the clock

By [PR 230, PAIR (1)][P] it suffices to prove the results for all contiguous uniform starts in $[1,X]$. Indeed both dates exceed $(\ln M)/\nu$ by at least a fixed positive multiple of $\ln J$, and the law of the exact integer endpoint is retained. For a contiguous sample no progression input is needed.

Use the strict terminal root u and date s of HARMONIC_BAND §2, with masses $d_u=\lambda_u/(\nu u)$ summing to one. The two starts below three cost $o(1)$. First take a nonnegative Lipschitz function $\psi$ of compact support on the real line, of integral one, and give each integer x weight
$$
                          \frac{\psi(\log_3(x/X))}{b x}.
$$
This is an asymptotic probability by Riemann summation. These inputs can approximate the uniform one to arbitrary accuracy in sum norm, uniformly for large X, since one may approximate $b3^v\mathbf1_{\{v\le0\}}$ in integral norm by such functions. The tail $v<-D$ for the uniform sample costs at most $3^{-D}$.

Write
$$
       F_L(s)=\frac1{\sigma\sqrt L}\phi\left(\frac{s-L/\nu}{\sigma\sqrt L}\right),
       \qquad
       \rho_u(v)=\frac1{\lambda_u}\int
          \sum_{k\in\mathbb Z}\psi(v+\log_3(uz)-k)\,d\eta_u(z)
$$
for $\lambda_u>0$, using the mark measure in HARMONIC_BAND (4). Set $\rho_u=1$ when $\lambda_u=0$. These functions are periodic of period one, have mean one, and are uniformly bounded and Lipschitz for fixed $\psi$. The analogue of HARMONIC_BAND (7) is
$$
     \Pr\{U=u,S=s\}
            =d_u F_L(s)\rho_u(s\log_3 2-L/b)
                       +O_{\psi,C,u}(1/L)                        \tag{3}
$$
on $|s-L/\nu|\le C\sqrt L$ for fixed u, with the left side denoting the unnormalized smoothed weight. Indeed use HARMONIC_BAND (4) with the same test as in its proof of (6), retaining the displayed periodization instead of substituting one. Compact support still leaves only boundedly many grades for each s and u. The change to $F_L$ is exactly as in its equation (7).

For every fixed u, every fixed period D and residue r, averaging the leading factor in (3) gives
$$
       \sum_{s\equiv r\bmod D}
             F_L(s)\rho_u(s\log_3 2-L/b)=1/D+o(1).               \tag{4}
$$
Indeed approximate $\rho_u$ uniformly by trigonometric polynomials. Each nonconstant mode on this progression has uniformly bounded partial sums since $D\log_3 2$ is irrational. Summation by parts costs $O(L^{-1/2})$ per fixed mode using the maximum and total variation of $F_L$. The same argument replaces $\rho_u$ by one with error $o(1)$ in a sum with weight $|F_L(s)-F_L(s+h)|$ for **any** h. This weight too has vanishing maximum and total variation with bounded sum. Equation (4), the Gaussian tails and $\sum_u d_u=1$ show that the leading expression of (3) approximates the entire law in sum norm by finite truncation and positivity.

## 3. Comparing the observed dates

The probability of $S>t$ tends to zero by the late date assumption. For each fixed root, the endpoint is $T^{t-s}u$, so the same finite-delay argument as HARMONIC_BAND §5 puts the mass on its component anchor. On an escaping component choose a fixed anchor $z_A$ and an integer $l_u$ such that $T^i u=T^{i+l_u}z_A$ for all large i. This places the summand of (3) at anchor date $j=t-s+l_u$, with negligible loss at bounded initial dates. Cyclic components give uniform mass on the cycle by (4), including the standard cycle. Thus the component weights are their ordinary densities by HARMONIC_BAND (3), and the first assertion of (1) follows.

When $h/\sqrt L\to\infty$, for any fixed finite list of roots the two families of escaping anchor dates are disjoint on $|s-L/\nu|\le C\sqrt L$ for all sufficiently large X. No two different anchor dates give the same state on a simple path. Let C and the list grow. This proves the second assertion of (1).

Finally assume the phase condition of (2). On a fixed escaping component and finite root list, compare the two masses at the same anchor date j. The s coordinates in (3) differ by h. The two $\rho_u$ factors therefore differ by $o(1)$ uniformly, and $l_u$ can be removed from the arguments of the two **Gaussian** factors at cost $o(1)$ in sum norm by bounded translation. Consequently the absolute difference at this j, up to summable errors tending to zero in total, is
$$
     |F_L(t-j)-F_L(t+h-j)|
              \sum_u d_u\,\rho_u((t-j+l_u)\log_3 2-L/b).
$$
The sum is over the chosen roots of this component. The extension to negative j costs $o(1)$ by the late date condition. Use the absolute-difference version of (4) with $D=1$, and the elementary integral for the distance between equal-variance translated Gaussians. The step from sums to integrals costs $o(1)$ by the same variation estimate. Removing the root truncation proves (2) for these smoothed samples. Approximate the original uniform law as in §2, using contraction of sum norm under deterministic maps, to conclude.

[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md

