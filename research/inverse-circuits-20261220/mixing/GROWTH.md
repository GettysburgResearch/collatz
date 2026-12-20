# Survival past the binary horizon at the fair leading-bit rate

**PROPOSED.** Use $T(2v)=v,\ T(2v+1)=3v+2$, with date zero the initial state. Throughout this packet n is the **number of steps** when studying a word of length n. We change letters explicitly when the input budget differs. Fix
$$
 \lambda=\log_2 3,\quad p=1/\lambda,\quad H=h_2(p),\quad
      \rho=(1-p)/p,\quad M_n=2^{Hn}(1+n)^{-3/2}.
$$
Let $G_n$ consist of positive $x<2^n$ with $T^i x>x$ for $1\le i\le n$. Use $G(t;N)$ for the same experiment with t steps on $0<x<2^N$. Let $A_n,A(t;N)$ further require that **no** smaller positive integer reaches the terminal state at **any** time. These are the populations of [PR 252, Sandwich][sa].

## 1. Conclusions

For every fixed $D>0$ there is a $\delta>0$ such that for all integers $0\le k\le\delta N$ and $E=G,A$,
$$
 \boxed{\quad |E(N+k;N)|=2^{-k}|E_{N+k}|+O_D(2^{-k}M_{N+k}N^{-D}).\quad}  \tag{1}
$$
The same estimate holds for **every** prescribed k-bit leading block in the length-$(N+k)$ table. We prove it for G below and for A in [Ancestors](ANCESTORS.md). It also holds for weak growth excluding 1. In particular, in a fixed sufficiently small linear range,
$$
          \frac{|E(N+k;N)|}{|E_N|}\asymp
                (1+k/N)^{-3/2}\,2^{-(1-H)k}.                       \tag{2}
$$
For the relative conclusion for A only, use $|A_n|\gg M_n$ from [PR 248, Tail §4][ta] with its inputs. For G the order bound is given below. These estimates give the proposed exact exponential cost $1-H=0.05004447\ldots$ bits per extra step for **all** diverging sublinear extensions, and also for sufficiently small fixed linear extensions. The constants implicit in (2) do not identify a limiting prefactor. Compare the earlier upper and lower prices in [Sandwich §1][sa] and logarithmic range of [Log (2)][lo].

A stronger claim concerns the hidden-pair record Z in [Fourier §1](FOURIER.md). Let $X$ be uniform on $G_n$ and $Y=T^nX$. Write $L_b=\lfloor 2^b X/2^n\rfloor$, $W_s=Y\bmod 2^s$, $R_K=X\bmod3^K$. For every fixed D, provided $b+s+\lambda K\le\delta n$ with sufficiently small $\delta>0$,
$$
   \mathbb E_Z \max_u |2^{b+s}3^K\Pr((L_b,W_s,R_K)=u\mid Z)-1|
                         \ll_D n^{-D}.                             \tag{3}
$$
In particular after conditioning on **any** chosen leading block of that length, the remaining two entries together are close to independent uniforms even jointly with Z, retaining the original Z law. The next s actual parity letters can replace $W_s$. The A version retains the actual trit distribution and has different error quantifiers, specified in [Ancestors](ANCESTORS.md).

The range depends on the requested inverse power. This argument cannot be iterated to cover arbitrarily many linear blocks. A fixed exceptional integer can still survive at every date.

## 2. Counting by a tilted word

Use iid Bernoulli-p departures on n dates as in Fourier. For a word w write $Q_j$ for the number of ones before j, $q=Q_n$, $S_j=\lambda Q_j-j$ and $S(w)=S_n$. For D(w) the affine numerator, put $R(w)=D(w)/3^q$. Then
$$
        T^n x=2^{S(w)}(x+R(w)),\qquad
        R(w)=\sum_{j:w_j=1}2^{-S_j}/3 .
$$
Call a word positive if every nonempty prefix score is positive. It gives strict growth by the affine formula. Conversely for $x\ge2^{.8n}$ even weak growth implies positivity for large n. Indeed on such an orbit the additive correction in the **logarithm** is $O(n/x)$ by multiplying the step factors $1+1/(3T^j x)$ at odd inputs. Every nonzero score of length up to $2n$ has magnitude at least $2^{-o(n)}$. For the latter fact apply the [Subspace Theorem][st] to $(2^l,3^q)$ with $X-Y,Y$ at infinity and $X,Y$ at 2 and 3. The product is $|2^l-3^q|/2^l$ and a rational exceptional line fixes both exponents. The same separation holds for differences of unequal scores over these lengths by subtracting exponents, with mixed signs immediate. We use this also for a shorter or longer competitor. The $O(2^{.8n})$ small starts are negligible at every required cell size after shrinking $\delta$. The zero word is not positive.

To convert tilted mass to word counts multiply by $2^{Hn}\rho^{S_n/\lambda}$. We recall the ballot calculation of [PR 252, first note §2][fn]. For the centered tilted walk, $u,v\ge0$,
$$
 \Pr(u+S_i\ge0\ \forall i\le l,\ u+S_l\in[v,v+1])
                \ll (1+u)(1+v)(1+l)^{-3/2}.                        \tag{4}
