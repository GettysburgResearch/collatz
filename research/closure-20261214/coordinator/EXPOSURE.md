# Recovering the running minimum from one lower-scale entrance

**Proposed written theorem with research inputs.** At the drift date, the law of the entire low part of the running minimum is within $O(1/\sqrt N)$ in total variation of an explicit mixture. One can draw the entry site at a polynomial floor and the available time independently, then simply continue the ordinary trajectory. No bound on stopping times is required. In particular the answer at all polynomial floors above a fixed power of $N$ has a universal leading term, whether or not Collatz holds. Any persistent discrepancy at the bottom must be carried by the actual ordinary dynamics below that scale.

We use [MINIMUM](MINIMUM.md) and its inputs, specifically also the signed source (8) in [PR 231, RECORD_CONES][r]. We do not assume that every first passage is finite. For consequences of **assuming** a subpower bound see §5.

[r]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md

## 1. A product approximation for the site and residual time

Use $T$ and the source of MINIMUM with $X=(4/3)^N$ and mass
$w(\log_3(x/X))/(x\ln3)$, $w(v)=(1-|v|)_+$. We write $\Pr_N$ for this measure. Normalization changes it by $O(1/X)$ in sum norm by interval quadrature. Write $m_j(x)=\min_{0\le i\le j}T^i x$, and $\tau_A(x)=\min\{i\ge0:T^ix\le A\}$ with value infinity allowed. For $A/2<y\le A$ let $\ell_A(y)$ denote the natural density of $x>A$ first entering $[1,A]$ at $y$. Set
$$
 \nu=\ln 2-\tfrac12\ln 3,\qquad
 f(z)=\frac{\nu}{\sqrt\pi\ln 3}\exp[-(\nu z/\ln 3)^2],
 \quad F(z)=\int_{-\infty}^z f(s)\,ds,\quad
 p_N(j;A)=\frac1{\sqrt N} f\left(\frac{j-\ln A/\nu}{\sqrt N}\right).
$$
Fix $C>0$. Uniformly for integers $1024\le A\le e^{C\sqrt N}$, define
$$
 \Delta_N(A)=N^{-1/2}+A^{-1/25}.
$$
Then
$$
 \boxed{\displaystyle\sum_{y,j\in\mathbb Z}
   \left|\Pr_N\{T^{\tau_A}x=y,\ 2N-\tau_A=j\}
        -\ell_A(y)p_N(j;A)\right|\ll_C\Delta_N(A).}                \tag{1}
$$
The first term requires finite passage and $\ell_A$ is extended by zero. Also $1-\sum_y\ell_A(y)\ll A^{-1/25}$.

In particular for **any** real test $|b|\le1$ supported on $[1,A]$,
$$
 \left|\sum_{a\le A} b(a)G_N(a)-
       \sum_y\ell_A(y)\sum_{j\ge0}p_N(j;A)b(m_j(y))\right|
                       \ll_C \Delta_N(A).                          \tag{2}
$$
Here $G_N$ is the mass function of $m_{2N}(x)$. For $1\le B\le A$,
$$
 \Pr_N\{m_{2N}\le B\}=
    \sum_y\ell_A(y)\,
          F\left(\frac{\ln A/\nu-\tau_B(y)}{\sqrt N}\right)
       +O_C(\Delta_N(A)).                                          \tag{3}
$$
These follow immediately from (1), using $j\ge0$ in (2) and $j\ge\tau_B(y)$ in (3), with the sum-to-integral error bounded by the variation of the kernel. The summand is zero at infinite time. In (2) one can equally recover the law of the entire observed path **after** passage, with its length.

For example, for any fixed $13\le r<s$ we have
$$
 \Pr_N\{N^r<m_{2N}\le N^s\}
       =\frac{(s-r)\ln N}{\ln3\sqrt{\pi N}}+O_{r,s}(N^{-1/2}).       \tag{4}
$$
Indeed apply (3) with $B=A$ separately at the two floors. More generally on $\ln A=O(\sqrt N)$, $A\ge N^{13}$, the CDF at $A$ is $F(\ln A/(\nu\sqrt N))+O_C(N^{-1/2})$. The choice 13 just makes the crude exceptional error negligible.

## 2. Costs at the first maximum

