# Recovering the exact endpoint of a typical growing trajectory from its two ends

**PROPOSED.** This is a positive algorithmic result for the ordinary map on an exponentially rare population. We use **the native integer**, without being given its odd count, parities or the value of an intermediate state. The result is relevant to both prediction and first descent. The two ends refer to *time* in the trajectory. Large integer arithmetic on the launch is allowed.

## 1. The result

Take $T(2v)=v,\ T(2v+1)=3v+2$. Let $X$ be uniform among $0<X<2^n$ satisfying $T^iX>X$ through $1\le i\le n$. Write $Q_n$ for the number of odd departures. Choose an integer parameter $h$ tending to infinity as slowly as desired, and put $m=h^8$ with $4m<n$. For all sufficiently large n there is a deterministic prediction procedure with
$$
   \boxed{\quad
     \Pr\!\left[\text{the procedure returns }(Q_n(X),T^n X)
                                   \text{ exactly}\right]\ge1-O(1/h).
   \quad}                                                       \tag{1}
$$
One may also take h sufficiently large and fixed as $n\to\infty$. All bounds below are uniform for $4m<n$. It uses the first m steps of the launch, $O(m h^5)$ independent trials with at most m steps each, and explicit arithmetic on integers of $O(n)$ bits. The trials are independent in the computational sense that they can be run in parallel. A wrong answer need not be flagged.

In particular one can take $m\le\log_2 n$ tending to infinity at that order. There are **nonuniform polynomial-size constant-depth threshold circuits** returning the whole pair with error $O((\log n)^{-1/8})$ on this distribution.

Variants, with the same algorithm:

* In the genuine n-bit experiment $2^{n-1}\le X<2^n$, condition on surviving the first $n-1$ dates. Apply the algorithm with time $n-1$. One further comparison after the predicted endpoint predicts first descent by the **binary length**, with the same error. This includes the subpopulation with the minimum admissible odd count, on which the answer can depend on the last parity alone. We give both outcomes and their balance in §6.
* One may condition on any prescribed leading cell of sufficiently small linear length, including the zero cell corresponding to survival past the input length. This uses [Growth](GROWTH.md). One may further restrict to $A_n$ by the proportional lower bound in [Ancestors](ANCESTORS.md) and its cited input. The direct version (1) needs no estimate on incoming ancestors, no Fourier mixing theorem and no distributional conjecture about distant orbits.

**It is essential that survival is promised.** The proof does not provide a reliable test of whether an arbitrary X has survived. The circuit for the remaining decision therefore does not imply an upper bound of this kind for worst-case first descent. The discrepancy result in [Native](NATIVE.md) is about the unconditioned product experiment. The prediction bounds in [Predictors](PREDICTORS.md) charge for nonlinear queries to the *past parity tape*. The distinction between these two input representations is substantive here.

## 2. The arithmetic list

Use $\lambda=\log_2 3,\ p=1/\lambda$. In chronological order let $w_i=T^i X\bmod 2$, $Q_i=\sum_{j<i}w_j$, $S_i=\lambda Q_i-i$ and
$$
        R_i=\frac13\sum_{j<i} w_j 2^{-S_j},\qquad
        T^i X=2^{S_i}(X+R_i).
$$
In the analysis, work first with positive words ($S_i>0$ at every positive date). The transfer is in §5. Compute $R_m$ exactly from the first m steps. For each cut $i=n-r$ with
$$
             \lceil h/2\rceil\le r\le m ,
$$
try the unique integer a, if any, with $0\le a\le i$ and
$$
                      h-1<\lambda a-i\le h .                      \tag{2}
$$
Try every integer t' in
$$
          2^{\lambda a-i}(X+R_m)\ \le\ t'\
                     \le 2^{\lambda a-i}(X+R_m)+h^5 .             \tag{3}
