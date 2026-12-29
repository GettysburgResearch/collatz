# Synchronous affine meetings at every admissible dyadic offset

**Explore · PROPOSED.** The result is existential over launch
cylinders, even when the offset and relative clocks are fixed
in advance. It uses only integer arithmetic. A consequence in
[Singular][sing] is singularity of the fair joint real and
ternary offset law. This does **not** provide a meeting on every
launch or a descent for an arbitrary positive integer.

The existence in (1) also follows from the stronger almost sure
fair-tape coalescence estimate [PR 250, Ties (1)][ties]. Apply
the first $d$ shortcuts to the longer arm, then use the chart
comparison there, conditioning the common input to be odd. The
construction below is deterministic and gives a linear upper
bound in the bit length and clock separation in §5.

## 1. Statement

Let $T(2v)=v,\ T(2v+1)=3v+2$, and let $Q_m(x)$ count odd
departures in the first $m$ shortcuts. Take integers $d\ge0,c$
such that $c$ is odd for $d>0$ and even for $d=0$.
There exist $u,n\ge0$ and a residue class of odd $x$ modulo
$2^{u+1}$ such that on this class
$$
 \boxed{\quad
 T^{u+d}(2^d x+c)=T^u(x),\qquad
 Q_{u+d}(2^d x+c)=Q_u(x)=n .
 \quad}                                                         \tag{1}
$$
Both trajectories start and end odd. The statement applies to all
sufficiently large members as positive integers, and to every
member as a signed integer. The parity condition on $c$ is
necessary for both starts to be odd. In particular **every**
even displacement occurs with equal total and odd clocks.

For $g\ge1$ put $f_g(z)=(3z+1)/2^g$. For a word $w$ of such
letters write $f_w$ for composition, first letter outermost,
and $|w|$ for the number of letters. The stronger formal statement
we prove is
$$
  \boxed{
   \exists\,P,Q,\ |P|=|Q|,\qquad f_P^{-1}f_Q(z)=2^d z+c .
  }                                                              \tag{2}
$$
Here the functions are rational affine maps. Their slopes show
the totals of the gaps of $P,Q$ are $u+d,u$ for some $u$.

To pass to (1), write $n=|Q|$ and
$f_Q(x)=(3^n x+K_Q)/2^u$. There is exactly one class of $x$
modulo $2^{u+1}$ giving an odd integer output. For nonempty
$Q$, $K_Q$ is odd by the composition formula, so $x$ is odd.
Whenever a word has an integer input and odd integer output, its
reversed gaps are precisely the forward valuations at that input.
Indeed invert the first outer letter on the odd output $y$.
Its numerator $2^g y-1$ is divisible by three since the remaining
intermediate value is dyadic. The quotient is odd, and iteration
recovers the exact valuations. Apply this to both $Q$ and $P$,
using (2) and integrality of $2^d x+c$. The empty-word case
can be used for $(d,c)=(0,0)$.

## 2. Backward choice of the next exponent

Call a pair $(d,c)$ realizable if (2) holds. Given $(e,b)$
realizable, append letters $g,h$ to the two words. The new map is
$$
  f_g^{-1}(2^e f_h(z)+b)
    =2^d z+\frac{2^d-1+2^g b}{3},\qquad d=g+e-h .
$$
Thus to realize $(d,c)$, form
$$
   U=3c+1-2^d.
$$
If $U=0$, use $(e,b)=(0,0)$ and $g=d+1,\ h=1$.
Otherwise let $r=v_2(U)\ge1$, $b=U/2^r$, which is signed odd.
We have the rule
$$
 \boxed{\quad
    (e,b)\ \text{realizable for any one } e\ge\max(1,d-r+1)
          \quad\Longrightarrow\quad (d,c)\ \text{realizable}.
 \quad}                                                         \tag{3}
$$
Indeed use $g=r,\ h=r+e-d$. In particular at $d=1$ the next
exponent can be **any positive integer**.

The starting pairs $(1,1),(1,-1)$ have respective word pairs
$$
            ((3,1),(1,2)),\qquad ((1,4),(3,1)).
$$
These follow by direct composition. The second can also be obtained
by reversing the two words for $(2,1)$ and appending $4,1$.

## 3. All odd offsets at exponent one

Use strong induction on $|c|$ at $d=1$, with base $|c|=1$.
Now $|c|\ge3$ and $U=3c-1$. If $r\ge2$ then
$|b|\le(3|c|+1)/4<|c|$ and we take $e=1$ in (3).
It remains to treat $r=1$, so $b=(3c-1)/2$.

At the next pair $(e,b)$ write $m=v_2(3b+1)\ge1$.
In every case below, if a newly formed $U$ vanishes we are
already done by §2.

* If $m\ge2$, choose $e=m$. Then
  $r'=v_2(3b+1-2^m)\ge m+1$ and we may return to exponent one.
  The new offset has absolute value at most
  $$
       3|b|/8+1/2\le (9|c|+3)/16+1/2<|c|.
  $$
* If $3b+1\equiv2\bmod8$, choose $e=1$. Then $r'\ge3$,
  so the new offset is bounded in absolute value by
  $(3|b|+1)/8\le(9|c|+5)/16<|c|$ and we can take exponent one.
