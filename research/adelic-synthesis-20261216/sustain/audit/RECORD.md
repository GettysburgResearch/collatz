# Endpoint counts with a final minimum of the multiplier

**PROPOSED.** For words with a high halving count per odd step, fixing
the endpoint and requiring the last multiplier to be least costs more
than a bound by the length of the possible launch interval. The key
is to split at a first crossing. Both halves satisfy the same minimum
condition. The statement and the main proof in §§1–2 are elementary.
Section 3 strengthens the bound using moments of the geometric ternary
law. [Classes](CLASSES.md) applies the result to an escaping component.

## 1. The bound

Use the positive shortcut map $T$ and base-two logarithms. Set
$L=\log_2 3$, $d=2-L$, and let $h$ denote the binary entropy function,
extended continuously to $0,1$. Write $q_i$ for the number of ones in
the first $i$ shortcut steps and
$$
    D_i=i-L q_i,\qquad R=D_t=t-Lq,\qquad V=t-2q,\qquad p=q/t
$$
when $q_t=q$ and $t>0$. For a fixed positive integer $z$, count the
positive integers $x$ with
$$
           T^t x=z,\qquad q_t=q,\qquad D_i\le R\quad(0\le i\le t).
$$
The last multiplier $2^{-R}$ is then the least on the segment. Let
$M(t,q)$ be the supremum of the count over $z$. Both parities are
allowed at both ends.

For $0\le q\le t/2$ the proposed bound, uniform as $t\to\infty$, is
$$
      \boxed{\quad \log_2 M(t,q)\le R h(p)+o(R).\quad}             \tag{1}
$$
Here $R\ge dt/2$. The entropy in (1) is that of the entire word,
but it multiplies only the logarithmic size $R$ of the launch interval.
In particular at any fixed odd frequency strictly below $1/2$ there is
an exponential saving over $2^R$. For $p=0$ the count is exactly one.

For comparison, with no restriction on $p$, when $R\ge0$ one has
$$
                       M(t,q)\le 1+(q/3)2^R.                    \tag{2}
$$
Indeed the exact affine formula with $u_i=T^i x\bmod2$ gives
$$
          x=2^R z-\tfrac13\sum_{i<t}u_i 2^{D_i}.
$$
The minimum condition places $x$ in the stated interval. Also, for
each fixed prefix of $s$ bits all its launches are in one residue
class modulo $2^s$, by subtracting the affine formulas and using
coprimality of two and three. Consequently the number in this same
interval with a prescribed first-$s$ one-count $a$ is at most
$$
             \binom{s}{a}\big(1+(q/3)2^{R-s}\big).              \tag{3}
$$
A word and endpoint determine at most one launch.

## 2. An extremum over the clock bias

Put
$$
      u=V/R,\qquad p(u)=\frac{1-u}{2-Lu},\qquad
      \phi(u)=h(p(u)),\qquad 0\le u\le1 .
$$
Then $p=p(u)$ in the range of (1). The function $p(u)$ is decreasing
and concave, with derivative $-d/(2-Lu)^2$. Since $h$ increases and
is strictly concave on $[0,1/2]$, $\phi$ is strictly concave. Use
$\log_2 0=-\infty$ and for any $\lambda\ge0$ define
$$
 P_\lambda=\limsup_{\substack{t\to\infty\\0\le q\le t/2}}
            \frac{\log_2 M(t,q)+\lambda V}{R}.
$$
We claim
$$
       P_\lambda\le \max_{0\le u\le1}
                                \big(\phi(u)+\lambda u\big).    \tag{4}
$$
The right side is at least one. There is nothing to prove if
$P_\lambda\le1$, and (2) bounds $P_\lambda$ above by $1+\lambda$.
Take a sequence realizing $P_\lambda>1$ on which $V/R\to u_*$ with
the **largest** such limit. The set of possible limits is compact by
a diagonal subsequence argument. In particular $u_*>0$ by (2).
If $u_*=1$, then $q=o(t)$ and $M(t,q)\le\binom tq=2^{o(R)}$, giving
(4). Otherwise put $p_*=p(u_*)$ and $a=1-Lp_*\in(0,1)$.

Choose maximizing endpoints on this sequence. Partition their counted
launches according to the first prefix length $s$ with $D_s\ge aR$
and its one-count $q_1$. Keep a largest part, of size $N$ with
$\log_2 N=\log_2 M(t,q)+O(\log t)$. Put $t_1=s$, $t_2=t-s$,
$q_2=q-q_1$ and define $R_j,V_j$ for these two blocks as for the
whole word. The overshoot is at most one, so
$$
       R_1/R\to a,\quad R_2/R\to1-a,\quad
       R_1+R_2=R,\quad V_1+V_2=V.
$$
Both blocks end at their own maximum deficit. This follows from
first crossing for the first block and the original final maximum
for the second. Hence
$$
                      N\le M(t_2,q_2) M(t_1,q_1).
$$
Count the possible intermediate integers by the second block, and
then use the first-block bound at each such integer.

Both normalized values $(\log_2 M(t_j,q_j)+\lambda V_j)/R_j$
have limsup at most $P_\lambda$. This includes a block with $V_j<0$,
whose normalized value is at most $1+o(1)$ by (2) and $q_j=O(R_j)$.
Their weighted average has liminf at least $P_\lambda$, and both
weights stay bounded away from zero. Thus both converge to
$P_\lambda>1$, and both $V_j$ are eventually positive. The largest-limit
choice gives $\limsup V_j/R_j\le u_*$. The same weighted-average
argument now gives $V_j/R_j\to u_*$ for **each** block. In particular
$$
                q_1/s\to p_*,\qquad s/R\to a/(1-Lp_*)=1.
