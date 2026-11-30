# A minimum bound for every integer in a diffusive tower family

Let $f$ be a binary shortcut mark invariant above a fixed positive barrier $R$, and put $d=d^+(f)$ as in the [three-arm progression theorem](THREE_ARM_PROGRESSION_TRANSFER.md). Fix $A>0$. For $Y\to\infty$, write $L=\log Y$ and sample an ordinary integer $v$ uniformly on $[Y,2Y)$. Consider all of the genuine starts
\[
 \mathcal X_A(v)=\{3^e v+c:\ 0\le e\le A\sqrt L,\quad 0\le c\le\exp(A\sqrt L)\},       \tag{1}
\]
where $e,c$ are integers. Then for all sufficiently small $d>0$,
\[
 \limsup_{Y\to\infty}\Pr\{\exists x\in\mathcal X_A(v): f(x)=1\}
      \ll_A d^{2/3}\sqrt{\log(e_0/d)},\qquad e_0=\exp(1).                      \tag{2}
\]
The limsup is zero if $d=0$. In particular, for any fixed $A$ and any $\delta>0$, there is a fixed $B(A,\delta)$ such that with lower limiting probability at least $1-\delta$, **every** start in (1) has an actual full-orbit minimum at most $B(A,\delta)$. This includes arbitrary selection of both parameters after observing the source and any of its futures. The proof uses source-qualified prior scalar and finite-family theorems. It gives a modulus of absolute continuity for rare marks, rather than equality of fate frequencies.

**Attribution.** The residual contraction and lattice packing, followed by sorting the surviving labels by grade, are the argument of [Growing blocks, PR222, commit df768cc](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GROWING_BLOCKS.md). Its [mixed affine family extension, commit 2299d6c](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) already gives this packing and sorted comparison at arbitrary initial grades and centers, including complete radix intervals. The earlier results bound the probability that the entire population has yet to fuse by its native deadline. The new step is to charge possible transitions in the sorted list to an early nonfusion **and** a rare all-time mark using the three-arm progression theorem. This avoids requiring the full family to fuse, which at the diffusive span would give a fixed error. The scalar input is Leen's uniform remaining counted-fusion estimate for $(y,3^g y+a)$, in the exact affine formulation of [Paper 21/v2, equation (23)](https://rstation.ai/problems/collatz/papers/21/v2). The minimum corollary uses any ordinary density bound tending to zero with $B$.

## Packing with an initial grade range

Set $E=\lfloor A\sqrt L\rfloor$, $D=\lfloor\exp(A\sqrt L)\rfloor$. Temporarily sample Haar $v$ and reveal $j$ low bits, $v=r+2^jz$. Every arm has physical state $3^K z+c'$ at date $j$, with effective grade $K=e+g_j$, $0\le K\le E+j$. Keep one representative for each distinct pair $(K,c')$. Every duplicate has a common physical future with its representative throughout the prefix cylinder. For the retained pair put
\[
    R_i=c'-3^{K}r/2^j\ge0.
\]
At date zero this residual is the original $c$. On either refinement it obeys $R_i'=(3^bR_i+b)/2$ for the true arm parity $b$. At any one grade the retained residuals sit on one translate of the integer lattice. With any fixed $0<a<1$ put $W_j=\sum_i(1+R_i^a)$, and let $N_j$ be the number of labels. For a fixed threshold $H\ge1$ the deterministic packing and one-step contraction give
\[
 N_j\le(H+1)(E+j+1)+H^{-a}W_j,
 \qquad \mathbb E(W_{j+1}\mid r)\le \chi W_j+C_a N_j,
\]
where $\chi=(1+3^a)/2^{1+a}<1$. The second inequality uses only the marginal fair parity on each odd affine arm; newly identical labels are removed after summing the nonnegative weights. Choose fixed $H$ so $\rho=\chi+C_aH^{-a}<1$. Iteration yields
\[
  \mathbb E W_j\le\rho^j W_0+C_a'(E+j+1),\qquad
  W_0\le(E+1)(D+1)(1+D^a).
\]
For $m=\lceil C_A\sqrt L\rceil$ with a sufficiently large constant, this gives $\mathbb E W_m\ll_A\sqrt L$. Every residual and physical prefix intercept occurring up to $m$ has log size $O_A(\sqrt L)$ deterministically: use the initial bound on $c$, $R'\le3R/2+1/2$ and $0\le 3^K r/2^m<3^K$.

