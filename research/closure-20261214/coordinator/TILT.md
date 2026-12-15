# A uniform exponential bound at every inverse clock of mean at least two

**Proposed written theorem.** At any positive integer target of subexponential size the count of inverse paths with a fixed clock of mean at least two has the same exponential rate as the Haar average. The estimate is uniform, including exceptional targets and clocks approaching mean two from either side. For an arbitrary trit target it suffices to impose a fixed ceiling on the **real** offset. The uniform upper bound uses just [PR 231, FLATTENING §2][F]. The lower bound at every unit in §5 uses separate inputs. [CEILING](CEILING.md) solves the extremal problem for all exponentially growing offset budgets.

[PR 231, EXCURSIONS](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/EXCURSIONS.md) already gives this exponent at subexponential ordinary targets and proves rigidity of the extremizers. Its initial score bound can also be obtained directly from a real offset ceiling. Our purpose here is an alternate proof by clipping product probabilities on fixed blocks, using the same compression of excursions as there. This gives the moving exponential allowance in [CEILING](CEILING.md) and the extension to an interval of biases **above** one half in [SLOPE](SLOPE.md).

In [FLATTENING §4][F] the unrestricted worst trit count at clocks between two and three is exponentially larger than the average. The restriction here removes the entire exponential discrepancy in this range. It still permits subexponential losses. In particular the result does not exclude a single surviving critical word.

## 1. Two values of an address

Read a word $w=(a_1,\ldots,a_n)$ of positive gaps from a target outward. Use binary logarithms except for $\ln$. Write
$$
 \gamma=\log_2 3,\quad T_i=a_1+\cdots+a_i,\quad
 S_i=T_i-\gamma i,\qquad
 B_w=\sum_{i=1}^n 3^{i-1}2^{-T_i}
                  =\tfrac13\sum_{i=1}^n 2^{-S_i}.
$$
Legality at $y\in\mathbb Z_3$ means $y\equiv B_w\bmod 3^n$. The next trits after the word are those of $2^{T_n}3^{-n}(y-B_w)$. No unit condition is required on this last state. At an ordinary positive integer $y$ the inversions $(2^a y-1)/3$ are necessarily positive odd integers, including for even $y$. Consequently $0<B_w<y$ as real numbers. At positive odd targets these inversions give exactly the genuine odd map.

For $0<s\le 1$ put
$$
 R_s=\frac{3^{s-1}}{2^s-1}\ge1,\quad
 p_s(w)=(2^s-1)^n2^{-sT_n},\quad
 D_s(w)=3^n p_s(w)=R_s^{-n}2^{-s S_n}.
$$
The inequality follows by convexity of $\ln R_s$ and its negative derivative at one. This is the independent geometric law with success probability $1-2^{-s}$.

**Uniform bound.** For each fixed $s$ as above, as $n\to\infty$,
$$
  \boxed{\displaystyle
  \sup_{y\in\mathbb Z_3}\ 
       \sum_{\substack{|w|=n,\ w\ {\rm legal\ at}\ y\\
                         \min_{0\le i\le n} S_i\ge-b}}
                   D_s(w)\le 2^{s b+o(n)}\qquad(b\ge0).}        \tag{1}
$$
The $o(n)$ is independent of $b$. In particular any real ceiling $B_w\le K$ permits $b=\max(0,\log_2(3K))$.

For fixed total clock $t=t_n$ with $t/n\to a\ge2$ finite and $b=o(n)$ this gives the counting bound
$$
                 \#\le 2^{n(F(a)+o(1))},\qquad
      F(a)=a H_2(1/a)-\gamma.                                    \tag{2}
$$
Choose $s$ with $1-2^{-s}=1/a$. All such words have $p_s(w)=2^{-naH_2(1/a)+o(n)}$. More generally when $t/n\to2$ the same choice $s=1$ works. This proves the upper assertion once (1) is shown.

## 2. A product law with weights clipped in blocks

Fix an integer $m\ge1$. On **all** blocks $v$ of $m$ gaps put
$$
                     P(v)=\min(p_s(v),3^{-m}).
$$
Write $c=\sum_v P(v)>0$. For every $\eta>0$ there is a finite $C_{m,\eta}$ such that uniformly in $y$ and $k\ge0$,
$$
  \sum_{\substack{w=v_1\cdots v_k\ {\rm legal\ at}\ y\\ |v_i|=m}}
                        \prod_{i=1}^k 3^m P(v_i)
           \le C_{m,\eta}\,2^{\eta mk}.                           \tag{3}
$$