Throughout use $\beta=22/35$, $\gamma=\log_2 3$, and write $D_i=22i-35Q_i$. By the strict cone partition of [MINIMUM §2](MINIMUM.md), with the final step now $2y\to y$, define roots
$$
 \mathcal B_A(y)=\{u>A:\ T^h u=2y,\ T^i u>A\ (0\le i\le h),\
                       Q_i(u)\ge\beta i\ (1\le i\le h)
                          \text{ for some }h\ge0\}.
$$
The time $h=h(u)$ and site y are unique. All paths to a fixed site partition into whole strict cones at these roots by the first maximum of $D$ up to $2y$. In particular
$$
                  \ell_A(y)=\sum_{u\in\mathcal B_A(y)}
                                   \lambda_u/(\nu u).              \tag{5}
$$
Here $\lambda_u$ is the strict-cone constant in [RECORD_CONES (1)][r]. The following estimates justify summation and the use of this density. They concern **all sites combined**.

* Since $2y\ge u\,2^{-(1-\gamma\beta)h}$, for $h>4\log_2 A$ the first $\lfloor\log_2 u\rfloor$ departures already pass the biased parity test. In each octave $[2^l,2^{l+1})$ there is exactly one start for each parity word of length $l$. Thus the sum of $1/u$ for these roots is $O(A^{H_2(\beta)-1})=O(A^{-1/25})$ by the binomial tail. This bounds the cost in density and in the smoothed source by [RECORD_CONES (3)][r].
* For $h\le 4\log_2 A$,
$$
                  \sum_{u}(1+h(u))/u\ll1.                         \tag{6}
$$
  In fact for each fixed $h$ the range $A<u\le2A\,2^{(1-\gamma\beta)h}$ meets $O(1+h)$ octaves. Test the first $\lfloor h/4\rfloor$ bits on each, at cost $O(2^{-(1-H_2(\beta))\lfloor h/4\rfloor})$ in reciprocal weight per octave. This proves (6), even with any fixed power of $1+h$.
* On a path never entering the floor, $D_i\to-\infty$, since
$$
 (\ln2-\beta\ln3)i+\frac{\ln3}{35}D_i
        \le\ln x+i/(3A),\qquad \ln2-\beta\ln3>1/(3A).
$$
  Cut at the first global maximum of $D$. The remaining path from $u>A$ passes the biased prefix test at every length. The first bullet's octave bound and the uniform cone count give upper density $O(A^{-1/25})$ for all nonarrivals. This proves the asserted total mass bound, using (5) at the finitely many sites.

## 3. A summable local estimate

