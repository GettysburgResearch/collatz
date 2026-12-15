# Uniform comparison of the two signs in a reciprocal row

**Proposed elementary theorem.** [ONE_DATE](../independent/ONE_DATE.md) compares signed contributions along any one orbit. The comparison below holds simultaneously at all endpoints, even if the endpoint is on an unknown cycle with period growing arbitrarily fast. It gives a uniform error and charges the negative part only to a **fixed positive surplus**. The only inputs are the elementary first-passage argument of [TWO_DATES §2](TWO_DATES.md) and the elementary counting arguments recalled below.

## 1. The estimate

For the shortcut T write $b_n(x)=2Q_n(x)-n$, with $Q_n$ the number of odd departures. For positive $y\ge3$ put
$$
 \begin{split}
  P_n(y)&=\sum_{T^n x=y}\frac{(b_n(x))_+}{n x},\qquad
  N_n(y)=\sum_{T^n x=y}\frac{(-b_n(x))_+}{n x},\\
  P_n^*(y)&=\sum_{\substack{T^n x=y\\ b_n(x)\ge n/400}}
                                  \frac{b_n(x)}{n x}.
 \end{split}
$$
Write $D=\lceil\sqrt n\ln(2+n)\rceil$ and set $L(y)$ to the least positive return time of y, infinity for a nonperiodic site. There is an absolute C such that
$$
 \boxed{\displaystyle
  N_n(y)\le C n^{-1/4}\ln^3(2+n)
              \big(1+{\bf1}_{L(y)\le D}P_n^*(y)\big).}             \tag{1}
$$
In particular, uniformly over any nonempty choices of sets of endpoints $Y_n\subseteq[3,\infty)$ in the integers,
$$
 \frac{1+\sup_{y\in Y_n}(P_n(y)-N_n(y))}
      {1+\sup_{y\in Y_n}P_n(y)}
                 =1+O(n^{-1/4}\ln^3(2+n)).                        \tag{2}
$$
Indeed $0\le P_n^*\le P_n$ and $P_n$ is bounded by $1+n\ln2$ since each row has at most $2^n$ entries. Thus a vanishing signed maximum along a subsequence forces an unsigned positive-part estimate on the same subsequence. In particular if v never reaches one then
$$
 \liminf_n F_n(T^nv)\ \ge\
   \begin{cases}
    (2/\log_2 3-1)/v&\text{on escape},\\
    (2q/L-1)/v&\text{on eventual entry to an extra cycle}
   \end{cases}                                                     \tag{3}
$$
where $F_n=P_n-N_n$ and q counts odd departures in a period L. Both follow from the contribution of v itself, using the exact logarithmic formula below for escape and complete laps for a cycle. We have no proof that the signed maximum on $3\le y\le4^n$ tends to zero. Inequality (1) rules out relying on cancellations between the signs of this particular response to obtain that bound.

## 2. Common restrictions on all negative terms

All estimates below concern sufficiently large n, since increasing C covers bounded n. Discard the terms with some $b_i(x)\le-D$ for $i\le n$ by TWO_DATES (2), costing less than any inverse power in reciprocal mass, with $x>4^n$ charged separately at cost at most $2^{-n}$. On the retained negative terms $-D<b_n(x)<0$. Write $\gamma=\log_2 3$, $\mu=1-\gamma/2$. We have
$$
   \log_2 x=\log_2 y+\mu n-\gamma b_n(x)/2
           -\sum_{i<n,\ T^ix\ {\rm odd}}\log_2(1+1/(3T^ix)).
$$
Any complete lap has surplus at least $a L$ for $a=2\ln 2/\ln(10/3)-1>1/8$ by bounding the odd multiplier above at sites at least three. Removing complete laps from the end leaves a simple list of departures. Since every earlier surplus is greater than $-D$, the total number of steps removed is $O(D)$, uniformly in L.

The correction sum on any simple segment is bounded by an absolute constant. For clarity, among the integers in $[2^k,2^{k+1})$ at most $3^k2^{-3k/5}$ have more than $3k/5$ odd departures through k, by the parity bijection and summing $2^{Q_k}$. The other k-step images are at most $2\cdot 3^{3k/5}+(3/2)^k$. On a simple segment all such images from the octave are distinct except possibly for the final k departures where the segment runs out. Divide both bounds and k by $2^k$ and sum in k, as in [LINEAR](../weights/LINEAR.md). In particular all retained terms lie in
$$
                         \log_2 x=\log_2 y+\mu n+O(D).             \tag{4}
