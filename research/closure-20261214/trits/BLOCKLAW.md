# A joint law for many blocks of an ordinary strict inverse path

**Proposed, source-qualified written theorem.** We use the two estimates [T] and [LP] below, including the outside inputs specified there. This note supplies a quantitative input to [finite decoding](DECODE.md). No distribution of forward parities from a fixed starting integer is assumed.

The point is to approximate **many observations together**. At each deterministic date in a geometric sequence one can observe both the total count and a linear length of the actual low binary digits of the current ancestor. One may simultaneously retain a linear length of its trits. The conditional estimates below are in *averaged* total variation, strong enough for a coupling. The assertions are uniform in the positive integer root, with no multiplier depending on its size.

## 1. Setup and result

Use the shortcut $T(x)=x/2$ on even integers, $T(x)=(3x+1)/2$ on odds. A unit is an integer prime to three. Read inverse paths in outward order starting at a positive unit $y=X_0$. The bit $e_i$ is the parity of $X_i$ for $i\ge1$, so
$$
 X_i=(2X_{i-1}-e_i)/3^{e_i},\quad
 q_t=\sum_{i=1}^t e_i,\quad D_t=22t-35q_t,\quad A_t=3^{q_t}2^{-t}.
$$
Thus $T^t X_t=y$. Words are legal if all these inversions are integral. For a word $w$ use $A_w,D_w$ at its end, write $y_w$ for its inverse endpoint, and define its intercept $\beta_w$ by
$$
 y=A_w y_w+\beta_w,\qquad
 \beta_w=\tfrac12\sum_{i=1}^{|w|}e_i A_{i-1}.
$$
A word or path is **strict** if $D_t>0$ at every positive prefix length. Then $A_t\le e^{-\gamma t}$ with $\gamma=\log 2-(22/35)\log3>0$, and $\beta_w\le C_0$ for a fixed integer $C_0$.

Let $H$ be the geometric trit density in [T]. The inverse path law $P_y$ gives an admissible prefix $w$ probability $A_w H(y_w)/H(y)$, zero if the endpoint is a nonunit. Our law $P_y^\circ$ is $P_y$ conditioned on being strict forever. We justify this definition in §3. The strict part is nontrivial at every unit root. For the real offset left beyond date $t$ put
$$
 R_t=\frac{\beta_\infty-\beta_t}{A_t}
    =\frac12\sum_{j\ge0}e_{t+j+1}\, 3^{q_{t+j}-q_t}2^{-j}.
$$

**Single dates.** For some absolute $\delta>0$ and $C<\infty$,
$$
 P_y^\circ\{|q_t-t/2|>\sqrt t\log t\ \text{or}\ R_t>t^C\}\ll t^{-5}
 \qquad(t\ge3).                                                     \tag{1}
$$
For $r,d\le\delta t$, the law under $P_y^\circ$ of
$$
                 (q_t,\ X_t\bmod 2^r,\ X_t\bmod 3^d)
$$
is within $O(t^{-1/2})$ in total variation of the following experiment.

* Choose $U$ uniformly modulo $2^r$. Let $Q_r(U)$ count odd departures on the first $r$ **forward** steps.
* Independently choose $V$ by reducing the probability $H\,dm$ modulo $3^d$, where $m$ denotes additive trit Haar probability.
* Output $(Q_r(U)+B,U,V)$ with an independent fair binomial $B$ of length $t-r$.

**Several dates.** Fix $t_i=2^{i-1}t_1$ for $1\le i\le J$, $t_0=0$, $s_i=t_i-t_{i-1}$. At date $t_i$ observe
$$
 (q_{t_i}-q_{t_{i-1}},\ X_{t_i}\bmod2^{r_i},\ X_{t_i}\bmod3^{d_i}),
 \qquad 0\le r_i,d_i\le \delta s_i/2.
$$
The joint law of these triples is within
$$
                       O(t_1^{-1/2}\log(2t_1))                     \tag{2}
$$
of **independent** experiments as above of lengths $s_i$ with the indicated digit budgets. The bound is independent of $J$. It does not assert independence of the full inverse words. The addresses sampled at the end of a block contain information about that block.

### Inputs

[T] is [PR 231, TERNARY_TRACE, §§1–4](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md). In its notation remove the real mark, writing
$$
 U_y(t,j)=\sum_{w\ \mathrm{strict,\ legal},\ |w|=t,\ q_t=j} A_w,
 \quad K(t,j)=2^{-t}\binom tj,\quad U_y=K*J_y .
$$
Here the convolution is over both coordinates, $J_y$ is supported on $0\le j\le t$, and for every fixed $B$
$$
 \sup_y\sum_{t,j}(1+t)^B |J_y(t,j)|<\infty.
