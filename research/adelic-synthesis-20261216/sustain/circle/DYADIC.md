# A square-root Fourier bound for the binary parity clock

**PROPOSED.** This is a finite unconditional estimate using
[Ramps](RAMPS.md). Write $T(x)=(3^u x+u)/2$, $u=x\bmod2$,
and let $p_n(x)$ be the number of odd departures in the first
$n$ shortcut steps. Put $e(t)=\exp(2\pi i t)$. If $k$ is odd,
$n\ge1$, and $H$ takes values in any complex normed space, then
$$
 \boxed{\qquad
 \left\|2^{-n}\sum_{0\le x<2^n}
           H(p_n(x))\,e(kx/2^n)\right\|
       \ll n^{-1/2}\max_{0\le j<n}\|H(j+1)-H(j)\|.
                    \qquad}                                    \tag{1}
$$
The terminal multiplier can vary with $n$ and $k$. We give
a stronger bound on the product obtained by conditioning on
the number of odd bits in every consecutive disjoint pair.
No hypothesis on the Collatz orbit of a particular integer
will be used.

## 1. The paired product

For rational $w$ write $\{w\}_p$ for its fractional part at
$p$, namely the rational in $[0,1)$ with $p$-power denominator
and $w-\{w\}_p\in\mathbb Z_p$. Use independent fair bits $u_t$,
$t\ge0$, write $p_t=\sum_{s<t}u_s$ and use
$C_i=u_{2i}+u_{2i+1}$, $Q_i=p_{2i}$ as in Ramps. Put
$$
   D_i=\left\|\left\{ k4^i 2^{-n}3^{-Q_i-1}\right\}_2\right\|,
   \qquad
   M_n(k)=\mathbb E\prod_{0\le i<\lfloor n/2\rfloor:\ C_i=1}
                          |\cos\pi D_i| .                        \tag{2}
$$
Here the norm in $D_i$ denotes distance to the nearest integer.
We will prove
$$
                      \sup_{k\ {\rm odd}} M_n(k)\ll n^{-1/2}.   \tag{3}
$$

The first $n$ parities biject with input residues modulo $2^n$,
since after $t$ steps two inputs differing by $2^t$ have
states differing by the odd integer $3^{p_t}$ if they have
the same first $t$ parities. The residue is
$$
                x\equiv-\sum_{t<n}u_t2^t3^{-p_t-1}\pmod{2^n}.
$$
Thus a mixed pair, conditioned on its sum one, has two
equiprobable orientations whose characters differ by a factor
$e(\pm\{k4^i2^{-n}3^{-Q_i-1}\}_2)$. Changing the orientation
does not affect the exponents in any later pair. Averaging
orientations therefore gives the absolute product in (2).
In particular any weight of norm at most one depending on
the **pair sums** and any unpaired final bit has Fourier norm
at most $M_n(k)$ at the indicated character.

For (1), first average over the final bit, holding all
preceding bits fixed. The two input residues differ by
$2^{n-1}$ modulo $2^n$. The weight remaining after extracting
the character of the prefix is
$(H(p_{n-1})-H(p_{n-1}+1))/2$. Pair just the preceding
$n-1$ bits. The product now omits at most one pair from (2),
which we handle by using the estimates below for a product
that stops one bit early.

## 2. A bound in terms of the initial ternary valuation

Choose the representative $k$ of smallest absolute value
modulo $2^n$, taking either sign in a tie. Thus $k$ is nonzero,
odd and $|k|\le2^{n-1}$. Put
$$
   b=v_3(k),\qquad \gamma=\log_2 3,\qquad
   t_*=n-\log_2|k|+\gamma b\in[1,n].
$$
For either $P=\lfloor n/2\rfloor$ or
$P=\lfloor(n-1)/2\rfloor$ we claim
$$
 \mathbb E\prod_{0\le i<P:\ C_i=1}|\cos\pi D_i|
                                 \ll (1+b)^{-1/2}.              \tag{4}
$$
We can take $b\ge1$. Compare $p_{\lfloor t_*\rfloor}$
with $b$.

