# The real observation loses half a logarithm of entropy

**Proposed written theorem, conditional on the cited source chain.** Use [the strict block law](BLOCKLAW.md) and [finite decoding](DECODE.md). We calculate the second order term at *every* unit root, with constants independent of its size. This concerns the **real** intercept after forgetting the path, not the entropy of the word itself. The qualitative wandering clock is credited in DECODE.

For fixed ordinary first-hit targets the earlier [PR 230, MAXWELL](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md) obtains a finer limiting distribution in the log residual, and [PR 234, CONTENT](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CONTENT.md) obtains the exact neighborhood constant following [PR 229, SHARP](https://github.com/GettysburgResearch/collatz/blob/46657d97a124a06125db19a9890f46edc367a3a3/research/pursuit-20261211/arithmetic/SHARP.md). The uniformity here concerns the strict law in the absolute real intercept at all roots and includes all positive moments of the rescaled mass. [The support argument](COVER.md) independently supplies the small-mass estimate for that law and extends (2) down to order zero.

Let $y$ be any positive integer prime to three. Draw the strict inverse path at $y$ and put
$$
 Z=\beta_\infty,\qquad
 b_N=\lfloor 2^N Z\rfloor,\qquad
 p_{y,N}(b)=P_y^\circ(b_N=b),\qquad
 u_N=\sqrt N\,2^{-N}.
$$
Here $0\le Z\le C_0$ and $N\ge2$ is an integer. All logarithms below are to base two. Write $m_3$ for trit Haar probability.

**Theorem.** There is an absolute $a>0$. For every $R\ge1$,
$$
 \begin{aligned}
   P_y^\circ\{p_{y,N}(b_N)\le u_N/R\}&\ll R^{-a},\\
   P_y^\circ\{p_{y,N}(b_N)\ge R u_N\}&\ll_A R^{-A}
                   &&\text{for every fixed } A>0.                  \tag{1}
 \end{aligned}
$$
In addition $\sup_b p_{y,N}(b)\ll N2^{-N}$. In particular there is an absolute $\varepsilon>0$ such that every fixed order $s>1-\varepsilon$ has Rényi entropy
$$
 \boxed{\quad
 {\cal H}_s(b_N)=N-\tfrac12\log N+O_s(1).
 \quad}                                                           \tag{2}
$$
At $s=1$ use Shannon entropy. The same bounds apply to $L_\infty=y-Z$, or to grids with arbitrary fixed shift. This follows from the bounded overlap in both directions of the two grids, or by using the proofs below with translated grids. For fixed $y$ the result gives a clock recovery threshold on either side of $\sqrt N$ as detailed in §5.

The proof has two different inputs. For large cell masses we change the slope used to make the *last* cut. This places every ray under an absolute counting bound. For small cell masses we pack many different ordinary roots and scaled observations together using DECODE. The resulting averaged estimate returns to an arbitrary single root by a long inverse block.

## 1. A looser last cut and the large masses

Put $\alpha=\log 3$, $\rho=1-22\alpha/35>0$, $\rho'=\rho/2$, and
$$
           S_t=t-\alpha q_t,\qquad D'_t=S_t-\rho't.
$$
Every strict path has $S_t\ge\rho t$, so $D'_t\to\infty$. On a path strict for $D'$ alone, the intercept is still absolutely bounded, say by $C'$. We first prove the uniform bound
$$
         e'(x):=H(x)P_x\{D'_t>0\text{ for every }t>0\}\ll1         \tag{3}
$$
at all positive units, setting $e'=0$ at nonunits. This bound does not use a uniform upper bound on $H$.