The estimate also holds for an ordinary $v$ in the indicated octave. Each full residue has relative weight at most $1+O(2^m/Y)$ times Haar weight. This majorant applies directly to $W_m$, however large its pointwise maximum might be.

## Charging an actual marked transition

Fix an $m$-bit prefix and sort its retained $(K_i,c_i)$ labels by grade, breaking ties by intercept. Its unread ordinary variable $z$ is uniform on the octave beginning at $Z=Y/2^m$, up to an $O(1)$ endpoint error. The first label has probability at most $d+o_f(1)$ of being marked, uniformly on these prefixes. Indeed it is an odd progression of modulus $3^{K_1}=Y^{o(1)}$ with integer intercept of size $Y^{o(1)}$. Reduce its intercept modulo the modulus and shift the cofactor interval by $Y^{o(1)}=o(Z)$. The uniform subpolynomial residue theorem gives this assertion, comparing its octave mean with $d$. [Paper 13, Proposition 1](https://rstation.ai/problems/collatz/papers/13)

If some arm is marked and the first one is unmarked, there is a consecutive pair $i,i+1$ in this prefix-sorted order with $f_i=0$ and $f_{i+1}=1$. All original paths through $m+s$ stay above $R$ for $s=\lfloor\eta\log_2 Y\rfloor$ and any fixed small $\eta>0$, since their starting points are at least $Y$. Hence the two physical states at date $m$ cannot counted-fuse within the next $s$ dates on this event. With $g_i=K_{i+1}-K_i$ the upper state is $3^{g_i}$ times the lower plus $a_i=c_{i+1}-3^{g_i}c_i$, where
\[
        3^{-g_i}|a_i|=|3^{-g_i}R_{i+1}-R_i|\le R_{i+1}+R_i .
\]
On Haar $z$ the lower state is Haar. Leen's scalar theorem bounds the total Haar mass of the nonfusion $s$-bit prefixes for this pair by
\[
        C_a(1+g_i+R_i^a+R_{i+1}^a)/\sqrt s.                           \tag{3}
\]
Nonfusion here is failure of a sufficient counted-fusion certificate, whose truth is a complete-cylinder event. Its ordinary conditional weight costs only a factor $1+O(2^s/Z)$. This factor is uniform in the earlier prefix and the chosen pair.

Fix now any individual such $s$-bit prefix of $z$. At its end the upper physical state is $3^{K_{i+1}+h}w+b'$, where $0\le h\le s$, $w$ is uniform on the remaining original cofactor interval beginning at $Z'=Y/2^{m+s}$ up to $O(1)$, and the modulus is at most $(Z')^{C\eta}$ for large $Y$ with $\eta$ fixed. Its integer intercept $b'$ fits the needed interval comparison uniformly. In fact, for the chosen $z_0<2^s$ representing this prefix and input $3^{K_{i+1}}z+c_{i+1}$,
\[
 \frac{b'}{3^{K_{i+1}+h}}
   =\frac{z_0}{2^s}+\frac{c_{i+1}}{2^s3^{K_{i+1}}}
       +\frac{D_s}{3^{K_{i+1}+h}},
\]
where $D_s$ is the parity-word intercept on these $s$ dates. The elementary word bound $D_s\le3^h/2^h$ follows by placing the $h$ odd dates as late as possible (or from $t_i\le s-h+i-1$). Together with $c_{i+1}=\exp(O_A(\sqrt L))$, the quotient shift after reducing $b'$ modulo its odd modulus is $\exp(O_A(\sqrt L))=o(Z')$. Changing its cofactor endpoints consequently costs $o(1)$, uniformly. Applying the three-arm theorem **on this one ordinary prefix** gives the conditional upper bound
\[
  2d+C(\eta\log(1/\eta))^{3/2}+o_{f,A,\eta}(1)                       \tag{4}
\]
for the marked upper endpoint. This uniform bound multiplies the small mass (3), rather than being added once per pair. All physical edges during these comparisons stay above the boundary; no assertion that a high-prefix mark is a binary-cylinder function is needed.

Finally $\sum_i g_i\le E+m$, and each residual enters at most two neighbor comparisons. The summed numerator of (3) is $O(E+m+W_m)$ on the prefix. Its expectation is $O_A(\sqrt L)$. A union bound, (4), and the first-label estimate therefore give
\[
 \limsup_{Y\to\infty}\Pr(\exists x\in\mathcal X_A(v): f(x)=1)
 \ \le d+C_A\left(\frac d{\sqrt\eta}
               +\eta(\log(1/\eta))^{3/2}\right).
\]
This proves (2) by taking $\eta\asymp d^{2/3}/\log(e_0/d)$ when $d>0$ is small, or subsequently letting $\eta\downarrow0$ when $d=0$.

## Interface for fixed power heights of a quadratic source

Let $n$ range in an ordinary octave $(N,2N]$ and let $t=t_N$ be deterministic. Suppose its genuine cut has $T^t(n^2)=3^{k(n)}n^2/2^t+E_t(n)$ and, outside a probability as small as desired, there is a deterministic integer $k_0=k_0(N)$ such that
\[
 0\le k(n)-k_0\le C\sqrt{\log N},\qquad
 0\le E_t(n)\le\exp(C\sqrt{\log N}),\qquad
 Y=(3^{k_0}/2^t)N^2=N^{\beta+o(1)},\quad 0<\beta<1.                 \tag{5}
\]
The constant $C$ may depend on that prescribed exceptional probability. This is an input about the actual quadratic grade, which (2) alone does not establish. Put $v=\lfloor3^{k_0}n^2/2^t\rfloor$ and $e=k(n)-k_0$. Then $T^t(n^2)=3^e v+c$ with a genuine nonnegative integer $c\le3^e+E_t(n)$. Therefore the entire allowed range is contained in (1) with a fixed enlarged $A=A(C,\beta)$. This pointwise containment covers every fractional part and every adaptively chosen integer offset.

The distribution of $v$ on $[Y-O(1),4Y+O(1)]$ has point probabilities $O(1/Y)$. Indeed its square-root inverse maps a unit output bin to an input interval of length $O(N/Y)$, and $Y=N^{\beta+o(1)}<N$. If the source is prime with the same cut hypotheses, each such bin contains $O_\beta(N/(Y\log N))$ primes by the ordinary uniform Brun–Titchmarsh bound on intervals of length $O(N/Y)$, padding every bin to that length if necessary. The octave contains $\gg N/\log N$ primes. The same point-probability domination holds. [Brun–Titchmarsh interval bound, Theorem 20.1](https://dms.umontreal.ca/~koukoulo/documents/publications/primes.pdf)

The two dyadic octaves covering the output range now reduce any rare-mark event to (2), together with the separately supplied error probability in (5). For the minimum mark, the chance of a large minimum for the original square is no greater than that for the cut state. First fix the permitted grade exception, take the ordinary-source limit, let the fixed minimum barrier tend to infinity, and finally send the grade exception to zero. Consequently (5) yields tight all-time minimum laws for squares or prime squares under the corresponding input sampling. This implication does not identify a particular target's square frequency. A square-specific proof of (5) is required for an unconditional specialization.
