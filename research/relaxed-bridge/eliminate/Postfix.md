# Fresh parity information after an entire binary octave

**Explore · PROPOSED.** This elementary estimate applies even
after fixing the precise odd count in the initial parity word.
[SmallRepresentatives](SmallRepresentatives.md) uses it at the
endpoint of a family of inverse moments. It gives exponential
decay of maximum point probabilities. It does not assert that
the next bits are fair or independent.

## 1. Two sampling laws

Write $T$ for the ordinary shortcut, $J_b(x)$ for its number
of odd departures in the first $b$ steps, $E_b(x)=b-J_b(x)$
and $\gamma=\log_2 3$. There is exactly one start $x$ in the
octave $[2^b,2^{b+1})$ for each binary word of $b$ departure
parities. Indeed a change by $2^i$ preserves the first $i$
parities and changes $T^i x$ by the odd number $3^{J_i(x)}$.
This proves the coding by induction.

**Theorem.** Fix $0<\epsilon<1/4$. For arbitrary $b,j$ with
$\epsilon b\le j\le(1-\epsilon)b$, choose $x$ uniformly among
the $\binom b j$ starts in this octave with $J_b(x)=j$.
Then for all $m\ge0$,
$$
           \max_a\Pr(T^b x\equiv a\bmod 2^m)
                   \le C_\epsilon e^{-c_\epsilon\min(m,b)}       \tag{1}
$$
with $c_\epsilon>0$. Equivalently the chance of **any given**
word of $m$ further departure parities has this bound. In
particular for every $t>0$,
$$
              \mathbb E\,2^{-t E_m(T^b x)}
                         \le C e^{-c\min(m,b)} .                \tag{2}
$$
Indeed look only at the first $r=\min(m,b)$ further steps.
For $0<\rho<1/2$ at most
$\exp(r[-\rho\log\rho-(1-\rho)\log(1-\rho)])$ words have at most
$\rho r$ even departures. Take $\rho$ small relative to the
saving in (1). Otherwise the discount is at most $2^{-t\rho r}$.

**Corollary for a variable octave.** Fix $0<\theta<1$ and
$j\ge0$. Put a probability law on positive integers by assigning
to each $x$ in the octave $[2^b,2^{b+1})$ the mass
$$
       \pi_j(x)=\mathbf1_{J_b(x)=j}\ \theta^{j+1}(1-\theta)^{b-j}.
$$
Equivalently read iid Bernoulli$(\theta)$ bits until just
before the $(j+1)$st one, then use the resulting word in its
octave. For each fixed $t>0$,
$$
 F(j,m)=\mathbb E_{\pi_j}\,2^{-t E_m(T^b x)}
                               \le C e^{-c\min(m,j)}.           \tag{3}
$$
Indeed conditional on length this is the fixed-count law in
the theorem. For small enough $\epsilon$ the exceptional lengths
with $j/b$ outside $[\epsilon,1-\epsilon]$ have total mass
$O(e^{-c j})$ for $j\ge1$. Apply binomial tail bounds at
length $\lfloor j/(1-\epsilon)\rfloor$ and
$\lfloor j/\epsilon\rfloor$, adjusting for rounding.
For all other lengths use $b\ge j$ in (2).

## 2. Setup for the proof of (1)

Take $L=\min(m,b)$ large and prescribe any one congruence
$T^b x\equiv c_0\bmod2^L$. Call the event of satisfying it
success. Put
$$
    A=\epsilon^2/1000,\quad D=\lfloor AL\rfloor,\quad
    k=\lfloor AL/100\rfloor,\quad N=\lfloor2^{Ak}\rfloor .
$$
All constants in the proof may depend on $\epsilon$. In
particular $e^{-c k}$ and $N^{-c}$ count as exponential savings
in $L$ for any fixed $c>0$.

We use the uniform law on words with $j$ ones. For any fixed
$l$ positions the count $X$ there satisfies
$$
          \Pr(|X-pl|\ge d l)\le 2 e^{-2d^2 l},
                      \qquad p=j/b,\quad d>0.                  \tag{4}
