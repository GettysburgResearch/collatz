# When a long first-visit tail has full counting exponent

**Explore · PROPOSED.** Here is an endpoint alternative for an
ordinary integer basin. Its upper-bound implication uses only
finite parity words and elementary counting. The converse uses
[Coefficient (1)](Coefficient.md) at mean gap two. All times
are for the shortcut $T(x)=x/2$ on even integers and
$T(x)=(3x+1)/2$ on odd ones.

## 1. A dichotomy

Fix a positive odd integer $y$ coprime to three. Let $\tau_y(x)$
be the first hitting time of $y$, with value infinity for a miss.
Write
$$
 \gamma=\log_2 3,\quad r=\gamma/2,\quad
       c_0=\frac1{(1-r)\log 2}=\frac2{\log(4/3)} .
$$
Without a subscript, logs are natural. For $c>c_0$ put
$$
  N_c(X)=\#\{X\le x<2X:c\log x<\tau_y(x)<\infty\}.
$$
Define $C_n(y)$ as in [OptimalSupply](OptimalSupply.md), the
least total for $n$ odd inverse letters through positive odd units.
The following are equivalent.

1. On the set of positive integers reaching $y$, the ratios
   $\tau_y(x)/\log x$ for $x\ge2$ are unbounded.
2. $\liminf_{n\to\infty} C_n(y)/n=\gamma$.
3. For **some** $c>c_0$,
   $\limsup_{X\to\infty}\log(1+N_c(X))/\log X=1$.
4. For **every** $c>c_0$ the limsup in item 3 is one. More
   strongly, on some sequence $X\to\infty$ one obtains
   $X^{1-o(1)}$ such launches in **each** residue class for
   every $M\le(\log X)^\kappa$, for any fixed $\kappa<1/4$.

In particular a power saving for any one fixed $c>c_0$ implies
a finite upper bound on the stopping ratio *throughout the basin*.
The statement for $y=1$ makes no claim about integers outside
that basin. The threshold is strict. For every $c<c_0$, taking
$a=2$ in Coefficient gives full counting exponent independently
of item 1, absorbing the fixed $\log y$ into the strict margin.

## 2. The cost endpoint and single paths

On an ordinary odd path from $x$ to $y$ with $n$ odd departures
at $x_i$ and total $S$,
$$
     S\log2-n\log3=\log(x/y)
                         +\sum_{i=1}^n\log(1+1/(3x_i)).          \tag{1}
$$
Thus $\liminf C_n(y)/n\ge\gamma$. On a sequence of minimizing
words attaining equality in the limit, (1) gives $\log x=o(n)$
and the whole correction sum is $o(n)$. There may be visits
to $y$ before the prescribed end. Each such visit initiates
a loop through $y$ of its fixed period, and contributes
$\log(1+1/(3y))$ to the sum. Thus total time lost by taking
the first visit is $o(n)$. The first times tend to infinity
while $\log x=o(n)$, proving item 1.

Conversely start with a sequence in item 1. We can assume the
launches are odd units. Indeed discard initial halvings and
the first odd return. From a launch of size $x$ this removes
only $O(\log x)$ steps, gives a unit of size at most $2x$,
and does not go beyond the first visit for large members of
the sequence. On the remaining path to its first visit there
are no repeated states. The correction sum in (1) is then
$O(\log(n+1))$ by comparison with the harmonic series.
Since the first times satisfy $\log x=o(S)$, this gives
$S/n\to\gamma$ and item 2.

## 3. Attaching many launches to one slow path

Under item 1 take odd units $z_j$ with $t_j=\tau_y(z_j)\to\infty$
and $\log z_j=o(t_j)$ as above. For large $j$ the unit $z_j$
is outside the forward orbit of $y$, since mutual visits would
put it on a fixed cycle. Given $c>c_0$ let $X_j=\exp(t_j/(2c))$.
Then $\log(X_j/z_j)\sim\log X_j$.

