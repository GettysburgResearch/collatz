# Rigidity of biased intercepts under every rational affine map

**PROPOSED elementary theorem.** Take $0<p<\log_3 2$ with
$p\ne1/2$. The Bernoulli intercept in the real and trit coordinates
together has an explicit common part with every rational affine
image. After deleting finitely many prescribed prefix matches,
even approximate coincidence in both coordinates has exponentially
small mass in the square root of the precision.

This concerns the joint law of the two coordinates, with no fixed
trit root. Compare the more specialized [trits/DYADIC](../trits/DYADIC.md)
and [trits/RATIONAL](../trits/RATIONAL.md) on individual trit fibres
of the strict inverse law. The proof below uses a biased input
bit whenever the parity of two competing paths differs. This step
gives no bound at the fair parameter.

## 1. The common part

Let $\mathcal B_p$ be product probability on infinite bit streams
of bias $p$. For a stream $X$ with counts $Q_i(X)$ through $i$,
put
$$
 B(X)=\sum_{i\ge1} X_i3^{Q_{i-1}(X)}2^{-i}
                  \quad\text{in }\mathbb R\times\mathbb Q_3,
 \qquad \Omega_p=B_*\mathcal B_p .
$$
The series converges almost surely in both coordinates and the
trit coordinate belongs to $\mathbb Z_3$. Use the same rational
maps on the two coordinates. For a prefix $w$ of length $a$ and
grade $q=|w|_1$ put
$$
 D_w=\sum_{i=1}^a w_i3^{Q_{i-1}(w)}2^{a-i},\qquad
 f_w(z)=\frac{D_w+3^q z}{2^a},\qquad
 \pi_w=p^q(1-p)^{a-q}.
$$
Thus $B(wX)=f_w(B(X))$. Empty prefixes are permitted.

Fix $F(z)=Rz+C$ with $R,C\in\mathbb Q$, $R\ne0$. With
$v_2(0)=+\infty$ put
$$
         b=\max(0,-v_2(R),-v_2(C)),\qquad b'=b+v_2(R).
