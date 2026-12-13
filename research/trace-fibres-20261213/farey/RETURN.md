# Ordered maps driven by two neighboring rational slopes

**PROPOSED written theorem.** This gives an explicit bound on three close
ordinary trajectories under the odd Collatz map. The bound is polynomial
in the diameter, with a finite Diophantine type input only for that
last description. The finite theorem needs no approximation theorem.
It allows the actual logarithmic corrections at every step.

The starting point is
[PR 232, Sections](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/distances/SECTIONS.md).
The later
[Fast Sections](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/distances/FAST_SECTIONS.md)
on the same branch already gives the polynomial horizon for a fixed
irrational rotation. It gives the short list of successive jumps,
uses threshold maps in a separate density estimate, and obtains
the physical diameter exponent $1/(1+\tau)^2$ in §4. We retain
the jump argument and the discrepancy of one at the cut.
Here we apply the fixed point argument also to the threshold maps
to determine the direction of each return on the original chain.
Then a direct parsing of the word allows variable rotation increments
and improves the physical diameter exponent to $1/(1+\tau)$.

[The Lean check](Cuts.lean) uses only Std. It proves the direction
and stabilization steps from monotonicity, shared fixed points
and shared fixed cuts on the indicated chain. The word parsing,
the jump argument supplying those hypotheses, and the physical
application are written mathematics.

## 1. The finite result

Let $p/q<r/s$ belong to $[0,1]$ with $qr-ps=1$, $q,s>0$, and
$L=\max(q,s)$. Write $W_{a/b}$ for the lower word whose letters are
$$
 w_i=\lfloor(i+1)a/b\rfloor-\lfloor ia/b\rfloor,\qquad 0\le i<b.
$$
For maps $F_0,F_1$ the letters are applied chronologically. A schedule
can use **any** sequence of real increments
$\beta_t\in[p/q,r/s]$. Starting at $u_0\in[0,1)$, set
$$
 e_t=\lfloor u_t+\beta_t\rfloor,\qquad u_{t+1}=u_t+\beta_t-e_t.
$$

**Ordered maps.** Let $F_0,F_1$ be nondecreasing self-maps of a chain
with n elements. Assume $\min(q,s)>n+1$. The two maps for $W_{p/q}$
and $W_{r/s}$ move each element in the same direction, including
agreement about equality. In a concatenation of those words, after
$n-1$ complete words the state is fixed by both return maps.
Every schedule above is a segment of such a concatenation.

**Distances.** Take $D\ge1$ integral, $\min(q,s)>D+2$, and set
$$
 R_b(d)=\left\lfloor\frac{2^b d+1}{3}\right\rfloor,\qquad b=1,2.
$$
Suppose finitely many paths $d^{(i)}_t$ take values in $[1,D]$
and follow $d^{(i)}_{t+1}=R_{1+e_t}(d^{(i)}_t)$ over
$(D+2)L$ steps of the same schedule. If real numbers $a_i$ satisfy
$$
             \sum_i a_i d^{(i)}_t=0\qquad\text{at every date},
$$
then $\sum_i a_i=0$. In particular the paths cannot include
$d^{(1)}+d^{(2)}=d^{(3)}$.

## 2. Parsing a schedule with moving increments

Extend the increments arbitrarily within the interval to a two-sided
sequence and use the same rotations backwards for the phases. On every
block of h letters the count j of ones satisfies
$$
             \lfloor hp/q\rfloor\le j\le\lceil hr/s\rceil.       \tag{1}
$$
This follows by summing the increments and using the initial phase
of that block. We prove by induction on $q+s$ that every two-sided
binary word satisfying (1) is a concatenation of the two lower words.

For endpoints 0 and 1 the assertion holds. Otherwise either $r/s\le1/2$
or $p/q\ge1/2$. Indeed a fraction $a/b$ strictly between the endpoints
has $b=s(aq-bp)+q(br-as)\ge q+s$, which excludes $1/2$ in the interior.

If $r/s\le1/2$, the word has no consecutive ones. Pair each one with
the zero preceding it. Read 0 as 0 and 01 as 1. A block of n new
letters with h ones comes from $n+h$ old letters with h ones, begins
at zero and is followed by zero. Appending that zero in the lower
bound of (1) and deleting the first zero in the upper bound gives
$$
 \left\lfloor(n+h+1)p/q\right\rfloor\le h
 \le \left\lceil(n+h-1)r/s\right\rceil.
$$
These are precisely the bounds (1) with length n and endpoints
$p/(q-p),r/(s-r)$. They remain neighbors and the denominator sum
decreases.

