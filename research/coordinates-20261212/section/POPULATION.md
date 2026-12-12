# How many counted classes can a whole block retain?

**Proposed written theorem.** The exponent for survival of d
specified starts in [SURVIVE](../backward/SURVIVE.md) also holds
for the event that **some** d survive out of an exponentially
large block, with the clock scaled by the square of log length.
The proof needs a moment estimate at the intermediate scale.
Simply summing the fixed-tuple bound would lose an exponential
factor.

## 1. Uniform bound

Use one Haar binary variable x for all the affine starts
$3^{a_i}x+b_i$, with integer $a_i\ge0$ and integer $b_i$.
Start the grade at $a_i$ and add the number of odd shortcut
departures. Two arms fuse when they have equal grade and state.
Write $N_j$ for the number of classes after j steps, and $G_j$
for their grade range. Take a finite nonempty family, and
choose $S\ge1$ satisfying
$$
   G_0\le S,\qquad
   \log\left(2+\sum_i(1+\sqrt{|b_i-3^{a_i}\beta|})\right)\le S
$$
with some common real $\beta$. Logs in this note are natural.
For fixed $d\ge2$, $r\ge0$ and $0<\lambda<d(d-1)/4$,
$$
 \boxed{\quad
 \mathbb E\big[N_t^r\,1_{\{N_t\ge d\}}\big]
          \ll_{d,r,\lambda}(S^2/t)^\lambda\qquad(t\ge S^2).
 \quad}                                                            \tag{1}
$$
For $d=2,r=0$ the estimate holds also at the limiting exponent
$1/2$ by [PR 222, MIXED_AFFINE_FAMILIES](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md).
For $d\ge3$ (1) has a summable exponent available. All constants
are independent of the number of starts.

For example take D consecutive starts. One can take
$S=C\log(2D)$. For every fixed d and $\lambda'>d(d-1)/4$,
for large D the probability of at least d classes also satisfies
$$
    \Pr(N_t\ge d)\gg_{d,\lambda'} ((\log D)^2/t)^{\lambda'}
                             \qquad(t\ge(\log D)^2).               \tag{2}
$$
For the upper and lower exponents we use the Brownian input
specified in SURVIVE. The moment estimate below needs only the
earlier two-arm input.

## 2. A short run leaves few classes in every moment

At date j write the original binary variable as $x=l+2^j z$
on a prefix. Each distinct class has an endpoint $3^q z+c$
with grade q and integer c. Its centered offset is
$$
             R=c-3^q(l+\beta)/2^j .
$$
For the next parity e it changes to $(3^e R+e)/2$.
Even after choosing one representative per class using the
prefix, each representative sees individual fair future bits.
Let
$$
       V_j=\sum_{\rm classes}(1+\sqrt{|R|}),\qquad
       L_j=\log(2+V_j).
$$
We use the following consequence of MIXED_AFFINE_FAMILIES
and [PR 231, BLOCKS (6)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/BLOCKS.md).
Writing $\mathcal F_j$ for the prefix, one has
$$
  \mathbb E(N_{j+h}-1\mid\mathcal F_j)\ll
                (1+G_j+L_j)/\sqrt h\qquad(h\ge C L_j).           \tag{3}
$$
Indeed restart with the present distinct labels and center
$(l+\beta)/2^j$. The expected offset weight after
$\lceil C_1 L_j\rceil$ steps is $O(1+G_j+L_j)$ by the packing
estimate there. To recall it briefly, the conditional drift
of V is at most $\rho V+C'(1+G)$ for some $\rho<1$, by
contraction of the square root and the unit spacing of offsets
at each grade. The grade range can increase at most one per
step. Order these remaining classes by grade. The number of
final classes minus one is at most the number of consecutive
pairs that fail to fuse. The pair tail bound used there sums
to at most the grade range plus twice the offset weight, times
$O(1/\sqrt h)$, taking $C$ large enough. This proves (3)
including for nonconsecutive original starts.

Fix $0<c_0<C_0<\infty$. At any date $j\le C_0 S^2$, the
drift estimate gives
$\mathbb E V_j\le e^S+C(1+S+j)$. Hence for every finite $q\ge1$
$$
                   \|L_j\|_q\ll_{q,C_0} S.                        \tag{4}