In fact, use the normalized probabilities $P(v)/c$ in [FLATTENING §2][F], with base $3^m$, maps $z\mapsto B_v+3^m 2^{-T_m} z$. We spell out the hypotheses. At length $k$, under the normalized law, the total clock exceeds $Lmk$ with probability at most $(3^m)^{-2k}$ for sufficiently large $L=L(m,s)$, by an exponential moment. The remaining unit factors have only $O_{m,s}(k)$ possibilities. At a given total $T$, the cleared numerators
$$
                  2^T B_w=\sum_{i=1}^{mk}3^{i-1}2^{T-T_i}
$$
are distinct. The last term is fixed and, reading backwards after subtracting each known term, the valuation gives the next exponent since all coefficients are odd. The remaining first gap is recovered from $T$. The numerators are smaller than $3^{mk}2^{T}$, giving separation at depth $C k$ in base $3^m$. Thus that theorem at order infinity gives a limiting $k$-th root of the largest cylinder mass equal to $\max(3^{-m},\sup_v P(v)/c)$. The cylinder of depth $k$ depends on just these $k$ blocks, including when the last remaining trit state would be a nonunit. Restoring the factor $(3^m c)^k$ gives limiting root $\max(c,\sup_v 3^m P(v))\le1$ as needed.

The cost to restore the true weight on a block is
$$
           \log_2(p_s(v)/P(v))\le s\,(\gamma m-T_m(v))_+ .         \tag{4}
$$
There is no loss when its own score increment is nonnegative. A word can have a large total of negative block increments even while the running score remains positive. The next two steps address exactly that problem.

## 3. Removing long excursions

First assume $b=0$. Put cuts at every suffix minimum of $S$, including 0 and $n$. The scores at these cuts strictly increase, since $\gamma$ is irrational. Between consecutive cuts the word of length $r$ has relative scores
$$
            h=S_r>0,\qquad S_i>h\quad(1\le i<r).                \tag{5}
$$
Indeed from any cut the next is the position of the minimum over the remaining nonempty prefixes. In particular, every prefix of each piece has nonnegative relative score.

The **entire** piece costs at most a polynomial in its length, uniformly in the current trits. For fixed total $t$ take any common positive representative $z$ of the target. At the other end is the odd integer
$$
               x=2^h z-\tfrac13\sum_{i=1}^r2^{h-S_i}
                           \in[2^h z-r/3,\ 2^h z].
$$
It determines all $r$ gaps at this total. The first $r-1$ forward valuations are exact and the last is determined by subtraction, including for even $z$. Thus there are at most $1+r$ choices. Sum the weights $R_s^{-r}2^{-s h}$ over possible totals with $h>0$. The weighted cost is at most
$$
                           C_s(1+r)R_s^{-r}.                       \tag{6}
$$
We may use integer representatives separately for separate pieces since only a supremum over the incoming trits is taken.

## 4. Choosing a scale without assuming a rate in (3)

Fix $0<\eta<1/4$. Given a block length $m$, choose an integer $L=L(m,\eta)$ as large as needed below. Mark for removal the **whole** pieces (5) of length $>L$. There are at most $n/L$ of these. On each remaining stretch take consecutive blocks of length $m$ from its start, leaving a final remainder of length $<m$. A block starting at a cut has nonnegative increment through its end by definition of that cut. A block starting inside a piece can lose at most $(\gamma-1)$ times the length of that piece. Indeed each increment is at least $1-\gamma$ and after the next cut the score never goes below the score at that cut.

If the starting piece has length at most $\eta m$, (4) costs at most $\eta m$ bits per block. Call the lengths in $(\eta m,L]$ intermediate. An intermediate piece of length $r$ contains at most $1+r/m$ block starts, each costing at most $m$ bits by (4). With $N_r$ the number of pieces of length $r$, the total restoration cost is thus at most
$$
               \eta n+(1+1/\eta)\sum_{\eta m<r\le L}rN_r.         \tag{7}
$$

Choose a finite list of pairs $(m_j,L_j)$ sequentially. For each pair we first fix $m_j$, then take $L_j$ sufficiently large, in particular so that
$$
 \frac{\log_2 C_{m_j,\eta}+\gamma m_j}{L_j}<\eta,\qquad
 \sup_{r>L_j}\frac{\log_2(C_s(1+r))}{r}<\eta ,
$$
increasing the constants to at least one. Also require $2H_2(1/L_j)<\eta$ and $L_j\ge3$. Choose the next $m_{j+1}>L_j/\eta$. The intermediate ranges are disjoint. With more than $(1+1/\eta)/\eta$ pairs, **every** word has one pair for which (7) is at most $2\eta n$. This choice can depend on the word. The list is fixed before $n$ tends to infinity.

