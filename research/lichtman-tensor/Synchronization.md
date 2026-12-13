# Synchronizing many ordinary dates from traces of odd powers

**PROPOSED written theorem.** Consider the positive shortcut map
$$
               T(2j)=j,\qquad T(2j+1)=3j+2 .
$$
Use the entire binary trace function
$b_k(x):z\mapsto\operatorname{Tr}_{2^k/2}(z^x)$ from
[Short](../lichtman-traces/Short.md).
We strengthen the [two-date comparison](../lichtman-traces/Contacts.md)
in two directions. Tests can use a fixed **odd power** of each
state. A comparison on arbitrarily many dates, if frequent, also
forces exact agreement of the earlier states and parity word at
the specified times. The arithmetic input is [Systems](Systems.md).

## 1. The statement

Fix an odd positive integer b. Choose the constants $P,C$ from
Systems for three variables and degree b. For $M\ge2$ integral
let d be the least odd integer at least $C\log(3M)$ with binary
logs. Choose $1\le m\le M$ prime to P with probability proportional
to $\varphi(m)$, and put $k=dm$.

Let x be **any** odd positive integer. Choose dates
$$
                  0=t_0<t_1<\cdots<t_l=t,\qquad l\ge1,
$$
such that $x_i=T^{t_i}x$ is odd for $0\le i<l$. The final
state can be even. Take odd positive targets $u_0,\ldots,u_l$
with $u_l\le u_i$ for all i, and put $U=\max u_i$,
$t'=t_{l-1}$. Consider simultaneous agreement
$$
       b_k(x_i^b)=b_k(u_i^b)\qquad (0\le i\le l).                 \tag{1}
$$
Either the following **ordinary certificate** holds, or the
probability of (1) is
$$
           \ll_b M^{-2}\left(1+\frac{t+\log U}{d}\right).         \tag{2}
$$

* The first $t'$ parity bits on $u_0$ are the actual first $t'$
  parity bits on x, and
  $T^{t_i}u_0=u_i$ for **every** $i<l$. In particular
  $x\equiv u_0\bmod 2^{t'+1}$.
* For some integer $t'<n\le 2t+\log(u_0/u_l)$,
  $T^n u_0\le u_l$. More precisely there is an $n'>0$ such that
  $n=t'+n'$ and $A u_{l-1}+C'=2^{n'}u_l$, where $A,C'$ are
  the true word coefficients of x from $t'$ to t as defined below.

There is no loss depending on the number of dates. Neither the
size of x nor the sizes of later actual states enter (2).
Different powers at different dates are allowed if they divide b,
by raising the corresponding rotation congruence to an integer
power.

For example, take all targets equal to u of least shortcut
period p, with $l\ge2$. Unless every positive interior date is a
multiple of p **and** the observed parity prefix through $t'$
agrees with u, the comparison has probability bounded by (2).
The final date need not correspond to an exact return. If instead
u is strictly below its entire forward tail, even the two-date
comparison has (2). These are comparisons of functions at entire
fields. They do not estimate coincidences at individual field
elements.

## 2. A fact about positive affine maps and odd radicals

Suppose $z,z'$ are nonzero complex numbers with
$$
         z^b=u^b 2^h,\qquad (z')^b=v^b 2^{h'},
       \qquad  A z+C'=2^s z',
