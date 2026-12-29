# Random offsets in a deterministic residue prescription

**Explore · PROPOSED.** We sharpen [Mixed](Mixed.md) using two
additional elementary arguments. One randomizes the positions
of the independent intervals and uses orthogonality on their
remainders. The other differences a short ternary sum twice.

**Theorem.** In the ordinary adjustment assertion of Mixed we may
take **every $\beta>2/3$**. Thus [Exact](Exact.md) allows every
fixed $\kappa<3/2$ both for $M\le n^\kappa$ in §1 and for
$M\le(\log X)^\kappa$ in §5. The adjustment itself fixes both
clocks and prescribes a visit. First arrival and the number of
starts in Exact still require the separate inverse supply argument.
This is an existence proof with no efficient search claim.

## 1. Budgets

Retain $M=2^m3^v q$, $(q,6)=1$, $p=Q_m(s)$, $Y=3^{p+v}$ from
Mixed. Write $q=UV$, $D,A,W,t$ as in Mixed §§1–2, and
$d=\operatorname{lcm}(2,\operatorname{ord}_q2)$,
$t'=1+v_3(d)$. We may use any of the following budgets beyond
the initial $m$ shortcuts. Factors $C_\epsilon(qY)^\epsilon$
are suppressed, for arbitrary fixed $\epsilon>0$, with
$\delta>0$ in Mixed chosen sufficiently small in terms of it.
$$
 \begin{array}{ll}
  \text{I}   & \sqrt{DqY},\\
  \text{II}  & d+\sqrt{dY/3^{t'}},\\
  \text{III} & d\,Y^{1/4}\quad\text{when }3^{t'}\le Y^{1/4}.
 \end{array}                                                     \tag{1}
$$
For I, $D\ll U^{1/2+\delta}$. For II, $d=DP_V\ll qU^{-1/2+\delta}$.
All three choices can use an odd count fixed independently of
the required clock $S$ and target $z$.

Here is how the budgets imply the theorem, with small powers
still suppressed.

* For $q\ge Y$ use I when $U\le(q/Y)^{2/3}$ and II otherwise.
  Both give $O(q^{2/3}Y^{1/3})$, using $\sqrt{qY}\le q^{2/3}Y^{1/3}$.
* For $Y^{1/2}\le q<Y$, II costs $O(\sqrt{qY})$, at most
  $O(q^{2/3}Y^{5/12})$.
* For $q<Y^{1/2}$ and $3^{t'}>Y^{1/4}$, II costs at most
  $O(q+\sqrt q Y^{3/8})$. Otherwise III costs $O(qY^{1/4})$.
  Both are $O(q^{2/3}Y^{5/12})$.

Now $M\ge qY^{1/\gamma}$ and $5/12<2/(3\gamma)$ by $3^5<2^8$,
so choosing the suppressed powers small yields the assertion.

## 2. Random offsets for budget I

Set $B=p+v+K$, $N=3^K qY$ and $R_0=3^{\max(0,B-t)}V$, where
$K$ will be a sufficiently large fixed integer. As in Mixed,
$F(h)=(A^h-1)/W$. Let $T$ be the next multiple of $3^K$ above
$$
                       C N^\delta\sqrt{N/D}.
$$
For every $1<R\mid R_0$ and primitive numerator $a$, consider
$$
      S(b)=\frac1T\sum_{h=h_0}^{h_0+T-1}
                    e\big(a\,2^b F(h)/R\big),
$$
with arbitrary nonnegative $h_0$. Choose $b$ uniformly in
$0,\ldots,DT-1$. We claim, with fixed $\sigma_1>0$,
$$
                     \mathbb E_b |S(b)|\le R^{-\sigma_1}.        \tag{2}
$$

Write $P$ for the period of $F\bmod R$. All values on one
period are distinct since a difference at distance $j$ equals
a unit times $F(j)$. The full periods in the interval contribute
at most $R^{-\sigma}$ by Mixed (3). Let $J<T+1$ be the length
of the remaining interval $I$, so $J\le\min(P,T)$. By
orthogonality,
$$
          \sum_{c\bmod R}\left|\sum_{h\in I}
                   e(c F(h)/R)\right|^2=RJ.                     \tag{3}
$$

Put $W_0=3^{\min(B,t)}U$. Then $W_0 R\mid N$ and the order
of two modulo $W_0 R$ is exactly $DP$. Indeed $D$ is its
order modulo $W_0$ since $3\mid W_0$ requires an even exponent
and $2^D\equiv1\bmod W_0$. When $B<t$ we have $3\nmid R$ and
can cancel $3^{t-B}$ in the period test. In either case
$R\mid F(j)$ is equivalent to $2^{Dj}\equiv1\bmod W_0 R$.
The order modulo $R$ is therefore at least $DP/W_0$ by
counting lifts. Each residue $a2^b\bmod R$ has sampling mass
at most
$$
                  (DT)^{-1}+W_0/(DP).
$$
By (3), the expected square of the **normalized remainder**
is bounded by
$$
         \frac{RJ}{T^2}\left(\frac1{DT}+\frac{W_0}{DP}\right)
                  \le \frac{2N}{DT^2}.
$$
The resulting root mean square bound and the complete estimate
give (2), for instance with $\sigma_1=\min(\sigma,\delta)/2$
and $C$ large. Also pure ternary characters of levels through
$K$ vanish identically because $3^K\mid T$.

## 3. From averaged bounds to fixed clocks

Choose the offsets $b_i$ independently for $1\le i<K$, using
$b_K=0$. Given them, vary the $h_i$ independently over integer
intervals of length $T$. By (2), the **expected sum** of the
absolute nontrivial Fourier coefficients of
$$
                   \sum_{i=1}^{K-1}3^{i-1}2^{b_i}F(h_i)
                                 \pmod {R_0}                    \tag{4}
$$
is below one for sufficiently large fixed $K$. This uses exactly
[Orders §4](../eliminate/Orders.md) after reduction of the
individual characters. Independence of the offsets lets us
multiply the expected absolute values. Thus there is a fixed
offset choice for which (4) takes every value. The choice is
made before requesting any particular residue of (4).

Concretely put $L=p+12+2T$, take $h_i$ starting at $(K-i)L$,
and use
$$
       E_0=H=KDL,\qquad E_i=Dh_i+b_i\ (1\le i<K),\qquad E_K=0 .
$$
The successive differences are at least $p+12$. In Mixed §4
prescribe the initial ancestor $a$ instead in the class
$$
                 3^K u_*+\sum_{i=1}^K3^{i-1}2^{b_i}\pmod W .
$$
It is still a unit and $2^H\equiv1\bmod W$. Now changing
$b_i$ to $E_i$ in that sum adds $W$ times (4). The congruence
required in Mixed §4 follows, giving the same actual trajectory
construction. The cost is $O_K(D(T+p+1+\log^3(2U)))$, as
required in I since $D\ll q$.

## 4. The pure ternary variant for II

Take $U=q,V=1,D=d,t=t'$ for this construction only. The
split condition (2) of Mixed is no longer needed. If $t'\ge B$
there is no residual modulus and the construction is immediate.
Otherwise $R_0=3^{B-t'}$. Use the next multiple of $3^K$ above
$$
                  C N^\delta (1+\sqrt{R_0/d})
$$
for $T$. All periods $P=R$ at nontrivial conductors are
permutations, so the complete means are zero. The order of
two modulo $R$ is $2R/3$, giving in place of the remainder
bound in §2
$$
         \frac{RJ}{T^2}\left(\frac1{dT}+\frac{3}{2R}\right)
                        \le\frac{R_0}{dT^2}+\frac{3}{2T}.
$$
This again gives (2) with a sufficiently small fixed exponent.
In the case $d$ very large compared with $R_0$, the second
term here uses $J\le T$. Apply §3. This proves II.

## 5. Two differences for III

Use the same pure ternary setup, with $t=t'\le B/4$, but
no randomized offsets. Take $0<\eta<1/32$ small, and set
$$
       r=\lceil(1/4+\eta)B\rceil,\quad T=3^r,\quad
       w=\lfloor\eta B/8\rfloor .
$$
Take $K$ large enough in terms of $\eta$ that $w$ is large.
The first factor of the inverse sum kills every pure character
of level at most $r$ by exact permutation. We need a power
saving at all higher levels even when some of their subsequent
levels in (4) are lower. If the original level exceeds $r$,
at least $\min(r,K-1)\ge K/4$ factors have a positive level.

For every $1\le j\le B-t$, every primitive $a\bmod3^j$ and
every interval of length $T$, the mean of $e(aF(h)/3^j)$
is $O_\eta(3^{-c_\eta B})$ for some $c_\eta>0$. We give
the argument also for subintervals of length at most $T$,
always dividing by $T$. If $j+t\le 2r-w$, complete the sum
using the twisted bound $3^{(j+t)/2}$ of
[ShortAdjustment (3)](../eliminate/ShortAdjustment.md).
The factor $q$ in the denominator of $F$ is invertible
modulo $3^j$. The complete untwisted sum vanishes. Thus
the bound after normalization is $O((1+B)3^{-w/2})$.

For $j+t>2r-w$, extend the summand by zero off its interval.
Average over $3^w$ translates spaced by $3^{r-t-3w}$.
The union of the supports has length at most $2T$.
Cauchy–Schwarz bounds the square of the normalized sum by
$2\cdot3^{-w}$ plus twice the largest absolute correlation
divided by $T$ over positive differences $d_1=i3^{r-t-3w}$,
$1\le i<3^w$. Each correlation is a sum on another interval
of length at most $T$. By the difference identity of Mixed
its level becomes
$$
                j'=j-t-v_3(d_1)>0,
$$

because $t+v_3(d_1)\le r-2w$ and $j>2r-w-t$.
The shift exponent is nonnegative since $t\le B/4$.
Moreover $j'+t\le j+t-(r-3w)$. At most two rounds are needed:
$B-2(r-3w)\le2r-w$. Taking square roots twice still gives the
asserted power saving.

At every original level above $r$, the product of the means
in (4) is now at most $3^{-c_\eta B K/8}$ for $K$ large.
There are fewer than $3^B$ nontrivial characters, hence full
support. Use §3 with $b_i=0$ and choose $\eta$ small in terms
of $\epsilon$. This proves III and completes the argument.

## 6. Diagnostics

Run `python3 -B check_offsets.py` in this directory. At split
exponent $3/5$ the diagnostic checks 4,376 periods, including
216 with shared factors. It verifies 3,443 vanishing cases by
the exact lifts and 342 cases of overlapping ternary periods
by retaining a prime through differencing. It checks the
multiplicity inequality used with (3) at 17,504 intervals and
1,793 level bounds in the two-difference calculation. These
are finite tests. The asymptotic estimates use the proofs above.