* If $3b+1\equiv6\bmod8$, choose $e=2$. Then $r'=1$ and
  $b'=(3b-3)/2\equiv1\bmod4$. The next exponent must be at
  least two. Choose $m'=v_2(3b'+1)\ge2$, so that the following
  valuation is at least $m'+1$. We can now return to exponent one
  with absolute offset bounded by
  $$
       3|b'|/8+1/2\le(27|c|+43)/32<|c|
                               \qquad(|c|\ge9).
  $$
  Here $b\equiv7\bmod8$ implies $c\equiv5\bmod16$.
  The only smaller case in this branch is $c=5$, giving
  $b=7,\ b'=9,\ m'=2$ and new offset $3$.

This reaches the induction hypothesis in at most three applications
of (3). For $d=0$ and nonzero even $c$, (3) with $e=1$ now settles
the claim as well.

## 4. Larger exponents

Proceed by induction on $d\ge2$. If $r\ge2$, take $e=d-1$.
While $r=1$, we may keep $e=d$. The new signed odd offset is
$$
             b=(3c+1-2^d)/2,\qquad
             b-(2^d-1)=\tfrac32(c-(2^d-1)).
$$
Thus unless $c=2^d-1$, every such step lowers the finite
two-adic valuation of the difference by one, so this procedure
must terminate at $r\ge2$ or $U=0$.

At the exceptional offset $c=2^d-1$, use $e=d+1$ in (3).
The new offset is still $c$, with difference $-2^d$ from
$2^{d+1}-1$. Keeping the exponent $d+1$ for $d-1$ further
steps at $r=1$ gives offset
$$
               2^{d+1}-1-2\cdot3^{d-1}.
$$
Indeed $r=1$ whenever the difference from the fixed offset is
divisible by four. At this last state
$$
           U=2(2^{d+1}-1-3^d)<0,\qquad r\ge2.
$$
Take the next exponent to be $d$. Its offset is negative, hence
not exceptional, a case just resolved at exponent $d$.
This proves (2) and therefore (1).

## 5. A linear bound on total clock length

In (1)–(2) we may take
$$
                      u+d=O(1+d+\log(1+|c|)).
$$
First consider $d=1$. Each group in §3 decreases $|c|$, by
a factor at most $29/32$ when $|c|\ge32$. Thus the number of
letters is $O(1+\log(1+|c|))$. Throughout that algorithm any
current pair $(j,a)$ has $2^j\le4|a|$ by the choices of exponents.
At every nonterminal step with new offset $b$ we have
$2^r|b|=|3a+1-2^j|\le8|a|$. Taking binary logs and summing bounds
the total of the appended gaps $r$ on the longer side by three
times the number of steps plus $\log_2|c|-\log_2|a_{\rm end}|$.
The terminal pair costs $O(1)+\log_2|a_{\rm end}|$ by §2.
The case $d=0$ with even offset follows by its one transition
in §3, using $v_2(c)\le\log_2|c|$ when $c\ne0$.

We give a faster alternative to §4 for $d\ge2$, using the chart
from [Ties][ties]. After the first $d$ shortcuts of $2^d x+c$,
the two arms have form
$$
                    X,\quad 3^h X+D
$$
with $X=x$, $1\le h\le d$ the excess of odd counts on the second
arm, and $D=T^d c$, since those $d$ parities were fixed. One
simultaneous step with parities $a,b$ replaces the data by
$$
 X'=T X,\quad h'=h+b-a,\quad D'=(3^b D+b-3^{h'}a)/2.
$$
First take one such step with $X$ odd. Now $0\le h'\le d$, and
the remaining binary digits of $X'$ are free. More precisely
on a prescribed parity the image under $T$ can be assigned
any prescribed number of low bits by lifting the input by
the same number of further bits, because its numerator slope
is odd.

At a positive $h$ we can make the grade drop to $h-1$ in at
most $1+\nu$ steps, where $\nu=v_2(3^h-1)$. If $D$ is odd, take
$X$ odd immediately. Otherwise choose the parity of $X$ so that
$$
       v_2((3^h-1)X+D)=\min\{\nu,v_2(D)\}=l\ge1
$$
using $v_2(0)=+\infty$. This only uses one of the $l$ free
input bits. The arms have equal parities for $l$ steps and
then opposite parities, since their difference loses exactly
one power of two at each agreement. The next low-arm parity
is free, so take it odd and drop the grade. The remaining bits
are again free. We have $\nu=1$ for odd $h$ and
$\nu=2+v_2(h)$ for even $h$, by factoring successive differences
of squares starting at $3^2-1$. Thus the number of simultaneous
steps to reach grade zero is $O(d)$.

At this tie the displacement $D$ has
$\log(1+|D|)=O(1+d+\log(1+|c|))$ by the displayed update,
$h'\le d$, and $|T^d c|+1\le(3/2)^d(|c|+1)$. If $D$ is even
apply the $d=0$ result to the current $X$ chosen odd. If $D$
is odd write $X=2v$, choose $v$ odd, and use the $d=1$ result
on $v$ and $2v+D$. The initial halving of $X$ makes the two
total clocks from the tie equal, and contributes no odd count.
These choices use only free bits. The final common state is odd,
so recording the complete exact odd-return gaps proves (2) as well.

## 6. Scope and bounded checks

The word pairs and their dyadic cylinders depend on $d,c$.
For a given $x$ the selected cylinder may miss $x$ entirely.
In particular taking $d=0,c=-2$ gives infinitely many positive
launches meeting the launch two below, without forcing even one
such meeting for any prescribed undecided start.

Run [check_offsets.py](check_offsets.py) with Python 3.
It constructs pairs by the descent above and checks both the
rational coefficients in (2) and the exact forward valuations
on positive members of the selected classes.

[sing]: Singular.md
[ties]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/adjacent/TIES.md
