# Direct ordinary reductions to starts prime to three

**Explore · PROPOSED.** Use the ordinary shortcut
$T(2x)=x$, $T(2x+1)=3x+2$ on positive integers.
Call an integer a unit here if it is prime to three. Set
$Q_j(x)=\sum_{0\le i<j} (T^i(x)\bmod2)$ and $n=\ell(X)$.
For each of the two decisions
$$
 F(X)=T^n(X)\bmod2,\qquad G(X)=[\exists 1\le j\le n:T^j(X)<X],
$$
restricting the launch to units gives a deterministic logspace
many-one equivalent problem. In particular each decision on arbitrary
launches can be asked **once on a unit**, at its actual binary length.

For $G$ we prove more. Given a positive binary $x$, a unary $s\ge1$
and $H=2^a3^b\ge1$ with signed unary exponents, one unit $G$ query
decides
$$
          \min_{1\le j\le s} H3^{Q_j(x)}2^{-j}<1 .                \tag{1}
$$
This gives arbitrary thresholds at or below one for the running
minimum, within this exponent family. A test of the terminal count
alone when earlier dips are allowed is a different question.
We do not reduce unrestricted $F$ to $G$ here.

## 1. Preliminaries

If a word of length $k$ has its $q$ ones at positions
$0\le i_1<\cdots<i_q<k$, put $C=\sum_h2^{i_h}3^{q-h}$.
Its ordinary endpoints satisfy $2^kY=3^qZ+C$. Conversely integrality
of $Z=(2^kY-C)/3^q$ for an integer $Y$ guarantees the word from
$Z$, by the parity-cylinder formula in [Adjacent](Adjacent.md).

For $F$, even arbitrary $T^s(x)\bmod2$ at unary time $s\ge1$ is
simple to wrap. Choose $Y\equiv x\pmod{2^{s+1}}$ in
$[16\cdot2^s,24\cdot2^s)$ prime to three, possible among any
two successive representatives. The 120 words with $k=10,q=3$
cover **every** unit class of $C$ modulo 81, by the small enumeration
in [check_unit_launch.py](check_unit_launch.py).
Choose $C\equiv2^{10}Y-27\pmod{81}$. Then
$Z=(2^{10}Y-C)/27$ is a unit of length $s+10$.
Indeed $C\le2^7(9+6+4)<2500$, and already at $s=1$ the margins
to the binary boundaries suffice. Its query gives the desired
answer, since the first $s+1$ departures at $Y$ and $x$ coincide.
This uses the lift principle of
[PR 254, Fold §3][fold] with a unit requirement at the entrance.

## 2. A clock with prescribed residue and surplus

We use the standard [two-logarithm bound][matveev] from [Unit §4](Unit.md).
For nonzero exponent pairs $(u,v)$,
$|3^u2^v-1|\ge (2+|u|+|v|)^{-C_*}$ for an absolute constant $C_*$.

Let $0<\eta\le1/4$ be a rational of inverse polynomial size or
larger, with polynomial bit length and available in logspace.
There are polynomially bounded integers $q,k$ with
$$
 k\ge7,\quad q\ge5,\quad k-q\ge2,\quad
        s+k\equiv16\pmod {486},\qquad
           H<3^q2^{-k}<H(1+\eta).                               \tag{2}
$$
The lower bound on $k$ can be increased by any prescribed polynomial.
Use a polynomial search with exact integer comparisons.

To prove the size assertion, write $\lambda=\log_2 3$. We need
$(q-b)\lambda-(k+a)$ small and positive, with $k+a$ in a given
class modulo 486. Pigeonholing multiples of $\lambda$ modulo 486
gives $r\lambda-486l$ of absolute value in $(0,\eta/8)$ with
$1\le r=O(1/\eta)$ and $l\ge1$. Its absolute value has an inverse
polynomial lower bound by the two-logarithm estimate. If the
difference is negative, multiply by the integer part of 486 divided
by its magnitude and decrease the new multiple of 486 by 486.
This gives a positive difference $\alpha<\eta/8$ with polynomial
coefficients and again an inverse polynomial lower bound. For a
positive difference use it directly. Choose a sufficiently large
polynomially bounded positive $c\equiv16-s+a\pmod{486}$. Multiply
the positive approximation by $\lceil c/\alpha\rceil$ and add $c$
to the resulting multiple of 486. The new difference is strictly
between zero and $\eta/8$ since $\lambda$ is irrational. These are
the desired coefficients $q-b,k+a$. Increasing $c$ makes $q,k$
and $k-q$ sufficiently large since $\lambda>1$. No real logarithm
is needed by the search itself.

