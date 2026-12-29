# The two endpoint alphabets at the full closing denominator

**Explore · PROPOSED, elementary.** Write one step of the ordinary
positive odd map as $2^{g_i}x_{i+1}=3x_i+1$, with $x_i,x_{i+1}$
odd and $g_i\ge1$. We obtain a smaller periodic list of odd
integers with the **same** exponents as any nontrivial cycle,
but three possible additive terms. The size bound uses the
additive semigroup at the full closing denominator. No
restriction to a strip, lower bound on period, primality of a
divisor or irrationality estimate is used.

## 1. Consequence for an actual cycle

Suppose $(x_i)$ is a positive ordinary cycle other than $1$.
Use any period $k$ on its odd clock, indexing modulo $k$.
There is a periodic list $v_i$ of **positive odd integers**
satisfying
$$
 \boxed{\qquad 3v_i\le x_i,\qquad
               2^{g_i}v_{i+1}-3v_i\ \in\ \{-1,1,3\}.\qquad}      \tag{1}
$$
In fact one can take the componentwise least positive odd
periodic solution of this three-choice equation. To construct
it, start the following simultaneous iteration at $v_i=1$
for all $i$:
$$
     v_i^{\rm new}
       =\text{largest odd integer at most }
                       (2^{g_i}v_{i+1}+1)/3 .                     \tag{2}
$$
The iteration is nondecreasing and must stabilize. We give
additional consequences in §§4–5.

Here the $v_i$ need not form an ordinary cycle. In particular
they may be divisible by three or equal to one, and the list
can have a smaller period. If every $g_i\in\{1,2\}$ then
$v_i=1$ works for *any* such list of exponents. For general
exponents the existence of the original cycle, without
the size assertion, would itself supply a solution $v=x$.
The point of (1) is the much smaller simultaneous bound.

## 2. A numerical semigroup attached to any positive word

First prescribe arbitrary positive exponents $g_i$ of period $k$
with $A>B$, where
$$
  n=\sum_{i=0}^{k-1}g_i,\quad A=2^n,\quad B=3^k,\quad D=A-B .
$$
For a cut $i$ write
$$
 P_j=\sum_{0\le l<j}g_{i+l},\quad
 L_j=2^{P_j}3^{k-1-j}\quad(0\le j<k),\qquad
 X_i=\frac{\sum_{j=0}^{k-1} L_j}{D}.                              \tag{3}
$$
The $L_j$ depend on the cut. Their sum is the numerator
in [Closing](../cycle-count-dec29/Closing.md) for the shortcut
word with ones exactly at the $P_j$.
The $X_i$ are the unique cyclic rational solution of
$2^{g_i}X_{i+1}=3X_i+1$, by unrolling one lap. Thus at a
closing integer cut $X_i=x_i$. Conversely $D$ is coprime
to six, so integrality at one cut gives it at all cuts
by the recurrence and (3), with odd states prime to three.

Let $S_i$ be the set of nonnegative integer combinations
of $L_0,\ldots,L_{k-1}$, including zero. This numerical
semigroup contains $B=3L_0$ and $A=2^{g_{i+k-1}}L_{k-1}$.
Its least representatives in the residue classes modulo
$A$ and modulo $B$ are respectively
$$
 \begin{aligned}
  \mathcal R_i&=\{\sum e_jL_j:\ 0\le e_j<2^{g_{i+j}}\},\\
  \mathcal T_i&=\{\sum e_jL_j:\ 0\le e_j<3\}.
 \end{aligned}                                                     \tag{4}
$$
Such a set of least representatives is known as an Apéry set.
All digits are integers. For $\mathcal R_i$ reduce digits from
left to right by $2^{g_{i+j}}L_j=3L_{j+1}$, ending with copies
of $A$. Distinct digit strings give distinct residues modulo
$A$, as is seen successively at the first differing digit by
its binary valuation. Similarly reduce right to left for
$\mathcal T_i$, ending with copies of $B$, and use ternary
valuation. Hence each element of $S_i$ has a unique expression
as an element of $\mathcal R_i$ plus a nonnegative multiple
of $A$, and likewise with $\mathcal T_i$ and $B$.
This also proves cofiniteness.

Two consequences clarify the role of the denominator.

* The largest gap of $S_i$ is
  $G_i=2\sum_j L_j-B$. Use $-1$ for the largest gap of the
  whole nonnegative semigroup. In fact for any integer $z$,
  exactly one of $z,G_i-z$ belongs to $S_i$. Express $z=t+lB$
  with $t\in\mathcal T_i$ and $l\in\mathbb Z$.
  Then $2\sum L_j-t$ is the representative with complementary
  trits and the quotient changes to $-1-l$.