$$
Indeed for $h\ge0$ expand $\mathbb E(1+h)^X$. Each specified
set of $i$ positions is all ones with probability at most $p^i$
by sampling without replacement. Thus the expectation is at
most $(1+ph)^l$. Set $h=e^u-1$, $u\ge0$. The log of the
bound is at most $l(pu+u^2/8)$ by the second derivative
bound $1/4$ on $\log(1-p+p e^u)$. Use $u=4d$ and apply the
same argument to zeros.

It follows that an event allowing **at most one assignment**
of a fixed group of $k$ bits per assignment of all other bits
has probability at most
$$
                   2e^{-\epsilon^2 k/2}+2^{-\epsilon k/2}.      \tag{5}
$$
Indeed by (4) the group contains at least $\epsilon k/2$ of
each symbol except for the first error. Given the other bits
the remaining assignment is uniform at its prescribed count
$i$. Use $\binom k i\ge2^{\min(i,k-i)}$. We can afford a
union bound in (5) over up to $N$ choices of such a group.

For any $l\le b$ fix the initial $b-l$ bits and write
$x=u+2^{b-l}a$ with $0\le u<2^{b-l}$ fixed and
$2^l\le a<2^{l+1}$. Put $z=T^{b-l}u$, using $T(0)=0$.
The last $l$ bits form a word $v$ with $q$ ones, where
$q$ is determined by $j$ and the initial bits. Then
$$
          2^l T^b x=3^q z+3^j a+D_v,\qquad
          0\le D_v<3^l,                                        \tag{6}
$$
where $D_v$ is the ordinary affine numerator in
[Patterns §1](Patterns.md). For fixed length and count, $D_v$
determines $v$. In fact when it is nonzero its binary valuation
is the position of the first one. Remove that term with odd
factor $3^{q-1}$ and continue.

Let $q_l$ be the number of ones in the final $l$ bits of the
full initial word, $W_l=\gamma q_l-l$. By the numerator formula
$$
                     D_v/2^l\le\sum_{i=0}^{l-1}2^{W_i}.         \tag{7}
$$

## 3. A first crossing

With $l=k$, suppose there is never more than one successful
suffix for a fixed prefix. Then (5) proves (1). Otherwise take
two successes with this same prefix. By (6),
$$
           3^j(a-a')+D_v-D_{v'}\equiv0\pmod{2^{L+k}} .
