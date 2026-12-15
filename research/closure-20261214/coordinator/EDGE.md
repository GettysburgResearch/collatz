# Green mass at the inner radius and the law of its extremes

**Proposed written theorem.** In the second regime of [INNER](INNER.md), strictly above the transition power, the total incoming mass normalized at the exact inner radius is finite at almost every trit target. Its critical weak exponent is explicit. The rescaled tail has a limit, and the distribution of large values on fixed trit cells has the same limiting coefficient times the critical Bernoulli address law. We do **not** decide strict positivity of the coefficient.

This is a zero-mean random walk at the critical exponent below one. Compare [PR 237, GREEN][g], whose weak first-moment calculation works with positive information drift. The argument below uses only elementary estimates for the upper bounds and existence of a tail limit. We use the entropy input [PR 230, ERGODIC (1)][e] for the matching logarithmic lower bound. The identification as the inner radius uses [INNER](INNER.md) with its inputs.

[g]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/GREEN.md
[e]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/surplus/ERGODIC.md

## 1. The critical row

Use $\theta,t_*$ from INNER and fix $t>t_*$. Set $\alpha=t_*/t<1$. Write m for probability Haar on the trits. Use all legal words w of length n at y, allowing an inverse step to a nonunit. From there only the doubling steps are legal. Include the empty word. With q the number of odd inversions, set
$$
       X_w=q-\theta n,\quad M(y)=\sup_{w\ {\rm legal}} X_w,\qquad
       G(y)=\sum_{w\ {\rm legal}}3^{tX_w}.
$$
This G uses precisely the factor $A_w^t\beta^{-pn}$ of INNER at $t=ps$. Let $\mu_\theta$ be the ternary stationary address distribution of iid bits with odd probability $\theta$, first map outermost. For a finite union E of trit cells,
$$
   \boxed{\displaystyle
   \lim_{u\to\infty}u^\alpha m(E\cap\{G>u\})=c_t\mu_\theta(E),
                               \qquad 0\le c_t<\infty .}           \tag{1}
$$
Unconditionally in the value of this coefficient we have
$$
 \begin{split}
   m(M>a)&\le3^{-t_*a}\qquad(a\ge0),\\
   \lim_{a\to\infty}a^{-1}\log_3 m(M>a)&=-t_*,\\
   \lim_{u\to\infty}(\ln u)^{-1}\ln m(G>u)&=-\alpha.                \tag{2}
 \end{split}
$$
Consequently $G$ is finite almost everywhere and lies in weak $L^\alpha$, and its supremal finite moment is $\alpha$. A finite value of G forces $q-\theta n\to-\infty$ uniformly over all inverse words of length n from that target.

## 2. First crossing and a killed walk bound

Each word w is legal on a trit cylinder of Haar mass $3^{-q}$. Exactly
$$
             3^{-q}3^{t_*X_w}=\theta^q(1-\theta)^{n-q},             \tag{3}
$$
by $H_2(\theta)=\theta\log_2 3$ and the definition of $t_*$. In a sum over all words the latter weights give a walk $S_n$ from zero with iid increments $1-\theta$ and $-\theta$ of probabilities $\theta$ and $1-\theta$. This walk has mean zero. Summing the cylinder masses over words first exceeding a gives at most $3^{-t_*a}$ by (3), regardless of overlaps.

Put $\tau=\inf\{n:S_n>a\}$. For every $d>0$,
$$
              \mathbb E\sum_{n<\tau}e^{d(S_n-a)}\le C_d .          \tag{4}
$$
Indeed apply telescoping to $e^{d(S_{n\wedge\tau}-a)}$, bounded by $e^{d}$ even at overshoot. At each surviving date the expected increase is $e^{d(S_n-a)}(\mathbb E e^{d S_1}-1)$ with positive multiplier by strict convexity. On $\{M\le a\}$, every contributing word stays below or at a. Thus by (3)–(4)
$$
                 \int_{M\le a}G\,dm\ll_t 3^{(t-t_*)a}.
$$
Take $u=3^{ta}$ and use Markov on this part and the crossing bound on the rest. This proves $m(G>u)\ll_t u^{-\alpha}$. In particular one can obtain the finite-mass tree of ANNULUS §2 at **equality** in this regime, even in each cylinder about $-1$.

## 3. Why a full limit exists in zero drift

Use natural logs here. With $a_0=3^{-t\theta}, a_1=3^{t(1-\theta)}$ the exact recursion is
$$
          G(y)=1+a_0 G(2y)
             +a_1\mathbf1_{y\equiv2\ (3)} G((2y-1)/3).