$$
The matching pairs are exactly the finite test
$$
          |w|=b,\quad |w'|=b',\qquad f_w=F\circ f_{w'}.           \tag{1}
$$
Then the greatest common submeasure is
$$
  \boxed{\displaystyle
       \Omega_p\wedge F_*\Omega_p
         =\sum_{(w,w')\ \mathrm{matching}}
                    \min(\pi_w,\pi_{w'})\,(f_w)_*\Omega_p .}       \tag{2}
$$
In particular overlap requires
$R\in 2^{\mathbb Z}3^{\mathbb Z}$ positive and
$C\in\mathbb Z[1/6]$. If $v_2(R)=0$ and $v_2(C)\ge0$ there
is no overlap except for the identity.

Here is the quantitative statement. Allow any joint measure on
$(X,Y)$ with both marginals dominated by $\mathcal B_p$. For
integer $L\ge1$ consider
$$
         E=B(X)-F(B(Y)),\qquad
            |E_\infty|\le 2^{-L},\qquad v_3(E_3)\ge L .            \tag{3}
$$
Uniformly over such joint measures, the mass satisfying (3) with
**unmatched** first $b,b'$ bits is
$$
                           O_{p,F}(e^{-c_{p,F}\sqrt L}) .          \tag{4}
$$
In the exact equality $E=0$, the two streams also agree after
their matched prefixes, almost surely on the equality event.

In the notation of [PACKETS](PACKETS.md), projecting the intercept
to $(\mathbb R\times\mathbb Z_3)/\mathbb Z$ by diagonal integer
translation therefore gives mutually singular laws under distinct
nonnegative powers of multiplication by three. Indeed any equality
after projection lifts to some integer translation, a countable list
excluded by (2). Equivalently, one can distinguish almost surely
which power of three was applied, with no upper bound on that power.

## 2. Normalizing the comparison

Give the two indicated prefixes. Their tails now have marginals
dominated by $\mathcal B_p$ for the unnormalized restriction to
each pair. Conjugating $F$ to $f_w^{-1}F f_{w'}$ gives an affine
map $A z+D$ with
$$
                            v_2(A)=0,\qquad v_2(D)\ge0 .
$$
In fact the slope is $2^{b-b'}3^{|w'|_1-|w|_1}R$ and the
translation is
$3^{-|w|_1}(2^b C+2^{b-b'}R D_{w'}-D_w)$.
The two precisions change by only a bounded amount. Thus we
work with the normalized map, writing $X,Y$ for the new streams
and using (3) with $E=B(X)-A B(Y)-D$. We will exclude every
nonidentity normalized map.

Write $X^{(i)}$ for the tail after $i$ and $D_i(X)$ for the
integer $D_w$ of the first $i$ bits. Set
$$
 \begin{aligned}
 A_i&=A\,3^{Q_i(Y)-Q_i(X)},&
 d_i&=v_3(A_i)=k+Q_i(Y)-Q_i(X),\qquad k=v_3(A),\\
 D_i^*&=\frac{2^iD+A D_i(Y)-D_i(X)}{3^{Q_i(X)}},&
 E_i&=2^i3^{-Q_i(X)}E .
 \end{aligned}
$$
These give
$$
             B(X^{(i)})=A_i B(Y^{(i)})+D_i^*+E_i .                \tag{5}
$$
Here $A_i$ is a two-adic unit and $D_i^*$ is two-integral.
Let $n=\lfloor L/3\rfloor$. For $0\le i\le n$ we have
$|(E_i)_\infty|\le1$ and $v_3((E_i)_3)\ge L-n$, in particular
at least $\max(0,d_i)$ for large $L$. Even after exchanging
$X,Y$ and using the inverse map, these error bounds hold for
large $L$ by the same expansion with initial error $-E/A$.

Discard outcomes on which any of the first $n+1$ tails has
real intercept larger than $K=\exp(\epsilon\sqrt n)$ on either
side. This costs $O(e^{-c_\epsilon\sqrt n})$ for any fixed
$\epsilon>0$. Indeed $B_\infty$ has a finite positive moment
by choosing $0<s<1$ so small that
$\mathbb E(3^{X_1}/2)^s<1$ and summing the moments of the
terms. Such an $s$ exists by $p<\log_3 2$.

## 3. Few affine choices after the tails are given

Exchange the two streams if necessary to take $d=d_n\ge0$,
treating the two cases separately. Let $a=A3^{-k}$, so
$A_n=a3^d$. For a fixed positive integer $M$ depending only
on the map, $M D_n^*$ is an ordinary integer. Indeed denominators
away from three are bounded in the definition of $D_n^*$,
and trit integrality follows from (5) at $n$. Take $3\nmid M$.

We have at most $n+|k|+1$ choices for $d$. For each, the
following gives a list of $O_A(M(K+1))$ possible translations
$D_n^*$ depending on the tail of **only one** stream.

* If $p<1/2$, give the tail of $Y$. By (5) the real value of
  $D_n^*$ lies in an interval of length at most $K+2$ about
  $-a3^d B_\infty(Y^{(n)})$ with a possible one-sided shift.
* If $p>1/2$, give the tail of $X$. The real interval from (5)
  has length at most $|a|3^d K+2$. Now the trit coordinate
  of (5) gives $D_n^*\equiv B_3(X^{(n)})\pmod{3^d}$.
  Thus candidates in this interval are spaced by at least
  $3^d/M$.

Call the stream whose tail was used the source. Its entire
law in the restricted joint measure is bounded by $\mathcal B_p$.
We can therefore estimate events involving just that stream by
first drawing its tail and then using independent bits on its
prefix. This does not assume independence of the two streams.

## 4. Bias controls the number of parity differences

For the prefix of length $i$, let
$$
                 U_i(X)=-3^{-Q_i(X)}D_i(X)\pmod{2^i}.
$$
Its forward shortcut parity word is the **reverse** of that
prefix by the parity bijection. Directly from the definitions,
$$
                   U_i(X)\equiv A_i U_i(Y)+D_i^*\pmod{2^i}.        \tag{6}
$$
If $Y$ is the source, any fixed pair of candidates in §3
therefore forces the entire other prefix from its own prefix.
If $X$ is the source, use the inverse of (6) at $n$.

Expose the source prefix in reverse order. At each step the
remaining target residue is an affine function with odd slope
of the remaining source residue. In fact the update after
source bit $e$ and target bit $e'$ multiplies the slope by
$3^{e'-e}$, and the translation is fixed by the affine data
and the two bits. More precisely, applying one shortcut step
on each side of (6) gives exactly (6) at $i-1$ with the
corresponding updated coefficients, as also follows by
substituting the digit sums. Hence the target bit equals the
source bit or its opposite according to a decision known
**before** seeing that bit. The opposite is taken just when
the translation is odd.

Write $J$ for the number of opposite bits and $Z$ for total
target ones minus source ones. At a switch the increment of
$Z$ is $1-2e$, with conditional mean $1-2p$. But for a genuine
pair, with $\sigma=\operatorname{sign}(1-2p)$, we have
$$
                           \sigma Z=k-d\le |k|.                   \tag{7}
$$
This is the reason for choosing opposite source directions
on the two sides of the fair bias. For small fixed $\lambda>0$
choose $\delta>0$ with
$\mathbb E\exp(-\lambda\sigma(1-2e)+\delta)\le1$ for a fresh
bit. Then $\mathbb E\exp(-\lambda\sigma Z+\delta J)\le1$
for each candidate. Thus for any fixed $\eta>0$,
the mass of genuine pairs with $J\ge\eta\sqrt n$ is at most
$$
                     O_{A,D}(n(K+1)e^{\lambda|k|-\delta\eta\sqrt n}).
                                                                    \tag{8}
$$

## 5. Few differences force a long prescribed residue

Assume the normalized map is not the identity. On a genuine pair
the relation at **no** $i$ has both $A_i=1$ and $D_i^*=0$.
Indeed (6) would force identical prefixes, hence $A=1$ and
$D=0$ by the formulas in §2.

Suppose $J<\eta\sqrt n$. Throughout the comparison the slope
from source to target is $A3^j$ or its inverse with $|j|\le J$.
If the current slope $u$ differs from one then
$$
                 v_2(u-1)\le C_A+(1+J)\log_2 3.                   \tag{9}
$$
This follows just by clearing denominators and bounding the
nonzero numerator. If $u=1$, the translation $v$ in that
direction is $\pm D_i^*\ne0$, with $M v\in\mathbb Z$ by (5)
since $d_i=0$, and $|v|\le 2K+1$. Thus
$v_2(v)\le \log_2(M(2K+1))$.

Choose $\eta$ sufficiently small and then $\epsilon$ sufficiently
small. Some run of equal bits has length at least
$l=\lfloor\sqrt n\rfloor$, by the bound on $J$. At its beginning
we have either $u=1$ and $v_2(v)<l$, or $u\ne1$ and
$v_2(u-1)\le l/2$. The former is impossible. Indeed the next
$l$ equal parities require the current source residue $z$ to
satisfy
$$
                         (u-1)z+v\equiv0\pmod{2^l}.               \tag{10}
$$
In the latter case (10) fixes at least $\lfloor l/2\rfloor$
new low bits and hence that many source parities. For any
specified beginning of a run, the current affine data from
a candidate are determined by the source history already
exposed. Under independent source bits the probability that
these data fall into the latter case and the run succeeds
is at most $\max(p,1-p)^{\lfloor l/2\rfloor}$.

Sum this over at most $n$ beginnings and the lists in §3.
By choosing $\epsilon$ small enough, this bound and (8)
are both exponentially small in $\sqrt n$. Adding the
discarded-tail bound proves (4).

## 6. The identity and the common mass

For the identity normalized map and exact equality, a coupling
can only use identical streams almost surely. If it used a
first different bit, restrict to the particular pair of prefixes
ending there. Conditioning on these fixed words and removing them
as in §2 gives a new normalized comparison with slope three or
one third. Exact equality there has zero mass by (4). Take the
countable union over the position and prefixes.

Finally, every common submeasure can be coupled back to streams
by conditioning on the common point, using regular conditional
probabilities on standard Borel spaces. By (4) and the preceding
paragraph only matching prefixes followed by equal streams can
contribute. For each matching pair the tail mass is dominated
by both $\pi_w\mathcal B_p$ and $\pi_{w'}\mathcal B_p$. This
gives the upper bound in (2). Conversely each word of the fixed
length $b$ matches at most one word of length $b'$ and vice
versa. Indeed a map $f_w$ specifies the length-$b$ word by its
slope and the dyadic residue of its intercept numerator.
Consequently the sum in (2) is a submeasure on each side,
proving equality.

[check_singular.py](check_singular.py) checks the reversal,
affine updates, and some finite matching decisions.

