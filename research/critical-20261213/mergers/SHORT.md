# First-arrival blocks below every fixed log-power scale

**Proposed theorem conditional on the inputs in [TARGET](TARGET.md)
and [ROTATION](ROTATION.md).** Put $u=\log X$, $M=\lfloor\sqrt u\rfloor$,
$L=\log M$ with natural logarithms. Assume $X$ sufficiently large,
$1\le y\le M^{.05}$ prime to three, $1\le H\le c u$, and prescribe
$r\le H$ low bits. For
$$
                   e^{-L^{1.005}}\le\Delta\le 1
$$
there are at least
$$
      \boxed{\quad
           \gg \frac{\Delta X}{2^r y}
               \exp\big[-K(H^2/u+L^{.6})\big]
            \quad}                                                 \tag{1}
$$
centers $x\in[X,X+\Delta X]$ with those bits for which all
$3^j x+d$, $0\le j\le H$, $|d|\le 2^H$, first arrive from above
at $y$ at ordinary times $h-j$ with $m'-j$ odd departures for
some $h,m'\asymp u$. Here $c,K>0$ are absolute.
Thus for any fixed admissible $y$, every such interval contains
a subinterval of radius $X^\kappa$ for some absolute $\kappa>0$
with synchronized first arrival. Take $H=\lfloor c' u\rfloor$
with $c'>0$ sufficiently small and $r=0$ to obtain
$X^{1-O((c')^2)-o(1)}$ or more centers, enough to discard
any within $2^H$ of the endpoints.
At the shortest length with fixed $y$, $H=O(\sqrt u)$, $r=0$,
the proportion in (1) loses a factor
smaller than any positive power of $\log X$.

We prove the result for $\Delta=e^{-L^{1.005}}$. For larger
$\Delta$ fill the interval from the left with successive shortest
intervals, discarding the final remainder. The shortest *relative*
length decreases with the left endpoint, so these intervals cover
at least a third of the length and can overlap only at endpoints.
The parameters $u,L$ change by bounded amounts, $M$ never decreases,
and the loss from shared endpoints is at most a factor of two.

The key is to make the integer nearest a required real target
descend to an already known first-arrival block. The odd count
of this descent is fixed in advance. Its halving count is free to
fluctuate because the block also controls copies at powers of two.

## 1. Known blocks and the candidate integer

Write $\gamma=\log_2 3$ and take
$$
    W=M^{.1},\qquad H_0=\lfloor L^{.8}\rfloor,\qquad
    V=D/\Delta,\qquad X_*=(1+\Delta/2)X ,
$$
where $D$ is a sufficiently large absolute constant.
As $\log(W/y)\ge .05 L$, (3) of TARGET at $W$ gives
$$
              \gg (W/y)\exp(-C L^{.6})                             \tag{2}
$$
distinct $w\in[W,2W)$ with all $3^j w+d$ for $0\le j\le H_0$,
$|d|\le 2^{H_0}$ reaching $y$ from above in $O(L)$ steps.
Retain a more populous half of this interval.

For $0\le i\le H_0/8$ every integer $2^i w+d$ with
$|d|\le 2^{H_0/4}$ also reaches $y$ from above in $O(L)$
steps. In fact, writing $p_i(d)$ for the number of odd inputs
in $i$ shortcuts, allowing signed integers,
$$
               T^i(2^i w+d)=3^{p_i(d)}w+T^i(d).
$$
The relation follows one shortcut at a time, and
$|T^i(d)|\le (3/2)^i(|d|+1)\le 2^{H_0}$. Every earlier value
is at least $w-2^{H_0/4}>y$ by the bound $T(z)\ge z/2$
on positive integers.

Let $m$ range over $M$ consecutive integers starting at
$\lfloor\log(X_*/V)/\log(4/3)\rfloor$. Write
$$
        a_m+\theta_m=\log_2(X_*/V)+m\gamma,\qquad
        a_m\in\mathbb Z,\quad 0\le\theta_m<1,\qquad
        R_m=V2^{\theta_m}=X_*3^m2^{-a_m}.
$$
We want an integer $v_m$ prime to three within one of $R_m$
which reaches $y$ from above. Take $\lfloor R_m\rfloor$
or $\lfloor R_m\rfloor+1$ as needed.
Choose the integer $b$ nearest to
$$
                   \frac{\log_2(V/W)-H_0/16}{2-\gamma}.
$$
For each retained $w$ restrict $\theta_m$ to an interval $I_w$
of length $.002/W$ lying within circular distance $.02/W$ of
$\log_2(w/V)-b\gamma$ and at distance at least $.001/W$ from
the ends of $[0,1]$. Such intervals exist and are disjoint,
since on either half octave chosen above the logarithms are
spaced by at least $1/(2W\log 2)$ and have diameter less than $.6$.
Consequently $V\le v_m<2V$ for these $m$, and
$$
      \log_2(R_m/w)+b\gamma-2b
            = i_0+O(1/W),\qquad i_0\in\mathbb Z,\quad
            i_0=H_0/16+O(1).                                      \tag{3}
$$

## 2. Simultaneous tests at possible restart dates

Fix $w$. Choose $m$ uniformly among dates with $\theta_m\in I_w$,
of which there are $\asymp M/W$. Put $k=\lfloor H_0/1000\rfloor$.
For integers $0\le s\le 3b$, $0\le a\le b$ put
$B=V3^a2^{-s}$. For every such pair satisfying
$$
                         B\ge W 2^{H_0/32}                         \tag{4}
$$
and every fixed integer shift $|j|\le 100$, the distribution of
$$
                    \lfloor B 2^{\theta_m}\rfloor+j \pmod{2^k}
$$
is within $o(L^{-20})$ in total variation of the uniform law,
uniformly over the tests. For $M^{.30}\le B\le
\exp(O(L^{1.005}))$ this follows from ROTATION. Even if its error
is taken per residue, $2^k\exp(-L^{.85})=o(L^{-20})$.

For clarity, here is the elementary lower range of this estimate.
By ROTATION §2 each interval receives $M$ times its length
plus $O(M^{o(1)})$ visits. This gives the count for $I_w$.
When $B<M^{.30}$, partition $I_w$ into $O(1+B/W)$ intervals
of constant $\lfloor B 2^\theta\rfloor$. Summing the errors
and normalizing gives total variation
$O((W+B)M^{-1+o(1)})$ from a continuous uniform $\theta\in I_w$.
For this continuous law $B 2^\theta$ has density
$1/(|I_w| t\log 2)$ on an interval of length $\asymp B/W$.
Discarding the incomplete end periods of length $2^k$ and
comparing this monotone density within each full period gives
error $O(2^k W/B)$ from uniform residues. This is $o(L^{-20})$
by (4).

For uniform residues the first $k$ shortcut parities are uniform
binary words, by the parity bijection. Indeed lifts differing by
$2^l$ agree through $l$ steps and switch the next parity.
Put $Q=\sqrt{20k\log L}$. By Hoeffding and a union over all
prefixes and all $O((b+1)^2)$ clock pairs and bounded shifts,
outside an $o(1)$ fraction of these dates **every** test satisfying
(4) has odd count within $Q$ of $t/2$ at every prefix $t\le k$.
Here $b=O(L^{1.005})$. This simultaneous event avoids any
independence assumption when choosing a restart date.

## 3. Descent with a prescribed odd count

Use such a date. We follow $v_m$ until $b$ odd departures
have occurred. We use the contracting suffix restart of
[paper 298](https://rstation.ai/problems/collatz/papers/298).
At a restart with $s$ shortcuts and $a$ odd departures we maintain
$$
                  |T^s(v_m)-R_m3^a2^{-s}|\le 90.                  \tag{5}
$$
It holds initially. Under (4) the length-$k$ test applies to the
actual state by (5), with one of the indicated integer shifts.
For prefix odd counts $p_t$ choose $d$ minimizing
$p_t\gamma-t+t/20$ on $0\le t\le k$. This minimum is at most
$-k/10$ for large $M$ by $p_k\le k/2+Q$. Thus $d\ge k/10$ and
every suffix ending at $d$ of length $l$ has multiplier
at most $2^{-l/20}$. An advance by $d$ maintains (5), since
the new discrepancy is bounded by
$$
             90\cdot2^{-d/20}+\tfrac12\sum_{l\ge0}2^{-l/20}<90.
$$
If $b$ odds would be reached within the advance, stop there.
Throughout any partial advance the discrepancy is at most
$91(3/2)^k\le 2^{H_0/100}$ by the one-step recurrence.

Up to the first stop, failure of (4) at a restart, or $3b$
steps, every attained pair $(s,a)$ satisfies
$$
                 |a-s/2|\le (30b/k+2)Q
                       =O(L^{.605}\sqrt{\log L})=o(H_0).
$$
In particular, for $a\le b$,
$$
       \log_2(B/W)=\log_2(V/W)-(2-\gamma)a+O(|2a-s|)
             \ge H_0/16-o(H_0).
$$
So (4) cannot fail, the true states stay above $y$, and $b$
odds must have occurred by date $3b$. The stopping date is
$s=2b+o(H_0)$. By (3), $i=i_0+2b-s$ belongs to $[0,H_0/8]$,
and
$$
            |T^s(v_m)-2^i w|
                   \le 2^{H_0/100}+O(2^i)\le 2^{H_0/4}.
$$
By §1 the actual integer thus reaches $y$ from above in
$O(L^{1.005})$ ordinary steps from $v_m$.

## 4. Lifting to the requested interval

Summing over the disjoint arcs using (2), at least
$\gg (M/y)\exp(-C L^{.6})$ dates work. Apply TARGET (1) to
each with target $v_m$, odd count $m$ and ordinary time $m+a_m$.
Here $m\asymp u$, $a_m-2m=O(M)$ and
$Z=2^{a_m}/3^m=X_*/R_m$. One may require
$$
                  |x-v_m Z|\le C_1 Z
$$
and every state preceding arrival to be at least $2v_m$.
Indeed use a sufficiently large bounded last inverse exponent
in TARGET §3, so its floor (5) exceeds $2v_m$ and its formula
for $x$ gives this error since $2^n\ll Z$. The initial binary
segment stays above $2v_m$ and the final halving tail starts
high enough as well.
Choosing $D>10(C_1+1)$ places these $x$ inside the desired
interval since $|x-X_*|\le (C_1+1)X_*/V$. Each date yields
$$
          \gg \frac{\Delta X}{2^r M}\exp(-K H^2/u)
$$
centers. There is no overcount. Two distinct targets in $[V,2V)$
cannot both occur with the preceding floor condition on one
path, and for a fixed target first arrival determines $m$.
Appending the path from $v_m$ to $y$ adds identical clocks
to all the arms and preserves arrival from above. This gives (1).
