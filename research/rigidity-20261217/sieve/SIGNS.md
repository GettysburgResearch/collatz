# A signed transition law for ordinary parities

**Proposed written theorem with the inputs specified below.** At a physical date in the transition range we can observe the entire terminal integer and also test any fixed number of earlier shortcut bits. Their signed responses agree, to leading order, for all choices of positions with sufficient room remaining. This gives a Collatz criterion using just the correlation between two bits. A second criterion uses optimal prediction of one bit to detect precisely the escaping components. [Nearer marks](BOUNDARY.md) treats the scale where actual repeats on the standard cycle can already affect these small correlations.

We use [local progression comparison (1)][P] on a short future interval, [Harmonic band (8)–(10)][H] for the unsigned law, and [Record cones (1)–(5)][R] for the densities. These are earlier research arguments, with their own stated dependencies. The signed binomial operation is related to [Extra §§3–4][E], where the samples are rational and one changes a denominator. Here all samples and trajectories are ordinary positive integers.

## 1. One-date criteria

Use the shortcut $T(2x)=x,\ T(2x+1)=3x+2$ and write
$$
 s_j(x)=(-1)^{T^jx},\qquad
 a=\ln2,\quad b=\ln3,\quad \nu=a-b/2,\quad \tau=b/(2\nu).
$$
Take large integer dates $n$ and $N=N_n$ with
$$
       L=\ln N,\quad h_n=b\sqrt n/2,\quad
       t_n=(\nu n-L)/h_n\longrightarrow t\in\mathbb R .
$$
Equivalently one can take $N$ integral and a suitable integer date near $L/\nu$. Choose $X$ from the integers in $[N,3N)$ with probabilities proportional to $1/x$. Denote the standard normal density and distribution function by $\phi,\Phi$. Let $d_{\rm e}$ be the natural density of escaping trajectories and $d_{\rm f}$ that of all failures to visit one. Existence and strict positivity for each nonempty class follow from [Harmonic band §2][H] and [Record cones][R].

For any fixed $c>\tau$ and any moving index $0\le i\le n-c\sqrt{n\ln n}$ we have, for $t\le-1$,
$$
 \boxed{\quad
 \limsup_{n\to\infty}\sqrt n\,\mathbb E[s_i(X)s_n(X)]
       \ \le\ -(2\rho-1)\phi(t)\,d_{\rm f},\qquad
       \rho=\frac{\ln2}{\ln(10/3)}>\frac12 .
 \quad}                                                         \tag{1}
$$
Under positive Collatz the left side converges to zero. Thus even with $i=0,\ t=-1$, **a nonnegative upper limit is equivalent to positive Collatz**. We cannot prove that sign.

For $t>0$ we have instead the prediction formula
$$
 \boxed{\quad
 \lim_{n\to\infty}\sqrt n\,\mathbb E\left|
              \mathbb E[s_i(X)\mid T^n X]\right|
   =2\phi(t)+2(\phi(0)-\phi(t))d_{\rm e}.
 \quad}                                                         \tag{2}
$$
The expectation before scaling equals twice the best probability of guessing bit $i$ from the terminal integer, minus one. For $t\le0$ its scaled limit is always $2\phi(0)$.

## 2. The whole signed law

Let a component consist of all positive integers whose trajectories eventually meet one another, possibly at different dates. Write $d_C$ for its natural density. These sum to one by [Harmonic band §2][H]. For a cyclic component let $U_C$ be the uniform probability on its cycle. For an escaping component choose any anchor $z_C$ and put $r_{C,j}=T^j z_C$. Use the nonnegative background weights $B(y)$ of [Harmonic band §4][H]. In particular
$$
  \sum_{v\le\ln y<v+1}B(y)\to1\quad(v\to\infty),\qquad
  \sum_{y\in\mathcal P}B(y)<\infty                               \tag{3}
$$
for the distinct values $\mathcal P$ of any one trajectory. For real $v$ define the measure
$$
\begin{split}
  \mathcal D_n(v)
   ={}&\sum_{y\ge1}\frac{B(y)}{h_n}\,
                \phi\left(v+\frac{\ln y}{h_n}\right)\delta_y\\
      &+\Phi(v)\sum_{C\ {\rm cyclic}}d_C U_C\\
      &+\sum_{C\ {\rm escaping}}d_C\sum_{j\ge0}
        \frac1{\tau\sqrt n}
          \phi\left(v-\frac j{\tau\sqrt n}\right)\delta_{r_{C,j}} .