By the disjoint last-minimum decomposition of BLOCKLAW §3 for the original $D_t=22t-35q_t$, the left side is at most
$$
        \sum_{\substack{v\in\mathcal N,\ {\rm legal\ at}\ x\\
                         D'\text{ strictly positive on }v}}
                  A_v\Lambda(x_v).
$$
Fix a length $t$ and grade $j$ in the sum and write $W=2^{t-\alpha j}$. Then $W\ge 2^{\rho't}$, and $x_v$ belongs to an interval of length $\le C'W$ since $x_v=W(x-\beta_v)$. Each endpoint determines the word of length $t$ by forward iteration. The last $l=\lfloor\rho't\rfloor$ letters of $v$ contain at least $22l/35$ ones by the weak minimum. Thus the initial $l$ forward parities of $x_v$ do too. Across each complete interval of $2^l$ integers they range over all words exactly once. Covering the interval by complete blocks and applying the fair binomial tail gives $\ll W\exp(-c t)$ possibilities, with small $t$ absorbed in the constant. Multiply by $A_v=1/W$, use the uniform bound on $\Lambda$, then sum over grades and lengths. This proves (3).

On the sampled strict ray choose
$$
                \tau=\max\{t:D'_t\le N\}.
$$
Since upward steps have size at most one, $N-1<D'_\tau\le N$. Also $N-1<\tau\le N/(\rho-\rho')$. For a given $t$ there is at most one grade $j$ in this strip, since $\alpha>1$. The ray beyond $\tau$ is strict for $D'$ in relative coordinates. Write $p_t(b)=P_y^\circ(\tau=t,b_N=b)$. At fixed $t,j$, a path with $b_N=b$ has endpoint
$$
            X_t=2^{S_t}(y-Z)+R_t,\qquad 0\le R_t\le C'.
$$
There are $\ll1+2^{S_t-N}$ possible integer endpoints. Each gives at most one length-$t$ word, whose mass with a $D'$-strict tail is at most $2^{-S_t} e'(X_t)/\Lambda(y)$ by harmonic path weights. As $S_t>N-1$ this proves
$$
                   p_t(b)\ll 2^{-N},\qquad
             P_y^\circ(\tau=t)\ll U_y(t,j).                        \tag{4}
$$
The second inequality sums the same bound per word over the original strict prefixes. Summing the first over all possible $t$ gives the asserted bound on the largest atom.

Write $\mu'=1-\alpha/2-\rho'>0$. At the grade in (4), for every $B>0$,
$$
 U_y(t,j)\ll_B
          N^{-1/2}\big(1+|t-N/\mu'|/\sqrt N\big)^{-B}.             \tag{5}
$$
Indeed in $U_y=K*J_y$ from BLOCKLAW take $J_y(l,k)$ with $l\le t/2$. The binomial $K(t-l,j-k)$ is bounded by a constant times
$$
 N^{-1/2}(1+|j-k-(t-l)/2|/\sqrt N)^{-B}
$$
by the central binomial bound and the ratios away from the mode. Here $t\asymp N$, and $\alpha(j-t/2)=\mu't-N+O(1)$. Replacing the center as in (5) costs at most $O_B((1+l)^B)$, summable against $|J_y|$. Terms with $l>t/2$ are negligible to every power by the same input.

For $s>1$ put $w_t=(1+|t-N/\mu'|/\sqrt N)^{-2}$. Hölder applied to the sum over dates gives
$$
 \sum_b p_{y,N}(b)^s
 \le \left(\sum_t w_t\right)^{s-1}
        \sum_{t,b} w_t^{1-s}p_t(b)^s
 \ll_s (\sqrt N\,2^{-N})^{s-1} .                                  \tag{6}
$$
Indeed $\sum_t w_t\ll\sqrt N$, (4) bounds $p_t^{s-1}$, and (5) sums the remaining probabilities with the displayed polynomial factor. This proves the second part of (1) by Markov's inequality.
## 2. Small masses averaged over an octave of roots

For $r\ge1$ put
$$
           F_{y,N}(r)=P_y^\circ\{p_{y,N}(b_N)\le u_N/r\}.
$$
We claim, uniformly for integers $Y\ge1$, that
$$
        \frac1Y\sum_{\substack{Y\le y<2Y\\3\nmid y}} F_{y,N}(r)
                       \ll r^{-a_0}                                \tag{7}
$$
for an absolute $a_0>0$. For $r\ge N$ this follows individually by counting the $O(2^N)$ possible bins, giving $\ll\sqrt N/r\le r^{-1/2}$. First take $1\le r\le\sqrt N$ and let $K=\lfloor N/r\rfloor$. Use DECODE at word length $N$ with its **infinite** observation, losing at most $O(r^{-c})$ probability at each root.

Set
$$
 \lambda_j=3^j2^{-\lfloor\alpha j\rfloor}\in[1,2),\qquad
 0\le j<J,\qquad J=\max(1,\lfloor\sqrt K/8\rfloor).
$$
Take the grid of length $2^{-N}$ on the range of
$$
                       W=\lambda_j (y-Z).
$$
If two good triples (root, index, ray) have the same output bin, their residuals match within $2^{-N}$ after scaling by a ratio $2^u3^v$ of two $\lambda$'s. Then $|u|+|v|\le\sqrt K$ and DECODE applies. If $u\ge0$, the alignment forces an initial segment on the second ray of length $u$ and count $-v$. Consequently $u+\alpha v\ge\rho u$. If $u<0$ interchange rays. Since $|u+\alpha v|<1$, the two indices differ by at most an absolute constant. For each index the output bin confines $y$ to an interval of bounded length by $0\le Z\le C_0$, and for a fixed root and index it intersects at most three input bins $b_N$. Thus only $O(1)$ triples $(y,j,b_N)$ represented by good rays can occur in each output bin.

There are $O(Y2^N)$ output bins. Each represented input triple counted in the event in (7) contributes probability at most $u_N/r$ at its root and index. Sum over the output bins and divide by $YJ$. The contribution from good rays is
$$
                   O(\sqrt N/(rJ))=O(r^{-1/2}).
$$
This proves (7) up to $\sqrt N$. Monotonicity from $\sqrt N$ to $N$ proves the general claim after decreasing $a_0$. This step uses the same collection of good rays against **all** possible competitors.

## 3. Moving the octave average into one block

We give the transfer details because (7) alone allows exceptional roots at every scale. First, if positive units $x,x'$ agree modulo $3^{d}$ with $d=\lceil C_1 m\rceil$ for a large absolute $C_1$, then for $m\ge2$ their strict paths admit a coupling such that
$$
                  |\beta_\infty-\beta'_\infty|\le 2^{-m}
                 \quad\text{except with probability }O(m^{-5}).
                                                                    \tag{8}
$$
To prove this, choose $t=\lceil C_2 m\rceil$ with $C_0\,2^{-\rho t}\le2^{-m}$, and use the prefix events (7) of BLOCKLAW at date $t$. On these events the prefix $w$ is strict of central grade, followed by a word $v$ of length at most $L=O(\log t)$ ending at the last weak minimum for the relative score, then a strict tail. The events have probability
$$
                    A_w A_v\Lambda(x_{wv})/\Lambda(x).
$$
Choose $d\ge 2t+L+1$ for all relevant $t$. The two roots admit the same legal pairs and the endpoints agree through at least $t$ trits. Since $\Lambda$ is uniformly approximated by $\sum_j U(t,j)$ with error $O(t^{-10})$, and since $\Lambda$ has a uniform floor on units and vanishes elsewhere, these weights agree to relative error $O(t^{-10})$ when nonzero, with simultaneous zeros. The discarded probability at either root is $O(t^{-5})$ by BLOCKLAW. Couple the remaining common weights to give the same word $w$. Its intercept is identical and the remaining intercept on each strict ray is between zero and $C_0\,2^{-\rho t}$. This proves (8).

For a unit class $h$ modulo $3^d$ choose its representative $x_h$ in $[3^d,2\cdot 3^d)$, and let
$$
            G(h)=F_{x_h,m}(r^{1/2})
$$
with $G=0$ on nonunits. Then (7) gives $\int G\,dm_3\ll r^{-a_0/2}$. For any unit $x$ in the class,
$$
                F_{x,m}(r)\le G(h)+O(r^{-1/2}+m^{-5}).             \tag{9}
$$
Indeed couple as in (8). The grid indices then differ by at most two apart from the discarded mass. If the bin at $x_h$ has mass more than $u_m/\sqrt r$, there are at most $\sqrt r/u_m$ such bins. Their neighboring bins at $x$ each counted by $F_{x,m}(r)$ have mass at most $u_m/r$, giving (9). This argument requires no bound on mass near a grid boundary.

Now put $\mu=1-\alpha/2$ and take
$$
       m=\lfloor\epsilon N\rfloor,\qquad
       t=\lfloor (N-2m)/\mu\rfloor
$$
for a sufficiently small fixed $\epsilon>0$. Bounded $N$ can be absorbed into constants by the elementary support bound. Apply the same prefix decomposition at $t$ on the ray from the *original* root $y$. For every retained pair $(w,v)$ let
$$
 x=y_{wv},\quad S=|wv|-\alpha q_{wv},\quad
 \pi_{wv}=2^{-S}\Lambda(x)/\Lambda(y).
$$
Pairs with zero mass can be omitted. Their total retained mass is $1-O(N^{-5})$, and the future on each is exactly a strict ray at $x$. We have $N-S\ge m$ for large $N$ since the grade at $t$ is central and $|v|\ll\log t$.

For these pairs,
$$
                   \sum_{w,v}\pi_{wv}G(x)\ll\int G\,dm_3 .          \tag{10}
$$
To see this, replace the ratio of the two $\Lambda$ factors by its absolute upper bound. For a fixed $v$ the nonnegative test at $z=y_w$ is
$$
           \phi_v(z)=\mathbf1_{\{v\ {\rm legal\ at}\ z\}} G(z_v),
$$
using $d+q_v$ trits. Its mean is $3^{-q_v}\int G\,dm_3$, by the affine bijection on the legal class. Choose $\epsilon$ so small that $d+L$ fits the trit budget of BLOCKLAW (5). Sum that estimate with no binary restriction over central grades, using its error proportional to the trit mean. This bounds the $w$-sum by a constant times the mean of $\phi_v$. Multiplication by $A_v$ leaves the weight $2^{-|v|}$. These weights are summable over $\mathcal N$ by the fair binomial upper tail $q_v\ge 22|v|/35$. This gives (10). In particular, (9) and (10) give
$$
        \sum_{w,v}\pi_{wv} F_{x,m}(r)
                      \ll r^{-a_0/2}+r^{-1/2}+m^{-5}.             \tag{11}
$$
## 4. A small fine cell forces a small coarse cell

Assume $1\le R\le N$, the remaining range being elementary as in §2. Conditional on a retained pair, the output is
$$
                 Z=\beta_{wv}+2^{-S} Z_x
$$
where $Z_x$ has the strict intercept law at $x$. Since $\pi_{wv}\gg 2^{-S}$, any output bin counted by $F_{y,N}(R)$ has conditional probability at most
$$
                     C \sqrt N\,2^{S-N}/R .
$$
Consider a coarse bin $\lfloor 2^m Z_x\rfloor$. It can intersect at most $C 2^{N-S-m}$ such fine bins. There are at most $\sqrt R/u_m$ coarse bins of probability greater than $u_m/\sqrt R$. Hence conditional on the pair, the chance of the event in $F_{y,N}(R)$ is at most
$$
        F_{x,m}(\sqrt R)+ C\sqrt{N/m}\,R^{-1/2}.
$$
Sum with weights $\pi_{wv}$ and use (11) at $r=\sqrt R$, adding the discarded probability. This proves (1).

For the entropy claim apply (1) to $V=p_{y,N}(b_N)/u_N$ sampled under its own law. Both $\mathbb E V^b$ for every $b>0$ and $\mathbb E V^{-b}$ for $0<b<a$ are bounded uniformly. Also $\mathbb E|\log V|\ll1$, so Jensen supplies positive lower bounds for the moments in question. Use
$$
             \sum_b p_{y,N}(b)^s=u_N^{s-1}\mathbb E V^{s-1}
$$
for the positive orders under consideration, and $\mathbb E[-\log p_{y,N}(b_N)]$ at order one. This proves (2).

## 5. A threshold for an unreported clock

Fix a positive unit $y$ with no positive-length return to itself under $T$, for example $5$. Draw an independent uniform index $j$ from $\{0,\ldots,J-1\}$, and observe only
$$
                     \lfloor 2^N\lambda_j L_\infty\rfloor,
                     \qquad \lambda_j=3^j2^{-\lfloor\alpha j\rfloor}.
$$
For $J=o(\sqrt N)$ the index can be decoded with error tending to zero. Take $K=\lfloor J\sqrt N\rfloor$ in DECODE for large $N$. The exponent budget covers all differences. An alignment for unequal indices would require a positive-length return, since at zero time shift the grade shift must vanish as well. Decode by any represented good index and use the discard bound.

For $J/\sqrt N\to\infty$ the success probability of **every** decoder tends to zero. In fact for fixed $s>1$ it is at most
$$
                    C_s\big((y+C_0)\sqrt N/J\big)^{1-1/s}.
$$
To see this, the conditional bin probabilities at each index satisfy (6) up to a constant by bounded grid overlap, and there are at most $C(y+C_0)2^N$ output bins. For a deterministic decoder sum the selected bin probabilities by Hölder using their $s$-powers across all indices, then divide by $J$. Randomizing cannot increase the maximum. No limit at $J\asymp\sqrt N$ is asserted here.

This proves that, even with a fixed known root, a real boundary observation has only about half a logarithm of spare bits for this clock. It neither excludes escaping deterministic paths nor transfers the inverse law to those forward paths.