$$
Since $0<|a-a'|<2^k$, reducing
$-(D_v-D_{v'})/(a-a')$ gives coprime odd integers $P,Q$ with
$Q>0$, and
$$
       \max(|P|,Q)\le3^k,\qquad
       L\le M=v_2(Q3^j-P)\le1+\gamma(j+k).                     \tag{8}
$$
Equality $Q3^j=P$ is impossible since $j>k$. Fix this ratio
and its **exact** precision $M$ for the rest of the proof.

Look for the first $l$ with
$$
                W_l\ge4k,\qquad l\le\min(b,M-D,N).             \tag{9}
$$
On this event $l>k$, and $D_v/2^l\le l2^{4k}$ by (7).
Fix the first crossing date $l$ and the preceding prefix.
By (6) and (8), successes satisfy
$$
        Pa+QD_v\equiv Q(2^l c_0-3^q z)
                                  \pmod{2^{\min(M,l+L)}}.
$$
The modulus is at least $2^{l+D}$ and the left sides vary by
at most $3^k2^l(1+N2^{4k})<2^{l+D}$. Thus all such successes
have the **same** value of $Pa+QD_v$ over the rationals.

Fix also the last $l-k$ bits of $v$. A difference between
two numerators $D_v$ is a multiple of $3^{q_{l-k}}$, since
$D_{uv}=3^{\#1(v)}D_u+2^{|u|}D_v$. But
$$
           3^{q_{l-k}}\ge 2^{l+4k-\gamma k}>3^k 2^l .
$$
The exact equality gives
$|D_v-D_{v'}|\le 3^k|a-a'|<3^k2^l$. Consequently $D_v$ is
unique, hence so is $v$. This fixes the first $k$ bits of
$v$ given all other bits, and (5) summed over $l\le N$ gives
the exponential bound on successes with a crossing.

## 4. If there is no crossing

We claim that, apart from an event of exponentially small
probability, absence of (9) implies
$$
                  l=\min(b,M)>M-D,\qquad D_v\le2^{l+5k+D}     \tag{10}
$$
for the suffix $v$ of this length. This brings us close enough
to the precision $M$ to recover fresh parity constraints.

Indeed, $b\le\min(M-D,N)$ is impossible since
$$
                  W_b=\gamma j-b\ge M-1-\gamma k-b>4k
$$
by (8). So if $M-D\le N$, then $b>M-D$ and for every $i<l$
we have $W_i\le4k+D$. At most $D$ additional steps follow
the tested range. Since $l\le N+D\le2N$ for large $L$, (7)
gives (10).

Suppose $M-D>N$, so $b>N$ in the absence of a crossing.
Split according to $p=j/b$.

**Case $p\ge1/\gamma-N^{-1/4}$.** Here the probability of
avoiding (9) is exponentially small. To see this, the first
$h=\lfloor N^{1/8}\rfloor$ reversed bits can be coupled with
iid bits of parameter $p$ at error $O(h^2/b)$. Draw positions
with replacement and use the ordered sample when there is no
collision. Further, using the same independent uniforms, the
iid bits dominate iid bits of parameter $1/\gamma$ except for
an error at most $hN^{-1/4}$. For the latter bits the centered
walk of increments $\gamma\cdot\text{bit}-1$ avoids $4k$
through $h$ steps with probability $O(k/\sqrt h)$, also
exponentially small in $L$.

For that last bound, stop on exit from $(-\sqrt h,4k)$. The
steps are bounded by one and have variance $\sigma^2>0$. The
chance of exiting on the left is at most $(4k+1)/\sqrt h$
by zero mean. The mean exit time is at most
$(\sqrt h+1)(4k+1)/\sigma^2$. Indeed stop first also at a
fixed finite time and use the martingales of position and
squared position minus $\sigma^2$ times time. A centered
variable in $[-a,b]$ has second moment at most $ab$. Pass to
the limit and apply Markov's inequality to the exit time.

**Case $p<1/\gamma-N^{-1/4}$.** Now $W_b<0$, so (8) forces
$b>M-D$. By (4), except on a set of probability at most
$2\sum_{i\ge N} e^{-i/(2\sqrt N)}$, for all $N\le i\le b$
we have $W_i\le-\gamma i N^{-1/4}/2$.
The corresponding tail of the sum in (7) is bounded by one
for large $L$. Up to $N$ the absence of a crossing gives
the bound $N2^{4k}$. This proves (10).

## 5. Recut at the actual precision

Use (6) with $l=\min(b,M)$ under (10). By (4) the count $q$
lies between $\epsilon l/2$ and $(1-\epsilon/2)l$ apart from
exponentially small probability, since $l>M-D\ge L-D$.

Write $Q3^j=P+2^M u_0$ with $u_0$ **odd** by (8). At
successes,
$$
         2^{M-l}u_0 a\equiv Q c_0-
                  \frac{Q3^q z+Pa+QD_v}{2^l}\pmod{2^L}.
$$
The quotient is an integer. Given the prefix through $b-l$,
the quotients allowed by (10) lie in an interval of length at
most $3^k(1+2^{5k+D})$. Thus there are at most $2^{2AL}$
possibilities for $a$ modulo $2^{L-D}$ for large $L$, since
$M-l\le D$. Each fixes the first $\lfloor\epsilon L/8\rfloor$
parities of $v$ by the same coding as in §1.

Conditional on the prefix and the count bounds, without
conditioning on (10), the suffix is uniform among $l$-bit words
with $q$ ones. The probability of any one specification is at
most $(1-\epsilon/4)^{\lfloor\epsilon L/8\rfloor}$ by sequential
sampling without replacement. Indeed $l\ge L-D$ and each bit
initially has at least $\epsilon l/2$ copies. This beats the
factor $2^{2AL}$ exponentially by the choice of $A$. Combining
with §§3–4 proves (1).

## 6. Local arithmetic checks

Run `python -B check_postfix.py` here. On binary octaves
zero through eleven it checks the affine equation and all
parity codings. With deliberately short congruences it tests
9,095 successful pairs, including 9,002 for which the recut
at $l=M$ lies in the same word. It also tests 21,543 rational
moment terms in [SmallRepresentatives](SmallRepresentatives.md)
at $s=2$, $p=0,1,2$. These verify local identities and
inequalities independently of the asymptotic probability bounds.
