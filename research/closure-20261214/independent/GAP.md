# Uniform loss of entropy from any recurrent ordinary affine companion

**PROPOSED written theorem.** Use the shortcut $2T(x)=3^e x+e$, $e=x\bmod2$, on positive integers. Write $H_2$ for binary entropy in bits. For every compact interval $I\subset(\log_3 2,1)$ there exists $\eta(I)>0$ with the following property.

Suppose $x_i=T^i x$ escapes to infinity and its parity sequence has limiting frequencies of all finite words given by a stationary ergodic law $P$ of mean $p\in I$. If
$$
                     h(P)>H_2(p)-\eta(I),                           \tag{1}
$$
then for every disjoint escaping ordinary trajectory $y_t=T^t y$, and any rationals $a>0,b$, the set
$$
          \{t\ge0:y_t=a x_i+b\text{ for some }i\ge0\}
$$
has density zero. No empirical law is needed for the second orbit. Neither the size of the rational coefficients nor the positive density one wishes to exclude enters the entropy threshold.

This strengthens the high-entropy consequence of [OCCUPATION](OCCUPATION.md), where the stated loss went to zero with the density. The result uses the real contraction of the **inverse** affine recursion, a coding observation about a single slope class, and one ordinary integrality condition. It still requires a mechanism forcing intersections to yield an exclusion of escape.

## 1. Stationary labels

Follow [INCIDENCE §§1–3](INCIDENCE.md). Positive upper density would give a stationary process of input bits $E_i$ with law $P$, output bits $F_i$, and rational labels $L_i=(u_i,v_i)$, satisfying
$$
 \begin{split}
 u_i>0,\quad \nu_2(u_i)&=0,\quad v_i\in\mathbb Z_2,\qquad
 F_i=(E_i+v_i)\bmod2,\\
 u_{i+1}&=3^{F_i-E_i}u_i,\qquad
 2v_{i+1}=3^{F_i}v_i+F_i-u_{i+1}E_i .
 \end{split}                                                       \tag{2}
$$
The construction of the stationary law there does not use its conditional probability hypothesis. Every positive-probability label in this law can occur in an actual relation $y_t=u_i x_j+v_i$. Indeed one can restrict to a fixed finite distance from the most recent mark and a fixed intervening input word. This finite event is obtained from ordinary samples and propagation of the label is deterministic. In particular
$$
                     u_i=1\quad\Longrightarrow\quad
                        v_i\in\mathbb Z\setminus\{0\}.              \tag{3}
$$
Here disjointness excludes zero. The remainder proves a statement for **every** such stationary process satisfying (2) and (3), regardless of how infrequently a particular label occurs.

The entropy argument in INCIDENCE gives
$$
           H(E_0\mid E_{<0},L_0)=h(P),
      \qquad H(E_0,\ldots,E_{l-1}\mid L_0)\ge l h(P).              \tag{4}
$$
The second inequality follows by conditioning each term in the chain rule further on all past input bits and using (2). In particular $H(E_0\mid L_0)\ge h(P)$.

## 2. Near maximal entropy would force real slopes to approach one

Assume for a contradiction there is a sequence of these processes with $H_2(p)-h(P)\to0$, and pass to $p\to p_*\in I$. All limits in this section are along that sequence unless otherwise indicated.

For each fixed $l$, the joint law of $L_0$ and the first $l$ input bits approaches in total variation the product of its label marginal and $l$ independent bits of mean $p_*$. Indeed the relative entropy in bits against the corresponding product at mean $p$ is bounded by $l(H_2(p)-h(P))$ by (4). Equivalently, the expected relative entropy of the conditional finite bit distribution tends to zero. On this fixed finite alphabet the claim follows by compactness and strictness of the entropy inequality away from equality.

The mismatch probability tends to zero. In fact stationarity implies $\mathbb E(F_0-E_0)=0$ by truncating the stationary sequence $\log_3 u_i$ to $[-K,K]$, subtracting consecutive truncations and using the bounded increments in (2) to pass to the limit. Hence
$$
      0=\mathbb E\left[\mathbf1_{\{v_0\ \mathrm{odd}\}}(1-2E_0)\right]
       =(1-2p_*)\Pr(F_0\ne E_0)+o(1).
$$
In particular both bit sequences converge on fixed windows to the same Bernoulli tape, coupled identically in the limit.

For a bit sequence $D$ put
$$
       Q_j(D)=\sum_{i<j,\ i\ge0}D_i,\qquad
       M(D)=\sum_{i\ge0}\frac{2^i D_i}{3^{Q_{i+1}(D)}}.
$$
For each process, $Q_j(E)/j\to p$ almost surely by ergodicity, and the same holds for $F$. Indeed $(Q_j(F)-Q_j(E))/j\to0$ in probability by stationarity of the finite real variables $\log_3 u_i$, and the stationary ergodic theorem gives existence of the almost sure limit for $F$. Both series converge since $p>\log_3 2$. Unroll (2) through $j$ steps and divide the intercept formula by $3^{Q_j(F)}$. The terminal contribution $2^j v_j/3^{Q_j(F)}$ tends to zero in probability by stationarity and the exponential drift. We obtain the exact real identity
$$
                           v_0=u_0 M(E)-M(F).                        \tag{5}