$$
For each t' compute its next r steps. Let $Q'_j$ be its odd count through j and $S'_j=\lambda Q'_j-j$. Accept this trial if
$$
    0<\lambda(a+Q'_r)-n\le 4\log_2 h,\qquad
                       \max_{0\le j\le r}|S'_j|\le 2r^{2/3}.       \tag{4}
$$
Use **the earliest cut in forward time** with any accepted trial (largest r), breaking ties arbitrarily. Return $(a+Q'_r,T^r t')$. If nothing accepts, report failure. For a wholly integer implementation the last cutoff can be replaced by $2\lceil r^{2/3}\rceil$, as we do in the check. Other score comparisons are rational power comparisons.

The reason for this order is that (2) guesses a *first* downcrossing. Before the true downcrossing the guess underestimates the true prefix count. This is the favorable direction for a biased comparison. No claim is needed about the quality of later guesses.

## 3. Existence of a good trial

Use the counting and ballot facts of [Growth §2](GROWTH.md). Under the uniform positive-word law the density relative to the Bernoulli-p law is at most $C(1+n)^{3/2}\rho^{S_n/\lambda}$ on positive words, $\rho=(1-p)/p$. For $u\ge0$,
$$
  \Pr(S_i\in[u,u+1])
      \ll (1+u)^2\,\frac{(1+n)^{3/2}}{(1+i)^{3/2}(1+n-i)^{3/2}}.  \tag{5}
$$
Apply the ballot bound on the two pieces and sum the endpoint with its decaying weight. The same bound applies with the total count fixed at $\lceil pn\rceil$ by the rotation lower bound there. In fact (5) bounds the probability of the **enlarged** event of being in the height bin with all the visible pair endpoints and exterior scores positive, using a shift by one as in Growth §3.

We give the error terms explicitly. The chance of $S_n>4\log_2 h$ is $O((1+\log h)\rho^{(4\log_2 h)/\lambda})=O(1/h)$ since $4\log_2(1/\rho)/\lambda>1$. For h large $4\log_2 h<h/2$.

By (5), except with probability $O((1+h)^3/\sqrt m)=O(1/h)$, every height from m through $n-m$ exceeds h. Also
$$
   \mathbb E\sum_{j=m}^{n-1}2^{h-S_j}1_{S_j>h}
                       \ll (1+h)^2
$$
by (5), summing first over height bins and then dates. Thus with error $O(h^{-3})$ this sum is at most $h^5$. Let $i_*$ be the first date from m onward with $S_{i_*}\le h$. It lies after $n-m$ and has $S_{i_*}>h-1$ except possibly equality. Equality cannot occur since a positive odd count gives irrational $\lambda Q_{i_*}$ and h is integral. The final height bound and steps of size at most one imply $n-i_*\ge h/2$ for all large h. The actual $a=Q_{i_*}$ and $t'=T^{i_*}X$ satisfy (2) and (3) by the bound on the sum. The last test in (4) passes with probability $1-o(1/h)$ by the suffix estimate below. Thus the true trial is present.

We will repeatedly use a **suffix estimate**. For any r in the search range, on $S_n\le4\log_2 h$, the score at $i=n-r$ is between zero and $r+4\log_2 h$. The tilted mass of positive prefixes in this range is $O((1+r)^2 n^{-3/2})$ by the ballot bound. Hence if an event on the next r letters has conditional probability at most $\varepsilon_r$ uniformly after each of these prefixes under the original independent tilted law, its probability among positive words with the endpoint cutoff is $O((1+r)^2\varepsilon_r)$, without a loss depending on n. In particular we may assume, at every cut in the search, that the relative true suffix scores through its r steps have absolute value at most $r^{2/3}$, with error smaller than every fixed inverse power of h. Use the bounded-increment centered walk tail $O(r\exp(-c r^{1/3}))$ and sum over r.

## 4. Every accepted trial at or before the true cut is correct

Fix $i\le i_*$ in the search with a satisfying (2). Let $t=T^iX$ and set $g=Q_i-a$. This is **nonnegative**. For an accepted candidate define
$$
                  t=3^g t'+c .
$$
The bounds on the sum in §3 and (3) imply
$$
                |c|\le 2h^5 3^g,\qquad c\equiv t\bmod3^g .        \tag{6}
$$
Indeed in the expression for $t/3^g$ the multiplier on $X+R_i$ is $2^{\lambda a-i}\le2^h$. Moreover $g\le Q_i$ makes $t\bmod3^g$ determined by the prefix word of length i. So once this prefix is specified there are at most $4h^5+1$ possible integers c, even for large g. There is no conditioning on the unknown high part of X in a comparison. We advertise this entire short list and test it probabilistically on fresh tilted suffix letters.

For completeness, let $e_j,f_j$ be the successive parities from $t,t'$ on this suffix. Write the evolving relation as $t_j=3^{d_j}t'_j+c_j$, starting at $(d_0,c_0)=(g,c)$. Its updates are
$$
      d_{j+1}=d_j+e_j-f_j,\qquad
      c_{j+1}=(3^{e_j}c_j+e_j-3^{d_{j+1}}f_j)/2.                 \tag{7}
$$
Use binary arithmetic with odd denominators. Until the tested precision runs out, the mismatch indicator is predictable from earlier letters, since the leading factor is odd. At each mismatch the next jump is $+1$ with probability p and $-1$ otherwise, using the original unsieved tilted law. We can supply these signs from an independent queue, using separate randomness on matches. The joint condition $d_j=c_j=0$ is an affine meeting and persists. At the end
$$
                    d_r=Q_n-(a+Q'_r)=O(\log r)                    \tag{8}
$$
for any accepted trial on the good input, since $h\le2r$ and both final scores lie in $(0,4\log_2 h]$.

Here is the comparison estimate needed for each c. Except with probability $O_D(r^{-D})$ for every fixed D, no advertised comparison with (8), the score bounds of §§2–3 and (6) can avoid an affine meeting through r. Constants in the following cutoffs may depend on D.

* For $g>C_D\log_2 r$ reaching the range in (8) has probability at most $\rho^{g-C'\log_2 r}$ by the biased-walk hitting probability, with $C'$ absolute. Choose $C_D$ sufficiently large.
* Otherwise g and $\log(1+|c|)$ are $O_D(\log r)$. At nonzero level d with $|d|\le O_D(r)$ a run of L agreements requires $t_j\equiv t'_j\bmod 2^L$ at its start by the parity bijection. The relation in (7) determines all but at most $v_2(3^d-1)=O_D(\log r)$ of those bits of $t_j$, since $3^d$ is odd. Here for even nonzero d the valuation is $2+v_2(|d|)$ and for odd d it is one. Thus a run of $\lceil(\log_2 r)^2\rceil$ agreements at a nonzero level has probability smaller than any inverse power, even after summing its possible starting dates.
* The jump walk has at most $O((\log r)^2)$ visits to zero, except at superpolynomially small probability. Each visit of the unrestricted walk has probability $2p-1>0$ of being the last. The chronological waiting times need not be independent of jump signs. At a zero level before affine meeting the current $c_j$ is a nonzero integer on an actual pair, so the run of agreements lasts at most $\log_2|c_j|$ dates. For the candidates of interest the score bounds on both arms and the formula
$$
          c_j=2^{S_j(u)}
                   (c+R_j(u)-3^g R_j(u'))
$$
give $\log_2(1+|c_j|)=O_D(r^{2/3}+\log r)$, using u and u' for the two suffix words. This is a deterministic bound on the candidates considered. The total time at zero before meeting is therefore $o(r)$.
* Without meeting we must now have $\gg r/(\log r)^2$ jumps. The chance that the positively biased independent queue has its sum within $O_D(\log r)$ of zero at **any** such jump total up to r is smaller than every inverse power, by the binomial tail bound. Since g is small this excludes (8).

The proof is an application of the aligned comparison in [Ancestors §4](ANCESTORS.md), in turn using [PR 252, Flip][fl]. The shorter $r/(\log r)^2$ jump bound suffices here because only polynomial losses in r are incurred. For large g the return estimate already deals with (8). Applying the suffix estimate with D sufficiently large pays for all c and all cuts. On the resulting good set **every** accepted trial at or before $i_*$ has an affine meeting with the real path. Thus its output and its total count are exactly correct. The true cut accepts, so the earliest accepted cut works. This proves (1) on positive words.

## 5. Populations, circuits and the extra leading restriction

By Growth §2 the exceptional small launches for strict or weak growth cost $O(2^{0.8n})$ in the original cube, negligible for (1). For the true n-bit last-step experiment the first $n-1$ departure words also occur exactly once each. The same prefix estimates and the comparison proof work unchanged: they only require the advertised list to include the actual possibilities, irrespective of the high part of the launch. At the minimum admissible count the denominator lower bound is still a constant times $2^{Hn}n^{-3/2}$ as in Growth §2 (replace n by the time under consideration). This gives the claimed versions.

Here are details for a prescribed leading cell at time n. They also explain why the dependence of (6) on the prefix does not cost a factor exponential in its length. First take $m\le n/10$, which suffices for the circuit application. Use [Growth (3)](GROWTH.md) for an interior band strictly inside $[n/3,n/2]$. Every exception may be enlarged to one readable from its record:

* For (5), the low-height test and the sum involving $2^{h-S_j}$, a hidden intermediate height differs from the height at the pair start by at most one. For the sum use the upper bound $2^{h+1-S_{j-1}}1_{S_{j-1}>h-1}$ there. The enlarged tests have the same order bounds by (5).
* The endpoint count and all the tested suffix scores are visible. In (6), $g\le Q_i$ and in fact $g\le r+4\log_2 h$ on the retained starts since $S_i\le r+4\log_2 h$. The visible final stretch from the end of the hidden band through i supplies at least g odd letters on all but an exponentially small set, by the binomial bound and conversion to counting. Thus $t\bmod3^g$ is determined by this stretch by the affine formula, killing its initial value. Given the visible count and this residue, every advertised comparison runs on the visible suffix using (7), including the tests on runs, agreements and second scores. One need only flag the existence of an advertised nonmeeting with the endpoint and suffix score bounds, not compute the real t or simulate all the way to i.

Consequently the leading restriction changes the exception fraction by at most $O(n^{-2})$ after using a sufficiently small linear range, paying for the exponentially small count exception even on this cell. The proof for larger m with $4m<n$ uses the same band: $i>3n/4$, and the length of the visible final stretch is then at least $n/4$, which may not supply g for the earliest tested cuts. Instead discard $S_i>n/20$ at any searched cut, at exponentially small cost by the tilted walk and conversion to counting. This ensures $g\le n/20$ and provides the same visibility argument. Further conditioning on $A_n$ only multiplies the exception by a bounded constant by [Ancestors §1](ANCESTORS.md) and its lower-bound input. No ancestor test is part of the decoder.

For the circuit claim take $m\le\log_2 n$. Enumerate all first m parity words, all trials and all candidate suffix words in parallel. For a given short word of length j the required low residue mod $2^j$ is a **constant** by the parity bijection. The actual prefix determines $R_m$ and hence all the short lists. For each prefix and cut the lower endpoint in (3) is the rational number $3^a(X+R_m)/2^i$ with $a\ge Q_m$ for large n. Clearing $3^{Q_m}$ gives integer multiplication of X by a fixed constant, addition and a binary shift with rounding up. Try each integer offset from zero through $h^5$ and test the upper endpoint too. Every suffix word is checked by comparing the low digits of that candidate with the corresponding residue. The score tests are on constants. Compute the trial output by the integer affine formula. Use parallel comparisons of acceptance flags for priority. All integers have $O(n)$ bits, and the number of copies is polynomial. Use the standard constant-depth threshold circuits for integer addition and multiplication, for instance [Hesse, Allender and Barrington](https://www.cs.rutgers.edu/~allender/papers/division.pdf). We claim only nonuniformity here. The precision parameter may be taken as $h=\lfloor(\log_2 n)^{1/8}\rfloor$.

## 6. Ordinary last-step prediction on the decision boundary

Write $l=n-1$ and consider lengths with $0<\lambda\lceil pl\rceil-l<1$. There are infinitely many, since the integer increase in $\lceil pl\rceil$ at the next date is one exactly in this case and $p>0$. On the n-bit inputs with growth through l and $Q_l=\lceil pl\rceil$, first descent occurs at n exactly when $T^l X$ is even, for all sufficiently large n. Indeed an odd departure increases a value already above X, and an even step gives a negative score at n, with the additive logarithmic error negligible by Growth §2.

Both answers have probability $1/2+O_A(n^{-A})$ for every fixed A on this conditional distribution. To see it, write $X=x+2^l$, $0\le x<2^l$. The parity word through l is the same as for x, and $T^lX=T^lx+3^{Q_l}$ reverses the bit. Use [Growth (3)](GROWTH.md) on x with the minimum count, a visible event of probability bounded below. Small x and the discrepancy from positivity have exponentially small effect. The same argument using [Predictors (1)](PREDICTORS.md) shows that even after all the free parity information there and $n^c$ adaptive low-degree polynomial queries to that **history**, the advantage remains smaller than every fixed inverse power. By contrast the decoder on the native X has success tending to one. This is a separation between two specific access models on **the same balanced first-descent decision**.

[fl]: https://github.com/GettysburgResearch/collatz/blob/dde8f8cda5b1dd698b26419b17ab407583760383/research/survival-mixing-20261220/FLIP.md