For $p/q\ge1/2$ there are no consecutive zeros. Read 01 as 0 and 1 as
1. A block with n letters and h ones comes from $2n-h$ letters with n
ones. Its predecessor and its last symbol are both one. Deleting the
last one in the lower bound and prepending the preceding one in the
upper bound gives
$$
 \left\lfloor(2n-h-1)p/q\right\rfloor\le n-1,\qquad
 n+1\le\left\lceil(2n-h+1)r/s\right\rceil .
$$
Thus the new endpoints are $(2p-q)/p,(2r-s)/r$, again neighbors of
smaller denominator sum.

The two substitutions carry the new lower words back to the old ones.
For clarity, a periodic lower word of slope $a/b\le1/2$ starts each
period with zero, so its parsing is aligned. At n parsed blocks the
count h satisfies
$$
          h=\lfloor(n+h)a/b\rfloor=\lfloor(n+h+1)a/b\rfloor.
$$
Hence $h=\lfloor na/(b-a)\rfloor$. For $a/b\ge1/2$ each period ends
with one, so the second parsing is aligned. Here
$n=\lfloor(2n-h)a/b\rfloor$ and $n-1=\lfloor(2n-h-1)a/b\rfloor$,
giving $h=\lfloor n(2a-b)/a\rfloor$. In both cases the new period
length is the displayed denominator. This proves the parsing claim.

## 3. Fixed points of a rational return map

Let $a/b$ be one of the original endpoints, $\theta=a/b$.
A fixed point of the lower word amounts to values $z_0,\ldots,z_{b-1}$
on the ranks $0,\ldots,b-1$ satisfying
$$
 z_{(j+a)\bmod b}= F_{{\bf1}_{j+a\ge b}}(z_j).                    \tag{2}
$$
Indeed rank zero is the chosen starting point and addition of a
cycles through all ranks. We use the right-continuous step function
$z(u)=z_{\lfloor bu\rfloor}$ on $[0,1)$.

List the interior jumps in the order of their potential locations
$$
        \{\theta\},\{2\theta\},\ldots,\{(b-1)\theta\}.
$$
For each term except the last, the adjacent ranks on its two sides
use the same map in (2). Their images are the two sides of the next
listed location. Consequently all nonzero jumps have the same sign
and form an initial segment of that list. Since there are n possible
values, there are at most $n-1$ nonzero jumps.