$$
Let $H(v)=e^{-(1-\alpha)v}\int\min(G,e^v)\,dm$. The weak bound makes H bounded, and it is uniformly continuous since changing v by $h$ multiplies the integrand by a factor between $e^{-|h|}$ and $e^{|h|}$. By subadditivity of the cap,
$$
           H(v)\le \mathbb E H(v-Z)+e^{-(1-\alpha)v},              \tag{5}
$$
where $Z=t\ln3\, S_1$. Indeed $a_0^\alpha=1-\theta$ and $a_1^\alpha/3=\theta$.

Every locally uniform limit of translates $H(v_j+\cdot)$, $v_j\to\infty$, is constant. For completeness, such limits exist along further subsequences by the preceding bounds. Any one, say h, satisfies $h(v)\le\mathbb E h(v-Z)$. The centered walk with steps $-Z$ hits every open interval almost surely. To see this, first stop at exit from a finite interval, which has finite expected time by successive trials of runs of one sign. Optional stopping with bounded overshoot, sending one boundary to infinity, proves crossing of any given level in either direction almost surely. Thus it returns infinitely often to a fixed compact band around zero. The possible finite displacements are dense on the line since $\theta$ is irrational. Indeed rational $\theta=u/v$ in lowest terms would give $v^v=3^u u^u(v-u)^{v-u}$, forcing both u and $v-u$ to be 1, which is impossible. Density follows from irrational rotation, choosing an integer number of upward steps between zero and the total number of steps. From the compact band there is uniformly positive probability to reach any prescribed open interval in boundedly many steps by a finite subcover. Repeated trials prove the assertion. Apply bounded submartingale stopping to h at such a hit and shrink the interval about any specified point. This proves constancy.

In particular the oscillation of H on every fixed-length interval tends to zero at positive infinity. For $v\ge R$ iterate (5) until first falling below R. The expected total cost before that time is $O_t(e^{-(1-\alpha)R})$ by (4) with the appropriate rescaling, uniformly in v. The stopped argument lies in $[R-t\ln3,R]$. Therefore
$$
         \sup_{v\ge R}H(v)
             \le\sup_{[R-t\ln3,R]}H+O_t(e^{-(1-\alpha)R}).
$$
Taking R along a sequence realizing the lower limit proves convergence to some L. Since $\int\min(G,u)\,dm=\int_0^u m(G>v)\,dv$, bounding the monotone tail by the adjacent secant slopes at $u(1\pm\epsilon)$ and then taking $\epsilon\downarrow0$ gives the tail limit with $c_t=(1-\alpha)L$. This reasoning includes $L=0$.

## 4. Where the tail sits

For E a union of cells at depth j, iterate the recursion through N raw bits, treating the finitely many shorter words as a bounded error for fixed N. In the cap integral restricted to E, a word with $q\ge j$ contributes zero if its cylinder misses E. Otherwise in the limit superior it contributes at most $L\,3^{-q}3^{t_* X_w}$ by trit substitution and (5)'s normalization. Give the same upper allowance for all $q<j$ without the test. The latter sum tends to zero as $N\to\infty$ by (3). The former sum tends to $L\mu_\theta(E)$ by that identity, since the trits in E are fixed after j ones. Apply the upper estimate also to the complement and use the total limit to obtain equality. The same secant argument proves (1).

## 5. Sharp logarithmic exponent

Fix an odd probability $b>\theta$ below one. Generate k gaps with this bias. Their total length N satisfies $N/k\to 1/b$ almost surely. Their trit cylinders have Shannon information per gap tending almost surely to
$$
                  H_2(b)/b < \log_2 3
$$
in bits, by [ERGODIC (1)][e]. Intersect the two typical sets. For any fixed $\epsilon>0$ this gives at least $2^{k(H_2(b)/b-\epsilon)}$ up to a constant factor distinct cylinders with some word having $N/k\le 1/b+\epsilon$. All of each such cylinder has $M\ge k(1-\theta/b-\theta\epsilon)$. Choose k as the first integer making the latter bound exceed a. Sum Haar masses $3^{-k}$ and take a to infinity, then $\epsilon$ to zero. This gives
$$
      \liminf_{a\to\infty}\frac{\log_3 m(M>a)}a
           \ge -\frac{b\log_2 3-H_2(b)}{(b-\theta)\log_2 3}.
$$
Let $b\downarrow\theta$. Differentiation gives $-t_*$ as claimed. Since $G\ge 3^{tM}$, this supplies the last lower bound of (2). This step determines no nonzero leading constant.

The conclusions concern almost every trit address or distributions over such addresses. They do not imply an upper bound at an individual positive integer.

[edge_check.py](edge_check.py) checks finite incoming rows, counts and stopping identities using a rational slope in the stopping test.