$$
Apply (3) to the actual retained part. This gives
$\log_2 N\le R h(p_*)+o(R)$, proving (4).

At any limiting $u\in(0,1)$ take $\lambda=-\phi'(u)$ in (4).
The tangent line gives (1). At $u=0$ use (2), and at $u=1$ use
$\binom tq$. Compactness gives the stated uniform error.

## 3. A refinement from the ternary law

There is a second restriction on the same retained prefixes. Their
possible intermediate integers have to be supplied by the suffix.
This gives a finite-block improvement whenever the appropriate
Rényi entropy is large enough.

For $0<p\le1/2$ take independent gaps of law
$\Pr(A=b)=p(1-p)^{b-1}$, $b\ge1$, and define
$$
   Y_k=\sum_{j=1}^k3^{j-1}2^{-A_1-\cdots-A_j}\bmod 3^k,
         \qquad \mu_{k,p}=\mathcal L(Y_k).
$$
For $v>1$, $k\ge1$ let
$$
 D_{k,v}(p)=-\frac{\log_2\sum_z\mu_{k,p}(z)^v}{(v-1)Lk},
       \qquad \tau=1-1/v .
$$
At the maximizing $u_*$ in the proof of (4) with $0<u_*<1$, put
$b=P_\lambda-\lambda u_*$. Then in addition to $b\le h(p_*)$ one has
$$
  \boxed{\qquad
  b\le\frac{h(p_*)-\tau Lp_*D_{k,v}(p_*)}{1-\tau Lp_*}
           \quad\text{for every fixed }k\ge1,\ v>1.\qquad}       \tag{5}
$$

To prove this, the sums of $v$-th powers of these laws are
submultiplicative in the number of gaps. Conditional on the first
$j$ gaps, the higher $l$ trits at depth $j+l$ have the law
$\mu_{l,p}$ up to an affine permutation. Conditional only on the first
$j$ trits this is a mixture of such permutations. Use convexity and
sum over the first $j$ trits. Taking successive blocks of size $k$
and then using Hölder gives, for every set $F$ of residues at depth $m$,
$$
          \mu_{m,p}(F)\le
               2^{\tau(\log_2|F|-LmD_{k,v}(p))+O_{k,v}(1)}.       \tag{6}
$$

The first $s$ bits in a retained launch have $q_1$ ones. On reading
backwards from the intermediate integer, the gaps through the last
one read give a composition of a number at most $s$ into $q_1$ parts.
The unused initial zeros are then determined. The affine formula
forces the intermediate integer to equal the corresponding $Y_{q_1}$
modulo $3^{q_1}$. Each such gap string under the law with $p=p_*$
has probability at least
$$
       p_*^{q_1}(1-p_*)^{s-q_1}=2^{-R h(p_*)+o(R)}.
$$
By the suffix bound the set $F$ of possible intermediate residues has
size at most $M(t_2,q_2)=2^{b R_2+o(R)}$, where $R_2/R\to Lp_*$.
One allowed prefix word has at most $2^{o(R)}$ launches by the
interval argument in (3). Apply (6) to count the allowed words. It
gives $b\le h(p_*)+\tau Lp_*(b-D_{k,v}(p_*))$, as asserted.

In particular, suppose at a given $p\in(0,1/2)$ one has
$D_{k,v}(p)>h(p)$ for some $k,v$. Then the limsup of
$R^{-1}\log_2 M(t,q)$ as $t\to\infty$, $q/t\to p$, is **strictly**
less than $h(p)$. Otherwise take $\lambda=-\phi'(u)$ at the
corresponding $u$. Equality would hold in (4), whose right side has
a unique maximizer by strict concavity and is strictly greater than
one by comparison with the value at zero. The proof of (4) would
therefore give $p_*=p$, contradicting (5).

For example there is a strict improvement at $p=1/3$ using only
$k=8$, $v=2$. [The exact test](check_record.py) gives
$3^8\sum_z\mu_{8,1/3}(z)^2<1.858$. At each trit depth it uses
the first gap through $64$ and adds the entire omitted probability
$(2/3)^{64}$ to each output cell. For an included gap $a$ the
remaining argument is $(2^az-1)/3$, used only when integral.
Since $1.858^5<3^3$ and $3^{120}<2^{191}$ this proves
$D_{8,2}(1/3)>37/40>h(1/3)$. The finite test also checks the two
record blocks at a halfway crossing and the interval inequalities on
all $10{,}262$ positive-length record words through length fourteen.

An optional external input would give this strict improvement
at every such $p$. It suffices that the Shannon entropy of
$\mu_{k,p}$ divided by $Lk$ tends to one. Take $k$ large, then
$v\downarrow1$ with $k$ fixed. This full entropy dimension is the
special case of the geometric-law dimension formula attributed to
[Leen](https://doi.org/10.5281/zenodo.23268832) in
[Weaver 135 v1](https://rstation.ai/problems/collatz/papers/135/v1),
since $h(p)/p>L$ throughout this range. We use that formula only
conditionally. The finite-block test (5) and the entropy bound
(1) do not depend on it.

The result concerns clock counts at a final minimum. It supplies no
small upper bound on the weight of a launch at the opposite extreme
of large net growth, where the final minimum condition fails.
