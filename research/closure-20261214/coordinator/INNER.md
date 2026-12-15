# Exact inner radius of the approximate spectrum

**Proposed theorem with research inputs.** The minimum over trit addresses in [ANNULUS](../independent/ANNULUS.md) can be evaluated in closed form using [PR 230, SUPPLIED (1)][s]. The answer has two regimes. In particular, for the original weight on $\ell^2$ in [START §3](../START.md), the isolated circle has radius $1/2$ and the closed annulus is exactly
$$
                        3^{\theta_*}/2\ \le |\lambda|\le 3/2 ,
             \qquad 3^{\theta_*}/2=0.97629188\ldots .
$$
This describes **approximate** eigenvectors. A genuine eigenvector of the full operator at one would still require an ordinary escaping component. The proof also identifies the exponential rate for almost every supplied target, and gives a uniform obstruction to an ordinary eigenvector near the inner radius.

[s]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md

## 1. Formula

Let $1\le p<\infty,\ s>0,\ t=ps>1$. On $\ell^p$ on positive integers let
$$
      V_s f(x)=(3^e/2)^s f(Tx),\qquad T(x)=(3^e x+e)/2,\quad e=x\bmod2 .
$$
Use binary logarithms, $\gamma=\log_2 3$, and let $\theta=\theta_*$ be the unique solution in $(1/2,1)$ of $H_2(\theta)=\gamma\theta$ with $H_2$ binary entropy. Put
$$
 t_* = 1+\log_3\frac{\theta}{1-\theta}=1.40367991\ldots,\qquad
 D_*=1-\gamma\theta=0.03461555\ldots .
$$
Write U for the trit units. For a word w of length n with q ones put $A_w=3^q2^{-n}$. Call w admissible at $y\in U$ if the inverse choices $y\mapsto 2y$ at zero and $y\mapsto(2y-1)/3$ at one keep the state in U. Put
$$
        B_{t,n}(y)=\sum_{w\ {\rm admissible\ at}\ y}A_w^t,\qquad
        \beta=\lim_n(\min_U B_{t,n})^{1/(pn)} .
$$
The limit exists by supermultiplicativity. Then
$$
 \boxed{\displaystyle
 p\log_2\beta=\mathcal P(t)=
 \begin{cases}
   \log_2(1+3^{t-1})-t,&1<t\le t_*,\\[1mm]
   -tD_*,&t\ge t_* .
 \end{cases}}                                                     \tag{1}
$$
For Haar-almost every y in U, $n^{-1}\log_2 B_{t,n}(y)\to\mathcal P(t)$ simultaneously for all $t>1$. Both formulas hold for the **row exponents** even if the last inverse state is allowed to be a nonunit and subsequent forced even inversions are included. Formula (1) with ANNULUS identifies the entire approximate point spectrum as the circle $|\lambda|=2^{-s}$ and the closed annulus $[\beta,(3/2)^s]$ in radius.

The lower estimate below uses the prescribed-total theorem of [SUPPLIED][s], including its block and supplied-state hypotheses. The upper estimates need just counting and Haar integration.

## 2. Proof

For any fixed $0<u<\theta$ use $\lfloor un\rfloor$ gaps with total n in SUPPLIED. These are admissible words ending in one. That result gives at least
$$
                 2^{n(H_2(u)-\gamma u-o(1))}
$$
of them **at every unit**, since the entropy per gap at mean $1/u$ is $H_2(u)/u$ in bits. Consequently the uniform lower rate is at least
$$
       \max_{0\le u\le\theta}
            \left\{H_2(u)-\gamma u+t(\gamma u-1)\right\}.          \tag{2}
$$
The endpoints follow by continuity. The maximizer is the smaller of $\theta$ and $3^{t-1}/(1+3^{t-1})$. This gives precisely the right side of (1).

For the reverse bound take $0<v\le1$. A word with q odd letters is admissible on a subset of one trit cylinder of mass $3^{-q}$, even if the final unit restriction is dropped. Indeed inverting its composed affine map requires the given congruence modulo $3^q$. Hence for Haar probability m on all trits,
$$
      \int_U B_{t,n}^v\,dm
          \le \sum_{q=0}^n \binom nq 3^{-q} (3^q/2^n)^{tv}
          =\left(2^{-tv}(1+3^{tv-1})\right)^n .                    \tag{3}
$$
Use $v=\min(1,t_*/t)$. The exponent in (3) is $v\mathcal P(t)$, by tangency in (2). This proves the upper bound on the minimum. For each positive fixed excess in the individual exponent the exceptional Haar mass decays exponentially by Markov. Borel–Cantelli proves the almost-everywhere statement at rational t. The normalized logs are uniformly Lipschitz in t since $2^{-n}\le A_w\le(3/2)^n$, giving simultaneity.

## 3. What a genuine vector would require

For $0<r=|\lambda|$ and an actual eigenvector, or any profinite probability $\xi$ satisfying the adjoint equation of [PROFILES](../independent/PROFILES.md), use the trit projection $\xi_3$. For an eigenvector take the normalized $|f|^p$ law. Let $C_w$ be the cylinder of targets at which w is legal, with no final unit requirement. In the profinite case each bit word in inverse order fixes one binary residue of the input at depth n. Iterating the positive adjoint equation gives
$$
                 \xi_3(C_w)\le r^{pn} A_w^{-t}.                   \tag{4}
$$
Indeed the right hand side times the binary word probability equals $\xi_3(C_w)$, by the binary parity dictionary. Equivalently one may sum $r^{-pn}A_w^t\xi_3(C_w)$ over w to get one.

In particular for $t\ge t_*$ and $r=\beta$, at every trit atom y
$$
                   q(w)\ \le\ \theta n+
                      t^{-1}\log_3(1/\xi_3\{y\})                  \tag{5}
$$
for **every** inverse word legal from y. This gives a finite additive cap at each such target. It permits no periodic word of larger odd fraction, even as a finite block repeated arbitrarily many times at the atom. At a positive ordinary nonperiodic atom there is an additional necessary condition
$$
       \sum_{n\ge0}\ \sum_{\substack{|w|=n\\w\ {\rm legal\ at}\ y}}
                        3^{t(q(w)-\theta n)}<\infty .             \tag{6}
$$
In fact the inverse sites are distinct across all these words by determinism and nonperiodicity. Each receives at least the displayed weight times the mass at y by the trit adjoint equation. For an actual vector and an atom in a cycle basin one may choose a nonperiodic precursor if needed, since there are arbitrarily large even precursors and a nonzero value propagates to all of them.

The question at (6) is pointwise. For $t>t_*$ the sum is finite at Haar-almost every target by [EDGE](EDGE.md). Thus it is not enough to establish its finiteness at an unspecified trit target. For $r=1$ the annulus covers the desired radius strictly in its interior for every $ps>1$, even when no actual vector is known.
