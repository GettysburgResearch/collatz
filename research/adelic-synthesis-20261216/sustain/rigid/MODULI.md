# What survives a moving modulus and both neighboring stretches

**PROPOSED.** On any nonperiodic positive trajectory use the odd
states, $2^{e_i} X_{i+1}=3X_i+1$. Write $T_i=\log X_i$ with natural
logarithms. Then $T_i\to\infty$. All averages are over **odd dates of
this one trajectory**. Sections 1–4 are elementary. Section 5 gives
a separate refinement conditional on ordinary abc.

## 1. Moving moduli

For each octave $[2^j,2^{j+1})$ of log height choose a positive
integer $M_j$, and write $j(i)$ for the octave containing $T_i$.
One may choose all the moduli after viewing the whole orbit. For
$a\ge0$ let
$$
     N_i(a)=\prod_{0<|t-i|\le a\sqrt{T_i},\ t\ge0}X_t,
     \qquad \rho=\limsup_{j\to\infty} 2^{-3j/2}\log M_j .
$$
Then
$$
 \boxed{\quad
   \limsup_{n\to\infty}\frac1n\sum_{i<n}
       \frac{\log\gcd(X_i,M_{j(i)}N_i(a))}{T_i}
                   \ll \rho^{2/3}+a^2 .\quad}                    \tag{1}
$$
The implied constant is absolute. In particular a moving modulus
of log size $o(2^{3j/2})$, together with all neighboring states
within $o(\sqrt{T_i})$ steps in either direction, removes only
$o(T_i)$ log mass in natural density.

Here is a consequence concerning **whole prime powers**. Write
$w_{ip}=v_p(X_i)\log p$. The primes $p\mid X_i$ failing either of
$$
 \begin{split}
      p\,w_{ip}&>uT_i^{3/2},\\
      v_p(X_i)&> v_p(N_i(a))
 \end{split}                                                     \tag{2}
$$
have total weight, divided by $T_i$ and averaged as in (1), at most
$O(u^{2/3}+a^2)$ in the limit superior. In particular, for any
$f(t)=o(t^{3/2})$ and $d(t)=o(\sqrt t)$, almost all logarithmic
mass in natural density satisfies
$$
     p\log(p^{v_p(X_i)})> f(T_i),\qquad
       v_p(X_i)>\sum_{0<|t-i|\le d(T_i),\ t\ge0}v_p(X_t).
$$
This permits a small prime with a large exponent. For example on
$p\le T_i^{1+\eta}$ with $0<\eta<1/2$, a prime component of log
size $O(T_i^{1/2-\eta})$ is near the transition scale of this bound.