* Every class modulo $D$ occurs exactly once more in
  $\mathcal R_i$ than in $\mathcal T_i$. Indeed, with $R,T$
  denoting the sums of $z^h$ over the two sets, the two
  decompositions of $S_i$ give
  $R(z)(1-z^B)=T(z)(1-z^A)$. Modulo $z^D-1$ the coefficients
  of $R-T$ are therefore invariant under shifting by $B$.
  Since $\gcd(B,D)=1$ they are constant, and at $z=1$ the
  total difference is $D$.

Consider the quotient semigroup
$$
              H_i=\{m\ge0:\ mD\in S_i\},
$$
and the lists $R_i=\mathcal R_i/D\cap\mathbb Z$,
$T_i=\mathcal T_i/D\cap\mathbb Z$ in increasing order.
All three objects involve the full denominator.

## 3. Interlacing and an exact description of the gaps

Use the two *integer maps*
$$
            f_i(m)=\lceil 3m/2^{g_i}\rceil,\qquad
            b_i(n)=\lfloor 2^{g_i}n/3\rfloor .
$$
In a lap $f_i$ takes $m$ at cut $i$ to a value at $i+1$,
while $b_i$ goes from $i+1$ back to $i$. Let $F_i$ and
$B_i$ be their respective full compositions beginning
and ending at $i$. They are nondecreasing and
$$
         F_i(m)\le n \quad\Longleftrightarrow\quad m\le B_i(n),  \tag{5}
$$
by the same property at each individual edge.

For every nonnegative integer $m$,
$$
 \begin{aligned}
        m\in H_i
          &\ \Longleftrightarrow\ F_i(m)\le m
           \ \Longleftrightarrow\ B_i(m)\ge m,\\
        m\in R_i&\ \Longleftrightarrow\ F_i(m)=m,\\
        m\in T_i&\ \Longleftrightarrow\ B_i(m)=m.                 \tag{6}
 \end{aligned}
$$
Indeed run $f$ forward for one lap from $m$. Its digits
$e_j=2^{g_{i+j}}m_{j+1}-3m_j$ lie in the first ranges of (4).
Thus
$$
 mD=\sum_j e_j L_j + A(m-F_i(m)).
$$
Use minimality and uniqueness in (4). Similarly the backward
$b$ path from $m$ has digits in the second ranges of (4), with
$$
 mD=\sum_j e_j L_j + B(B_i(m)-m).
$$

Each $f_i$ takes the list $R_i$ strictly increasingly onto
$R_{i+1}$, and $b_i$ takes $T_{i+1}$ strictly increasingly
onto $T_i$. Indeed the cyclic fixed paths rotate to give
bijections, and each map is nondecreasing. Therefore with
$t$ independent of $i$ the two lists have the form
$$
 R_i=(r_0,\ldots,r_t),\qquad
 T_i=(s_0,\ldots,s_{t-1}),\qquad r_j\le s_j<r_{j+1}.              \tag{7}
$$
More precisely, as sets of integers,
$$
           H_i=\bigcup_{j<t}[r_j,s_j]\ \cup\ [r_t,\infty).        \tag{8}
$$
To prove this, on $[r_j,r_{j+1})$ the condition $F_i(m)\le m$
holds on an initial interval starting at $r_j$.
Indeed $F_i(m)-m$ can decrease by at most one per increment
of $m$, and there is no interior zero. After $r_t$ it is
strictly negative, since $F_i(m)=(B/A)m+O(1)$ with the word
fixed. By (5) a fixed point of $B_i$ is exactly an $m$ with
$F_i(m)\le m<F_i(m+1)$. This selects the last element of
each of the indicated finite intervals, proving (7)–(8).
The formulas also apply to consecutive points of $R_i$.

## 4. A constraint from addition across the center

Now suppose $X_i=x_i$ is an actual ordinary cycle other
than $1$, so $x_i\ge3$ throughout. Fix a cut with $x=x_i$.
Complementing the digits in (4) gives the two reflections
$$
               R_i=2x+1-R_i,\qquad T_i=2x-T_i .                 \tag{9}
$$
Here $\sum(2^{g_{i+j}}-1)L_j=2\sum L_j+D$ by telescoping.
Even more precisely
$$
 \begin{aligned}
 m,2x+1-m\in H_i &\ \Longleftrightarrow\ m\in R_i,\\
 m,2x-m\in H_i &\ \Longleftrightarrow\ m\in T_i.                 \tag{10}
 \end{aligned}
$$
For example $(2x-m)D=G_i-(mD-B)$, so membership of both
is equivalent to $mD\in S_i$ and $mD-B\notin S_i$ by §2.
This is the trit condition in (4). For the first line use
$(2x+1-m)D=G_i-(mD-A)$. In each pair of reflected integers
at least one belongs to $H_i$, by the same argument.
Consequently $t$ is odd and the number of nonnegative gaps
of $H_i$ is exactly $x-(t-1)/2$.
Indeed all integers above $2x$ belong, and among the
$2x+1$ integers from zero to $2x$, summing membership at both
ends of the second reflection gives $2x+1+t$.

