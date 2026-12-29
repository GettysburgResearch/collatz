# Where the peak law fails for unrestricted odd strides

**Explore · PROPOSED.** Here no Subspace Theorem or assumption
about Collatz is needed. The mechanism is the congruence
of [Stride](../tilted-compression/Stride.md). A ballot estimate
under a zero-drift change of measure gives its **sharp order**.
Use the shortcut and logs base two throughout.

## 1. A transition in the worst progression

Let $x$ be uniform among $u+D z$ with $u,D\ge1$, $D$ odd,
$0\le z<m=2^k$. Use $P$ for the ratio of the highest shortcut
state before first strict descent to the starting value, including
date zero and allowing infinity. Define
$$
 \gamma=\log 3,\quad p=1/\gamma,\quad \kappa=1-H_2(p),\quad
 B_k=k^{-3/2}2^{-\kappa k},\quad H_*(k)=B_k^{-1}.
$$
Here $\kappa=0.050044\ldots$. Then as $H\to\infty$,

* Uniformly over **all** $u,D$, if $H=o(H_*)$,
  $$
             \Pr(P\ge H)\sim C_*/H,\quad
                      C_*=0.31614044741027858\ldots
  $$
  with both limiting clocks of [Peak](Peak.md). There is no
  size restriction on the stride for this assertion.
* Uniformly for $2^{.04k}\le H\le 2^{.1k}$,
  $$
       \sup_{u,D}\Pr(P\ge H)
          =\frac{C_*+o(1)}{H}+\Theta(B_k).                        \tag{1}
  $$
  The two-sided extra term can be taken for **late first**
  hits. Thus for each fixed $c>0$ the supremum of
  $H\Pr(P\ge H)$ at $H=cH_*(k)$ has lower limit strictly
  greater than $C_*$. At the same height $D=1$ still gives
  the constant $C_*$ by Peak.
* For every fixed $V>0$ and $H\to\infty$, $H\le 2^{Vk}$,
  $$
       \sup_{u,D}\Pr(P\ge H)\asymp H^{-1}+ B_k .                   \tag{2}
  $$
  For the lower bounds one can require $D<2^{k+t}$ with
  $t=\lceil(\log H)/(\gamma-1)\rceil$, and $u$ of bit
  length $O_V(k)$. In particular the obstruction already
  occurs with polynomial strides and polynomial translations.

No assertion about the leading constant of the extra term
is intended. The constructions can change with $k,H$.
The following related statement also follows. The largest
fraction of an odd progression staying at least at its
starting height through any given $n\ge k$ steps is
$\asymp B_k$. The lower construction can require **any
prescribed continuation** of $n-k$ parities, using the
all-ones continuation for survival. The stride bound in
this version uses $t=n-k$.

## 2. Uniform ballot bounds

Let $S_j=\gamma J_j-j$ for the parity word, where $J_j$
is the number of ones through $j$ letters. For the moment
sample letters independently with probability $p$ of one.
Denote this centered law by $\mathbb P_0$.
Starting at $a\ge0$ and writing $b\ge0$, we have
$$
 \mathbb P_0\{a+S_i\ge0\ (0\le i\le n),\
                         a+S_n\in[b,b+1)\}
           \ll \frac{(1+a)(1+b)}{(1+n)^{3/2}} .                  \tag{3}
$$
For a proof, survival for $n$ dates from $a$ costs at most
$O((1+a)/\sqrt{1+n})$ for either sign of the increments.
Assume $0\le a<\sqrt n$ and stop on leaving $[0,\sqrt n)$.
The endpoint lies in $[-1,\sqrt n+1]$. Optional stopping for
the centered walk shows the upper exit probability is at
most $(a+1)/(\sqrt n+1)$. The square martingale gives mean
exit time at most $(1+a)(1+\sqrt n)/\operatorname{Var}(S_1)$,
by the two-endpoint variance bound on that interval.
Stopping first at a bounded time justifies both computations
by boundedness of the stopped walk and monotone convergence
for the stopped time. Use Markov for survival without exit.
Now in (3) use this survival bound on the first third and
the reversed last third with negated increments starting at
$b+1$. Conditional on those two independent parts the middle
third has a specified unit interval for its sum, of probability
$O((1+n)^{-1/2})$ by the binomial point bound. This proves
(3), absorbing bounded lengths into the constant.

Let $\mathbb P$ denote the fair law. For words of length $k$
we have exactly
$$
       \frac{d\mathbb P}{d\mathbb P_0}
           =2^{-\kappa k-dS_k},\qquad d=\log_3(p/(1-p))>0.
                                                                    \tag{4}