**Comparison.** [Weaver 138](https://rstation.ai/problems/collatz/papers/138)
uses prime-power returns and simultaneous divisibilities in moving
windows. [Anchor](../../adelic/ANCHOR.md) derives the $3/2$ power
for the log lcm on a short interval with a floor, and conditionally
for its radical. [Marks in PR 235][Marks] conditionally bounds the
log mass of dates with repeated factors using the [moving binary
forms hypothesis][Moving]. Here we estimate average loss to an
arbitrary integer per octave together with a two-sided neighborhood.
The conclusion in (2) is unconditional. [Layers](LAYERS.md) treats
a different deletion in which a list of primes is allowed **all**
exponents. No estimate here excludes a nonperiodic trajectory.

## 2. The modulus contribution

Put $s_i=\sum_{k<i}e_k$. Two elementary inequalities will be used,
$$
 \begin{split}
    \log\gcd(X_i,X_t)&\le (s_t-s_i)\log3\qquad(i<t),\\
        s_n&\le 2n+T_0/\log2 .
 \end{split}                                                     \tag{3}
$$
The first follows from the positive intercept in [Layers §2](LAYERS.md).
The second follows by multiplying the transitions. For any finite
list of positive integers $x_1,\ldots,x_b$ and an integer $M>0$,
$$
     \sum_{i=1}^b\log\gcd(x_i,M)
            \le\log M+\sum_{i<t}\log\gcd(x_i,x_t).                \tag{4}
$$
At each prime pay the largest truncated valuation from M, then
bound every other one by its pairwise minimum with that largest
entry.

It suffices to prove the modulus bound for $\rho<1$. Fix
$\rho<r\le1$ and $0<\gamma\le1$. Start sufficiently late for
$\log M_j\le r2^{3j/2}$ on every subsequent octave.
Partition the dates into consecutive blocks using
$b=\lfloor\gamma\sqrt T\rfloor$ dates when the first log height
is T. Denote the total number of divisions **inside** a block by D.
Each edge satisfies $|T_{i+1}-T_i|\le e_i\log 2$ by the recurrence
and the growth bound $X_{i+1}\le 2 X_i$.

If $D\le T/2$, all log heights are between $T/2$ and $2T$.
Only a bounded number of octaves occur and the product of their
moduli has log size $O(r T^{3/2})$. Using it for M in (4) gives
$$
     \sum_{i\text{ in block}}\frac{\log\gcd(X_i,M_{j(i)})}{T_i}
              \ll r\sqrt T+ b^2D/T
              \ll (r/\gamma)b+\gamma^2D .                       \tag{5}
$$
For $D>T/2$ the left side is at most b, so (5) still holds for
large T at fixed $\gamma$. The last incomplete block through n
dates costs $o(n)$ since $T_i\le T_0+i\log2$. Sum (5), use
(3) and take $\gamma=r^{1/3}$. Sending r down to $\rho$ gives
the first part of (1).

## 3. The neighborhood contribution

Put $d_i=\lfloor a\sqrt{T_i}\rfloor$. Consider all edges k with
$|k-i|\le d_i$ and at least one of $T_k,T_{k+1}$ in
$[T_i/2,2T_i]$, and write $Q_i$ for their total division count.
We have
$$
           \frac{\log\gcd(X_i,N_i(a))}{T_i}
                         \ll \frac{d_i}{T_i} Q_i.               \tag{6}
$$
For $d_i=0$ both sides vanish. If all neighboring heights are
in the specified range, sum the first bound in (3) over at most
$2d_i$ neighbors. Otherwise walk from i toward the first exit.
Every traversed edge up to and including the exit counts in $Q_i$.
The log height changes by at least $T_i/2$, so $Q_i\gg T_i$.
This proves (6) also in that case.

Consider one endpoint of an edge k, with log height H. The dates
i for which this endpoint qualifies satisfy $H/2\le T_i\le2H$
and $|k-i|\le a\sqrt{2H}$. If any have $d_i\ge1$ then
$a\sqrt{2H}\ge1$. There are $O(a\sqrt H)$ such dates, with
$d_i/T_i=O(a/\sqrt H)$. Thus each edge is charged $O(a^2 e_k)$
after summation of (6), including both endpoints. Only edges
through $n+O_a(\sqrt{n+T_0})$ are needed. Apply (3) again and
use $\gcd(x,yz)\le\gcd(x,y)\gcd(x,z)$ to conclude (1).

## 4. A modulus for entire prime components

It suffices to take $0<u\le1$. For the octave beginning at
$T=2^j$ use
$$
     M_j=\prod_p p^{\left\lfloor
          \min(2T,\,u(2T)^{3/2}/p)/\log p\right\rfloor}.
$$
Only finitely many primes occur. If $p\,w_{ip}\le uT_i^{3/2}$
then the whole p-component of $X_i$ divides $M_j$. The log modulus
from primes up to $T^{1/4}$ is $O(T^{5/4})$. Above this cutoff
only primes below $O(T^{3/2})$ contribute, and
$$
            \sum_{T^{1/4}<p\le C T^{3/2}}1/p=O_C(1)
$$
by summing the elementary $\pi(y)\ll y/\log y$ over dyadic
intervals (see [Moments §5](MOMENTS.md)). Hence $\rho\ll u$.
Every component failing the second condition in (2) divides
$N_i(a)$. Applying (1) proves (2). The little-oh assertion follows
by taking arbitrarily small fixed positive u and a and using
Markov's inequality.

## 5. Conditional replacement by large primes of exponent one

Assume only the usual rational abc inequality. For each $\epsilon>0$
and coprime positive integers $A+B=C$, assume
$C\ll_\epsilon\operatorname{rad}(ABC)^{1+\epsilon}$.
This is the conclusion of [Theorem A of the December 11
preprint][ABC], used here as a hypothesis, with no independent
certification. In this section the two requirements in (2)
can be replaced by
$$
        p>u T_i^{3/2},\qquad v_p(X_i)=1,\qquad p\nmid N_i(a).      \tag{7}
$$
The upper bound for the relative mass failing these requirements
is still $O(u^{2/3}+a^2)$ in the limit superior.

We give the reduction to fixed forms to separate the required input
from the stronger moving hypothesis in [Marks][Marks].
For fixed $m\ge2$ and any fixed word of $m-1$ division counts,
as the starting state X goes to infinity,
$$
       \log\operatorname{rad}\prod_{i=0}^{m-1}X_i
                    \ge (m-1-o(1))\log X .                       \tag{8}
$$
This is the split-polynomial case of [Granville, Corollary 1][G].
Here is a direct argument with the offsets of [Moments](MOMENTS.md).
Writing $X_i=3^i2^{-s_i}(X+B_i)$, choose a positive integer L so that
$$
               c_i=L\Big/\prod_{j\ne i}(B_i-B_j)
$$
are integers. Interpolation gives $\sum_i c_i B_i^k=0$ for
$0\le k<m-1$ and $\sum_i c_i B_i^{m-1}=L$. The rational number
$R=\prod_i(X+B_i)^{c_i}$ satisfies
$$
      \log R=\frac{(-1)^m L}{(m-1)X^{m-1}}+O(X^{-m}).
$$
In lowest terms $R=U/V$ has $J=\max(U,V)\le X^{O(1)}$ and
$0<|U-V|\ll J X^{1-m}$ for large X. Every prime dividing UV
divides $6\prod X_i$. Applying abc to the difference gives
$$
            J^{1/(1+\epsilon)}
              \ll_\epsilon \operatorname{rad}\left(6\prod X_i\right)
                              J X^{1-m},
$$
with constants depending also on the fixed word. Sending
$\epsilon$ to zero gives (8).

Put $D_i=T_i-\log\operatorname{rad} X_i$. Then
$$
             \frac1n\sum_{i<n}D_i/T_i\longrightarrow0.           \tag{9}
$$
To see this, split into blocks of m dates. Discard the blocks
having an internal edge with $e_i>B$. Their upper density in dates
is at most $2m/B$ by (3). For the remaining blocks there are only
finitely many words at fixed m and B. All log heights in a block
are $\log X+O_{m,B}(1)$, so (8) gives total $\sum D_i/T_i\le1+o(1)$
per such block. The upper average is thus at most $1/m+2m/B$.
First let B grow and then let m grow.

Primes of exponent at least two contribute at most $2D_i$ to
$T_i$. For the octave starting at T use the product of all primes
up to $u(2T)^{3/2}$ as the modulus. Its log is $O(u T^{3/2})$
by the same elementary prime bound. Equations (1) and (9) now
give (7). This is a time-average conclusion. The proof using
fixed words gives no uniform bound on individual exceptional
dates at a prescribed height.

[check_moduli.py](check_moduli.py) checks finite modulus and
neighborhood inequalities and the interpolation identities.
It does not verify the abc hypothesis.

[ABC]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L130-L155
[Moving]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L188-L201
[Marks]: https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/marks/MARKS.md
[G]: https://dms.umontreal.ca/~andrew/PDF/polysq3.pdf#page=5
