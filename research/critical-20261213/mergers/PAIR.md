# The pair bound used in BLOCK

This is a short proof of the bound of
[David Leen, *Exact rates in Collatz synchronization*, §2,
“Remaining absorption from a scalar state”](https://doi.org/10.5281/zenodo.23268751)
at exponent $1/2$. We use his two-coordinate process and the
return to count ties. Only the upper bound is needed here.

Use $T(2u)=u,\ T(2u+1)=3u+2$, adding one to the count on odd
steps. The lower-count value X has fair unread binary bits.
Suppose the other value is $Y=3^s X+D$ with count gap $s\ge0$
and $D\in\mathbb Z$. Let A be the first time both values and
counts agree. For $t\ge1$,
$$
           \Pr(A>t)\ll(1+s+\sqrt{|D|/3^s})/\sqrt t.             \tag{1}
$$

Orient by lower count, exchanging entries at ties to keep
$D\ge0$. Each new parity of X is fair given the past. Indeed
if initially X has odd slope in the unread integer, after one
bit is fixed and T is applied, each value again has odd slope
in the remaining integer. This also works upon exchanging
entries. All assertions can use a continued stream of bits,
since the event through t uses only the first t bits.

## Positive gaps

Until the first count tie $\tau$, equal parities hold the gap
fixed. Opposite parities move it by one, with a fair sign since
the choice between equal and opposite is known before the bit
is drawn. At gap j the probability of at least l consecutive
holds is at most $2^{-\max(0,l-v(j))}$, where
$v(j)=v_2(3^j-1)$. Indeed equal parity strings of length l
are equivalent to congruence modulo $2^l$ by the odd slope
test. Here the difference is $(3^j-1)X+D$. The wait through
the next move thus has conditional mean at most $v(j)+2$.

The walk of moves visits j before zero at most $2\min(j,s)$
times in expectation. The chance to reach j is at most
$\min(1,s/j)$ by gambler's ruin, and at each visit the chance
to reach zero before another visit is at least $1/(2j)$.
For $M=\lceil\sqrt t\rceil>s$ the chance to reach M before zero
is $s/M$, and the expected physical time until either is reached
is at most
$$
                 2s\sum_{1\le j<M}(v(j)+2)\ll sM.
$$
Indeed $v(j)=1$ on odds and $2+v_2(j)$ on evens by successive
factorization, and $\sum_{j<M}v_2(j)\le M$. Markov's inequality
now gives $\Pr(\tau>t)\ll s/\sqrt t$, trivial also for $s\ge M$.
In particular $\tau$ is finite almost surely and
$\mathbb E(\tau\wedge t)\ll s\sqrt t$.

Write $z=D/3^s$. If the base parity is b, direct substitution
gives $z'=3^b z/2+e$ with $|e|\le1$ before any reorientation.
Thus $\mathbb E(\sqrt{|z'|}\mid\text{past})\le\chi\sqrt{|z|}+1$
where $\chi=(\sqrt{1/2}+\sqrt{3/2})/2<1$. Fix $\chi<\rho<1$.
At gap j the potential $V=\rho^j\sqrt{|z|}$ has conditional
next mean at most $(\chi/\rho)V+\rho^{j-1}$. Summing to the
first tie gives
$$
       \mathbb E\sqrt{|D_\tau|}
       \le \rho^s\sqrt{|z|}+
         \sum_{j\ge1}2j(v(j)+2)\rho^{j-1}
       \le \rho^s\sqrt{|z|}+C .
$$
Use first a bounded stopping time and then Fatou's lemma. For
$s=0$ take $\tau=0$.

## Successive count ties

From a tie at offset $d>0$ take one step and wait for the next
tie. Call its offset $d'$ and keep zero absorbing. For even d
the new offset is $d/2$ or $3d/2$ with equal chances. For odd
d the step launches gap one with $|z'|\le d/2+1/6$.
By the preceding return estimate,
$$
                    \mathbb E_d\sqrt{d'}\le\chi\sqrt d+C'.
$$
Outside a fixed finite interval $[0,R]$ this gives a decrease
of at least one in expected square root. The expected number
of transitions to that interval is at most $\sqrt d$, by
summing the stopped drift.

Every positive offset has a finite route to zero. For even d
choose even X to halve d. For odd d choose even X, launching
gap one at $D=(3d+1)/2$. Strip all factors of two from D
with even base choices. At the resulting odd D, choose odd
base to return to a tie at $(D-1)/2\le(3d-1)/4<d$. Repeat.

Let K bound these word lengths for $d\le R$. Starting in this
interval, K tie transitions suffice with probability at least
$2^{-K}$. After K transitions the expected square root is still
bounded by a constant by the drift estimate, so the expected
additional transitions to the interval are bounded as well.
Restart the trial there if necessary. Each trial has uniformly
bounded conditional expected cost and the number of trials
has a geometric tail. Thus the expected total transitions to
zero from d are $O(1+\sqrt d)$.

Each transition has conditional expected duration truncated at t
of $O(\sqrt t)$ by the positive-gap estimate at one. Sum over
the transitions actually started, using that each start is known
before its duration. Including the first tie, we obtain
$$
       \mathbb E(A\wedge t)\ll
          (s+1+\mathbb E\sqrt{|D_\tau|})\sqrt t .
$$
Dividing by t proves (1).