\end{split}                                                       \tag{4}
$$
All derivatives below are taken termwise in $v$. For each fixed order their sum norms are bounded uniformly in $n\ge1,v\in\mathbb R$. Indeed (3) bounds mass in each unit interval of log size, and the Gaussian derivatives are integrable with integrable derivatives. We use repeatedly that a profile $F$ on the positive half-line, integrated against any measure with uniformly bounded mass per unit interval, costs at most a constant times $\|F\|_1+\operatorname{Var}(F)$ in absolute integral. This follows by using the interval averages and total variation on each interval.

Fix $k\ge1$ and $c>\tau\sqrt k$. Uniformly for every $k$-element set of indices $I\subset[0,n-c\sqrt{n\ln n}]$,
$$
 \boxed{\quad n^{k/2}\ \mathbb E\left[
           \left(\prod_{i\in I}s_i(X)\right)\delta_{T^n X}\right]
           =\mathcal D_n^{(k)}(t_n)+o_{\ell^1}(1).\quad}           \tag{5}
$$
In particular the test on the terminal integer may vary arbitrarily with $n$ and $I$, with supremum norm at most one. Formula (5) also holds for $k=0$ by [Harmonic band (10)][H]. Indeed in its last two terms the standard deviation $b\sqrt L/(2\nu^{3/2})$ divided by $\tau\sqrt n$ tends to one. A relative $o(1)$ change of standard deviation costs $o(1)$ in the Gaussian integral, and also in sums by the variation bound.

The proofs allow a further restriction to **one individual residue class modulo an odd $M$ with $\log M\le n^{1/8}$**, keeping harmonic weights. This extra restriction is used only at the first replacement below.

## 3. Retaining marked signs under a fair replacement

Fix $\tau\sqrt k<c'<c$ and set
$$
  \ell=n-\left\lceil c'\sqrt{n\ln n}\right\rceil,\quad
  R=n-\ell,\quad w_*=n^{1/4},\quad H_*=\lceil n^{1/8}\rceil.
$$
Let $P(w,r)$ be the law of $T^r$ from a fresh harmonic sample in $[e^w,3e^w)$, defined arbitrarily as a probability if this band is empty. For independent fair bits $\epsilon_j$ starting at index zero, put
$$
      W_j=L-aj+b\sum_{i<j}\epsilon_i .
$$
We claim that in sum norm the expectation on the left of (5), **before scaling**, differs by $o(n^{-k/2})$ from
$$
   \mathbb E_{\rm fair}\left[
        (-1)^{\sum_{i\in I}\epsilon_i}\,P(W_\ell,R)\right].          \tag{6}
$$
This is a comparison of marked observations. The fair walk need not track the actual physical sizes at every date.

Here are the details. [Local progression comparison (1)][P] gives the following input for any fixed large $A$. In a translated interval of $U=2^{4H}$ consecutive positive integers, conditioning on one residue modulo any odd $m\le U^{c_A}$ changes the law of grade and endpoint at date $H$ by $O_A(H^{-A})$ in sum norm, for some $c_A>0$. Take $A>8(k/2+2)$.

At the current index $j<\ell$ with $W_j=w\ge w_*$, choose a block length $r\ge1$ such that
$$
 H=H(r)=\lceil D(H_*+r)\rceil,\qquad
              I\cap[j+r,j+r+H)=\varnothing .
$$
Take $D$ large enough in terms of $c_A$ that $M3^r\le (2^{4H})^{c_A}$. To find a block, begin with $r=1$ and if the required gap fails replace $r$ by $r+H(r)$. Each such increase absorbs at least one new marked position. Thus $r,H=O_{k,A}(H_*)$, and $j+r\le\ell$ since all marks precede $\ell$ by much more than this bound. Also $j+r+H\le n$.

Condition on the exact $r$ parity bits of the current fresh source. Each word selects one class modulo $2^r$ by the standard parity bijection, obtained by lifting from $r-1$ to $r$ using the odd numerator slope. At the initial step impose the odd modulus as well. Relative to independent fair bits, every word probability has relative error $O(M2^re^{-w})$ by interval counting and partial summation. For a word with $q$ ones the exact terminal expression is $3^q2^{-r}x+\beta$ with $0\le\beta\le(3/2)^r$. Thus the conditional population at the next index $j+r$ is one progression modulo $3^q$ (initially $M3^q$) in
$$
 [e^{w'},3e^{w'})+\beta,\qquad w'=w-ar+bq ,