$$
where $A,C',u,v$ are positive rationals, $s$ is an integer and
$h,h'$ are rational. Then
$$
                     z=u2^a,\qquad z'=v2^{a'}
                          \quad (a,a'\in\mathbb Z).              \tag{3}
$$

First, if $K=\mathbb Q(2^{1/n})$ with $n\ge1$, any element
$\alpha\in K$ all of whose conjugates are real lies in
$\mathbb Q(\sqrt2)$. Write
$\alpha=\sum_{j=0}^{n-1} r_j 2^{j/n}$ with rational $r_j$,
using Eisenstein. Sending $2^{1/n}$ to all its conjugates gives
the discrete Fourier transform of the real list
$r_j2^{j/n}$. Since the transform is real, Fourier inversion
shows the list equals its reflection. For $0<j<n$, $j\ne n/2$,
the ratio $2^{j/n}/2^{(n-j)/n}$ is irrational, so only indices
0 and possibly $n/2$ remain.

Write $z=R\xi$, $z'=R'\xi'$ with positive radii and b-th
roots of unity. Take n a common denominator of $h/b,h'/b$.
Both radii belong to K. Squaring absolute values in
$Az+C'=2^s z'$ and $2^s z'-C'=Az$ shows
$\xi+\xi^{-1},\xi'+(\xi')^{-1}\in K$. Their conjugates are
real, so these numbers lie in $\mathbb Q(\sqrt2)$ and also in
$\mathbb Q(\zeta_b)$. The intersection is $\mathbb Q$ by
$\mathbb Q(\sqrt2)\subseteq\mathbb Q(\zeta_8)$ and
$\varphi(8b)=\varphi(8)\varphi(b)$. They are rational algebraic
integers of absolute value at most two. As b is odd, the only
possibilities are 2 and $-1$, corresponding to 1 and primitive
cube roots. A nonreal z would require both phases to be the
same primitive cube root by the signs of their imaginary parts.
Equality of imaginary parts would then give $AR=2^sR'$ and
$C'=0$. Hence both phases are one.

Finally
$Au2^{h/b}+C'=2^s v2^{h'/b}$ is a three-term rational relation.
Upon sorting powers into the Eisenstein basis above, no residue
class of exponents modulo n can occur just once. All three
classes coincide with that of the constant term. Thus
$h/b,h'/b$ are integers, proving (3).

## 3. Two or three selected dates

Take just two or three of the dates, including the last one,
and reindex them from zero with the first chosen time reset to zero.
Write their times as $0=s_0<\dots<s_j$, where $j=1$ or 2.
In this section write $X_i$ for the actual states and $v_i$
for the targets at these dates. For the true bits between these
times the shortcut composition gives
$$
     2^{s_i}X_i=A_i X_0+C_i,\qquad
                A_0=1,\ C_0=0 .
$$
For a word of length h with odd positions
$0\le l_1<\dots<l_q<h$ its coefficients are
$A=3^q,\ C'=\sum_{r=1}^q 2^{l_r}3^{q-r}$.
For any nonempty chosen interval the first departure is odd,
so $A,C'$ are positive odd and $A+C'\le4^h$ as in Contacts.

Since k is odd the trace equalities imply
$$
        X_i^b\equiv v_i^b 2^{p_i}\pmod{2^k-1}
$$
for some $p_i\ge0$, by [Short §1](../lichtman-traces/Short.md).
We cannot generally cancel b-th powers in this congruence.
To eliminate the unbounded launch use variables $Y_0,\ldots,Y_j$
and the polynomials
$$
 f_0(Z)=Z^b-v_0^bY_0,\qquad
 f_i(Z)=(A_iZ+C_i)^b-(2^{s_i}v_i)^b Y_i\quad(1\le i\le j).
$$
In the free module with basis $1,Z,\dots,Z^{b-1}$ modulo $f_0$,
concatenate the b-by-b matrices of multiplication by $f_i$,
$1\le i\le j$, into one matrix with b rows. Its entries are
affine linear in Y since a product has Z-degree at most $2b-1$,
requiring at most one use of $Z^b=v_0^bY_0$. The maximal minors
have total degree at most b and integer coefficient magnitudes
below $2^L$ with $L=O_b(1+t+\log U)$, by the word bounds.

Every maximal minor vanishes modulo $2^k-1$ at $Y_i=2^{p_i}$.
Indeed the row $(1,X_0,\ldots,X_0^{b-1})$ annihilates the matrix
modulo that integer. Its first component is one, so multiplying
by the adjugate of any square submatrix proves the assertion
even over this possibly nonfield ring.

Apply Systems to all these minors at once, using an unused third
variable in the two-date case. By the available totient weight,
either (2) holds already for this subcomparison, or there are
positive $Y_i=2^{h_i}$ with rational $h_i$ at which all those
minors vanish over $\mathbb C$. The image of the concatenated
matrix is then a proper subspace of $\mathbb C[Z]/(f_0)$.
It is the ideal generated there by the other $f_i$. The
univariate polynomials thus have a common complex root z, by
Bézout for univariate polynomials and algebraic closure.