Sum over the finite list and over the locations of the long pieces only. Choosing their start and end positions costs at most $2^{\eta n+o(n)}$ possibilities by the binomial tail. On the class using one such choice, pay (7) and then discard all intermediate constraints. Each remaining stretch of full blocks can be summed by (3), each remainder by the trivial bound $3^m$, and each removed piece by (6). Multiplication of the bounds is valid because the next trit state is determined by the preceding word and all bounds are uniform in that state. The full blocks together cost at most $2^{\eta n}$ apart from the constants. The stretch constants and remainders cost at most $2^{\eta n+O_\eta(1)}$, since there are at most $1+n/L$ stretches. The long pieces contribute at most $2^{\eta n}$. In total this proves an upper bound $2^{6\eta n+o_\eta(n)}$. Let $\eta\downarrow0$.

For general $b$, split at the global minimum. If it occurs at position $r>0$, all earlier scores exceed the final score of this prefix. The same integer argument in §3 gives at most $1+r$ words per total. Summing over totals with $-b\le h<0$ costs at most $C_s(1+r)2^{s b}$ since $R_s\ge1$. Apply the zero-budget bound to the rest. Sum over $0\le r\le n$, including the empty prefix. This proves (1).

[F]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/FLATTENING.md
## 5. Every supplied unit attains the upper exponent for $a\ge2$

For any fixed $K>0$ the matching lower bound in (2) holds uniformly on all trit units with $B_w\le K$ and even if the final trit state is required to be a unit. Here we invoke two additional prior results, whose proofs and dependencies are not checked anew. Use (2) and the positive-policy argument of [PR 230, SUPPLIED][S], and absolute continuity below the entropy threshold in [PR 230, THRESHOLD][T]. We explain how the geometric version of the second input suffices, so there is no need to assume a separate composition-block conjecture.

For $\tau>0$ write $Z_n(y,\tau)$ for the sum of $\exp(-\tau T_n)$ over words legal at $y$ with final state a unit. From [SUPPLIED (2)][S], the normalized logarithm tends in unit Haar probability to a number $P(\tau)$, equal to the supremum of $h-\tau A$ over the positive finite policies there. Here $A$ is stationary mean cost and $h$ conditional entropy in nats, with $h\le(\ln 2) F(A)$.

Take $1-e^{-\tau}<\theta_*$, where $\theta_*$ is the entropy threshold in [THRESHOLD][T]. The geometric address law at parameter $1-e^{-\tau}$ is absolutely continuous. Its density on level $n+1$ of the unit grid is between two positive constant multiples of
$$
                         [3(e^\tau-1)]^n Z_n(y,\tau).
$$
This follows from the probability of the one required remaining trit, bounded above and below at units. The densities tend almost everywhere to a function of integral one by martingale convergence. Thus on a set of positive Haar measure their normalized logarithms tend to zero. Convergence in probability of the normalized log partition function forces
$$
                       P(\tau)=-\ln(3(e^\tau-1)).
$$
At any $a'>1/\theta_*$ take $\tau=\ln(a'/(a'-1))$. Strict concavity of $F$ gives policies with $A\to a'$ and $h\to(\ln2)F(a')$, since $(\ln 2) F(A)-\tau A$ attains this pressure only at $a'$ and tends to $-\infty$ at infinity.

For clarity, take $1/\theta_*<a'<a$ and $\epsilon>0$ small with $\gamma<a'-\epsilon<a'+\epsilon<a$. The uniform policy law in [SUPPLIED §3][S] supplies a fixed large $m$ so that from every unit there are at least $2^{m(F(a')-\epsilon)}$ unit-ending blocks of $m$ gaps with mean within $\epsilon$ of $a'$. Use a large fixed initial gap, adjusted within six consecutive choices to keep a unit, then concatenate these blocks, reserving between two and $m+1$ final gaps. The spare total tends to infinity. It can be spent exactly while keeping a unit by the two-gap correction in that section. All blocks including the final correction have bounded intercept, e.g. by $(3/2)^{m+2}$. Each regular block has multiplier $2^{-S_m}\le 1/2$ by the choice of $m$, so geometric summation and the initial gap ensure $B_w\le K$. Now let $a'\uparrow a$ and $\epsilon\downarrow0$. This proves the lower bound. It also allows any $a>1/\theta_*$ for the lower bound alone.

At a sequence of positive odd unit targets $y_n=2^{o(n)}$, all inversions are ordinary and satisfy $B_w<y_n$. Hence for **every** $t_n/n\to a\ge2$ finite the number of positive odd sources with $S^n x=y_n$ and total clock $t_n$ is $2^{n(F(a)+o(1))}$, with $S$ here the odd map. This applies both with and without excluding sources divisible by three.

[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md
[T]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/pressure/THRESHOLD.md
[tilt_check.py](tilt_check.py) tests the two offset expressions, separation, the integer lifts used for the excursion bound with both target parities and the block increment inequality. It checks 50,642 gap words at clocks through 16. It does not test the limiting estimates.