$$
We claim that $\|G_j\|_q\ll_{q,C_0} S$ as well. This requires
accounting for the thinning of the original family. For an
interval of dates $[u,u+h]$ with $u\ge C S$, let Y be the
maximum absolute centered count increment on that interval,
over all classes present at u. By (3) at zero and Hoeffding,
$$
   \Pr(Y>v\sqrt h)\ll (1+S/\sqrt u)\exp(-2v^2).
$$
Consequently
$$
   \|Y\|_q\ll_q\sqrt h\left(1+\sqrt{\log(2+S/\sqrt u)}\right).
$$
Bisect the date j successively, rounding down, and use the
resulting intervals $[u,2u]$ or $[u,2u+1]$ back to $u\asymp S$.
Earlier times cost $O(S)$ deterministically. The sum of the
displayed norms is $O_{q,C_0}(S)$ by the geometric decrease of
the square roots. Since an increase of G costs at most twice Y,
the claim follows.

We now prove
$$
        \sup_{c_0S^2\le j\le C_0S^2}\mathbb E N_j^r
                       \ll_{r,c_0,C_0}1                            \tag{5}
$$
for every fixed $r>0$. It suffices to take S large. Split the
time into a fixed number b of intervals with lengths
$h\asymp_{b,c_0,C_0} S^2$. At every left endpoint,
$L_j>h/C$ has probability at most $\exp(-c_b S^2)$ by the
bound for $\mathbb E V_j$, for large S. At each of these
endpoints the probability that $1+L_j+G_j>S\sqrt K$ is
$O_{q,b}(K^{-q/2})$ for any $K\ge1$ by (4) and the range
estimate. If both tests pass, the conditional probability of
at least K classes at the next endpoint is bounded by
$C_b/\sqrt K$ by (3) and Markov's inequality. Since retaining
K classes at the end requires retaining them at every earlier
endpoint, iteration gives
$$
     \Pr(N_j\ge K)\ll_{q,b}
       K^{-b/2}+K^{-q/2}+\exp(-c_b S^2).
$$
When iterating, test each good event only at its own left
endpoint. No conditioning on future good events is needed.
Take $b,q>2r+2$. The last term is harmless since
$N_j\le N_0\le e^S$. This proves (5).

## 3. Large times and a matching lower exponent

Restart at $j=\lceil S^2\rceil$ and assume first $t\ge2j$.
For each d-subset of the remaining classes, the quantity B
in SURVIVE (1) is $O(1+G_j^2+L_j)$, since for $q_i\le q_l$
$$
       3^{q_i-q_l} c_l-c_i =3^{q_i-q_l}R_l-R_i .
$$
A common odd slope need not be removed, but can be absorbed
into the fresh Haar variable. A union bound and monotonicity of
$N_t$ give the upper bound
$$
        \ll_{d,\lambda} t^{-\lambda}
          \mathbb E[N_j^{r+d}(1+G_j^2+L_j)^\lambda].
$$
Apply Cauchy–Schwarz and (4)–(5) with the range estimate.
For the earlier times in (1) use (5) directly.

For (2) write $k=\lfloor\log_2 D\rfloor$. The first $2^k$
consecutive offsets realize every parity word of length k
on every binary prefix of that length. Select d representatives
with grades $i\lfloor k/(d-1)\rfloor$, $0\le i<d$.
Equivalently, select starts in that first subblock using its
own Haar anchor. Their residuals at k have absolute values
$\le\exp(C k)$ by the update. During $C'k$ further steps
each absolute square root has bounded expectation for
sufficiently large $C'$, and the centered count increments
are $o(k)$ in probability. With probability tending to one
the ordered gaps are all $(1+o(1))k/(d-1)$ and the quantity Z
in SURVIVE §2 is at most $k^{3/2}$. In particular there has
been no merger among these d arms. Start the lower comparison
of SURVIVE §5 at scale $\lfloor(k/(2(d-1)))^2\rfloor$ and
iterate it to the first date past t. The geometric overshoot
costs only a fixed factor. This proves (2).