There are at least six distinct elements in $R_i$:
$$
       0,\quad u=(x+1)/2,\quad x,\quad x+1,\quad
                             (3x+1)/2,\quad 2x+1.                \tag{11}
$$
For $u$ observe that $u_j=(x_j+1)/2$ follows the forward
ceiling maps since $2^{g_j}u_{j+1}-3u_j=2^{g_j-1}-1$.
For $x$ the digit is always one in both alphabets.
Use (9) for the rest. In particular $t\ge5$.

Let $s=s_i^*$ be the first element of $T_i$ at least $u$.
Such an element exists since $x\in T_i$. By (7)–(8) we have
$[u,s]\subset H_i$ with no further $R_i$ element after $u$
in that interval. Also $s<x$ since $x\in R_i$.
The rank of this $s$ in $T_i$ is common to all cuts since
the rank of $u$ in $R_i$ is common. In particular
$b_i(s_{i+1}^*)=s_i^*$.

The nontrivial estimate is
$$
                              3s\le 2x .                        \tag{12}
$$
For $s=u$ this follows from $x\ge3$. Otherwise (10) implies
that all integers from $2x-s+1$ through $2x-u$ are gaps
of $H_i$. Yet by addition in $H_i$, all integers from
$2u=x+1$ through $2s$ belong to it. Since $x+1\le2x-s+1$,
we must have $2s\le2x-s$.

Set $v_i=2s_i^*-x_i$. These odd integers are positive,
and (12) gives $v_i\le x_i/3$. Since the $s_i^*$ follow
the backward floors, subtracting the equations gives
$$
       2^{g_i}v_{i+1}-3v_i = 2 e_i-1,\quad e_i\in\{0,1,2\}.
$$
This proves (1). For any odd positive $v_{i+1}$ there is
exactly one odd $v_i$ giving these three possible errors,
namely (2). In particular simultaneous iteration from one
is nondecreasing and bounded by the constructed profile,
and so reaches the least positive odd profile.
It reaches precisely the profile just constructed: any such
list $v$ makes $(x+v)/2$ a periodic backward floor path
at least $u$, so every coordinate belongs to the list
$T_i$ at or above its indicated first element.


## 5. A descent test for a long interval

The signed auxiliary solution imposes a second test with no
backward rounding. Centering the forward ceiling maps at
$u_j=(x_j+1)/2$ gives
$$
 f_j(u_j+d)=u_{j+1}+N_j(d),\qquad
                 N_j(d)=\left\lfloor\frac{3d}{2^{g_j}}+
                                                    \frac12\right\rfloor .
$$
The tie rounds upward. At every cut $i$, for every integer
$1\le d\le (v_i-1)/2$ the composition of the $N_j$ around
one lap beginning at $i$ yields **strictly less** than $d$.
This follows from (6)–(8), since $u_i+d$ belongs to $H_i$
but not to $R_i$.

In particular running the $f_j$ forward from $s_i^*$
reaches the profile $u_j$ within $k(v_i-1)/2$ steps. Along
the way the value $y_j$ at each cut lies in $[u_j,s_j^*]$,
since $f_j(s_j^*)\le s_{j+1}^*$ by adjunction. Writing
$E_j=2^{g_j}y_{j+1}-3y_j$ and $w_j=y_j/x_j$, we have
$$
            \frac12<w_j\le\frac23,\qquad
            w_{j+1}-w_j=\frac{E_j-w_j}{3x_j+1}.                  \tag{13}
$$
Run until the first return to **cut $i$** with value $u_i$,
allowing zero laps. The decrease of $w$ is
$(v_i-1)/(2x_i)$. A negative step requires $E_j=0$,
and decreases the ratio by at most $2/(9M)$ where
$M=\min x_j$. Thus at least
$$
                         \frac{9M(v_i-1)}{4x_i}
$$
steps have zero digit. In particular if the auxiliary odd
profile takes a fixed fraction of $x_i$ at one cut then
there is a history of length at least a fixed fraction of $M$
with these synchronized exponents and the charge restriction
(13). This auxiliary history uses the **ceiling** maps. Its
integer entries can repeat at different cuts with different
subsequent exponents.

**Boundary.** We have not shown that the smaller profile or the
descent test is incompatible with the required exponent words.
Treating the profile as an ordinary cycle, or counting a long
auxiliary history as if all its integer entries were distinct,
would not justify that step.

[check_semigroup.py](check_semigroup.py) checks the Apéry and
quotient formulas for a finite list of positive words, including
many without integer closure. It does not test the hypothetical
nontrivial ordinary cycle.