$$
with weights proportional to $1/(y-\beta)$. Shifting the real endpoints back by $\beta$ and using $1/y$ changes the law by $O((1+\beta+M3^q)e^{-w'})$, exponentially small in $w_*$. This estimate keeps the progression residue fixed.

Partition the new band into full integer blocks of $2^{4H}$ and one remainder. The relative oscillation of $1/y$ in a full block is $O(2^{4H}e^{-w'})$, and the progression weight assigned to each full block after normalization differs from the unrestricted weight by relative $O(M3^q2^{-4H}+2^{4H}e^{-w'})$. Here we also choose $D$ large enough for $M3^q\le2^{2H}$. The remainder costs $O(2^{4H}e^{-w'})$. Apply the progression comparison after $H$ further genuine steps. We may now use a fresh harmonic sample at $w'$ at time $j+r$, paying $O_A(H_*^{-A})$ for the observations, since no signs inside the next $H$ steps are needed and the endpoint there determines everything afterwards. Signs inside the current block are retained verbatim. Averaging over words does not multiply the bound by the number of words.

Iterate by the triangle inequality, leaving the as-yet-unreplaced continuation genuine in every single comparison. The sum of errors is $O_A(n H_*^{-A})=o(n^{-k/2})$. If a block would start below $w_*$, charge twice the fair probability of ever reaching that range. The exponential maximal inequality for the centered fair walk gives
$$
 \Pr\left\{\min_{j\le\ell}W_j<w_*\right\}
    \le \exp\left(-\frac{(L-\nu\ell-w_*)^2}{2h_\ell^2}\right)
    = n^{-(c')^2/(2\tau^2)+o(1)}=o(n^{-k/2}).
$$
Indeed the centered increments are $\pm b/2$ and $\cosh x\le e^{x^2/2}$. This proves (6).

## 4. The signed Gaussian kernel

For $0\le j\le\ell$ set
$$
   p_\ell(j)=2^{-\ell}\binom{\ell}{j},\quad
   u_j=\frac{2j-\ell}{\sqrt\ell},\quad
   q_{\ell,k}(j)=2^{-k}\sum_{e=0}^k(-1)^e\binom ke\,p_{\ell-k}(j-e)
$$
with binomial masses zero off their support. Then (6) is exactly
$$
   \sum_j q_{\ell,k}(j) P(L-\nu\ell+h_\ell u_j,R).
$$
For each fixed $k$ we have the sum-norm estimate
$$
 \sum_{j\in\mathbb Z}
   \left|\ell^{k/2}q_{\ell,k}(j)
                -\frac2{\sqrt\ell}\phi^{(k)}(u_j)\right|=o(1),      \tag{7}
$$
extending $u_j$ by the same formula to all integers.

For a direct proof, the Fourier transform with convention $e^{i\xi u}$ of the signed lattice measure in the first term is
$$
   (-i\sqrt\ell\,\sin(\xi/\sqrt\ell))^k
               \cos(\xi/\sqrt\ell)^{\ell-k} .
$$
On the inversion interval $|\xi|\le\pi\sqrt\ell/2$ this converges in $L^1$ after zero extension to $(-i\xi)^ke^{-\xi^2/2}$, by domination by $|\xi|^ke^{-\xi^2/4}$ for large $\ell$. Inversion gives uniform error $o(1/\sqrt\ell)$ per lattice point. To sum the tails, conditional on the grade, the expectation of the product of $k$ signs equals its average over the $\binom{\ell}{k}$ choices of positions. That average has second moment $1/\binom{\ell}{k}$ by orthogonality on independent fair bits. Cauchy–Schwarz bounds the scaled sum of absolute masses outside $|u_j|\le K$ by $O_k(\Pr\{|u_J|>K\}^{1/2})$ for $J$ of law $p_\ell$. This tends to zero uniformly as $K\to\infty$. The Gaussian tail is immediate, proving (7).

Define a linear map from a log-size density $f$ on $\mathbb R$ to a signed measure on positive integers by
$$
\begin{split}
  \mathcal A f={}&\sum_y B(y) f(\ln y)\delta_y
     +\left(\int_{-\infty}^0 f(x)\,dx\right)
          \sum_{C\ {\rm cyclic}}d_C U_C\\
     &+\sum_{C\ {\rm escaping}}d_C\sum_{j\ge0}
                         \nu f(-\nu j)\delta_{r_{C,j}} .
\end{split}
$$
By (3) the norm is $O(\|f\|_1+\operatorname{Var}(f))$. Thus $\mathcal D_n(v)=\mathcal A[h_n^{-1}\phi(v+x/h_n)]$, with $x$ the density variable.

Write $w(u)=L-\nu\ell+h_\ell u$. Uniformly for bounded $u$ we have $w(u)\sim\nu R$ and
$$
  P(w(u),R)=\mathcal A f_u+o_{\ell^1}(1),\qquad
   f_u(x)=\frac1{h_R}\phi\left(\frac{x+h_n t_n-h_\ell u}{h_R}\right).
                                                                    \tag{8}
$$
In fact [Harmonic band (10)][H] applies since $R,w(u)\to\infty$, even at unbounded standardized dates. Its background is exactly the first term here. In the two remaining terms replace the time standard deviation $b\sqrt{w(u)}/(2\nu^{3/2})$ by $h_R/\nu$ at relative cost $o(1)$ in the deviation, hence absolute cost $o(1)$ in the measure. This is uniform in the center. Only an unsigned $o(1)$ is needed in (8) because of (7).

Using (7), then (8) on bounded windows and the uniform sum-norm bound for $\mathcal A f_u$ elsewhere, the scaled expression in (5) equals
$$
 \left(\frac n\ell\right)^{k/2}\int_{\mathbb R}
          \phi^{(k)}(u)\mathcal A f_u\,du+o_{\ell^1}(1).
$$
For the Riemann sum passage, $\|\partial_u\mathcal A f_u\|_1=O(h_\ell/h_R)$ by the variation bound. The mesh $2/\sqrt\ell$ makes the integrated derivative error $O_k(1/\sqrt R)$, tending to zero. By integration by parts $k$ times and Gaussian convolution,
$$
 \int\phi^{(k)}(u)f_u(x)\,du
       =\left(\frac{h_\ell}{h_n}\right)^k
                \frac1{h_n}\phi^{(k)}(t_n+x/h_n).
$$
Applying $\mathcal A$ cancels the prefactor, proving (5). These operations are justified by Gaussian decay and the indicated uniform bounds.

## 5. Extracting the signs and norms

For general $k$ the norm of the left side of (5) converges to
$$
 \int_t^\infty |\phi^{(k)}(u)|\,du
   +(1-d_{\rm e})|\Phi^{(k)}(t)|
   +d_{\rm e}\int_{-\infty}^t|\phi^{(k)}(u)|\,du .                 \tag{9}
$$
Indeed cut the component terms to a fixed finite list first. The background has vanishing absolute mass on this list of anchor trajectories by (3), and the component terms are disjoint across components. Apply (3) to unit intervals to integrate the first term, using vanishing variation of the scaled densities. The escaping term is an ordinary Riemann sum. The omitted components cost arbitrarily little by summability of $d_C$. For $k=1$ the norm in (5) is exactly the scaled expectation of the absolute conditional mean in (2). Evaluating (9) proves the prediction statement.

For parity as the terminal test we need
$$
        \sum_{v\le\ln y<v+1}(-1)^y B(y)\longrightarrow0
                            \quad(v\to\infty).                    \tag{10}
$$
This follows by one extra bit in the proof of [Harmonic band (8)][H]. In its notation, for fixed admissible word of length $j$, the source $u$ is in one residue modulo $2^j$. Parity of the output splits it into the two classes modulo $2^{j+1}$ since the affine numerator slope is odd. Both classes have the same limiting weighted interval mass. Indeed for fixed depth $s$ the weights $\lambda_u$ in that proof are uniformly approximated at $u\to\infty$ by a function modulo $3^s$ up to $O((1+s)^{-1/2})+o_{u\to\infty;s}(1)$ by [Record cones (2)][R]. The two class masses then agree by the Chinese remainder theorem and harmonic summation, letting $s\to\infty$. The summable tail for large $j$ from that proof applies unchanged in absolute value. This proves (10). The first term of $\mathcal D_n^{(k)}(t_n)$ therefore gives $o(1)$ against parity, by the same unit-interval estimate.

The standard cycle has zero mean sign. On any failure trajectory from $z$, each odd departure has multiplier at most $(10/3)/2$ since the value is at least three. Thus
$$
  1\le T^jz\le z\,2^{-j}(10/3)^{Q_j(z)},\qquad
  \sum_{i<j}s_i(z)
        \le -(2\rho-1)j+\frac{2\ln z}{\ln(10/3)} ,
$$
where $Q_j$ counts odd departures. In particular the cycle mean on every nonstandard cycle is at most $-(2\rho-1)$. On an escaping path the weights of the first derivative in (4), after replacing $t_n$ by $t$ at cost $o(1)$, are
$$
       \frac1{\tau\sqrt n}\phi'\left(t-\frac j{\tau\sqrt n}\right).
$$
For $t\le-1$ they are nonnegative and nonincreasing in $j$, with maximum $O(1/\sqrt n)$ and sum $\phi(t)+o(1)$. Summation by parts gives the same upper bound on the weighted mean sign for each fixed anchor up to $o(1)$. Use finite lists followed by summability as in (9). This proves (1). More generally for each $k\ge1$ the same argument gives an upper bound $-(2\rho-1)\Phi^{(k)}(t)d_{\rm f}$ for the scaled product of the $k$ marked signs and the terminal sign whenever $t$ is sufficiently negative that $\phi^{(k)},\phi^{(k+1)}$ are positive throughout $(-\infty,t]$. Such choices exist by the leading terms of the Gaussian derivatives.

[P]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[H]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/algebra/HARMONIC_BAND.md
[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[E]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/EXTRA.md
