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

## 6. Many moduli have the obstruction

For any $\mu/2<d<\mu$ and $\epsilon>0$, there are at least
$$
                   2^{(2d-\mu-\epsilon)n}
$$
odd moduli in $[2^{dn},2^{dn+1}]$ satisfying (1) with a common positive lower bound depending on $d,\epsilon$, for all sufficiently large $n$.

Keep $h,g,a$ as before and now take $k=\lfloor\tau n\rfloor$ with
$$
          0<\tau<\min\{\epsilon/3,(d-\mu/2)/2\}.
$$
Let $A$ vary over the positive integers with $A2^k/a$ in the middle third of the indicated band. There are $\asymp 2^{(d-\mu/2-\tau)n}$ choices. Around each center include every odd integer $M$ at distance at most $2^{(d-\mu/2-\tau)n}$. The intervals are disjoint and stay in the band since the spacing is $2^{(\mu/2+\tau)n+O(1)}$ and $d<\mu$. This proves the count. For each such modulus,
$$
          |aM-A2^k|\le 2^{-(\mu-d+\tau)n+O(1)} .
$$
In §1 the resulting floor error is at most $2^{-\tau n+o(n)}$ before rounding. The rest of §§1–4 only requires $A\to\infty$, $k/n\to\tau>0$, $h+k\le n$ and the same uniform input and offset estimates. All bounds are uniform over the choices.

## 7. A limitation of deterministic path exclusion at smaller exponents

This section concerns the Fourier method in [Sharp §§1–3](SHARP.md). We exhibit individual frequencies that evade its deterministic path argument. Their contribution to the count tests tends to zero. We do not obtain a total variation lower bound for these smaller moduli.

Fix any integer $K\ge10$, let $l$ tend to infinity through even integers, and take spectral time $t=Kl$. Put
$$
 C=3^{l/2},\quad M=2^l-C,\quad
 k=\sum_{i=1}^K 2^{t-il} C^i .
$$
Then $M$ is odd with $\log_2 M\sim t/K$ and $1/K<\mu/2$. The positive $k$ is centered modulo $2^t$ for large $l$, since $k/2^t$ is a geometric sum with ratio $2^{-\mu l}$. Its residue obeys
$$
     Mk=2^t C-C^{K+1},\qquad
     r=-C^{K+1},\qquad \gcd(M,r)=1,\qquad
     \log_2|r|=(1-\mu)(1+1/K)t .
$$
Thus $Mk\equiv r\bmod 2^t$ falls inside the frequency union with $\delta=\mu-1/K>0$, since $1-\delta$ exceeds $(1-\mu)(1+1/K)$ by $\mu/K$. Even using the smaller cutoff $|r|\le M3^{t/2}$ would retain this witness.

There is a path to $k$ satisfying the step rule of [Sharp (3)](SHARP.md) with arbitrarily small proportion of bad blocks in a fixed fine subdivision. Start at $k_0=0$. For each period starting at $u=0,l,\ldots,(K-1)l$ use the branch bits
$$
                   0000\,(01)^{l/2-4}\,1111 .
$$
At $u=0$ take $k_1=k_2=1$. At every later start take
$$
           k_{u+1}=k_u-2^u,\qquad k_{u+2}=k_u+2^u .
$$
Both are allowed centered lifts since $0<k_u\le2^{u-1}$ there. Take every remaining step in the period exact. Writing $q(v)$ for the number of ones through step $v$ of the period, this gives
$$
             k_{u+v}=3^{q(v)}(k_u+2^u),\qquad 2\le v\le l .
$$
These are centered. Through step four this follows directly. Up to step $l-4$ thereafter use $q(v)\le(v-4)/2$. At the last four steps use $q(v)\le v/2$ and large $l$. At the end $k_{u+l}=C(k_u+2^u)$, giving the required sum by iteration. Every chosen branch has nonzero scalar factor in the character expansion prior to adding the two branches.

For any fixed integer $J>51$, take $l$ divisible by $J$ and subdivide each period into $J$ equal blocks of length $p=l/J$. At every endpoint with $v\ge51p$,
$$
       |k_{u+v}|/2^{u+v}\le2^{1-\mu v}\le2^{-10p},\qquad
       v_3(k_{u+v})\ge q(v)\ge v/2-3\ge p
$$
for large $l$. Hence at most $50/J$ of the blocks are bad. In particular this proportion can be smaller than $\delta/4$ even for arbitrarily large fixed subdivisions.

The same witness has little actual spectral energy. It is odd. For any function $f$ on $\mathbb Z/2^t$, normalized as in Sharp,
$$
 \sum_{k'\ {\rm odd}}|\widehat f(k')|^2
     =\tfrac14\mathbb E_x|f(x+2^{t-1})-f(x)|^2 .
$$
The shift preserves the first $t-1$ departures and flips the last. For $f=z^{Q_t}$ and $|z|=1$ the right side is $|1-z|^2/4$, in particular $O_\lambda(1/t)$ for $z=\exp(i\lambda/\sqrt t)$. For any interval indicator $\mathbf1_{\{Q_t\in I\}}$ the two values can differ only at up to two boundary values of $Q_{t-1}$, giving $O(1/\sqrt t)$ by the binomial maximum atom. These estimates control the full odd shell. They leave the entire union over the other shells unresolved by this example.

The [finite replay](check_unrestricted.py) checks all centered steps for $t=50000$, $K=10$, $J=2500$, obtaining 400 bad blocks out of 25000. It also checks the odd-shell identity by a direct Fourier transform at $t=8$ for an exponential test and an interval test.
