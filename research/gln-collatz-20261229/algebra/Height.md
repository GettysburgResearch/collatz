# A height readout with a sharp finite-state approximation rate

**Explore · PROPOSED, self-contained.** Let $T(2a)=a$,
$T(2a+1)=3a+2$ on positive integers. Motivated by
[compact digit machines](../independent/CompactMachines.md), we
give a computable real readout positive exactly on the basin of 1.
It has a uniform finite-state approximation with a matching lower
bound on the number of states. This uses ordinary real errors.
No claim of a compactoid representation over a p-adic field is
made.

## 1. Height and readout

Write $\mathcal D=\mathbb Z[1/2]_{>0}$. For $x=2^e m\in\mathcal D$,
where m is odd, set
$$
       P(x)=3x+2^e,\qquad
       F(x)=\lim_{j\to\infty}4^{-j}P^j(x),\qquad
       A(n)=2^{-\ell(n)} F(n).
$$
Here $\ell(n)$ is the ordinary binary length of a positive integer.
P is the dyadic odd-step lift used e.g. in [PR 232][p]. Exponents
of two rise strictly under P, and the new odd part is the next
odd Collatz state. At a power of two P multiplies by four.
Otherwise
$$
          \frac{P(x)}{4x}=\frac34+\frac1{4m}\le\frac56.
$$
It follows that $0\le F(x)\le x$, $F(2^a x)=2^aF(x)$ for integral
a, $F(Px)=4F(x)$ and
$$
         0\le 4^{-j}P^j(x)-F(x)\le (5/6)^j x .
$$
In particular $F(x)>0$ exactly when the odd part of x reaches 1.
When positive, F is an integral power of two, with negative
exponents allowed. The indicator question is exactly whether
$A(n)>0$ for every positive integer n.

## 2. Exact order of the state count

Use deterministic finite-state machines reading canonical ordinary
binary expansions **least significant bit first**, with one real
output per final state. The transition and output tables may depend
on $\epsilon$. Let $M(\epsilon)$ be the least number of states
giving absolute error $\le\epsilon$ for $A(n)$ at every n. Then
as $\epsilon\downarrow0$,
$$
          \boxed{\quad M(\epsilon)\asymp
           \epsilon^{-\log 3/\log(4/3)} .\quad}                 \tag{1}
$$

### Construction

For an initial t bits of value c use the state
$(q,b)=(Q_t(c),T^t c)$, where $Q_t$ counts odd departures
and $T(0)=0$. A new bit e has update
$$
 d=b+3^q e,\qquad (q,b)\longmapsto(q+(d\bmod2),T(d)).
$$
This follows by carrying the remaining unread integer through
the t steps. Induction gives $0\le b<3^q$. For a finished word of
length t representing n,
$$
          P^q n=2^t b,\qquad A(n)=4^{-q}F(b)\le(3/4)^q .
$$
The first identity follows by induction on the shortcut steps,
using commutation of P with doubling. Thus with
$r=\lceil\log_{4/3}(1/\epsilon)\rceil$ all states of grade
$q\ge r$ may be replaced by one absorbing zero-output state.
For $q<r$, use the finite approximation of §1 for F through
$\lceil\log_{6/5}(1/\epsilon)\rceil$ odd steps. For $b=0$ assign
zero. This constructs an effective table with at most
$1+\sum_{0\le q<r}3^q$ states.

### Necessary distinctions

Fix $q\ge1$. All states $(q,b)$, $0<b<3^q$, $3\nmid b$, occur on
prefixes. Starting with q ones gives $b=3^q-1$, and appending
the bit making d even multiplies the residue b by $1/2$ modulo
$3^q$ without changing q. This rotation is transitive, by
$v_3(4^{3^j}-1)=j+1$, obtained by cubing successively.

Take two such states, $b<b'$, and put $d=b'-b$. Choose L
arbitrarily large with
$$
           2^L\equiv 3b+1\pmod{3^{q+1}},\qquad
           2^L>128\cdot3^{q+1}.
$$
The same order calculation allows this, and L is even. Complete
both prefixes by the canonical bits of the positive integer
$u=((2^L-1)/3-b)/3^q$, of length h. On completing a prefix of
length t and value c one has
$$
       A(2^tu+c)=4^{-q}2^{-h} F(3^qu+b).