$$
The sum of $J_y$ is $\Lambda(y)$, bounded above by an absolute constant and bounded below by a positive absolute constant on units, zero elsewhere. In particular
$$
 \sum_j U_y(t,j)=\Lambda(y)+O_B((1+t)^{-B}),\qquad
 \sum_j |U_y(t,j)-\Lambda(y)K(t,j)|\ll (1+t)^{-1/2}.                 \tag{3}
$$
For the second assertion shift a length-$t-l$ fair binomial by $k$ for each entry $J_y(l,k)$. Its sum distance from the length-$t$ binomial is $O(l/\sqrt t)$ for $l\le t/2$ by the maximum mass and unimodality. Larger $l$ have negligible total cost. Uniformly outside $|j-t/2|\le c\sqrt t\log t$ with any fixed $c>0$, the total $U_y$ mass is $O_{B,c}(t^{-B})$ by separating $l>c\sqrt t/2$ and applying the binomial tail. The claims here use the unmarked part of [T, (3)–(4)].

For $\mathcal N$ the words attaining a weak minimum of $D$ at their final date, including the empty word, [T, (5)–(7), (13)] gives the density
$$
             H(y)=\sum_{v\in\mathcal N\ \mathrm{legal}}A_v\Lambda(y_v).
                                                                    \tag{4}
$$
It has Haar integral one and is finite at every positive integer. It is harmonic for the inverse shortcut weights. This follows as well by peeling one bit in the limiting trit masses of [T]. At finite grade the even and odd branches continue at the same grade and one lower respectively. Positivity at units follows from the empty word.

[LP] is [PR 225, LOCAL_TERNARY_PROGRESSION_LAWS, (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md). In any translated interval of positive integers of length $W$, restrict to one class of an odd modulus $\le W^{c_B}$. The law of the pair of state and odd count after $\lfloor\log_2(W)/4\rfloor$ steps changes from the unrestricted interval by $O_B((\log W)^{-B})$ in total variation, uniformly in the class and interval. We only use powers of three. The citation is to the pinned argument with all its source qualifications. For [T] and [LP] we have not reverified their entire chains of inputs.

## 2. Low binary digits at the endpoint of a strict word

For clarity we use the following form of the progression estimate. Let $r,d\le 2\delta t$, $u\bmod 2^r$ be fixed, and $\phi$ any nonnegative function modulo $3^d$. Put $\bar\phi=\int\phi\,dm$, $l=Q_r(u)$. For $|j-t/2|\le \sqrt t\log t$,
$$
 \sum_{\substack{w\ \mathrm{strict,\ legal\ at}\ y,\ |w|=t,\ q_t=j\\
                       y_w\equiv u\bmod 2^r}}
         A_w\phi(y_w)
 =2^{-r}\bar\phi\,\big[U_y(t-r,j-l)+O(t^{-10})\big].               \tag{5}
$$
The error is **relative to the trit mean**, including for concentrating tests.

To see this, peel the first $r$ forward steps of the source. As $x=2^r b+u$ varies, $p=T^r x=3^l b+T^r u$, taking $0\le u<2^r$. Require $x$ additionally in a given class modulo $3^d$. This imposes one class on $p$ modulo $3^{d+l}$. With $s=t-r$, $k=j-l$, the remaining test consists of a strict $s$-word of grade $k$ ending at $y$. Indeed $D_s=22s-35k>13r$ for large $t$ and small $\delta$, so any appended $r$ bits still satisfy strictness. All positive $p$ in the specified class passing this remaining test give a positive $x$. Positivity also follows from the legal inverse word, since the recovered $x$ is integral, has the prescribed first $r$ parities, and nonpositive integers cannot map to a positive one.

Put $W'=2^s/3^k$. All relevant $p$ belong to an interval of positive integers of length $\asymp W'$ by $p=(y-\beta)W'$ and $0\le\beta\le C_0$, for example $\max(1,(y-C_0)W')\le p\le yW'$ with integer endpoints rounded inward. Uniformly for the chosen small $\delta$ and large $t$ its length $W$ satisfies $0.18t<\log_2 W<0.24t$. The first $\lfloor \log_2 W/4\rfloor$ forward steps cannot violate the strict record inequality: their forward score is at most $22\log_2(W)/4<22s-35k$. Thus the remaining strict test is a function of the state and count at that intermediate date. Choose $\delta$ sufficiently small in terms of [LP] at $B=10$, so that $3^{d+l}\le W^{c_{10}}$. [LP] and the trivial rounding of the class size give the count in this class as the full count divided by $3^{d+l}$ with an additive error $O(W't^{-10}/3^{d+l})$. Multiplying by $3^j/2^t$ and summing the classes against $\phi$ proves (5).
## 3. Normalization and the last minimum beyond a prescribed cut

Write $H_L$ for (4) truncated at binary length $L$. It is continuous in the trits and
$$
       0\le H_L\le H,\qquad \int(H-H_L)\,dm\ll e^{-c L}              \tag{6}
