# A fixed amount of predecessor mass with bounded real error

**PROPOSED, conditional on the restricted-word bound within the proof
of [Wren 10 v3, §4](https://rstation.ai/problems/collatz/papers/10/v3).**
We retain the bounded real intercept already present in that proof.
We do not infer this from the final unrestricted count alone and
do not independently certify the external proof. The application
to the natural inverse path also uses the external common-landing
and terminal-law assertions in [Center](CENTER.md).

## 1. The restricted-word input

For a positive odd target $y$ and a length-$n$ inverse word of positive
letters $a_1,\dots,a_n$ let $s_j=\sum_{i\le j}a_i$, $s=s_n$ and
$$
       g_j=3^j2^{-s_j},\qquad
       R_j=\sum_{i=1}^j3^{i-1}2^{-s_i},\qquad
                    x_j=(y-R_j)/g_j .
$$
The word is legal if $y\equiv R_n\bmod 3^n$. This gives positive
odd predecessor states $x_j$ and the specified halving counts.
At the full word the normalized weight is $3^n2^{-s}$.
Write $\pi_n(s)=2^{-s}\binom{s-1}{n-1}$.

We use the following details of the external construction with a
fixed central clock window. In Wren's notation $G_{\rm fin}$ keeps
the prefix $w\in\Gamma_j$ and then a remainder of length $t_j<2b_j$.
The lower bound (4.3) there is for $G_{\rm fin}$ itself on the
specified lifted cylinder. By the spreading step, prepending one
letter $v$ of bounded size gives the corresponding lower bound
for each target unit, reducing the clock by $v$ in (4.3). Here
$j$ is the scale index of that construction. The parameters of the
lifted cylinder are fixed for a fixed clock window, so the
one-letter weight is bounded below by a positive constant. We use
also the prefix bounds in §2 and the appendix of that paper,
$$
                 0\le\beta_w\le B_*,\qquad
                       \omega(w)\le16^{b_0-b_j}.
$$
The affine map of this prefix on real inputs is
$u\mapsto\beta_w+\omega(w)u$. The arbitrary remainder contributes
a real intercept at most $(3/2)^{t_j}-1$ before this map, since
each letter is at least one. Thus the real intercept after the
prefix is at most $B_*+16^{b_0}$. The spreading letter increases
this bound to at most
$$
                         B=1+2(B_*+16^{b_0}).
$$
In particular the construction, with the harmless constant from
the normalization of the unit Haar density, gives
$$
 \sum_{\substack{\text{legal length }n,\ s_n=s\\R_n\le B}}
                 3^n 2^{-s}\ge c\pi_n(s),
       \qquad |s-2n|\le2\sqrt n                                 \tag{1}
$$
for all sufficiently large $n$ and all odd $y$ prime to three.
The constants are absolute. As in the cited spreading step, one
uses the slightly larger central window before prepending $v$ and
the elementary central binomial comparison for a bounded shift.

Every retained prefix has $R_j\le B$ by positivity and
$g_j\le3R_j$ by its last term. Therefore every intermediate odd
state satisfies
$$
                         x_j\ge (y-B)/(3B).                      \tag{2}
$$

## 2. Ordinary sources and ray cylinders

Assume $y$ is nonperiodic, $y\ge4B$ and $3\nmid y$. For all
sufficiently large $Z/y$, at least $c' Z/y$ odd starts in $[Z,2Z)$
reach $y$ along the paths above. Indeed put
$$
 A=\log_2(2Z/y),\qquad \gamma=\log_2 3,\qquad
                  s=\lfloor A+\gamma n\rfloor.
$$
Take $n$ within $\sqrt A/4$ of $A/(2-\gamma)$ and keep
$\{A+\gamma n\}\le1/2$. There are $\gg\sqrt A$ such choices
by the uniform interval distribution of an irrational rotation.
For each, $|s-2n|\le2\sqrt n$ for large $A$ and
$$
          \sqrt2 Z/y\le2^s3^{-n}\le2Z/y .
$$
Thus $x_n$ lies in $[Z,2Z)$ since $y-R_n\ge3y/4$.
Each clock supplies $\gg Z/(y\sqrt A)$ starts by (1) and Stirling.
The inverse word is unique at a prescribed start and depth, and
different depths give disjoint sets since $y$ is nonperiodic.

Now fix a positive-density minimum $z$ and suppose $y$ has
orbit minimum $z$ and first reaches it after $l$ shortcut steps
with $q$ odd departures. Assume $(y-B)/(3B)>z$ as well. In the
natural law $\mu_z$ of [Center](CENTER.md) we obtain
$$
 \boxed{\quad
    \mu_z\{X_l=y,\quad
     3^q2^{-l}(y-B)\le U\le3^q2^{-l}y\}
                               \ge c''/y.\quad}                 \tag{3}
$$
In fact (2) keeps every earlier odd state above $z$, and every
even state on an intervening coast exceeds the next odd value.
Thus the counted starts have the indicated suffix at their first
minimum, and their multiplicatively propagated real contribution
at that minimum is exactly $3^q2^{-l}(y-R_n)$.

For clarity, take the coupled odd sources in Center §1 along their
geometric scales. Their first-minimum indicators and, on the cell,
their reverse prefixes stabilize almost surely. The propagated
real contribution converges to $U$ by that construction. One
can also see this from Center §2 at the landing $P_i$, where the
difference between $V_{s_i}$ and the prefix intercept of $W_i$
is at most polynomial in $N_i$ and the remaining multiplier to
the fixed root is exponentially small. The interval for $U$ in
(3) is closed, so the upper limit of the counted probabilities
is at most the limiting probability of the indicated event together
with eventual cell membership. Conditioning on that membership
can only increase this lower bound. This proves (3) with an
absolute $c''>0$.

The threshold on $y$ in (3) can depend on $z$. Distinct $y$ at
one depth $l$ give disjoint events even if their intervals for
$U$ overlap completely.