Use Coefficient at target $z_j$, relative scale $X_j/z_j$ and
$a=2$. Its uniformity in the target is essential. For any
fixed $\kappa<\kappa'<1/4$ the admissible moduli through
$(\log(X_j/z_j))^{\kappa'}$ include those in item 4.
For each $e<1$ sufficiently close to one this gives at least
$(X_j/z_j)^e$ launches per class in $[X_j,2X_j)$ visiting
$z_j$. None could have hit $y$ earlier. Their first times at
$y$ are at least $t_j>c\log(2X_j)$ for large $j$. Taking
$e\uparrow1$ proves item 4, and item 3 follows.

## 4. A one-step bound on arbitrary sets of launches

Suppose $B\to\infty$ and $x$ is an integer with
$1\le x\le 2^B$. Put $k=\lfloor B\rfloor$. Let $q_j$ denote
the number of odd departures in the **last** $j$ of its first
$k$ shortcuts. For fixed small $\eta>0$ call the block regular
if
$$
                    |q_j-j/2|\le\eta B\quad(1\le j\le k).
$$
The total number of irregular launches is at most
$$
                    2^{(1-2\eta^2/\log2)B+o(B)} .               \tag{2}
$$
Indeed each parity word occurs on one residue class modulo $2^k$
by induction using the affine shortcut formula, with at most
two representatives here. Use the fair binomial bound
$2\exp(-2\eta^2 B^2/j)$ and sum over $j$.

For regular launches,
$$
         T^k x\le 2^{(r+\gamma\eta)B+o(B)} .
$$
To bound the multiplicity of this projection, write
$$
             2^k T^k x=3^{q_k}x+D,\qquad
        0\le 2^{-k}D\le k\,2^{\gamma\eta B}.
$$
In fact a departure followed by $j$ more steps contributes at
most $3^{q_j}/2^{j+1}$ to the additive offset, including
$j=0$. This proves both bounds. At fixed output and total
$q_k$ all possible integers $D$ lie in one residue modulo
$3^{q_k}$ and each determines at most one $x$. Summing over
the possible totals gives a maximum multiplicity of
$$
                     2^{(1-r+2\gamma\eta)B+o(B)} .              \tag{3}
$$
No typicality of the output is assumed. The restrictions used
to prove (2)–(3) concern only the current block.

## 5. A quantitative converse

Suppose item 1 fails. Write $d=c\log2>1/(1-r)$.
Choose $C$ so that every finite $\tau_y(x)$ satisfies
$$
                       \tau_y(x)\le C\log_2 x+O_y(1).
$$
First choose an integer $K$ with
$$
                  \sum_{i=0}^{K-1}r^i+C r^K<d .
$$
Use $K$ small positive tolerances $\eta_i$, $0\le i<K$.
Set $b_0=1$, $b_{i+1}=(r+2\gamma\eta_i)b_i$ and require
$$
  \sum_{i<K} b_i+C b_K<d,\qquad
  \delta_i=\frac{2\eta_i^2 b_i}{\log2}
              -4\gamma\sum_{j<i}\eta_j b_j>0
                \quad(0\le i<K).                                \tag{4}
$$
This is possible by taking $\eta_{K-1}$ small and successively
choosing earlier ones much smaller, since each $b_i$ is bounded
below by $r^i$ and can be made close to it. For example one can
take $\eta_i=t^{3^{K-1-i}}$ for sufficiently small $t>0$.

For launches of size at most $2X$ put $B=\log_2(2X)$. Apply §4
successively with size parameters $b_iB$, lengths
$\lfloor b_iB\rfloor$ and tolerances $\eta_i$. Regularity through
each stage ensures the next size bound for large $X$. If all
$K$ blocks are regular, any launch that eventually hits $y$ does
so by time
$$
             \left(\sum_{i<K} b_i+C b_K\right)B+O_y(1).
$$
This includes a possible hit within the displayed blocks.
For $x\in[X,2X)$ it excludes $\tau_y(x)>c\log x$ when $X$
is large. For a first irregular block at index $i$, combine
(2) at that block with (3) at all earlier blocks. The log base
two of the count divided by $B$ is at most
$$
   (1-2\eta_i^2/\log2)b_i+
             \sum_{j<i}(1-r+2\gamma\eta_j)b_j+o(1)
                                      =1-\delta_i+o(1).
$$
Thus $N_c(X)\le X^{1-\min_i\delta_i+o(1)}$ by (4).
This contradicts item 3 and proves the equivalence.

Neither a power saving as in §5 nor unboundedness in item 1
is established here. The result relates two unresolved
possibilities using only the stated inputs.

## 6. Including genuine failures

For $y=1$ let $\widetilde N_c$ count the same slow launches
**including** infinite times. A power saving for $\widetilde N_c$
for some $c>c_0$ is equivalent to both universal ordinary
convergence and a finite upper bound on the stopping ratio.
Indeed a failing trajectory would contain an odd integer unit
$z$ after an odd return. Every launch reaching $z$ also fails.
Apply Coefficient at $a=2$ to this fixed target, giving full
counting exponent in every large octave, even with its
congruence restrictions. The remaining implications follow
from §1. Thus a power saving for the version including failures
would establish both conclusions.
