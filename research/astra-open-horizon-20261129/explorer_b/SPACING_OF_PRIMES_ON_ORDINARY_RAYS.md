# Spacing of prime states on ordinary inverse rays

Use the positive shortcut \(T\), the odd first-return map \(U\), and the ordinary inverse ray \(X_0=a,X_1,\dots\), \(U(X_{n+1})=X_n\). At a nonperiodic positive odd unit \(a\) the physical law \(Q_a\) gives each cylinder ending at \(v\) mass \(d(v)/d(a)\), with \(d\) the natural precursor density. Write \(P_{h,a}\) for the canonical inverse law. For \(r\ge2,\eta>0\), and sufficiently large \(x\), put
\[
   G_{r,\eta}(x)=\frac{x}{[\log x\,(\log\log x)^{1+\eta}]^{1/(r-1)}}.
\]

**Written theorem.** Almost surely under either fixed-root law, setting \(P(N)=\#\{n\le N:X_n\ {\rm prime}\}\),
\[
    P(N)\ll_{a,\omega,\eta}\log N\,(\log\log N)^\eta
               \qquad(\eta>0).                                                     \tag{1}
\]
For each \(r\ge2\), if \(n=n_1<\cdots<n_r\) are depths of distinct prime states, then along all such tuples with \(n\to\infty\),
\[
      \frac{n_r-n}{G_{r,\eta}(n)}\longrightarrow\infty
                 \qquad(\eta>0).                                                   \tag{2}
\]
For \(r=2\) this also implies \(\log(X_{n_2}/X_n)/G_{2,\eta}(n)\to\infty\). In particular sufficiently late prime states appear in strictly increasing order of physical size. Any fixed finite depth window eventually contains at most one prime. The estimates hold on the canonical ray from a periodic unit after its finite initial cycle segment.

These upper results include *every* prime state. They require neither RH nor exclusion of exceptional targets. Combining (1) with the previous prime recurrence lower bound gives
\[
 \limsup_{N\to\infty}
 \frac{\log(1+P(N))}{\log\log N}=1,
\]
also if counting only a specified fixed reduced class. The recurrence input uses ordinary RH for all primes and Dirichlet GRH for the reduced-class statement, both externally kernel-attested at the MIT shorter project; neither is locally rebuilt here. Earlier common-orbit prime clusters on protected arms give genuine prescribed finite segments arbitrarily high. Equation (2) bounds their incidence on a single sampled fixed-root ray. [Prime recurrence, 2a78ef5e](PRIMES_ON_ALMOST_EVERY_INVERSE_RAY.md) · [Protected prime arms, 157935fa](PRIMES_ON_PROTECTED_ARMS.md) · [MIT verification](https://math.mit.edu/~drew/shortgrh/)

## Uniform sieve at several actual shortcut dates

Fix \(r\ge1\). For fixed \(0<c<C\), \(X\) large, and arbitrary distinct raw dates
\[
  0\le u_1<\cdots<u_r=k\le0.4\log X ,
\]
the number of \(n\in[cX,CX]\) at which all \(T^{u_i}n\) are prime is
\[
                      \ll_{r,c,C} X/(\log X)^r.                                   \tag{3}
\]
Logs here and below are natural. At the allowed dates every state is \(\ge cX/2^k>X^{0.7}\) eventually. At residue \(s\bmod 2^k\), choose \(0\le s<2^k\), write \(n=2^k m+s\), and let \(j_i\) count the odd departures before \(u_i\). The forms in the single high variable \(m\) are
\[
  L_i(m)=2^{k-u_i}3^{j_i}m+b_i,\qquad b_i=T^{u_i}s.
\]
Every tested date before \(k\) must have odd parity, or the row contributes zero. On retained rows all forms are primitive: at a nonfinal date \(b_i\) is odd, and once any odd step has occurred no subsequent state is divisible by 3. At the final date the slope is odd. The same facts cover date zero and the one-form case.

For \(i<j\), let \(B_{ij}\) be the cleared affine intercept of the actual word between dates \(u_i,u_j\). Then
\[
\begin{split}
 2^{u_j-u_i} b_j &=3^{j_j-j_i}b_i+B_{ij},\\
 {\rm slope}(L_i)b_j-{\rm slope}(L_j)b_i
        &=2^{k-u_j}3^{j_i} B_{ij},\\
 0<B_{ij}&<3^{u_j-u_i}.
\end{split}                                                                       \tag{4}
\]
Positivity uses the tested odd departure at \(u_i\). For every prime \(\ell>2r+3\), the forms exclude \(r\) distinct residues unless \(\ell\mid\prod_{i<j}B_{ij}\); even then they exclude at least one. For the finitely many smaller primes, a full local cover makes participation impossible because all tested primes are large. Otherwise the small-prime factors cost a constant depending only on \(r\).

The fixed-dimensional upper-bound sieve on \(m\), in an interval of length comparable to \(M=X/2^k\ge X^{0.7}\), now gives
\[
   \ll_{r,c,C} \frac{M}{(\log X)^r}
         \prod_{i<j} S_r(B_{ij}),\qquad
   S_r(B)=\prod_{\substack{\ell\mid B\\ \ell>2r+3}}(1+C_r/\ell)
           \quad(B\ne0) .                                                        \tag{5}
\]
Indeed the root count at squarefree \(d\) is multiplicative, at most \(r^{\omega(d)}\), and the exact interval count has remainder \(O(r^{\omega(d)})\). Take level \(M^{1/2}\) and sifting bound a sufficiently small fixed power of \(M\). The remainder after summing divisor weights is \(O_r(M^{1/2}(\log M)^{O_r(1)})\). The dimension bound follows from at most \(r\) roots and the fixed small primes; Mertens and (4) bound the local product by the right side of (5) divided by \(M\). These bounds are uniform in all coefficients and dates. For \(r=1\) the empty product is one. [Ford, *Sieve methods*, upper-bound sieve and proof of Theorem 3.5](https://ford126.web.illinois.edu/sieve2023.pdf)

For a fair length-\(t\) binary word with cleared intercept \(B\) the pair-swap bound already proved in the prime recurrence packet is \(\Pr(d\mid B)\ll d^{-1}+(t+1)^{-1/2}\) for \((d,6)=1\). Defining \(S_r(0)=0\), for each fixed \(p\ge1\),
\[
                    \sup_{t\ge1}\mathbb E S_r(B)^p<\infty.                      \tag{6}
\]
For nonzero \(B<3^t\), primes above \(\max(5,t^2)\) contribute a bounded product. At the remaining primes majorize the \(p\)-th power of each factor by \(1+C_{r,p}/\ell\). Expand into squarefree divisor tests and use the swap bound. The \(1/d\) terms have a convergent Euler product, and the other terms cost \(O_{r,p}((t+1)^{-1/2}(\log(2+t))^{O_{r,p}(1)})\). The expansion upper-bounds the nonzero part even if its divisor tests include the zero word. This proves (6).

Uniform \(s\bmod2^k\) gives the exact fair law on the whole parity word. Each \(B_{ij}\) therefore has a fair local-word marginal **before** the row restriction. On every retained row it is nonzero. Dropping that row restriction in the nonnegative product of (5), Hölder with exponent \(\binom r2\) and (6) bound its mean by \(O_r(1)\). This step requires no independence between overlapping intervals. Summing the row estimates gives (3). [Pair-swap proof, equations (3)–(5)](PRIMES_ON_ALMOST_EVERY_INVERSE_RAY.md)

## Moving physical shells

Take \(\gamma=1.001,\ L=\log H,\ B=H^\gamma,\ X=B^{1.01}\). Write \(t(H)=\max\{n:X_n\le H\}\). We use the established physical last-exit transfer at a fixed \(a\le H\). For a nonnegative test \(F\le M\) of the actual forward segment from first entry at or below \(B\) to first entry at or below \(H\), its expectation on the rooted inverse segment between \(t(H)\) and \(t(B)\), with the chronological order reversed, is at most
\[
        d(a)^{-1}\big(\mathbb E_{\mathrm{moderate}} F + O_A(M L^{-A})\big).      \tag{7}
\]
Constants may absorb the conversion to odd-relative density. At passage failure the forward test is zero. The test may include both landing states. It is a bounded function of the first landing at \(B\); (7) follows by dropping the joint fixed-root hit condition from the nonnegative natural-source numerator, then telescoping the smooth first-passage comparison down to the moderate odd source near \(X\). For fixed thresholds the rooted inverse block is determined by finitely many initial coordinates since there are finitely many ordinary ancestors at most \(B\), each at a single depth. This is precisely the passage argument of the pinned shell theorem, applied to physical prime content. [Ordinary inverse shells, df768cc7, passage transfer](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md) · [Wren 7/v3, Proposition 6](https://rstation.ai/problems/collatz/papers/7)

At the moderate source the probability of failing to reach both thresholds within \(\lfloor0.31L\rfloor\) shortcut dates is \(O(e^{-cL})\). The cited calculation exposes \(\lfloor L/10\rfloor\) forward odd steps, costing at most \(3\lfloor L/10\rfloor\) raw dates outside an exponentially small set. Their log drift through first entry is \(-D\) per odd step, \(D=\log(4/3)\), and \((1.01\gamma-1)L<DL/10\). Fixed proportional concentration error small enough for this strict inequality has exponential failure. Keep the first \(0.31L\) raw dates, inclusive of date zero. The moderate smooth mass per ordinary source is \(O(1/X)\). By (3), for each fixed \(r\), the count of prime states at these dates has bounded \(r\)-th moment: expand into sums of at most \(r\) distinct dates and use \(\log X\asymp L\). The probabilities of finding \(r\) prime states within raw span \(h\ge1\) in this prefix are
\[
                             \ll_r (h/L)^{r-1}                                  \tag{8}
\]
for \(r\ge2\), by at most \(O_r(L(h+1)^{r-1})\) ordered choices.

Let \(Y_H\) count prime odd states, both endpoints included, between the two physical last exits, setting it to zero if the raw duration of this segment exceeds \(0.31L\). For its \(r\)-th moment use (7) with test bound \(O_r(L^r)\) and arbitrarily large \(A\). On the moderate good event the segment is contained in the exposed prefix. On the exceptional moderate event the capped moment costs \(O_r(L^r e^{-cL})\). This gives
\[
                         \mathbb E_{Q_a}Y_H^r\ll_{a,r}1.                         \tag{9}
\]
Similarly, apply (7) directly to the indicator that the shell contains \(r\) primes of raw span at most \(h\), using (8) on the moderate good event. Thus this probability is \(O_{a,r,A}((h/L)^{r-1}+L^{-A})\), including the uncapped actual shell. No prime-density asymptotic or precursor regularity assertion is used.

## Passing from shells to all dates

First use \(L_i=\gamma^i\). The old shell concentration gives, almost surely, \(t(e^{L_i})=L_i/D+O_\omega(\sqrt{L_i\log i})\). Its raw segment durations are less than \(0.31L_i\) eventually by the same theorem's subblock-sum and size estimates. Thus the sum of \(Y_{\exp L_i}\) over the first \(s\) shells bounds all prime visits up to their last exit, up to a finite random constant. By (9) and the triangle inequality its \(L^r\) norm is \(O_{a,r}(s)\). For \(s=2^j\), the probabilities that this sum exceeds \(s(\log s)^\eta\) are \(O_{a,r,\eta}(j^{-r\eta})\), summable on choosing \(r>1/\eta\). Borel–Cantelli, monotonicity between these \(s\), and \(s\asymp\log N\) for the shell containing depth \(N\) give (1).

Also use an interlaced grid \(L'_i=\gamma^{i+1/2}\). Both grids satisfy the quoted estimates, individually and hence simultaneously. Apply (8) as transferred through (7) on both grids with \(h=K G_{r,\eta}(L_i)\) (or \(L'_i\)) for any fixed \(K>0\). The shell-exception probabilities sum, since
\[
                (h/L_i)^{r-1}\ll_{r,K,\eta}1/[i(\log i)^{1+\eta}].
\]
Thus eventually neither grid has a shell containing \(r\) prime states in such a raw span. For a late depth \(n\), the endpoints of the two grids interlace and consecutive endpoints in their union are separated by \(\gg n\) near \(n\), by the last-exit asymptotics. Every interval starting at \(n\) of length \(o(n)\) lies in a full shell of at least one of the two grids, since it meets at most one boundary of their union. There \(L\asymp n\). On either shell an interval of \(b\) odd steps has raw duration \(2b+O_\omega(\sqrt{L\log i})\), which is \(2b+o_\omega(G_{r,\eta}(L))\). It follows that a putative \(r\)-tuple of odd span \(O(G_{r,\eta}(n))\) would violate the preceding raw-span bound at some fixed \(K\). The countable intersection over integral \(K\), integral \(r\ge2\), and positive rational \(\eta\) implies (2) for all stated parameters.

For \(r=2\), use \(\log X_j=Dj+O_\omega(\sqrt{j\log\log j})\). If \(n_2\le2n\), both errors are \(o(G_{2,\eta}(n))\). If \(n_2>2n\), the linear term in the difference dominates both errors. This proves the height assertion. The equivalence of the physical and canonical fixed-root null events and the almost surely finite periodic-root exit are as in the inverse-shell source.

The [local Std Lean file](PrimeVisitColumns.lean) checks affine composition, the exact determinant factorization from a local segment, and positivity of every intercept starting with an odd step. The [finite checker](check_prime_visit_columns.py) exhausts ordinary windows and verifies the determinant and modular collision criteria. The sieve, smooth transfer and almost-sure assertions are written mathematics. [Local replay](../../../reports/astra-open-horizon-20261129/explorer_b/prime-spacing-replay.txt)
