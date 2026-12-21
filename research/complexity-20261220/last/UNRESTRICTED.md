# A family of odd moduli for which the count and state retain information

**Proposed proof.** Keep $T,Q_n$ from [Sharp](SHARP.md) and put $\gamma=\log_2 3$, $\mu=1-\gamma/2$. The argument here uses just the [counted pair estimate (P)](../logspace_audit/PAIR.md), the parity bijection and elementary estimates.

**Obstruction.** For every fixed $\mu/2<d<\mu$ there are explicit odd integers $M=M_n\sim 2^{dn}$ and $c_d>0$ such that, for $v$ uniform on $1,\ldots,M2^n$ and all sufficiently large $n$,
$$
 \min_{b\bmod M} d_{\rm TV}\left(
   \mathcal L((Q_n(v),T^n v)\mid v\equiv b\bmod M),
   \mathcal L(Q_n(v),T^n v)\right)\ \ge\ c_d .                 \tag{1}
$$
This lies strictly inside the range of forgetting for moduli supported on a fixed finite set of odd primes. The proposition concerns the **observed count and state together**. We make no inference that the count by itself would detect a class. Indeed its marginal is exactly binomial in each class.

The main point is a rounding construction at time $h\sim n/2$. The final state and count localize the index $z$ within a residue class to error $2^{(\mu-d)n+o(n)}$. The slope of the prospective state at time $h$ is within $2^{-\mu h}$ of a multiple of $2^k$ for a linear $k$. The product of the two errors goes to zero precisely on the side $d>\mu/2$ in this construction.

## 1. An observable prediction

Choose
$$
 h=2\lfloor n/4\rfloor,\quad g=h/2,\quad
 \kappa=(d-\mu/2)/2,\quad k=\lfloor\kappa n\rfloor,\quad
 a=3^g/2^h=2^{-\mu h}.
$$
Take $A=\lfloor 2^{dn}a/2^k\rfloor$ and let $M$ be the nearest positive odd integer to $A2^k/a$, choosing the smaller on a tie. For large $n$,
$$
   A=2^{\kappa n+O(1)},\qquad M\sim2^{dn},\qquad
                  a M=A2^k+\rho,\quad |\rho|\le a .              \tag{2}
$$
Fix a candidate label $1\le b\le M$. Write the actual input as $v=b'+Mz$, where $z$ is uniform on $0,\ldots,2^n-1$. In the prescribed experiment $b'=b$. In the comparison experiment $b'$ is independently uniform on $1,\ldots,M$. Under either law, $v\bmod 2^n$ is uniform even given $b'$.

From the observed output $(q,Y)=(Q_n(v),T^n v)$ compute
$$
     z'=\left\lfloor\frac{2^nY}{M3^q}\right\rfloor,\qquad
     P'=g+Q_k\big(\lfloor a(b+Mz')\rfloor\big).
$$
We can replace $P'$ at cost $o(1)$ in probability under **both** laws by
$$
                    P=g+Q_k\big(\lfloor a(b+Mz)\rfloor\big).     \tag{3}
$$

Indeed put $B_j=T^jv-3^{Q_j(v)}v/2^j$. On the first $n$ fair departure bits, $B_j\ge0$ and $\mathbb E\sqrt{B_j}=O(1)$ by its recursion $B\mapsto(3^eB+e)/2$ with a fresh fair bit $e$. The coefficient of $\sqrt B$ in the expected upper bound is $(1+\sqrt3)/(2\sqrt2)<1$. Outside probability $o(1)$, $B_n\le n^4$ and $|q-n/2|\le n^{2/3}$, giving
$$
 0\le z'-z\le 1+2^n n^4/(M3^q)
                     \le 2^{(\mu-d)n+o(n)} .
$$
By (2) the change in the argument of the floor in (3) is an integer multiple of $2^k$ plus a real error of size at most $2^{-2\kappa n+o(n)}$. The fractional part of $a(b+Mz)$ is uniform on the grid of mesh $2^{-h}$ since $3^g M$ is odd. A strip of that error width about the integer boundary therefore has probability $o(1)$, with no independence needed. The first $k$ departure bits are determined modulo $2^k$, proving the replacement.

## 2. An atom under the prescribed law

Write $D=Q_{h+k}(v)-P$. We claim that under $b'=b$,
$$
                         \Pr(D=0)\ge p_d>0                        \tag{4}
$$
for all large $n$. Expose $v\bmod 2^h$. Set $r=Q_h(v)$, $X=\lfloor av\rfloor$ and $Y_h=T^h v$. Then
$$
              X=av-\{av\},\qquad Y_h=3^{r-g}av+B_h.