$$

The tails of both series are small in probability **uniformly in the limiting sense**. Here are details since convergence of fixed windows alone would be insufficient. Fix $\kappa>0$ such that $p_*-2\kappa>\log_3 2$. For a stationary tape $D$ put
$$
                  Z_i=\left|K^{-1}\sum_{j=i}^{i+K-1}D_j-p_*\right|.
$$
The probability that any positive prefix average of $Z$ exceeds $\kappa$ is at most $\mathbb E Z_0/\kappa$. For an elementary proof first cap prefix lengths at $B$. Scan positions $0,\ldots,N-1$ from left to right. Whenever a witness interval starts, take it and skip to its end. The disjoint intervals so chosen cover all witnessing positions and their total length times $\kappa$ is at most the sum of the $Z_i$ through $N+B$. Take expectations, let $N$ grow and then uncap $B$. For fixed $K$ the limit of $\mathbb E Z_0$ is at most $1/(2\sqrt K)$ for both tapes, by the independent limit. Outside this small event, for every $j\ge 2K/\kappa$,
$$
             Q_j(D)/j\ge p_*-\kappa-2K/j\ge p_*-2\kappa .
$$
The remaining terms of $M$ are bounded by a geometric tail. This proves the claimed uniformity by taking $K$ large.

Normalize $U=u_0/(1+u_0)$, $V=v_0/(1+u_0)$. Equation (5) bounds $|V|$ by $M(E)+M(F)$, so a subsequential limiting law of $(U,V,M(E),M(F))$ exists. By the finite-window independence and the tail estimate, the last two coordinates agree in the limit and their common value $M$ is independent of the first two. Equation (5) becomes
$$
                             V=(2U-1)M.
$$
The independent Bernoulli series $M$ has nonconstant law. A constant value $c$ would have to satisfy both $c=2c$ and $c=(1+2c)/3$ by exposing the first bit. Thus independence forces $U=1/2,V=0$ almost surely. This applies to every subsequence. Consequently $u_0\to1$, $v_0\to0$ in probability. By (3), $\Pr(u_0=1)\to0$.

## 3. Hiding almost all the bits on one nonunit slope is impossible

Call a position good when $3/4<u_i<5/4$, $u_i\ne1$, and $F_i=E_i$. Its probability tends to one by §2. Write $\delta$ for the failure probability in one fixed stationary process.

Here is an exact decoding rule on any length-$n$ sample. Record the following information.

* The initial and terminal labels $L_0,L_n$.
* The set of bad positions, with both bits at each such position.
* The number of ones in each maximal consecutive run of good positions.

All good positions have the **same slope** $u_*$ in that sample, since all the slopes are related by integer powers of three. The slope at every position is known by (2). The quantities $Q_n(F)-Q_{i+1}(F)$ at bad positions and $Q_n(F)$ are also known. In the expanded equation
$$
      2^n v_n-3^{Q_n(F)}v_0=
      \sum_{i<n,\ i\ge0} 2^i3^{Q_n(F)-Q_{i+1}(F)}
                                      (F_i-u_{i+1}E_i)
$$
remove the known bad terms. If there are good positions, divide by $1-u_*\ne0$. The resulting integer is
$$
                   \sum_{i\ {\rm good}}
                          2^i3^{Q_n(F)-Q_{i+1}(F)} E_i.            \tag{6}
$$
Two distinct choices of good bits with the recorded counts would have a first difference at some position $j$. All terms strictly earlier than $j$ coincide by the fixed total and equal prefixes. The difference at $j$ has binary valuation exactly $j$, and all later terms are divisible by $2^{j+1}$. This proves unique recovery.

The endpoint labels contribute only $o(n)$ mutual information with the input block for a fixed process. Keep each label on a finite set of marginal mass $1-\epsilon$ or more and truncate everything else to one symbol. The grouped labels cost bounded entropy, and the discarded cases can reveal at most $2\epsilon n$ additional bits. This works without finite entropy of the stationary label.

The bad-position set costs at most $nH_2(\delta)$ bits of entropy by stationarity, and its recorded bits at most $2n\delta$ in expectation. Given $b$ bad positions, the counts can be described with entropy at most
$$
                       (b+1)\log_2(1+n/(b+1))
$$
by concavity of log on the run lengths plus one. This expression is concave as a function of $b$, so averaging, dividing by $n$ and letting $n\to\infty$ gives
$$
                 h(P)\le H_2(\delta)+2\delta+
                           \delta\log_2(1+1/\delta),
$$
with the last term zero at $\delta=0$. Along the proposed sequence this tends to zero, contradicting $h(P)\to H_2(p_*)>0$. This proves (1)'s implication.

**Scope.** The proof is qualitative. It uses positive real drift essentially in (5). It neither assigns a positive entropy to a hypothetical escape nor forces an affine companion for it.