$$
For the smaller state the argument of F is $w=(2^L-1)/3$, odd
with $P(w)=2^L$, so $F(w)=2^{L-2}$. For the larger one put
$z=2^{-L}P(w+d)$. Because $3(w+d)=2^L+3d-1$,
the power of two dividing $w+d$ is at most $3d-1$. Hence
$0<z-1\le 2(3d-1)2^{-L}<4^{-3}$. For any positive dyadic
$0<v<1$ the power of two in $3^j+v$ is at most v. Therefore
$0<P^j z-3^j\le4^j(z-1)$ through $j=3$. This gives
$$
        F(z)\le 4^{-3}(27+1)<1/2,\qquad F(w+d)<2^{L-3}.
$$
The outputs must distinguish the prefixes whenever
$2\epsilon\le(3/16)(3/4)^q$, since $2^h\le2u<2^{L+1}/3^{q+1}$
gives
$$
  4^{-q}2^{-h}(F(w)-F(w+d))>(3/16)(3/4)^q.
$$
The lengths t of the two prefixes may differ. The continuation
is the same, as required for a state distinction. Taking the
largest such q gives at least $2\cdot3^{q-1}$ states, proving (1).
There was no assumption about the existence of a second component.

## 3. The complete one-sided limits of level sets

There is also a real-variable way to see the distinction. For
every $x>0$,
$$
 \begin{split}
 \limsup_{y\downarrow x,\ y\in\mathcal D} F(y)&=0,\\
 \limsup_{y\uparrow x,\ y\in\mathcal D} F(y)&=
 \begin{cases}
       4^{-k} F(3^k x)& x\in\mathbb Z[1/6]\setminus\mathcal D,
                  \quad k=\min\{j:3^j x\in\mathcal D\},\\
       0&\text{otherwise}.
 \end{cases}
 \end{split}                                                       \tag{2}
$$
Approaches are strict. To prove the upper bounds, suppose a sequence
of distinct y approaching x has $F(y)\ge\eta>0$. By §1 the first
date r with $P^r y$ a power of two is bounded. Pass to a
subsequence with r and $P^r y=2^a$ fixed, using $F(y)\ge\eta$
and bounded y. Then
$$
             2^a=3^r y+\sum_{j<r}3^{r-1-j}2^{e_j(y)},\qquad
                     e_j(y)=v_2(P^j y).
$$
The integer exponents are bounded above and strictly increasing
in j. On a subsequence they each stabilize or tend to
$-\infty$. Those tending to $-\infty$ form an initial list of
some length $k\ge1$, since the y are distinct. Thus $y<x$ and
$P^k y=3^k x$ along the subsequence, by comparing with the limiting
equation. The image under P has odd part prime to three, so k
is the least exponent clearing the trits and x cannot be dyadic.
Also $F(y)=4^{-k}F(3^k x)$.

Conversely for $w=3^k x$ as in (2), pull w back through k
applications of P. At each step use $(w-2^{-b})/3$ with b
arbitrarily large and $2^{-b}\equiv w\bmod3$ but
$2^{-b}\not\equiv w\bmod9$, so the preimage is positive
dyadic of valuation $-b$ with odd part prime to three.
Existence follows from the order of two modulo nine. Sending
all b to infinity gives y approaching x from below with the
stated height.

For example exact positivity on the positive integers prime to
three would follow from strict positivity of all the left
limits superior at their thirds. Equation (2) leaves that
positivity open. It also shows why an isolated zero at a
dyadic point cannot be excluded using a positive lower bound
on neighboring heights. In fact even the readouts of the
convergent odd family $(2^{2j}-1)/3$ stay bounded below while
on the neighboring family $(2^{2j}-1)/3+1$ they tend to zero.
The automata approximate a real value with no fixed separation
between zero and small positive readouts. For instance iterated
positive odd preimages of 1 with successively larger valuations
can be chosen distinct from 1 at every step by the same trit
argument, giving convergent inputs with $A(n)\le(5/6)^j$
at depth j.

[p]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/boundary/FINITE_LABELS.md