$$
Conditional on the exposed word, both $X$ and $Y_h$ are affine functions with odd integer slopes of the remaining $n-h$ binary digits of $z$. Specifically the slopes are $M3^g$ and $M3^r$. Orient from the state of smaller initial count to that of larger count, breaking a tie arbitrarily. The second equals $3^l$ times the first plus a fixed integer of magnitude at most $3^l(1+B_h)$, where $l=|r-g|$.

On $l\le\eta\sqrt k$ and $B_h\le n^4$, [Pair (P)](../logspace_audit/PAIR.md) bounds the conditional probability of failure to agree in both counts and states after $k$ further dates by
$$
        O\left((1+l+\sqrt{l+\log n})/\sqrt k\right)
                              \le C\eta+o(1).
$$
There are enough unread digits since $h+k<n$. The agreement test is determined by the first $k$ fresh bits, as higher digits cancel when the counts agree. Choose a small fixed $\eta>0$ making the last bound below $1/2$ for large $n$. The exposed event has probability bounded below by a positive constant depending on $d$, by the binomial central limit theorem for $r$ and the square-root bound for $B_h$. Agreement implies $D=0$ by (3), proving (4).

## 3. Absence of concentration under the mixed law

Hold $v\bmod 2^n$ fixed. The label $b'$ is still uniform on $1,\ldots,M$. In (3) the integer in the $Q_k$ argument reduces modulo $2^k$ to
$$
                      \lfloor a(v+b-b')\rfloor\bmod 2^k ,
$$
which is determined by this residue of $v$ and $b'$ since $h+k\le n$. As $b'$ varies it is within $O(a+1/A)=o(1)$ TV of uniform. Indeed one can replace the discrete $b'$ by the continuous point $b'-U$ with independent uniform $U\in[0,1]$. At most $aM+2$ of its unit intervals can cross a boundary of the floor, for error at most $a+2/M$. The resulting real variable before flooring is uniform over an interval of length $aM\sim A2^k$, and reduction modulo $2^k$ loses at most one incomplete period.

Thus conditionally on $v\bmod 2^n$, the count $Q_{h+k}(v)$ is fixed and $P-g$ is within $o(1)$ TV of a binomial $(k,1/2)$ count, uniformly over $b$. The maximum binomial mass gives for every fixed $u>0$
$$
                      \Pr(|D|\le u\sqrt n)\le C_d u+o(1).        \tag{5}
$$

## 4. Recovering the distinction from the observed output

The cumulative count at $h+k$ is hidden. Put $m=n-h-k$. Under both laws the extra increment $W=Q_n(v)-Q_{h+k}(v)$ is binomial $(m,1/2)$ and independent of $(D,P)$. Indeed given $b'$, the low $h+k$ input bits determine the corresponding bits of $z$ by odd invertibility of $M$, hence determine (3). The remaining departure bits are independent and fair, with a common law for every $b'$.

For fixed $L>0$ let
$$
 K_L(x)=\int_{-L}^L \frac{1-|s|/L}{L}\cos(sx)\,ds
       =\left(\frac{\sin(Lx/2)}{Lx/2}\right)^2,\qquad K_L(0)=1 .
$$
By (4), the prescribed expectation of $K_L(D/\sqrt n)$ is at least $p_d$. By (5) the mixed expectation is at most $C_du+4/(L^2 u^2)+o(1)$. Choose $u$ small, then $L$ large, so this upper bound is below $p_d/2$ for large $n$.

Use the following score on the output, with $P'$ computed in §1,
$$
   H_n(q,P')=\int_{-L}^L\frac{1-|s|/L}{L}\,
       \frac{\cos(s(q-P'-m/2)/\sqrt n)}
                         {\cos(s/(2\sqrt n))^{m}}\,ds .
$$
It is uniformly bounded in magnitude by $e^{L^2}$ for large $n$. With $P$ in place of $P'$, its expectation equals $\mathbb E K_L(D/\sqrt n)$ exactly, since the denominator is the characteristic function of $(W-m/2)/\sqrt n$ at $s$. Reinstating $P'$ costs $o(1)$ for fixed $L$. The resulting positive lower bound on the difference in expectations, divided by twice the uniform bound on the score, proves (1).

The proof gives a potentially very small constant, with no assertion of recovery of the full label. All moduli used in (1) are odd. Prescribing even moduli can reveal early binary digits directly.

## 5. Finite replay

Run `python3 -B check_unrestricted.py` in this directory. It checks the slope rounding, the floor carry, the affine displacement bound and the deconvolution identity on individual Fourier modes. For $d=3/20$ and $n=1280$, the seeded samples of 2048 inputs per law gave $P'\ne P$ on 32 prescribed inputs and 34 mixed inputs. The hidden event $D=0$ occurred 118 and 70 times respectively. These are finite diagnostics. The lower bound on observable total variation uses the argument in §4.