$$
This range meets $O(D)$ octaves of lower endpoint greater than $2^{n/10}$, regardless of y. On each whole octave the first $\lfloor n/10\rfloor$ parities are exactly fair. A bad set of fraction p in every such octave costs $O(pD)$ in reciprocal mass even after selecting a target, by counting all bad starts there. We do not assume independence conditional on the target.

## 3. No short period

If $L(y)>D$, use the first $W=D$ bits and discard the event that some $|b_i|>\sqrt W\ln(2+n)$ through W. This costs less than any inverse power by the binomial bound. Every retained path has $\gg W$ strict upper record dates w of $11i-20Q_i$ through W, since the final score is $W-10b_W\ge W/2$ and each increment is at most eleven. At each such w put $u=T^w x$.

The prefix of length w is simple as a list of departures. A repeated state would force a return of y in at most W steps. Also any u is used at just one date w over all these paths, since two dates would again force a return in at most W steps. Thus the short-cut argument in ONE_DATE §1 applies for every such y. Explicitly, at a fixed grade k put $R=2^w3^{-k}$. Every suffix through w has odd proportion below $11/20$, so $R\ge1$, $u=x/R+O(1)$ by the geometric sum of suffix multipliers and $x\gg Ru$ by simplicity. This costs $O(1/u)$ at that grade. There are $O(\sqrt W\ln(2+n))$ possible grades. The range of $\log_2 u$ still has width $O(D)$ by (4), so summing $1/u$ costs $O(D)$. Divide the charges by the number of record dates. Multiplying by $D/n$ for the negative sign gives a bound
$$
              O\left(\frac{D^2\ln(2+n)}{n\sqrt W}\right),
$$
which suffices.

## 4. Short periods with uniform constants

Suppose $L=L(y)\le D$. In ONE_DATE rounding down to a multiple of a fixed period can lose a factor exponential in L. Here we take **all** multiples of L in $[n/20,n/10]$ as prospective cuts. There are $K\asymp n/L$. At cost smaller than any inverse power we may assume $|b_i|\le D$ for the whole first tenth by §2.

Write $T^w x=3^{Q_w}2^{-w}x+B_w$. We claim that outside an additional fraction $O(n^{-1/4}\ln(2+n))$ on each whole octave in (4), at least half the proposed cuts have
$$
                            B_w\le n^{1/4}.                       \tag{5}
$$
Indeed under fair bits, with $p=1-1/\ln n$, subadditivity of the p-th power and the affine expansion give
$$
       \mathbb E B_w^p
            \le 2^{-p}\sum_{r\ge0}
                \left(\frac{1+3^p}{2^{p+1}}\right)^r\ll\ln n.
$$
The ratio is one at p equal to one with strictly positive derivative there. Use Markov's inequality first at one cut and then for the fraction of failed cuts. Dependence across cuts is immaterial. In the negative response this discard costs $O((D^2/n)n^{-1/4}\ln(2+n))$ by §2.

For each remaining x use every cut satisfying (5). All these initial segments are simple because a first entry into the cycle leaves at most $O(D)+L$ steps by the whole-lap bound. Put $u=T^w x$. It satisfies
$$
              T^n u=y,\qquad
              b_n(u)=b_n(x)-b_w(x)+w\,b_L(y)/L\ge n/400
$$
for large n, since $w\ge n/20$ and $b_L(y)/L>1/8$. At fixed $w,u$ and grade $k=Q_w$, $R=2^w3^{-k}\ge1$ by the bound on $b_w$. Condition (5) allows at most $1+Rn^{1/4}$ integers x, each $\gg Ru$ by simplicity. Summing over grades costs $O(Dn^{1/4}/u)$.

On the other hand $\log_2 u=\log_2 y+\mu(n-w)+O(D)$ by (4), the bound on $b_w$ and simplicity. For a fixed u at most $O(1+D/L)=O(D/L)$ multiples w can contribute. Divide by $K/2$ charges per x and multiply by $D/n$. Since the sum of $1/u$ over distinct charged sites is at most $400P_n^*(y)$, the resulting bound is
$$
         O\left(\frac{D^3 n^{1/4}}{n^2}\right)P_n^*(y).
$$
Together with the discard and §3 this proves (1).

[uniform_sign_check.py](uniform_sign_check.py) replays the grade identity on actual periodic test paths, the cut count and the first-moment recurrence for the intercept. The extra-cycle inequality is a theoretical implication only.