$$
For one end the chance of staying nonnegative for r dates is $O((1+u)/\sqrt{1+r})$. Stop at exit from $[0,\sqrt r]$ or r, using the stopped mean for the upper exit and $(x+C)(\sqrt r+C-x)$ for the expected stopped duration with C bounding the jumps. If $u>\sqrt r$ use one. Apply the bound on the first third and in reverse with negated increments from $v+1$ on the last third. Given these two pieces the middle count lies in a bounded set, costing another factor $O((1+l)^{-1/2})$ by the binomial point bound. Summing (4) against the decaying score weight gives $O(M_n)$ positive words. Conversely at $q=\lceil pn\rceil$ the atom has mass $\gg n^{-1/2}$ and rotation after a minimum gives a positive rotation, losing at most n. Thus $|G_n|\asymp M_n$.

## 3. Leaving a band available even on an exponentially rare cell

A useful elementary consequence of Fourier (1) is the following. If an event E is determined by all letters except the mixed orientations in some fixed interior band of positive proportional size, then, under the tilted law,
$$
     \Pr(E,\ U=u)\le m^{-1}(\Pr(E)+O_P(n^{-P})),                    \tag{5}
$$
where U is the triple of (3), $m=2^{b+s}3^K$ and P can be chosen as any fixed power by restricting the linear range. This holds uniformly for such bands with fixed margins. It applies also to tests on a fixed initial or final stretch of the parity word that leave such a band untouched. If using (5) to bound a sum over records of cell maxima, the corresponding bound follows directly by conditioning on that band's record, provided it refines the record of interest.

We use the window selection in [Log §2][lo] with extra care about exceptional records. Choose J pair-aligned subintervals of the hidden band, of lengths and intervening distances at least $c_Jn>0$. In each, reserve the central third as inner band, rounded to whole pairs. Call a window clean if its pair-start scores all exceed $F\log_2 n$ for a fixed $F>0$. Take the first clean window if possible. The choice is Z-measurable. In a clean window changing any subset of its orientations preserves positivity whenever it held, since only the intervening score inside each pair can change.

For any fixed P choose J so large that the event
$$
   S_n>0,\quad\text{all retained prefix scores positive},\quad
                    \text{no clean window}
$$
has tilted probability $O(n^{-P})$ **after weighting by $\rho^{S_n/\lambda}$**. Here retained scores refer to dates outside mixed pairs, in particular all pair starts and ends. To verify this discard $S_n>C_P\log_2 n$ using the weight. Otherwise choose one low pair start in each window. All scores are at least $-1$ at intermediate dates. Use (4) shifted by one on the $J+1$ intervening stretches of lengths $\gg_J n$, summing over height bins through $O_{F,P}(\log n)$. The union over the at most $n^J$ date lists costs
$$
        O_{J,F,P}(n^J(n^{-3/2}(1+\log n)^3)^{J+1}).
$$
Crucially the enlarged exception is determined by Z. Thus (5), or its weighted version by conditioning on Z, bounds its contribution **per cell** by $m^{-1}O(n^{-P})$ for arbitrary fixed P. This avoids charging a polynomial absolute error to an exponentially small cell.

On the selected window expose every orientation except those of its inner band, giving a refinement $Z'$. Selection, positivity and the weight are now functions of $Z'$. Apply Fourier (1) for this fixed inner band with an error power greater than $D+3$. Multiply by the bounded weight on positive words, sum over the J selections, convert to counts and forget the extra information. The normalization costs $O(n^{3/2})$ by §2. For the exceptional records the preceding paragraph controls the cell maxima including their expected uniform terms. The small-start discrepancy costs at most $O(m2^{.8n}/M_n)$ even in (3). This proves (3) and then (1) for G by using $n=N+k$, $b=k$, $s=K=0$.

## 4. A short-interval upper bound used for incoming competitors

For any fixed $c\in(0,1)$ and all $l$ large enough, consider a dyadic cell of width $2^{l-b}$ in $[0,2^l)$ with $b\le\delta l$. In that cell the number of positive launches satisfying $T^i x\ge cx$ for $i\le l$ is
$$
                            O_c(2^{-b} M_l).                      \tag{6}
$$
Indeed for $x\ge 2^{.8l}$ all scores stay above $\log_2 c-1$ by the logarithmic correction. Retain only this lower score bound at pair boundaries and outside the band. Then every intermediate score is at least $\log_2 c-2$. The weighted mass is $O_c((1+l)^{-3/2})$ by (4). Use (5) for this retained event and bounded weight. Small x contribute negligibly. Any interval of this width inside the cube costs at most twice as much by covering with dyadic cells. In particular a short time extension at fixed input budget has an upper bound with the same full ballot prefactor for a fixed lower fraction of the original launch.

[sa]: https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/SANDWICH.md
[lo]: https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/LOG.md
[fn]: https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/Collatz-Mixing-After-Survival.md
[ta]: https://github.com/GettysburgResearch/collatz/blob/0c42c2a4bb18fbc5a1ec7d61919f593be9763edb/research/complexity-20261220/growth/TAIL.md
[st]: https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2
