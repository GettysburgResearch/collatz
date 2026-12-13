# Descent for one arbitrary inserted word

**PROPOSED elementary theorem.** Use the shortcut map $T$ and its
formal affine words as in [LIFT](LIFT.md). Bits are input parities
in chronological order. Put $B=110$, $\beta=9/8$, $d=\log_2\beta$
and $\gamma=\log_2 3$. Let $P$ be any prefix of length $L$ with
$q$ ones. Choose any word $W$ with $a$ ones, $b$ zeros and length
$h=a+b$. Suppose
$$
             E=\frac{2k}{9}-\max(dk,b)-\gamma a-\frac q9-6>0.
                                                        \tag{1}
$$
If the actual parities of a positive integer $x$ after $P$ are
any infinite concatenation of
$$
                           B,\qquad B^k W ,
$$
there are at least $2^E$ distinct positive integers in $(x/2,x]$,
including $x$, with prefix $P$ which never reach one. In particular
$x$ cannot be the **least** counterexample. If $x$ escapes, so do
all these starts, with pairwise disjoint forward orbits. The
exclusion also applies to the least escaping start in this case.

For example, $b\le dk$ and $k\ge17q/8+31a+116$ suffice. With
empty prefix the theorem even allows $W=0^{\lfloor k/5\rfloor}$
for $k>270$, when $B^kW$ can be contracting. The order of bits
inside $W$ is unrestricted, but the same word must be used
throughout. There is no assertion that a positive input with such
a tail exists.

## Simultaneous real and integer control

The affine translation at $-5$ of the inserted word has numerator
$$
          D=2^h(T_W(-5)+5)=5(2^h-3^a)+2^hT_W(0).
$$
Here $D$ is integral, with $|D|\le6\cdot3^a 2^b$ since
$0\le T_W(0)\le (3/2)^a-1$ by omitting formal even steps.
If $D=0$, the word is a legal return to $-5$. Indeed, integrality
of the final value forces the first branch by reduction modulo
two and the rest by induction. The actual cycle is
$-5,-7,-10,-5$, so $W$ is a power of $B$. Endless $B$ is
impossible for a positive integer $z$ since it forces
$8^j\mid z+5$ for every $j$. Hence assume $D\ne0$.

Take $r=\lceil(q+1)/2\rceil$ and $m=\lfloor(k-r)/9\rfloor$.
Condition (1) gives $k>114$ and $q<.48k$. Use the four integers
$\mathcal D$ of [LIFT §1](LIFT.md) to form the $4^m$ distinct sums
$$
       S=8^{-9}\sum_{i=0}^{m-1}d_i\beta^{9i},\qquad d_i\in\mathcal D.
$$
They lie in $[0,2.5\beta^{9m})$, and $8^{9m}S$ is integral.
Group by **both** its residue modulo $|D|$ and the interval
containing $S$ in a subdivision from zero with width
$|D|/(4\cdot 3^a\beta^r)$. The number of groups is at most
$$
       |D|+10\cdot3^a\beta^{9m+r}
               \le 16\cdot 3^a 2^{\max(b,dk)} .
$$
Since $2m\ge 2k/9-q/9-2$, a fullest group has size at least $2^E$.

Subtract a single extreme element of that group from all its
members, choosing the extreme so that each difference $e$ has
$e/D\le0$. This gives distinct $e$, including zero. By construction
$8^{9m}e/D$ is integral. In particular this step covers even
factors as well as odd factors of $D$.

For every difference use the nine words of [check_lift.py](check_lift.py)
as in LIFT, highest index first. Prepend $k-r-9m$ copies of $B$
and append $r$ copies. This gives a word $V$ of length $3k$ with
$2k$ ones and
$$
        g=T_V(-5)+5=\beta^r e,\qquad
        \mu=1+\frac{3^a g}{D}\in[3/4,1].
$$
The denominator of $\mu$ divides $8^k$, and
$\mu\equiv1\bmod 3^{q+1}$ since $2r\ge q+1$.

## Following the entire tail and pulling back

For $F(z)=\mu(z+5)-5$ the key identity is
$$
       T_{VW}(-5)+5=(D+3^a g)/2^h=\mu D/2^h.
$$
Comparing slopes and values at $-5$ proves the formal identities
$$
          T_B F=F T_B,\qquad T_{VW} F=F T_{B^kW}.
$$
Every input boundary $z$ after $P$ starts with $B^k$, so
$8^k\mid z+5$ and $z\ge8^k-5$. Thus $F(z)$ is an integer
greater than two at **every** boundary. Integrality at both ends
ensures that $B$ or $VW$ is the actual intervening parity word.

At the first boundary $z=3^q x/2^L+C$ with $C=T_P(0)$. Put
$$
                 y=x+(F(z)-z)2^L/3^q.
$$
This is integral by the congruence at three, with actual prefix
$P$ by endpoint integrality. Since $C\le(3/2)^q-1$ and
$z\ge8^k-5>2C+5$, we have
$$
       0\le1-y/x=(1-\mu)(z+5)/(z-C)<1/2 .
$$
The $y$ are distinct. None can ever reach one, since all later
boundaries would then belong to $\{1,2\}$. This needs no sign
assumption on the net growth of a block.

If $x$ escapes then its companions do too, by the bounded block
lengths and the growing boundary values. For two meeting orbits
the ratio along aligned boundaries has a subsequential limit
$2^i3^j$ for integers $i,j$, by passing to a fixed branch of the
fixed time difference. Yet the limit is a quotient of two distinct
$\mu$, a unit at three strictly between $1/2$ and $2$. This is
impossible. The disjointness assertion is only for escaping starts.