Set $z_i=(A_i z+C_i)/2^{s_i}$ for all i. The common root
gives $z_i^b=v_i^b2^{h_i}$, and §2 gives
$z_i=v_i2^{a_i}$ with integers $a_i$. The same word identities
relate any two $z_i$ by composition, without assuming their
parities. For $i<j$ use the interval from i to the last date j,
with coefficients $A,C'$ and length $s_j-s_i$, obtaining
$$
       A v_i 2^{a_i}+C'=v_j2^{s_j-s_i+a_j}.                     \tag{4}
$$
If $a_i>0$, the left side is an odd integer strictly larger
than $v_i$, so the exponent on the right is zero, contradicting
$v_j\le v_i$. If $a_i<0$, multiply by $2^{-a_i}$ to reach the
same contradiction. Thus every earlier $a_i$ is zero.

When $j=2$ this gives
$$
                A_1 v_0+C_1=2^{s_1}v_1 .
$$
Hence $T^{s_1}v_0=v_1$ and the first $s_1$ bits are exactly
the observed ones. Indeed, whenever a prescribed word numerator
is even its first step has the correct parity, since all
remaining slopes have odd numerator. Remove that step and
iterate. When $j=1$, (4) gives $A v_0+C'=2^{n'}v_1$ with
$n'>0$ because the numerator is even. This is the required
two-date certificate.

## 4. No union bound over dates

If the first part of the ordinary certificate fails, select
one interior index i where the target or prefix fails. Use
§3 with dates $0,t_i,t$. The triple conclusion is impossible,
so (2) follows since agreement everywhere implies agreement
at those three dates. If the whole prefix is correct,
the congruence modulo $2^{t'+1}$ follows by subtracting the
two true word identities through $t'$, since the states at that
date are both odd and the common slope numerator is odd.

It remains to apply §3 at $t',t$. A failure of the two-date
certificate again gives (2) for the full comparison. Otherwise
$A u_{l-1}+C'=2^{n'}u_l$ with $n'>0$. Remove the true first
step while both word length and exponent are positive. If the
word runs out first, perform the remaining halvings. If the
exponent runs out first the remaining affine numerator is at
least the current input. This proves $T^{n'}u_{l-1}\le u_l$,
as in [Contacts §1](../lichtman-traces/Contacts.md).
Using $u_{l-1}=T^{t'}u_0\le2^{t'}u_0$ we obtain
$$
        t'+n'\le t'+2(t-t')+\log(u_{l-1}/u_l)
                         \le 2t+\log(u_0/u_l).
$$
The choice of an offending triple or the final pair depends
only on the ordinary trajectory and the targets. Thus there
is a single probability estimate with no factor l.

**Open step.** For a least positive trajectory avoiding one,
sufficiently frequent agreement in (1) with $u_0$ that least
start and $u_l<u_0$ would be impossible. The estimates do
not produce such a comparison. A single-degree equality
does not supply the required frequency.

## Lean checks

[Synchronize.lean](Synchronize.lean) proves the ordinary implication
for a triple from just the two adjacent integer equalities with
shared interior shift, after clearing denominators by one common
power. It constructs the composite word, proves alignment, and
derives the exact interior target, the entire parity prefix, the
congruence and a later weak descent. It imports
[Contacts.lean](../lichtman-traces/Contacts.lean).
Build TraceEight and Contacts first, placing both oleans on the
Lean search path together with Mathlib. For example from this
folder, with Mathlib already available on the search path,

~~~sh
mkdir -p /tmp/trace-olean
export LEAN_PATH="/tmp/trace-olean:$LEAN_PATH"
(cd ../lichtman-traces && lean -o /tmp/trace-olean/TraceEight.olean TraceEight.lean &&
 lean -o /tmp/trace-olean/Contacts.olean Contacts.lean)
lean Synchronize.lean
~~~

The algebraic geometry, the odd-radical argument and the asymptotic
probability estimate are written, outside this formal check.
