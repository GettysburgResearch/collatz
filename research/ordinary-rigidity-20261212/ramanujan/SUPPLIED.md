# From absolutely continuous composition blocks to sharp inverse slopes at supplied targets

This is a **conditional transfer theorem**. Its block hypothesis is the prospective application in [TRANSFER §1](../pressure/TRANSFER.md). A square-integrable density is more than required. The other input is the supplied-state theorem used in the [PR 215 inverse pressure principle](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase5/UNIFORM_INVERSE_PRESSURE.md), namely [Weaver 127 v1, Theorem 5](https://rstation.ai/problems/collatz/papers/127/v1). That principle and [PR 215 exact-total transfer](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase4/TILTED_ENTROPY_TRANSFER.md) motivate the argument. We do not assume absolute continuity of any geometric-gap law, full Haar support of the composition law, or a local central limit theorem.

Use natural logs. On \(U=\mathbb Z_3^\times\) write \(h\) for normalized Haar and call a positive gap \(e\) legal at \(y\) if \(I_e(y)=(2^e y-1)/3\) lies in \(U\). A word of gaps is legal if all successive edges are legal, including the last. For its first \(j\) letters put
\[
 S_j=\sum_{i\le j}e_i,\qquad \beta_j=\sum_{i\le j}3^{i-1}2^{-S_i}.
\]
Then \(I_{e_j}\cdots I_{e_1}(y)=2^{S_j}3^{-j}(y-\beta_j)\). Use the real value of the rational offset when imposing inequalities. Set
\[
 H(a)=a\log a-(a-1)\log(a-1),\quad
 B(a)=H(a)-\log3,\quad g(a)=a\log2-\log3.
\]
Let \(a_*>1\) solve \(B(a_*)=0\), and set \(\theta_*=1/a_*=0.6090897679\ldots\). Equivalently the binary entropy at \(\theta_*\), in bits, equals \(\theta_*\log_2 3\). In particular \(a_*>\log_2 3\), since \(H(a)\le a\log2\) with equality only at 2.

**Block hypothesis.** For a dense set of \(a>a_*\) there are arbitrarily large \(b\) and uniform alphabets of \(M\) distinct positive-gap words of length \(b\), of common total \(d\), with
\[
                   d/b\to a,\qquad b^{-1}\log M\to H(a).
\]
For each such alphabet the law \(\mu\) of the convergent ternary series \(\beta_\infty\) from independent uniform blocks has a **nonzero absolutely continuous component** relative to \(h\). The mass of this component can depend arbitrarily on \(b\). For the composition blocks of TRANSFER take \(d=\lfloor ab\rfloor\), \(M=2\binom{d-4}{b-3}\). Stirling gives both limits. Multiplication by the fixed ternary unit \(2^{-d}\) converts the cleared series there to this one.

Under this hypothesis the following hold.

* The optimal uniform inverse odd fraction is \(\theta_*\). From **every** \(y\in U\) there is a single infinite legal word attaining this limiting fraction. It can have arbitrarily small real offset. The Haar-optimal and limiting finite-window slopes equal \(\theta_*\).
* For every \(\eta>0\), let \(R_\eta(y;n,s)\) count legal words of length \(n\), exact total \(s\) and real offset \(\beta_n\le\eta\). Locally uniformly for \(s/n\in(a_*,\infty)\),
\[
       \frac1n\log\inf_{y\in U} R_\eta(y;n,s)=B(s/n)+o(1).       \tag{1}
\]
The infimum is unchanged on restricting to positive odd integers coprime to three. The lower exponent can be approached with every prefix clock within a fixed additive constant of \(js/n\), independent of \(n,s,y\) on compact slope ranges. For \(h\)-almost every target the individual exponent also equals (1).
* In particular the shortcut stopping-time coefficient of terminating families in every octave can approach
\[
                   (\log2-\theta_*\log3)^{-1}
                          =41.67764765\ldots .
\]
The count exponent at each interior slope is given as a lower bound in §5. There is no upper bound here on exceptional ordinary slopes or on stopping times of arbitrary integers.

## 1. Pressure at a supplied root

For \(t>0\) put \(Z_n(y,t)=\sum_{w}e^{-tS_n(w)}\), over legal words of length \(n\) at \(y\). We use the PR 215 principle
\[
 \begin{split}
 P(t)&=\lim_n n^{-1}\log\inf_{y\in U} Z_n(y,t)
       =\sup_\pi (B_\pi-t A_\pi),\\
 n^{-1}\log Z_n(\cdot,t)&\longrightarrow P(t)
                     \quad\text{in }h\text{-probability},\\
 B_\pi&\le B(A_\pi).
 \end{split}                                                     \tag{2}
\]
Here a policy \(\pi\) reads finitely many trits, uses a fixed cap \(r\ge6\) and gives strictly positive probabilities to all legal gaps at most \(r\). The stationary mean gap and mean conditional action entropy are \(A_\pi,B_\pi\).

Recall the reasoning for (2). The infimum partition sums are supermultiplicative. The log rows lie between \(-6tn\) and \(n\log k(t)\) with \(k(t)=1/(e^t-1)\). Let \(m_i(n)\) be their means on the two unit trit classes \(i\). From either trit an exponent at most six chosen from the first two digits routes to either prescribed trit, with uniform remaining tail by the affine formula. Thus
\[
         -6t+m_j(n)\le m_i(n+1)\le m_i(n)+\log k(t).
\]
The two means differ by \(O_t(1)\).

At fixed \(n\), truncate the Gibbs words at a sufficiently large finite cap to approximate all \(2\cdot3^n\) source log rows to within 1. On each source cell draw a word according to these normalized weights. At the block end its first trit is determined, with the unseen Haar tail fresh. Choose a stationary two-class mixture at block boundaries. Average the state-action occupation through the block on windows of \(n+1\) trits. The result is a stationary flow for the finite kernel that discloses one new uniform trit per step, since the stored word used only the initial window. Its mean cost is the block cost per step. Its action entropy given the window is at least the block word entropy per step, by conditioning further on the position, initial window and earlier letters. The additional exposed digits are independent of the remaining stored plan given this information. Mix the flow with an arbitrarily small amount of positive reference flow before normalizing rows. Such a reference is provided by Weaver's theorem for the uniform capped policy. A stationary finite flow lifts by giving the window a Haar tail, so the positive policy has the indicated stationary objective by uniqueness. Continuity on the finite simplex gives \(\sup_\pi(B_\pi-tA_\pi)\ge(\min_i m_i(n)-1)/n\).

In the other direction Gibbs' inequality from each actual root gives \(\log Z_N\) at least the policy's expected word information minus \(t\) times its expected total. Dividing by \(N\), these converge uniformly to the stationary objective by Weaver's uniform Cesàro theorem for continuous functions. This proves the variational equality. Both normalized class means converge to it, giving the probability assertion by the nonnegative difference from the minimum. Finally the stationary window, chosen gap and fresh trit determine and are determined by the successor window and the gap. Thus \(B_\pi+\log3\) is the conditional gap entropy given the successor window. The geometric law maximizes gap entropy at a fixed mean, giving the last inequality of (2) and in particular \(A_\pi\ge a_*\).

## 2. A positive absolutely continuous component suffices

Fix one block alphabet from the hypothesis, with \(n=kb\). At \(y\) let \(N_k(y)\) count legal concatenations of \(k\) blocks. This depends only on \(y\bmod 3^{n+1}\). The actual first \(k\) blocks are legal at the sampled root \(\beta_\infty\), because every unused tail is a ternary unit. Thus on each such cell \(D\),
\[
                      \mu(D)\le M^{-k}N_k(D).
\]
For \(\epsilon>0\) the union of cells where
\(N_k<M^k3^{-n}e^{-\epsilon n}\)
has \(\mu\)-mass at most \(2e^{-\epsilon n}\). By (2), for any fixed \(t>0\) the cells where \(n^{-1}\log Z_n>P(t)+\epsilon\) have \(h\)-mass tending to zero, hence also mass tending to zero under the absolutely continuous component. Its fixed positive mass gives a simultaneous good cell for every sufficiently large \(k\). All counted words have exactly the same total \(kd\), so
\[
                P(t)\ge b^{-1}\log M-\log3-t d/b.
\]
Here we first let \(k\to\infty\) at fixed alphabet and then \(\epsilon\downarrow0\). Sending \(b\to\infty\) and using continuity in \(a\) gives \(P(t)\ge B(a)-ta\) for every \(a\ge a_*\). The matching upper bound follows by (2).

Writing \(t_*=\log(a_* /(a_*-1))\), strict concavity now gives the full pressure
\[
       P(t)=\sup_{a\ge a_*}\{B(a)-ta\}
        =\begin{cases}
          -\log(3(e^t-1)),&0<t\le t_*,\\
          -ta_*,&t\ge t_* .
          \end{cases}                                            \tag{3}
\]
For each \(a>a_*\), at \(t=H'(a)\) the unique maximizing mean is \(a\), with objective tending to \(-\infty\) at infinity. Thus there are positive policies with \(A_\pi\to a,\ B_\pi\to B(a)\) by (2). At \(t=t_*\) we likewise get \(A_\pi\to a_*\), so \(\inf_\pi A_\pi=a_*\).

As in PR 215, if \(\mu_\theta\) is the **geometric** iid gap law pushed forward by the same ternary series, \(\theta=1-e^{-t}\), its cell density on \(n+1\) trits is comparable, with constants depending only on \(t\), to
\([3(e^t-1)]^n Z_n(y,t)\).
Indeed the remaining required trit has one of two fixed positive probabilities and each legal prefix has probability \((e^t-1)^n e^{-tS_n}\). Hence the normalized reverse divergence \(n^{-1}D(h_{n+1}\Vert\mu_{\theta,n+1})\) and the worst negative normalized log density both tend to \(-\log(3(e^t-1))-P(t)\). It is zero up to and including \(t_*\), positive thereafter. Zero exponential loss alone does not give absolute continuity.

## 3. Exact total and control of all prefix clocks

First, **two gaps suffice to spend any total \(L\ge19\)** from every \(y\in U\). More generally take \(k\ge1\), prescribe any unit residue \(r\bmod 3^k\) at the endpoint and take \(L>2\cdot3^{k+1}\). For the last gap \(f\), first gap \(e=L-f\), and endpoint \(z\), the cleared identity is
\[
                      9z+3+2^f=2^L y .
\]
Choose \(1\le f\le 2\cdot3^{k+1}\) with \(2^f\equiv 2^L y-3-9r\bmod 3^{k+2}\). This is possible since the right side is a unit and 2 generates the unit group. Indeed \(2^{2\cdot 3^j}=1+3^{j+1}u_j\) with \(u_j\equiv1\bmod3\) by induction, so each power representing a unit modulo \(3^{j+1}\) can be lifted to all three next digits within the tripled period. The cleared identity now gives \(z\equiv r\), and \(I_e(y)=(3z+1)/2^f\) is also a unit. For \(\ell\ge2\) gaps any total exceeding \(6(\ell-2)+2\cdot3^{k+1}\) follows by first using \(\ell-2\) arbitrary legal letters at most six. [Supplied.lean](Supplied.lean) verifies the two-gap arithmetic on positive integers, including actual grade and first hit under two extra units of clock allowance.

For a fixed positive policy, from every supplied root the empirical mean gap and negative log word probability per letter converge in probability to \(A_\pi,B_\pi\), **uniformly** in that root. To see it, the costs of each letter and its negative log probability are bounded. For a given tolerance choose a fixed block length large enough that their conditional expected block averages at every block start are within half the tolerance of the stationary values, by uniform Cesàro convergence of the one-step means. Subtract those conditional expectations in successive blocks. The resulting bounded martingale differences have averaged variance tending uniformly to zero. Incomplete blocks give a vanishing remainder.

Fix \(s/n\to a>a_*\), \(\eta>0\), and \(a_*<a'<a\). Choose a small \(\delta>0\) so that
\[
                \log_2 3<a'-\delta<a'+\delta<a.
\]
Using §2 and the policy estimate, choose a fixed large \(m\) such that from **each** root there are at least
\(\exp(m(B(a')-\delta))\)
legal \(m\)-words of average gap within \(\delta\) of \(a'\). Indeed choose a policy within \(\delta/4\) in mean and entropy, and keep at least half the probability on words meeting the clock bound with probability per word at most \(\exp(-m(B(a')-\delta/2))\). Increase \(m\) enough that each word's slope \(2^{S_m}3^{-m}\) is at least 2.

Real offsets of words of length at most \(m+1\) are bounded by \(F=(3/2)^{m+2}\), since all gaps are positive. Offset under concatenation is the first offset plus the second divided by the first slope. Take one legal initial gap \(u\), sufficiently large that
\[
                         2^{-u}(1+9F)\le\eta .
\]
Its size can be bounded independently of \(y,n,s\) by choosing among six consecutive exponents. Follow with \(\lfloor(n-3)/m\rfloor\) good blocks, leaving \(\ell\in[2,m+1]\) gaps. The unspent total tends uniformly to infinity since \(a'+\delta<a\). Complete exactly by the first paragraph. The real offset after the initial gap, computed from its endpoint, is at most \(2F+F\) by geometric summation. Thus the full offset is at most \(\eta\). Different block choices give different words. Sending \(\delta\) down to zero and then \(a'\) up to \(a\) proves the lower bound in (1).

For the upper estimate each prescribed length-\(n\) word is legal on a set of \(h\)-mass exactly \(3^{-n}\). This is the image of \(U\) by \(z\mapsto\beta_n+3^n2^{-S_n}z\). The mean unrestricted count at total \(s\) is therefore \(3^{-n}\binom{s-1}{n-1}\). Stirling gives the matching exponent, and every \(n+1\)-trit unit cell has a positive odd integer representative. Compact-uniform convergence follows by the subsequence criterion. Markov's inequality with factor \(e^{\epsilon n}\), the union bound over the \(O(n)\) clocks in any compact slope interval and Borel–Cantelli give the matching upper exponent at almost every root, simultaneously on all such intervals.

In fact the same infimum exponent holds with the endpoint required to be any prescribed unit residue modulo \(3^{k_n}=o(n)\), uniformly in the residue. The spare clock before the final correction exceeds a positive constant times \(n\), so the first paragraph applies unchanged. For this variant a row is constant on cells modulo \(3^{n+k_n}\), still represented by positive odd integers.

Here is a useful strengthening. Given a compact interval \(J\subset(a_*,\infty)\), \(\eta,\epsilon>0\), there are \(C,N\) such that whenever \(n\ge N,\ a=s/n\in J\), each root has at least \(\exp(n(B(a)-\epsilon))\) words counted in (1) with
\[
                         |S_j-ja|\le C\qquad(0\le j\le n).        \tag{4}
\]
Split \(n\) into lengths in \([m,2m]\), \(m\) fixed large, prescribing cumulative clocks \(\lfloor ja\rfloor\) at all boundaries. On each block of length \(l\) the mean differs from \(a\) by at most \(1/l\). By (1), uniformly on a slightly enlarged compact interval, we may keep at least \(\exp(l(B(a)-\epsilon))\) words of that exact total with offset at most \(\eta/2\) and slope at least 2. Concatenation preserves the required offset and fixes all boundary clocks. Monotonicity of the clock inside the bounded blocks gives (4), for example with \(C=3+2m\max J\). In particular all individual gaps are bounded in this construction. We may impose any fixed terminal unit residue modulo any fixed power of three by using the preceding variant on the last block, allowing \(m,C,N\) to depend on that power.

## 4. Infinite words and the sharp uniform slope

For \(C_n(y)=\min_w S_n(w)\) over legal words, (1) gives \(\limsup_n \sup_y C_n(y)/n\le a_*\). Conversely at any \(1<c<a_*\) the \(h\)-mean number of words of total at most \(cn\) is
\[
                   3^{-n}\binom{\lfloor cn\rfloor}{n}
                          =\exp(nB(c)+o(n)),
\]
summable in \(n\). Almost every unit therefore has \(C_n(y)/n\to a_*\). This proves
\[
                \lim_n\sup_y C_n(y)/n=a_* .
\]
Again the finite-depth supremum can be taken on positive odd integers coprime to three. Since \(C_n\le6n\), the two Haar class means divided by \(n\) tend to the same value. By [Weaver 127 v1, Theorem 11](https://rstation.ai/problems/collatz/papers/127/v1), the limiting optimum of the finite-window policies is \(\theta_*\).

For the single-path assertion fix any \(a\ge a_*\), a sequence \(a_i>a_*\) tending to \(a\) and a positive \(\eta\). By (1) choose increasing finite \(m_i\to\infty\) with, from every root, at least
\[
              \exp(m_i(B(a_i)-1/i))
\]
words of length \(m_i\), exact total \(\lfloor m_i a_i\rfloor\), offset at most \(\eta/2\) and slope at least 2. Choose the length for each fixed \(i\) before scheduling repetitions. Repeat stage \(i\) sufficiently many times that the cumulative length by its end exceeds \(i m_{i+1}\). Any concatenation now has \(S_j/j\to a\), since a partially read block contributes \(o(j)\) clock error and the completed block averages tend to \(a\). The offsets sum to at most \(\eta\). Reading each gap as \(e-1\) even inverse steps followed by one odd inverse step, the odd frequency tends to \(1/a\), also between completed gaps. At \(a_*\) this path attains the claimed slope at each root. Almost every root admits no path with even a larger upper limiting frequency by the previous paragraph. In particular \(\Theta_\infty=\theta_*\) in the notation of Weaver and Leen.

More precisely, use the binary prefix metric in which two distinct infinite physical parity words at common prefix length \(r\) have distance \(2^{-r}\). The set of legal words of limiting odd fraction \(1/a\) and real offset at most \(\eta\) has Hausdorff dimension at least
\[
                           \frac{B(a)}{a\log 2}
\]
at every root, with equality for almost every root. For the lower bound choose uniformly among the retained words at each block, conditionally on the path to its start. A length-\(r\) cylinder fixes every completed block through that time. Their combined gap count is \(r/a+o(r)\), uniformly in the path. Its mass is at most \(\exp(-r B(a)/a+o(r))\), giving the bound by the mass distribution principle. For the upper bound use the almost-everywhere count estimate from §3 for unrestricted totals \(|s/n-a|\le\epsilon\), obtained by exactly the same Markov argument also at \(a=a_*\). At each large \(n\) these cylinders cover paths satisfying this restriction from a fixed threshold onwards. Summing their diameter powers, taking the countable union over thresholds and then \(\epsilon\downarrow0\) gives the assertion.

## 5. Ordinary inverse trajectories and true first hits

Let \(y\) be a positive odd integer coprime to three. A legal word yields successive positive odd units \(x_j=I_{e_j}(x_{j-1})\), \(x_0=y\), with \(3x_j+1=2^{e_j}x_{j-1}\) exactly. Distinct words of fixed length give distinct \(x_n\) since the forward odd path and its exact exponents are deterministic. If \(\beta_n\le\eta<1/4\), then for \(1\le j\le n\)
\[
          x_j\ge\frac{y-\eta}{3\eta}>y,
\]
since the \(j\)-th offset term is \(3^{j-1}2^{-S_j}\le\eta\). All intermediate even states before the final visit also exceed \(y\). The shortcut map \(T(x)=x/2\) on even \(x\), \(T(x)=(3x+1)/2\) on odd \(x\), therefore first hits \(y\) from \(x_n\) at exactly \(s=S_n\). In (4) all odd states further satisfy
\[
                x_j \asymp_{C,\eta} y\,\exp(jg(s/n)).
\]
On the infinite word of §4 the ordinary states have \(\log(x_j/y)=jg(a)+o(j)\). In particular even the endpoint \(a=a_*\) is attained along a single growing inverse path above **any** such target, including 1.

For \(a>a_*\) fixed let \(X/y\to\infty\) and take
\[
         n=\left\lfloor\frac{\log(X/y)}{g(a)}\right\rfloor,\qquad
         s=\left\lceil \log_2(X/y)+n\log_2 3\right\rceil .
\]
Then \(s/n\to a\) and \(X\le y2^s3^{-n}<2X\). Hence all the above \(x_n\) lie in \([(1-\eta/y)X,2X)\). Double those below \(X\) once, injectively since the original sources are odd. We obtain at least
\[
                (X/y)^{B(a)/g(a)-o(1)}
\]
integers in **every** such octave \([X,2X)\) first hitting the supplied \(y\) at time \(s\) or \(s+1\), with exactly \(n\) odd steps beforehand. The error is uniform in \(y\) as \(X/y\to\infty\).

Taking \(y=1\), for every \(c<a/g(a)\) this gives at least \(X^{B(a)/g(a)-o(1)}\) terminating integers with first-hit time greater than \(c\log x\). Here
\[
          a/g(a)=(\log 2-\theta\log 3)^{-1},\qquad
          B(a)/g(a)=
          \frac{-\theta\log\theta-(1-\theta)\log(1-\theta)-\theta\log3}
               {\log 2-\theta\log 3},\qquad \theta=1/a.
\]
Every coefficient below the one in the introduction is available with a positive count exponent by taking \(\theta<\theta_*\) sufficiently close. Along the single endpoint path the ratio of the true stopping time to \(\log x_j\) converges to the endpoint coefficient itself. These are lower bounds for actual terminating families. They do not bound individual forward trajectories outside the families.