At a root u write $P_u(t)$ for the smoothed mass of its strict cone with length exactly $t$, zero at negative lengths. Uniformly for $1024\le u\le e^{C'\sqrt N}$,
$$
 \sum_{t\in\mathbb Z}
 \left|P_u(t)-\frac{\lambda_u}{\nu u}p_N(2N-t;u)\right|
                     \ll_{C'}\frac1{u\sqrt N}.                     \tag{7}
$$
Here it matters that the errors can be summed over the infinite clock. We give details.

Use $K(t,k)=2^{-t}\binom tk$ with zeros outside its ordinary support and $H(t,k)=t\ln2-k\ln3$. The exact convolution [RECORD_CONES §3][r] gives
$$
    u\ln3\,P_u(t)=\sum_{r,s,k} K(t-r,k-s)\,E_u(r,s;g_k),\quad
    g_k(v)=w((H(t,k)-\ln(X/u)+\ln v)/\ln3).
$$
Here $0\le s\le r$, $\sum E_u(r,s;1)=\lambda_u$, and the sum of the dual bounded-Lipschitz norms of $E_u(r,s)$ with any fixed polynomial weight in $r$ is uniformly bounded. The marks lie in a fixed compact subinterval of $(0,1]$. At each $t$ only boundedly many integers k give nonzero tests there, with uniformly bounded Lipschitz norms. Also $\sum_{k\in\mathbb Z}g_k=1$ identically there.

For each shift $r\le N^{1/8}$ and every contributing k, put
$$
 z=\frac{t-2N+\ln u/\nu}{\sqrt N},\qquad
 k-s-(t-r)/2=\frac{\nu}{\ln3}\sqrt N\,z+O(1+r).
$$
On $|z|\le N^{1/12}$, Stirling's formula gives
$$
 K(t-r,k-s)=
  \frac{\exp(-(\nu z/\ln3)^2)}{\sqrt{\pi N}}+
     O_{C'}\left(\frac{(1+r)^2(1+|z|^6)}{N}e^{-c z^2}\right).       \tag{8}
$$
Indeed for $m=t-r$, displacement $d=k-s-m/2$, the logarithm is
$-\frac12\ln(\pi m/2)-2d^2/m+O(1/m+d^2/m^2+d^4/m^3)$. Replacing $m$ by $2N$ and the displacement by its displayed main term gives the stated bound. Outside this central window the sum over t of the errors is exponentially small in a positive power of N. For $N\le t\le4N$ use the binomial Gaussian upper bound, and otherwise the displacement has size $\gg N+|t|$ whenever the coefficient can be nonzero, giving an exponential tail. The same holds for the model kernel. Thus the summed error in (8) is $O_{C'}((1+r)^2/\sqrt N)$.

For larger r one only needs the absolute strip bound of [RECORD_CONES §5][r]. Over all $(t,k)$ contributing, $H(t-r,k-s)$ belongs to an interval of bounded length, so the sum of the shifted K is $O(1)$ independently of the shift. The Gaussian model has the same bound. The weighted norm estimate therefore allows all these shifts to be discarded at cost $O(N^{-1})$. Now sum (8) inside the convolution, using the partition of unity for the main term. This proves (7), including the zero main term at nonunits.

For a short root, $j=2N-t-h-1$ and $\ln u\le\ln A+O(1+h)$. Thus the center for j in (7) differs from $\ln A/\nu$ by $O(1+h)$. Translating the kernel by that amount costs $O((1+h)/\sqrt N)$ in sum norm by integration of the absolute derivative (or by splitting into unit shifts and a fractional one). Apply (6), bounding the discarded longer roots by the first bullet of §2. This proves (1).

## 4. The mass that can stay at the bottom

Let $H_N\to\infty$ with $\ln H_N=o(\sqrt N)$. Under the same research inputs, in sum norm on **all** positive integer sites,
$$
   \boxed{\quad \mathbf1_{a\le H_N}G_N(a)
       \longrightarrow \tfrac12\,\mathbf1_{d_a=\infty}L(a).\quad}    \tag{9}
$$
For $a<1024$ the right side means $L(1)/2$ at 1 and zero otherwise.

Here is a proof covering arbitrary finite transients. At fixed $a\ge1024$ the conclusion is in [MINIMUM §3](MINIMUM.md). For $a<1024$, first enter at a fixed floor $A_0=1024$. Up to any fixed additional delay the mass of any entrance site y by date $2N$ tends to $\ell_{A_0}(y)/2$. This follows from the same fixed-root half-limit and summability as in MINIMUM. The sum of these densities is the density of the standard basin, since every integer through $A_0$ is checked. All its entry sites reach one in a common finite time. Thus only the site 1 retains mass there and it retains **half the standard basin density**. In (9) $L(1)$ means precisely that density.

For total masses, the all-time minimum of each integer exists. For $a\ge1024$ it equals a exactly when $d_a=\infty$ and the start first enters $[1,a]$ at a, also allowing the start a itself. The set of all-time minima above A has upper density $O(A^{-1/25})$ by §2. Thus the coefficients $\mathbf1_{d_a=\infty}L(a)$ sum to one. At the growing floor $H_N$ the left side has total mass tending to $1/2$ by (3) with $B=A=\lfloor H_N\rfloor$. Pointwise convergence of these nonnegative measures therefore implies convergence in sum norm. In particular on deleting site 1 the limiting total is **half the failure density**, including all possible forms of failure.

## 5. The logarithmic scale under a subpower hypothesis

Write $a_0=1024$ and $d_a$ for the first strict drop from a. Here is an exact integrated constraint on any proposed estimate of these waiting times. If $\tau_1(x)\le x^{o(1)}$ for all large x, then
$$
                e(A):=\sum_{a_0\le a\le A}d_a L(a)
                       \sim\frac{\ln A}{\nu}.                        \tag{10}
$$
Consequently for any fixed $0\le r<s$,
$$
  \sum_{\substack{a_0\le a\le N^s\\ a>N^r}}G_N(a)
           \sim\frac{(s-r)\ln N}{\ln3\sqrt{\pi N}} .                \tag{11}
$$
In particular, given $a_0\le m_{2N}\le N$, the variable $\ln m_{2N}/\ln N$ converges in distribution to uniform on $[0,1]$. We prove below that even **without** the subpower hypothesis the lower bound in (11) holds up to a factor $1-o(1)$ for every such band.

First, the sum in (10) is exactly
$$
                  \sum_y\ell_A(y)\tau_{a_0-1}(y) .                  \tag{12}
$$
Successive strict minima, starting at the first entry to $[1,A]$ from above, spend $d_a$ dates at each record a until passage below $a_0$. A given a occurs in this list precisely for first landing at a at floor a. Average this finite identity over starts through a growing cutoff and take the limiting densities. The same argument gives $e(A)-e(B)=\sum_y\ell_A(y)\tau_B(y)$ for $a_0\le B<A$.

Here are elementary controls on residual passage under the entrance measure. They do not need the subpower hypothesis. For $0<\theta<1$ fixed and $B=\lfloor A^\theta\rfloor$, for each $\epsilon>0$ there is $\delta>0$ such that, apart from a set of $\ell_A$-mass $O_{\theta,\epsilon}(A^{-\delta})$,
$$
            \left|\tau_B(y)-\frac{\ln(A/B)}{\nu}\right|
                                    \le\epsilon\ln A .              \tag{13}
$$
In particular the estimate includes infinite passage in the exceptional set.

To see this, the short roots in §2 contribute $\ll (1+\ln A)^3/A$ per site. Indeed for a fixed pair $(h,k)$ with $k=Q_h(u)$ set $R=2^h3^{-k}$. Every suffix leading to $2y$ has multiplier at most two because its departure is above A. The affine formula gives
$(2y-h)R\le u\le2yR$. For a nonempty interval we have $R>1/2$ and $1/u\ll1/(AR)$, so its reciprocal cost is $O((1+h)/A)$. Sum over $h\le4\log_2 A$ and $0\le k\le h$. The longer roots together have mass $O(A^{-1/25})$.

Put $\mu=\nu/\ln2$. When $\theta\ge1-\mu/2$, test the first $\lfloor(3/4)\log_2 A\rfloor$ parities at y. For any small fixed $\eta>0$ the number of sites in the octave with some $|Q_i-i/2|>\eta\ln A$ by that date is $O_\eta(A^{1-c_\eta})$ with $c_\eta>0$ by the parity dictionary and the binomial tail with a union bound. Thus their entrance weight is inverse-power small. Until the first crossing, including the crossing value, the logarithm of the height is
$$
             \ln A-\nu i+O(1+\eta\ln A+(\ln A)/B).
$$
This forces a crossing by that test horizon and gives (13) on taking $\eta$ small. For any fixed $\theta>0$ subdivide $[B,A]$ using a fixed number of intermediate floors with adjacent log ratios strictly greater than $1-\mu/2$. The pushforward of the entry measure under any subsequent first passage is the corresponding entry measure at the new floor, discarding infinite passages. This follows by exact composition on starts above A, since there are finitely many entry sites. Apply the estimate to each consecutive pair and sum. Rounding and shortening the last interval have no effect.

Under the subpower hypothesis the exceptional mass times the maximum time from a site through A tends to zero. Taking for instance $\theta=1-\mu/3$ gives
$e(A)-e(\lfloor A^\theta\rfloor)=\ln(A/\lfloor A^\theta\rfloor)/\nu+o(\ln A)$.
Telescoping proves (10), since successive log scales decrease geometrically and the portion in any fixed initial range is bounded. Equation (3) of MINIMUM holds also for $a\le N^s$ with fixed s, by replacing $N^{60}$ there by $N^{60(1+s)}$ for the root cutoff. The discarded tail in (5) there is then $O(N^{-2.8(1+s)})$, negligible even relative to $1/(N^s\sqrt N)$. This gives (11).

Finally, to prove the **unconditional lower bound** relative to our analytic inputs, fix $A=\lfloor N^s\rfloor$ and first take $0<r<s$. Keep only short roots with an entry y satisfying (13) for $B=\lfloor N^r\rfloor$, using $\theta=r/s$ with the immaterial bounded floor change absorbed by choosing the intermediate thresholds directly. Their combined density tends to one. For each such root and every integer
$$
                0\le j<\ln(A/B)/\nu-\epsilon\ln A,
$$
a cone length $2N-h-1-j$ places the minimum in $(B,A]$. The single-row estimate [MINIMUM (7)](MINIMUM.md) applies uniformly since all shifts are $O_s(\ln N)$. Summing gives a lower bound of $(f(0)+o(1))(\ln(A/B)/\nu-\epsilon\ln A)/\sqrt N$ for small fixed $\epsilon$. Let $\epsilon$ go to zero, and then let $r$ decrease to zero for the endpoint case. The unresolved upper bound at small scales is exactly where extremely long ordinary residual times could enter.