The fixed point persists on passing to the other endpoint $\theta'$.
Move each of the first $n-1$ listed locations to $\{j\theta'\}$ with
the same side values, keeping the value at zero. The relative order
of the points $\{j\theta\}$ for $-1\le j\le n-1$ does not change between
the two slopes. A change would require a fraction of denominator at
most n in the closed interval, which the hypotheses exclude.
Equation (2) is the pointwise relation
$$
 z(\{u+\theta\})=F_{\lfloor u+\theta\rfloor}(z(u)).               \tag{3}
$$
All potential breaks on either side belong to the ordered list just
given. The left side has its breaks one index earlier than those of
z. Their order and side values, including the value at the circle
cut, are preserved. The right side keeps the same map on each piece
because its map change is at $\{-\theta\}$. Thus the transferred
function satisfies (3) at the other slope, including endpoints by
right continuity. At rank zero this proves the common fixed point
assertion in both directions.

## 4. Why the cuts determine the direction

Label the chain $1,\ldots,n$. For any nondecreasing map F use the cut
map on $0,\ldots,n$ given by
$$
            F^*(k)=\#\{j:F(j)\le k\}.
$$
The preimage of an initial segment is an initial segment. It follows
that $(G\circ F)^*=F^*\circ G^*$, and a cut k is fixed exactly when
$$
             F(j)\le k\quad\Longleftrightarrow\quad j\le k.       \tag{4}
$$
For the reverse composition the periodic rank equations have the
form $z_j=F^*_{{\bf1}_{j+a\ge b}}(z_{(j+a)\bmod b})$.
The same jump proof now propagates in reverse, starting at
$\{-\theta\}$ and proceeding through $\{-2\theta\},\ldots$.
There are at most n nonzero jumps. The two sides of the step-function
equation have possible breaks at $\{j\theta\}$ for $-n-1\le j\le0$.
Their order is fixed because $\min(q,s)>n+1$. Thus the return maps
also have the **same fixed cuts**.

Write A and B for the two return maps. Suppose $A(d)>d>B(d)$.
Let x be the first A-fixed point above d, which exists by iterating
A from d. Choose the last $d\le k<x$ with $B(k)<k$.
Then $B(k+1)\ge k+1$ since $B(x)=x$. Monotonicity gives (4)
for B at k.
On $[d,x)$ one has $A(j)>j$ since the first nonpositive difference
would have to be zero. In particular $A(k)>k$, contradicting (4)
for A. Exchanging A and B proves agreement of directions.

If both maps send d upward to begin with, any chosen first image
is sent by the same map weakly upward by monotonicity. Agreement
of directions gives this for both next choices. The downward case
is identical. Thus at most $n-1$ proper moves occur before reaching
a common fixed point.

## 5. Integer distances and the discrepancy at the cut

Adjoin one absorbing overflow state $D+1$ to $1,\ldots,D$, and clip
each $R_b$ there on overflow. Both maps are nondecreasing since
$R_1(1)=R_2(1)=1$. Our paths never enter overflow. Discard an initial
partial word of length less than L and run D complete words. After
this each distance is fixed by the return maps. There remains time for
another complete word. Let $\theta=a/b$ be its slope.

On this last word, each path gives a rank profile as in (2), now with
$F_0=R_1,F_1=R_2$ and with every value at most D. We prove
$$
                           2z_{b-1}-z_0=1.                        \tag{5}
$$
If $2z_{b-1}\le z_0$, the jump at $\{\theta\}$ is nonnegative
because $R_2(z_{b-1})=R_1(2z_{b-1})\le R_1(z_0)$.
All jumps are then nonnegative, so $z_0\le z_{b-1}$, impossible.
By the jump bound and $b>D+2$, the last possible jump at
$\{-\theta\}$ is zero. Its common value v gives
$z_{b-1}=R_1(v)$ and $z_0=R_2(v)$. For $v\bmod3=0,1,2$ the
difference $2R_1(v)-R_2(v)$ is respectively $0,1,-1$.
Only one is positive.

The assumed linear relation holds at every rank of the last word.
Take twice its value at rank $b-1$ minus its value at rank zero.
Equation (5) gives the theorem. Taking a single fixed point of each
return map would also show that its ordinary distance value at
rank zero is odd.

## 6. Choosing the neighbors

For irrational $0<\alpha<1$ put
$$
 K=D+2,\qquad \delta_K=\min_{1\le m\le K}\|m\alpha\|_{\mathbb R/\mathbb Z}.
$$
Start with $0/1,1/1$ and insert the mediant, retaining the neighbors
bracketing $\alpha$, until both denominators exceed K.
At each insertion the determinant remains one. As long as one
denominator $m\le K$, the other n satisfies
$\delta_K\le\|m\alpha\|<1/n$. Since the denominator sum increases,
this also proves termination and gives
$$
               L\le K+1/\delta_K,\qquad
               N(D)=(D+2)L.                                     \tag{6}
$$

For the actual logarithmic correction we need a uniform result on
a whole interval $J=[\alpha,\alpha+\eta]$. Assume
$$
        \eta\le\frac{\delta_{2K}}{4K},\qquad
        L_*=\left\lceil K+\frac{3}{\delta_{2K}}\right\rceil.      \tag{7}
$$
Then the distances result holds for arbitrary increments in J with
$N_*=(D+2)L_*$. Here is the detail needed when a mediant is inside J.
Every $\beta\in J$ satisfies $\|m\beta\|\ge\delta_{2K}/2$ for
$1\le m\le2K$, so J contains no fraction of such denominator.
Keep the same mediant search until both denominators exceed K or
the next mediant would lie in J. The first case was proved above.

In the other case the current endpoints are $a/m,b/n$, put in
either order, with $m\le K<n$, since the next mediant has
denominator $m+n>2K$. Also $n<1/\delta_K$. Parse the two-sided
word using §2. Group each copy of $W_{b/n}$ with the consecutive
copies of $W_{a/m}$ immediately before it if $a/m$ is lower,
or immediately after it if $a/m$ is upper.

There is a uniform bound on such runs. For j consecutive copies
of $W_{a/m}$, if $a/m$ is lower, take a prefix of length
$(j-1)m<k\le jm$ with $ka\equiv-1\bmod m$. Its count is
$\lfloor ka/m\rfloor$. Use (1) with the lower endpoint of J
to obtain
$$
       k\alpha<\lfloor ka/m\rfloor+1=ka/m+1/m.
$$
If $a/m$ is upper, take a suffix of length k in the same range
with $ka\equiv1\bmod m$. Its count is $\lceil ka/m\rceil$ and
the upper endpoint of J gives
$k(\alpha+\eta)>\lceil ka/m\rceil-1=ka/m-1/m$.
Both arguments also hold when $m=1$. Thus $k<2/\delta_{2K}$,
and the grouped length $jm+n$ is at most $L_*$. In particular
the grouping covers the whole two-sided word.

The resulting groups are exactly the lower words
$W_{(ja+b)/(jm+n)}$. Indeed for any two neighbors $p/q<r/s$,
the lower word of the mediant is their concatenation in that
order. For $0\le i\le q$, multiplying the mediant by i increases
$ip/q$ by $i/(q(q+s))<1/q$. For $0\le i\le s$, multiplying by
$q+i$ increases $p+ir/s$ by $(s-i)/(s(q+s))<1/s$.
Thus the floors agree, proving concatenation. Successive mediants
with $a/m$ prove the claim about groups.

Each grouped slope has denominator above K and lies in the original
neighbor interval with $a/m$ removed. Between any two such slopes
there is no fraction of denominator at most K. This is the precise
condition used in §§3–4. Hence all their return maps have common
fixed points and fixed cuts and move each element in the same
direction. The proof of §5 works with these groups and $L_*$,
including on reversal of the schedule since (1) concerns counts.

## 7. Application to three ordinary trajectories

For any such Farey neighbors bracketing
$$
   [\alpha,\alpha+\eta],\qquad
   \alpha=\log_2 3-1,\qquad \eta=\log_2(1+1/(3S)),
                                                                    \tag{8}
$$
with $\min(q,s)>D+2$ the following holds. Take three odd positive
trajectories $2^{a_i}x_{i+1}=3x_i+1$, with every odd state in
$[S,4S)$ and lift each state to $Y_i=c_ix_i$ in $[2S,4S)$,
$c_i\in\{1,2\}$. Suppose $4S>5D+1$ and the three initial
labels are distinct. Then within $(D+2)L$ transitions either
some state leaves its allowed interval or the diameter of the three
labels exceeds D.

Indeed $2^{b_i}Y_{i+1}=3Y_i+c_i$ with
$b_i=a_i+\log_2 c_i-\log_2 c_{i+1}\in\{1,2\}$ by the ranges.
Two different windings at one date would force an absolute difference
of numerators at least $2(2S-D)$, whereas this difference is at most
$3D+1$. The common winding preserves strict order. The phase
$u_i=\log_2(Y_i/(2S))$ on any one arm gives $e_i=b_i-1$
by the schedule in §1 with the actual increment
$\alpha+\log_2(1+1/(3x_i))$. Reading the schedule in reverse still
gives (1) on every block. Use a two-sided extension of the original
then reverse it. The parsing proof applies unchanged.
On a backward edge the difference d of two labels becomes
$R_{b_i}(d)$ because the two tags differ by at most one.
The largest distance is the sum of the two adjacent ones, which
§5 excludes.

**Growing diameters.** The conclusion also holds with $N_*$
from (7) whenever the actual $\eta$ satisfies that inequality.
In particular it suffices to have
$$
         4S>5D+1,\qquad S\ge \frac{4K}{3\log(2)\,\delta_{2K}}.    \tag{9}
$$
For any $\tau\ge1$ and $c>0$ with $\|m\alpha\|\ge c m^{-\tau}$
for all positive m, both the required S and the horizon are
$O_{c,\tau}((D+2)^{1+\tau})$. Existence of some such exponent is
the usual lower bound for a nonzero linear form in $\log 2,\log 3$,
for example [Beukers, Theorem 5.2.3](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf) as in
[PR 229, Order](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
No recently announced numerical irrationality exponent is required.
In particular, on a segment of M steps at height at least S, three
distinct tracks with fourfold spread must attain a label diameter
at least a constant times $\min(M,S)^{1/(1+\tau)}$ when this
minimum is sufficiently large.

**Scope.** The theorem concerns simultaneous closeness through
an interval of dates. It does not imply the same bound from an
initial diameter alone. A single orbit need not supply three such
tracks. No conclusion about all cycles or divergence follows here.

## Reproduction

From this directory use Lean 4.36.0 and Python 3.10 or later.

```sh
lean -DwarningAsError=true Cuts.lean
python3 -X utf8 -B check_return.py
```

The standalone finite tests check 8,516 parsing cases, 80 grouped
words, 1,641 rounded fixed profiles and 203,400 ordered map comparisons.
They also run with `python3 -O`. These are corroborating tests.
The general statements outside the scope of `Cuts.lean` rely on
the written proofs above.