**Early ternary crossing.** Suppose this count is at least
$b$. Let $B$ be the first time $p_B=b$, and write $D=t_*-B\ge0$.
When $D<8$ use the trivial bound one and make no further exposures.
Otherwise, conditional on the bits through this stop, discard all factors
except the first $\lfloor D/8\rfloor$ pairs starting at the
even date $t_0=2\lceil B/2\rceil$. This many pairs are available
in either convention when $D\ge8$. We may expose the one
additional bit if needed. Then $p_{t_0}=b+r$ for $r=0$ or $1$.
With $a=(k/3^b)2^{t_0-n}$, a ternary unit, the new phases have
the form
$$
          \left\{a4^i3^{-Q'_i-1-r}\right\}_2
$$
where $Q'_i$ counts fresh odd bits in $i$ pairs. The identity
$\{w\}_2\equiv w-\{w\}_3\pmod1$ applies since $w$ has
denominator supported on two and three. In the retained pairs
the real term has size
$$
          |a|4^i 3^{-Q'_i-1-r} \le 2^{1-D}4^{D/8}.
$$
The ternary term is exactly the ternary phase in Ramps with
$e=1+r$. By the Lipschitz bound on $|\cos\pi x|$, discarding
the real terms costs $O(D2^{-3D/4})$. By Ramps (1), for every
$A>0$ the conditional expected product is at most
$O_A((1+D)^{-A})$, also for bounded $D$. Each possible $B$
has probability $O(b^{-1/2})$ since $B\ge b$ and $p_B$ at a
fixed date has binomial maximum mass $O(B^{-1/2})$. Summing
over $B\le t_*$ gives $O(b^{-1/2})$.

**Early real crossing.** Otherwise set
$\lambda_t=|k|2^{t-n}3^{-p_t}$ and let $J$ be the first date
with $\lambda_J\ge1$. This happens by $\lfloor t_*\rfloor$,
since $\lambda_{\lfloor t_*\rfloor}\ge3/2$. Then
$1\le\lambda_J<2$ and $d=b-p_J\ge1$. Thus
$$
         J=\lceil t_*-\gamma d\rceil,\qquad n-J\ge\gamma d-1.
$$
For an upper bound we can drop the condition on $p_{\lfloor
t_*\rfloor}$ and retain just this first crossing and $d\ge1$,
which are known at $J$. Use the trivial bound for $d<8$. For $d\ge8$, from
$t_0=2\lceil J/2\rceil$ retain
$\lfloor d/8\rfloor$ pairs. For $d\ge8$ these are available
and the ternary denominators in (2) divide $k$ throughout them.
The phases modulo one are now purely real, with starting
parameter $z=k2^{t_0-n}3^{-p_{t_0}}$ satisfying
$1/2\le|z|\le4$. The real estimate in Ramps gives conditional
bound $O_A((1+d)^{-A})$, again allowing bounded $d$.
For each $d$ the required date $J$ is fixed, and its prescribed
count $b-d$ has probability at most $O((1+b-d)^{-1/2})$.
Summation over $1\le d\le b$ proves (4).

## 3. Restarting inside a string of small phases

Use $c,\kappa$ as in Ramps and let $L_i$ be the number of dates
$j<i$ with $D_j>c$. At each pair date $i<P$ define the signed
odd representative
$$
    a_i\equiv k3^{-Q_i-1}\pmod{2^{n-2i}},
                 \qquad |a_i|\le 2^{n-2i-1}.
$$
At a good date $D_i\le c$ we have $|a_i|\le c2^{n-2i}$.
At two successive good dates,
$$
                         a_i=3^{C_i}a_{i+1}.                    \tag{5}
$$
Indeed the difference is divisible by $2^{n-2i-2}$ and bounded
by $13c$ times that power. At a good date the residual frequency
for the future pairs has smallest signed representative $3a_i$
modulo $2^{n-2i}$. In particular, if the good dates beginning
at $i$ run through $j$, its ternary valuation is at least
$1+Q_j-Q_i$. All these assertions follow from the actual
dyadic residues. There is no restriction on the initial $k$
other than oddness.

Stop at the first good date $i$ with
$$
                   v_3(3a_i)\ge \frac{\delta n}{(1+L_i)^2}       \tag{6}
$$
for a small absolute constant $\delta>0$. This is a stopping
time before exposing the pair at $i$. On a stop with $L_i=l$,
(4) on the remaining pairs gives a conditional expected product
at most $C_\delta(1+l)/\sqrt n$. The number of remaining pairs
is still one of the two allowed lengths for the new denominator.
As in Ramps §1 the product of past factors times $\exp(\kappa L_i)$
is a nonnegative supermartingale. Stopping by time $P$ shows
that the expectation of the past product restricted to a stop
with $L_i=l$ is at most $\exp(-\kappa l)$. Summing gives
$O(n^{-1/2})$.

For completeness, failure to stop costs $O(n^{-1})$.
The contribution with $L_P\ge 2\log n/\kappa$ is $O(n^{-2})$ by
the same supermartingale. Except on an event of probability
$O(n^{-2})$, every interval of $s\ge\sqrt n$ full pairs has
at least $s/2$ odd bits, by binomial tails. On this event,
a maximal good string preceded by $l$ bad dates has length
at most
$$
                   1+\sqrt n + \frac{2\delta n}{(1+l)^2}
$$
if (6) failed at its first date, by (5). Each $l$ occurs at
most once. Summing these lengths over $l\le2\log n/\kappa$ and
adding the bad dates cannot account for $P=n/2+O(1)$ pairs
when $\delta$ is sufficiently small and $n$ is large.
This proves (3) in both conventions, hence (1).

The proof permits arbitrary dependence on the pair sums in
the paired part. The restriction to an odd Fourier numerator
in (1) is necessary for the last-bit cancellation as written.
No pointwise inference for a single orbit follows.

[check_dyadic.py](check_dyadic.py) tests the paired product, residual
phases, and progression steps used in [Shells](SHELLS.md). It does
not certify the asymptotic bounds.
