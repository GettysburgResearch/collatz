# Negative endpoints and persistent obstructions to descent

**Explore · PROPOSED.** The first statement uses the cap-three
certificate. The second is independent, applies even without any
run-length cap, and explains one limitation of bounded local searches.

Write $U(x)=3x+1$ and $D(2x)=x$. At odd integers $U$ is mandatory.
At even integers either operation is allowed.

## Negative endpoints

For any negative integers $x,y$ with $3\nmid y$, a path exists from
$x$ to $y$ using slots $B_k=U^kD$ in chronological order,
$k\in\{0,1,2,3\}$. One may additionally forbid both 23 and 33.

Use [Three](../grid/Three.md) or its [guarded version](Guards.md).
The finite-table implication extends unchanged to negative endpoints.
Here are the sign checks.

* For a small-offset representation, the integral endpoint still forces
  all divisions to be exact. Any nonintegral intermediate has a reduced
  denominator divisible by 2 that later operations cannot remove.
  Every legal step starting at a negative integer stays negative.
* Residues are taken in $[0,M)$ also for negative inputs. The possible
  lifts modulo $128$ or $243\cdot3^k$ use exactly the same lists.
  A legal prefix stays negative. A suffix predecessor
  $(4y+1-3^k)/(2\cdot3^k)$, when integral, is negative as well.
  The offsets and inequalities in the induction use only $p,q,C>0$.
  Thus induction on the division count still applies.

Enlarge $|x|$ to at least $512|y|$ by repeating a slot of digit 2
or 3 as permitted by parity, followed by one ordinary slot. On
magnitudes $s$ the edited outputs are $(9s-4)/2$ for even $s$ and
$(27s-13)/2$ for odd $s$. The pair increases magnitude by at least
$7/4$, and ends in an ordinary slot.

For the entrance interval chosen by the table, use density of
$2^{b+1}/3^a$ to put
$$
 u=2|x|-1-2^{b+1}|y|/3^a
$$
strictly inside it with large clocks. This gives $C=3^a u>0$ and
$$
 v=C/2^{b+1}=\frac{u|y|}{2|x|-1-u}.
$$
Here $u<32$ and $|x|\ge512|y|$, ensuring $v<1/16$. Double the
target and reduce $b$ by one repeatedly until $1/16\le v<1/8$.
The target stays negative and prime to 3. Apply the retained-state
implication and append the removed divisions. There is no passage
between positive and negative trajectories.

## At least quadratically many resistant binary cylinders

For a word with $A$ multiplications and $b$ divisions put
$Q=3^A/2^b$. Its affine formula is
$$
       W(x)=Q(x+H),\qquad
       H=\sum_{j=1}^A\frac{2^{f_j}}{3^j}
         \ \ge\ \frac{1-3^{-A}}2,                       \tag{1}
$$
where $f_j$ counts the divisions before multiplication $j$.
An equality $Q=1$ is impossible for a nonempty word.

**Theorem.** For all sufficiently large $B$, at least $cB^2$
distinct classes modulo $2^B$, with an absolute $c>0$, have the
following property. For every positive start in any one of the
classes, **every nonempty legal word with at most $B$ divisions**
has $Q>1$ and ends strictly above its start. No cap on the number
or placement of multiplications is needed.

### Signed rational witnesses

Use rationals with odd denominator as auxiliary inputs. Parity means
parity of the numerator after reduction. A word is legal if every
division is taken at even parity. Two inputs congruent modulo $2^B$
allow the same words through $B$ divisions, since the difference is
multiplied by $3^A/2^b$ and hence preserves the next parity up to the
last division. Extra multiplications after it are always allowed.

Choose positive integers $m<n$, $a,d$ with $m\ge 6$ and
$$
  \frac3{16}\le\delta=\frac{2^m}{3^a}\le\frac15,
  \qquad
  \frac14\le\eta=\frac{2^n}{3^d}\le\frac7{25}.
$$
Take $n$ sufficiently larger than $m$ that $d>a$. The following three
witnesses all admit **only** slopes greater than 1 on nonempty words,
with no bound on either clock:
$$
        r_0=-1,\qquad r_1=-1-\delta,\qquad
        r_2=-1-\delta-\eta.                              \tag{2}
$$

At $r_0$ the endpoint stays a negative integer, so
$1\le Q(1-H)$ proves the claim. Immediately after the $m$th division
there must have been at least three multiplications since $Q>1$ and
$m\ge6$. By (1),
$$
       Q\ge\frac{1}{1-H}\ge\frac{27}{14}
          >\frac{1}{3\delta}.
$$
This implies $3^A>3^{a-1}$, hence $A\ge a$.
At $r_1$ the same words are legal through this division, and
$W(r_1)=W(r_0)-Q\delta$ is now a negative integer. In particular
all later endpoints on $r_1$ are negative integers. Since $A\ge3$,
(1) now gives
$$
       1\le Q(1+\delta-H)\le Q(1+1/5-13/27).
$$
Consequently $Q>4/3\ge1/(3\eta)$ from this division onwards.

Apply this at the $n$th division on $r_1$. It forces $A\ge d$.
At $r_2$ the same words are legal up to there and the subtraction
$Q\eta$ again leaves a negative integer. At and after that division,
$$
       1\le Q(1+\delta+\eta-H)
         \le Q(1+1/5+7/25-13/27)<Q .
$$
For shorter words use the preceding witness. This proves (2).

### Counting

Take $m\in[B/5,2B/5]$ and $n\in[3B/5,4B/5]$.
A positive proportion of each range permits the corresponding
exponent, since $m\log_3 2$ and $n\log_3 2$ modulo one are irrational
rotations and each condition contains a fixed open arc. Even bounded
gaps suffice here. To see this, a finite initial part of a dense
irrational rotation is a net finer than either arc, and all its
translates remain nets. Each range therefore contributes $\gg B$
choices. Each exponent is unique for its index because the endpoint
ratio of its interval is less than 3.

The residues of $r_2$ are distinct. First $v_2(r_2+1)=m$ determines
$m$ and hence $r_1$. Then $v_2(r_2-r_1)=n$ determines $n$.
Both valuations are below $B$. Lifting to positive integers proves
the theorem by (1).

These congruence classes vary with $B$. Their existence does not give
a positive integer obstructed at every depth. Even a universal
relaxed path theorem is compatible with this obstruction.