$$
for an absolute $c>0$. Indeed the legal set of each word has Haar mass $3^{-q}$, cancelling the factor $3^q$ in $A_v$. A word in $\mathcal N$ has $q\ge 22|v|/35$. The exponential binomial upper tail, summed over lengths, gives (6).

Let $e(y)=H(y)P_y(\text{strict forever})$, with value zero at nonunits. For any fixed $L$, the unnormalized probability of strictness through $t$ is at least
$$
                  \sum_{|w|=t,\ {\rm strict,\ legal}} A_w H_L(y_w).
$$
By (5) with no binary restriction, and (3), the lower limit is at least $\Lambda(y)\int H_L\,dm$. Indeed one may first approximate the fixed continuous function by finite-trit lower tests and keep just the central grades. Thus $e(y)\ge\Lambda(y)$. Now the events consisting of any $v\in\mathcal N$ followed by a strictly positive relative score forever are pairwise disjoint, since $v$ ends at the last occurrence of the minimum. Consequently
$$
                  H(y)\ \ge\ \sum_v A_v e(y_v)
                          \ \ge\ \sum_v A_v\Lambda(y_v)=H(y).
$$
The empty term gives $e(y)=\Lambda(y)$ at every positive integer.

Choose $L=\lceil C_1\log t\rceil$ with $C_1$ so large that (6) is $O(t^{-10})$. Under $P_y^\circ$, consider a strict prefix $w$ of length $t$, of central grade $|j-t/2|\le\sqrt t\log t$. Then $D_t>13L$ for large $t$. The event that the next word is $v\in\mathcal N$ of length at most $L$ and thereafter the relative score is strictly positive has probability
$$
                    \frac{A_w A_v\Lambda(y_{wv})}{\Lambda(y)}.       \tag{7}
$$
Only legal words are used, and $v$ may be empty. These events are disjoint. The score stays positive across the short word, so no additional constraint is needed. Given such an event of positive probability the path from $y_{wv}$ has exactly the strict law there.

We claim that the combined probability in (7) is $1-O(t^{-5})$, uniformly. Here are details that also prove the single-date law. Summing over $v$ gives $A_w H_L(y_w)/\Lambda(y)$. For (5) replace $\Lambda(z)$ in each summand of $H_L$ by $\sum_j U_z(\lfloor\sqrt t\rfloor,j)$ and call the result $H_L^*$. This nonnegative function uses at most $L+\lfloor\sqrt t\rfloor$ trits. The replacement error is $O(t^{-10})$ uniformly by (3) with a sufficiently high power, because the sum of the raw $A_v$ through length $L$ is at most $2^{L+1}$. This approximation costs $O(t^{-10})$ also in sum norm over words by (3).

For each $u$ and trit class $b\bmod 3^d$ insert $\phi(z)=H_L^*(z)\mathbf1_{z\equiv b\bmod3^d}$ in (5). By (6) the resulting trit weights differ from the reductions of $H\,dm$ by $O(t^{-10})$ in sum norm. The errors of (5) summed over $j,u,b$ are $O(t^{-9})$, by its factor $2^{-r}\bar\phi$. The resulting main term, before dividing by $\Lambda(y)$, has mass at $(j,u,b)$ given by
$$
   2^{-r}(H\,dm)(b+3^d\mathbb Z_3)\,
                    U_y(t-r,j-Q_r(u)).
$$
Its mass outside the central $j$ window is $O(t^{-9})$ by the tail following (3), since $Q_r(u)$ is binomial for uniform $u$ by the parity bijection. Thus its mass inside the window is $\Lambda(y)+O(t^{-9})$. This proves the combined probability claim, and replacing the last factor by $\Lambda(y)K(t-r,j-Q_r(u))$ by (3) proves the stated single-date estimate.

On (7), the offset left beyond $t$ is bounded by $(1+C_0)(3/2)^L$ since the first $L$ steps of an arbitrary word have slope at most $(3/2)^L$ and intercept at most $(3/2)^L-1$. This proves (1).

## 4. Coupling the sequence of blocks

First apply the single-date estimate at $t_1$. Next take $t=t_{i-1}$ and $s_i=t$, and split the path at $t$ by (7). Discarded probability is $O(t^{-5})$. Given any of the allowed $(w,v)$, all past observations through $t$ are fixed. From the new strict origin after $v$ there are $s_i-|v|$ steps left. The single-date estimate applies with the requested digit budgets because $|v|\le C_1\log t+1$. The count in that estimate has to be increased by the fixed count of $v$. Replacing the shortened independent binomial by the full one, and removing the added count, costs $O((1+|v|)/\sqrt{t})$ by unimodality, since $s_i-|v|-r_i\gg t$. This bound is uniform in all the allowed pasts and cut words.

For a bounded test of all the observations so far, the change on making this last block independent with the stated law is therefore $O(t^{-1/2}\log(2t))$. Iterating and summing the geometric errors proves (2). In particular the cost does not grow linearly with the number of scales. This argument does not condition the next independent experiment on the success of a later cut.