$$
The first $k$ letters are fair on **every** progression in
§1 by the parity bijection. Discard $x<2^{k/2}$ at cost
$O(2^{-k/2})=o(B_k)$. Until first strict descent through
date $k$ the discrepancy in the logarithmic ratio is
$O(k2^{-k/2})$. Thus survival requires $S_i\ge-1$
through $k$. Sum (3) at $a=1$ over integer $b\ge0$ with
the weight (4). The finite sum
$\sum_{b\ge0}(1+b)2^{-db}$ gives upper bound $O(B_k)$.
This controls all first hits **after** $k$ together.

## 3. A large set with bounded intercept

Take $q=\lceil k/\gamma\rceil$, so $0<\gamma q-k<\gamma$,
and use the bridge event
$$
            E=\{J_k=q,\ \min_{0\le i\le k} S_i\ge0\}.
$$
Then $\mathbb P_0(E)\gg k^{-3/2}$. Indeed the endpoint has
probability $\gg k^{-1/2}$ by Stirling and among the $k$
cyclic rotations at least one has nonnegative prefixes:
start just after a minimum. Rotation preserves the uniform
fixed-weight law.

The important extra fact is
$$
             \mathbb E_0\left[\sum_{i=0}^k 2^{-S_i}
                              \ \middle|\ E\right]\ll1 .          \tag{5}
$$
On $E$ and $S_i\in[b,b+1)$ for an integer $b\ge0$, apply
(3) to the prefix, then to the continuation from $S_i$
ending at the prescribed endpoint. The joint probability
is bounded by
$$
         O\left(\frac{(1+b)^2}
                      {(1+i)^{3/2}(1+k-i)^{3/2}}\right).
$$
Sum with weight $2^{-b}$ and use
$\sum_{i=0}^k (1+i)^{-3/2}(1+k-i)^{-3/2}\ll k^{-3/2}$
by splitting at the middle. This proves (5).

Keep a positive fraction of $E$ on which the sum is bounded
by an absolute constant. One can also require
$\max_{i\le k} S_i<.03 k$ at a negligible additional cost,
by Hoeffding and a union bound under $\mathbb P_0$. By (4)
the remaining words have total fair mass $\gg B_k$.
For the affine numerator $Z$ in $2^k T^k x=3^q x+Z$,
$$
       Z/2^k=\frac{2^{S_k}}3
                    \sum_{i<k} b_i 2^{-S_i}=O(1)                 \tag{6}
$$
with $b_i$ the departure bits. This saves the factor $k$
that a worst-case bound for the numerator would lose.

## 4. Programming a tail

Choose $1\le D<2^{k+t}$ with $3^q D\equiv1\bmod 2^{k+t}$.
Initially set $u=2^k w$ with $w$ to be chosen.
Each word of §3 is realized at a unique index $z$ with
$0\le z<2^k$ and $z+Z\equiv0\bmod 2^k$. Hence
$$
       T^k x\equiv 3^q w+(z+Z)/2^k\pmod{2^t}.
$$
By (6) the integer $(z+Z)/2^k$ takes only boundedly many
possible values. On a single class of mass $\gg B_k$
fix this integer and choose $1\le w\le 2^t$ making the
residue any desired one. The same indices still realize
the words, since $u$ remains a multiple of $2^k$.
One may increase $w$ by a multiple of $2^t$ without any
change to the prescription. In particular one may even
choose $u\asymp D2^k$ if $D\ge 2^t$.

All these launches satisfy $T^i x\ge x$ through $k$ since
$S_i\ge0$ and the correction is nonnegative. For the peak
application choose the next $t$ parities all ones.
This keeps the lower bound and multiplies by at least
$(3/2)^t\ge H$. For $H\ge 2^{.04k}$ all these first hits
are after date $k$ since $x\ge2^k$ and the earlier model
maximum is less than $.03k$. This proves the extra lower
bound. The proof only programs a finite tail.

## 5. Combining the time ranges

For $H\to\infty,\ H\le2^{.1k}$ the probability of hitting
before first descent and by date $k$ is uniformly
$(C_*+o(1))/H$. This is exactly the ascent argument of
[Peak §§2–4](Peak.md) up to the finite cutoff, since
$.1<3\gamma/4-1$. It uses only the first $k$ fair parities.
The return need not finish before $k$ for this assertion.
For arbitrary $H$ the upper bound by date $k$ is
$O(1/H+2^{-k/2})$ from the martingale $2^{S_j}$, the
rounding estimate and the small starts. Combining with
§§2–4 proves (1)–(2). When $H=o(H_*)$ the entire late mass
is $o(1/H)$ and both model clocks fit before $k$ with
conditional probability tending to one, giving the first
claim as well.

For a fixed-step comparison [Beyond](Beyond.md) pushes the
uniform asymptotic well past $H_*(k)$ when the permissible
primes in the stride are fixed. Thus the arithmetic
restriction on the stride has observable consequences.
