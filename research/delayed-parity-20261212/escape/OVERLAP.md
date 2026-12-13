# Prefix squares cannot be repaired on a bounded number of short intervals

**PROPOSED written theorem.** Use the positive shortcut map
$2x_{i+1}=3^{e_i}x_i+e_i$, $e_i=x_i\bmod2$.
On a fixed escaping trajectory, compare the first p parity
bits with the next p parity bits. They cannot be made equal
by deleting $o(p)$ bits in a bounded number of intervals
in each as $p\to\infty$, even along a subsequence. In
particular their Hamming distance and edit distance both
**tend to infinity**. Insertions and deletions need not
cancel locally, and there is no weight constraint on any
interval.

Compare the equal-weight island theorem in
[rStation 276](https://rstation.ai/problems/collatz/papers/276)
and the single unequal-weight comparison in
[rStation 313](https://rstation.ai/problems/collatz/papers/313).
Here we allow several unequal-weight changes and shifts
of the subsequent alignment. The proof uses the classical
inputs of [GREEDY §2](GREEDY.md). All thresholds are
ineffective. Cyclic comparisons are treated separately in
[ROTATIONS](ROTATIONS.md).

## 1. Quantitative overlap bound

Take $p\to\infty$, $0<L\le p$, on any simple path
$x_0,\dots,x_{p+L}$ with $\log_2 x_0=o(p)$. Compare words
of length L starting at dates 0 and p. Suppose that for
some fixed $r\ge0$ they have respective decompositions
$$
 \begin{aligned}
     &U_0 W_1 U_1 W_2\cdots W_r U_r W_{r+1},\\
     &V_0 W_1 V_1 W_2\cdots W_r V_r W_{r+1}
 \end{aligned}
$$
so the comparison allows $r+1$ matching pieces
separated by r arbitrary pairs of gaps, plus an initial pair
of gaps. Empty words are allowed. Assume the total gap length
is $o(p)$ in each tape. A trailing gap can be accommodated
by using an empty final matching piece. Put
$$
          \gamma=\log_2 3,\qquad c=\gamma-1,\qquad
                    b_r=1-\gamma^{-r}.
$$
Then
$$
 \boxed{\quad
        \limsup L/p\ \le\
        \begin{cases}
          c,& b_r\le c,\\
          \displaystyle\frac{b_r}{1+(b_r-c)/(c\gamma^r)},&b_r>c .
        \end{cases}
       \quad}                                                      \tag{1}
$$
The right side is strictly below one for every fixed r.
For one arbitrary intervening pair of gaps it is $c=0.58496\ldots$,
the same bound as for exact prefix matching. For bounded
numbers of deletions the words admit such a decomposition
by splitting their common subsequence at all deletion sites.
The same argument applies to bounded numbers of intervals
of deletions in each tape. In particular for every fixed
interval count there is a positive lower bound on the
fraction one must delete to make consecutive p-blocks
at the start of a fixed escape equal, for all large p.

## 2. Heights and agreement gaps

Pass to a subsequence with $L/p\to\lambda>0$.
The polygonal interpolation of $\log_2 x_i/p$ against
$i/p$ has a uniformly convergent subsequence on the
limiting interval $[0,1+\lambda]$, extending constantly
at the right if necessary. Write h for the limit.
The log changes are bounded and the total difference
from the changes $\gamma e_i-1$ is $O(\log(p+1))$
since the positive integer states are distinct. Thus
$h(0)=0$, $h\ge0$, and for $u<v$,
$$
         -(v-u)\le h(v)-h(u)\le c(v-u).
$$
In particular $h(t)\le ct$. The two counts of ones in
aligned prefixes, **even before deleting gaps**, differ
by $o(p)$ uniformly, by the total deleted length. Hence
$$
             h(1+t)=d+h(t)\quad(0\le t\le\lambda),
                              \qquad d=h(1).
$$
Write $0=t_0\le t_1\le\cdots\le t_r\le t_{r+1}=\lambda$
for the limiting end positions of the matching pieces,
dividing by p, passing to a subsequence. The pair of gaps
with index j occurs at $t_j$.

Distinct states with a common word of length m differ
by a nonzero multiple of $2^m$. Applied at the matching
pieces this gives
$$
                t_{j+1}-t_j\le d+h(t_j)\le d+c t_j .
$$
Therefore $d>0$ since $\lambda>0$. Let s be the **last**
zero of h in $[0,1]$. We have
$$
          0\le s<1,\quad d\le c(1-s),\quad
          h(t)>0\ \text{on }(s,1+\lambda].                        \tag{2}
$$

## 3. Price of a group of gaps

Use $X_i=x_i$, $Y_i=x_{p+i}$ on the two tapes, and put
$V'_j=2^j3^{-q'_j}$ for the inverse prefix multiplier
on the Y tape, with $q'_j$ its number of earlier ones.
At any pair of aligned positions i,j, including endpoints
of the gaps, consider
$$
                             V'_j(Y_j-X_i).
$$
It is constant while advancing through a common piece.
Over any portion from aligned cut $(i,j)$ to aligned cut
$(i',j')$ it changes by $V'_j B$, where
$$
 B=\frac{C}{3^q}+X_i-\frac{2^l}{3^q}X_{i'},\qquad
                  2^lY_{j'}=3^qY_j+C,\quad l=j'-j.                 \tag{3}
$$
This formula can price a single pair of gaps, or **a whole
group** including all the common pieces between them.

Write u,v for the normalized limiting times at the two cuts.
Use the notation of GREEDY §2 with normalization p, binary
logs and $S=\{\infty,2,3\}$. A nonzero B is integral
outside S. Its total label cost is at most
$$
                        v-u+h(v),                                 \tag{4}
$$
and the real log weight of $V'_j B$ is at most zero.
Indeed $p^{-1}\log_2 V'_j$ tends to $-h(u)$
by the log increments on the second tape.
The normalized log of $2^l/3^q$ tends to $h(u)-h(v)$.
Moreover $C/3^q$ is a sum of at most p inverse multipliers
relative to the cut j divided by three, each with real
weight at most $h(u)$ up to uniform $o(1)$, since $h\ge0$.
Thus B has real weight at most $h(u)$. Multiplying B by
$3^q$ gives an integer of real weight at most
$(v-u)+h(v)-h(u)+h(u)$, proving (4) by the product formula.
All assertions on logs of nonzero terms use further
subsequences as needed. Omit zero terms.

**First bound.** Stop just after $W_{j+1}$. Write the final
comparison as $Z=z+\sum V'_i B_i$ with $z=Y_0-X_0$,
one contribution from each individual gap through index j.
Here z has real weight d, and Z is nonzero with negative
binary log weight at least $t_{j+1}$ in magnitude, by
the power of two in its multiplier and distinctness.
All variables have log height $O(p)$ by the finite length
and height bounds. The strict real gap follows from $d>0$.
GREEDY (6) gives
$$
       t_{j+1}\le d+\sum_{i=1}^j h(t_i)
                         \le\gamma^j d                             \tag{5}
$$
by induction using $h(t_i)\le ct_i$. The gap at zero
costs zero. In particular $\lambda\le\gamma^r d$.

**Second bound.** For any initial list of m intervening
gaps with times $t_1,\dots,t_m\le s$, the contribution of
all these gaps can be written at total cost at most $b_m s$.
For $m=0$ this is immediate. Write
$P_j=\sum_{i=1}^j h(t_i)$, $P_0=0$.
Paying separately costs at most $P_m$. Alternatively,
group gaps k through m into one contribution by (3).
Since $h(t_m)\le s-t_m$ this costs, in total, at most
$P_{k-1}+s-t_k$. Set
$$
                       E=\max_{1\le k\le m}(t_k-P_{k-1})\ge0 .
$$
The available cost is at most $\min(P_m,s-E)$.
Since $t_j\le P_{j-1}+E$, induction gives
$P_m\le(\gamma^m-1)E$. Therefore the minimum is at most
$(1-\gamma^{-m})s$, as claimed.

## 4. Joining the comparison to the intervening trajectory

We show
$$
                    \lambda\le c(1-s)+b_r s .                      \tag{6}
$$
If $\lambda\le s$ all the gaps can be grouped as in §3
and GREEDY applied to the whole comparison gives
$\lambda\le d+b_r s$, which suffices.

Suppose $\lambda>s$. Fix $\sigma$ strictly between s and
$\lambda$, sufficiently close to s that there is no gap
time in $(s,\sigma]$. Cut **inside a matching piece** at
aligned positions i,j tending to $\sigma$ in normalized
time. Such cuts exist since $\sigma$ is distinct from every
limiting gap time. Consider the actual trajectory from
$X_i$ to $Y_L$. All its heights have a fixed positive
lower bound in normalized logs by (2). Write $V_*$ for
the inverse multiplier of this trajectory and V for its
part from $X_i$ to $Y_0$. Expand
$$
                V_*Y_L=X_i+\text{correction terms}.
$$
We specify one such expansion satisfying the strict gap
in GREEDY §2 with initial log weight $h(\sigma)>0$.

* The stretch $X_i$ to $Y_0$ supplies a reference of length
  $p-i$. The stretch $Y_j$ to $Y_L$ is made from a bounded
  number of its substrings and gaps of total length $o(p)$,
  since $L\le p$. Cut the reference at all required endpoints.
  Use the affine label $C_w/3^{q_w}$ of each interval w,
  once in the dictionary, and also the labels of the short
  gaps on this final stretch. Total cost is at most
  $\gamma(1-\sigma)$ by $0\le C_w\le 3^{|w|}$. Each term
  uses its own inverse prefix multiplier from $X_i$ and has
  real weight strictly less than $h(\sigma)$, since it is
  a sum of at most $2p$ single-step corrections and the
  normalized log floor is positive. This is the estimate
  of [HORIZON §3](HORIZON.md).
* In between, the correction from $Y_0$ to $Y_j$,
  multiplied by the incoming prefix multiplier, is exactly
  $$
          V(V'_j Y_j-Y_0)=
                V\left(-X_0+V'_j X_i+\sum V'_u B_u\right).
  $$
  This is the comparison (3) up to the aligned cut.
  All intervening gap times are at most s, so use the
  second bound of §3. The cost is at most $b_r s+h(\sigma)$,
  including $X_i$ again as a label and $X_0$ at zero cost.
  Every term inside the parentheses has real weight at most
  zero. The multiplier V has weight $h(\sigma)-d$, giving
  the strict gap again.

The binary order of $V_*Y_L$ divided by p is at least
$1+\lambda-\sigma$ in the limit inferior. GREEDY (6)
therefore gives
$$
       1+\lambda-\sigma
            \le 2h(\sigma)+\gamma(1-\sigma)+b_r s .
$$
Let $\sigma\downarrow s$ to obtain (6).

Finally use $s\le1-\lambda/(c\gamma^r)$ from (2) and (5)
in (6) when $b_r>c$. When $b_r\le c$ just use $s\ge0$.
These are exactly the two bounds of (1).