## 3. Fitting the unit and the length together

Choose a clock as in (2). For the last $k-7$ prefix steps use
the word $U=1^{q-5}0^{k-q-2}$. Its intercept is
$C_U=3^{q-5}-2^{q-5}$. Select possible endpoints $Y$ by
$$
 \frac{11}{20}2^s3^q\le Y<\frac{19}{20}2^s3^q,\quad
 Y\equiv x\pmod{2^s},\qquad 2^{k-7}Y\equiv C_U\pmod{3^{q-5}}.
$$
These form at least 97 consecutive members of a progression of
step $2^s3^{q-5}$ since the interval-to-step ratio is
$2\cdot243/5$. For each one put $V=(2^{k-7}Y-C_U)/3^{q-5}$.
Then $2^7 V$ advances by $2^{s+k}$.

The seven candidate opening words and their intercepts are

| Word | 1111100 | 1111010 | 1111001 | 1110110 | 1110101 | 1101110 | 1101101 |
|---|---|---|---|---|---|---|---|
| $C$ | 211 | 227 | 259 | 251 | 283 | 287 | 319 |

Each has five ones and every nonempty prefix multiplier exceeds
one. For the desired unit entrance $Z=(2^7 V-C)/243$ we need
$2^7V\equiv C+243u\pmod{729}$ with $u=1$ or 2. Multiply all
candidate classes by $2^{-16}$. Their sorted residues are
$$
 52,59,118,196,250,295,368,446,493,545,604,611,682,689 .
$$
The maximum circular gap is 92. By (2) and $2^{486}\equiv1\pmod{729}$
the tested sequence of $2^{-16}2^7 V$ advances by one, so a
candidate always works.

The whole prefix has multiplier $P=3^q2^{-k}>1$ and all nonempty
prefix multipliers exceed one. After the opening word they first
rise and then fall to $P$. If $C_{\rm all}$ is the whole intercept,
$0\le C_{\rm all}/3^q\le k$ since each odd summand after division
is at most one by the prefix bounds. Hence
$$
       (11/20)2^{s+k}-k\le Z=(2^kY-C_{\rm all})/3^q
                                     <(19/20)2^{s+k}.
$$
Thus $Z$ has length $s+k$ and no descent in the prefix.

## 4. Strict comparison and uniformity

Take $\eta$ to be the smaller of $1/4$ and half the smallest positive
deficit $1-H3^u2^{-j}$ for $0\le u\le j\le s$, using $1/4$
if there is none. This meets the size requirement of §2 by (2)
of [Unit](Unit.md), also when an exponent pair vanishes because
zero deficits are excluded. Require $(s+k)2^{1-s-k}<\eta/8$.

The last $s$ departures are the required ones since $Y\equiv
x\pmod{2^s}$. On a no instance every product from $Z$ stays above
one. On a yes instance some product is below
$(1+\eta)(1-2\eta)\le1-\eta$. If there has been no strict
drop yet, the actual ratio to $Z$ at that date is at most the
product times $\exp((s+k)/(3Z))$, strictly below one. This proves
(1) by contradiction, with equality in the original threshold
handled on the no side.

For a direct $G(X)$ instance take $s=\ell(X)$ and $H=1$.
The identical argument shows that its actual strict drop agrees
with (1) whenever $s2^{1-s}<\eta/8$, which fails at only finitely
many lengths. On those lengths direct simulation uses bounded
space. Fixed unit answers include $G(2)=1$ and $G(1)=0$.

The searches, congruences, and bounds all use counters and
[uniform integer arithmetic][hab]. For example the progression
can be found by inverting a power of three modulo $2^s$ using
the truncated geometric series for an odd inverse, or by
inverting two modulo $3^{q-5}$ as $(3^{q-5}+1)/2$. All search
ranges are polynomial by the proof above. In the opposite direction
one can test the unit promise and otherwise use the ordinary query
directly. The replay checks the finite word and gap claims and
selected ordinary trajectories, independently of the asymptotic
clock bound.

[fold]: https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/FOLD.md
[matveev]: https://doi.org/10.1070/IM2000v064n06ABEH000314
[hab]: https://doi.org/10.1016/S0022-0000(02)00025-9
