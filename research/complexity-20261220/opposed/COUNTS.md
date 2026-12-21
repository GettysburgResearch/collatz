# A finite crossing test with two congruences

**PROPOSED, computer-assisted.** This gives an exact threshold for
eventual success on one fixed positive integer. The finite-date
guarantee has a factor 200 in the odd horizon. Its only numerical
inputs are a six-trit integer recursion and the starts through
128. The second, different threshold in §4 uses a pinned analytic
estimate and distinguishes boundedness.

Let X be positive odd. Use $Sx=(3x+1)/2^{v_2(3x+1)}$ and write
$\tau(X)$ for the first odd-return date of 1, infinity allowed.
Set $h=\ell(X)$, the binary length. For a list v of n positive
integers write $T_i(v)=\sum_{j=1}^i v_j$ and
$$
  C(v)=\sum_{j=1}^n 2^{T_{j-1}(v)}3^{n-j}.
$$
For $n\ge1,m\ge0$ let $W_{n,m}(X)$ count pairs $(v,w)$, each
of length n, satisfying the following. Write $t=T_n(v)$.
$$
\begin{aligned}
 n\le t\le 2n+h, \quad T_n(w)&=t+m,\\
              3^n X+C(v)&\equiv 2^t\pmod{2^{t+1}},\\
                    C(w)&\equiv2^m C(v)\pmod{3^n}.
\end{aligned}                                                     \tag{1}
$$
Only the first congruence involves X. The test makes sense on
all positive odd integers, regardless of their eventual behavior.
Take
$$
       m=\lfloor161n/200\rfloor,\qquad
       P_n(X)=\left[ W_{n,m}(X)>
                 129X\,2^{m+\lceil n/200\rceil}\right].
$$

**Theorem.** For every $n\ge1$ and nonnegative integer k,
$$
\begin{aligned}
          P_n(X)=1 &\quad\Longrightarrow\quad \tau(X)\le n,\\
 \tau(X)\le k,\qquad n\ge200(k+h+330)
             &\quad\Longrightarrow\quad P_n(X)=1 .
\end{aligned}                                                      \tag{2}
$$
Thus the count crosses this threshold at some n exactly when X
reaches one. In that case it eventually exceeds it for all n.
For example, Collatz is equivalent to the following covering
assertion. For every h there is a **single** n at which all odd
$X<2^h$ have the prescribed number of witnesses. Even starts
can be stripped of powers of two.

For $m=O(n)$ an individual pair in (1) can be written using
$O(n+h)$ bits as two strings of ones followed by runs of zeros,
one such run including the one per gap. Verification is uniform
$\mathrm{TC}^0$ in unary n, by parallel prefix sums, powers and
integer division as in [Records §1](../oracle/RECORDS.md).
Use the lengths to make the padding unique. This is a statement
about the verifier. We have no efficient method for counting enough
witnesses on an arbitrary input without iterating. In particular
(2) is not a lower bound on time complexity.

## 1. Why the count is exactly a shell size

Write $A_i$ for the total shortcut length of i odd returns as in
[Contact](CONTACT.md). Then
$$
 W_{n,m}(X)=
 \#\{x>0\text{ odd}:S^n x=S^n X,\quad A_n(x)=A_n(X)+m\}.           \tag{3}
$$
Indeed the true gap list v gives
$3^nX+C(v)=2^t S^nX$. The bound on t follows by multiplying
$2^{a(x)}Sx=3x+1\le4x$. Conversely the binary condition gives
an odd endpoint Y from the affine expression. The word of t
shortcut departures encoded by v has a one at each partial sum
$T_i(v)$ for $0\le i<n$ and zeros elsewhere. Its numerator
is $3^n X+C(v)$. Divisibility by $2^t$ forces that word. One
can peel the parities from the lowest bit at each step. Since Y
is odd, the last gap also has exactly the requested length.
Consequently there is just one possible v.

The ternary condition now says $2^{t+m}Y-C(w)$ is divisible by
$3^n$. Peel off the inverse gaps of w from the end, each
$z\mapsto (2^g z-1)/3$. The divisibility condition ensures
integrality at each stage by reduction modulo three then
cancellation, since the powers of two are units. Each result
is positive odd. Different w yield distinct starts by forward
determinism, and every start in (3) is included.

## 2. A small uniform family at every unit

Use the recurrence in [PR 250, Packing §1][packing], with a
different depth and no normalization or cap. At a unit y modulo
three let $F_{b,e}(y)$ count inverse words of b gaps of total
$b+e$ staying in units, including the exit. At a nonunit or
negative e set the count to zero. At $b=0$ and a unit take
$\mathbf1_{e=0}$. The recursion for $b\ge1$ is
$$
 F_{b,e}(y)=F_{b,e-1}(2y)
       +\mathbf1_{y\equiv2\bmod3}F_{b-1,e}((2y-1)/3).
$$
The first term shortens a gap exceeding one. Even targets are
allowed in the recursion, and only unit status and integrality
are tested. At positive odd targets this counts ordinary words.

Store lower bounds over every lift of each residue modulo
$729=3^6$. In the second term the argument is specified
modulo 243, so use the minimum over its three lifts. The result
is a lower bound by induction first in b and then in e. At
$b=100,e=180$ the least stored value over the 486 unit classes is
$$
                  3806956269900081827224439>2^{81.5}.            \tag{4}
$$
This comparison is made by squaring. The integer recursion uses
only two successive b rows.

We will also use that **any** total $u\ge13$ is possible with
two inverse gaps, ending in a unit. As in [Packing §2][packing],
let p denote the parity forced on the first gap by
$(-1)^p y\equiv1\bmod3$. Choose $g\in[1,6]$ with
$2^g y\equiv1+3(-1)^{u-p}\bmod9$. This is possible since
two has order six modulo nine. Both g and $g+6$ permit the
second step with total u. The two final integers differ up
to sign by $2^{u-g-6}(2^6-1)/9$, a unit, so one works.
A single unspecified gap to a unit always exists in $[1,6]$.

## 3. Proof of (2)

Put $X_i=S^i X$ and
$$
       \rho=\frac{2^{A_n(X)} X_n}{3^n X}
            =\prod_{i<n}(1+1/(3X_i)).
$$
Every launch in (3) satisfies $x\le 2^m X\rho$, by the
positive affine correction. If no visit to 1 has occurred by n,
the inputs $X_i\le128$ are distinct. All such small inputs
eventually reach one by the replay, so a repeated one would
be on the cycle of 1, which for S consists only of 1.
The product over them is at most
$\prod_{j=1}^{128}(1+1/j)=129$.
The remaining factors are at most $1+1/384$ each, and
$(1+1/384)^{200}<2$ by integer comparison. This gives the
first implication.

If $\tau(X)\le k$, each return after the hit adds two to the
clock and each earlier one at least one. Thus $A_n(X)\ge2n-k$
for $n\ge k$. From $X_n=1$ take $j=\lfloor(n-2)/100\rfloor$
successive blocks as in (4), leaving $r=n-100j\in[2,101]$ gaps.
The total still to be spent is
$$
    A_n(X)+m-280j\ge 2.8r+n/200-k-1\ge6(r-2)+13
$$
under the hypothesis in (2). Choose the next $r-2$ gaps at most
six each, then use the two-gap adjustment. Distinct block lists
give distinct starts. Now $81.5j\ge0.815n-83$, whereas
$$
 \log_2(129 X)+m+\lceil n/200\rceil
                         < h+9+0.810 n.
$$
The stated n suffices for strict crossing. This proves (2).

## 4. A different threshold for boundedness

**SOURCE-QUALIFIED.** Take
$\gamma=\log_2 3$, $B=2-\gamma$ and now $m=\lceil Bn\rceil$,
computable by comparison of integer powers. Set
$$
           L_n(X)=\left[2W_{n,m}(X)-1>
                             1.692\, X2^m\right] .               \tag{5}
$$
For an escaping X every answer is no. Indeed by the first row of
[Balance](../residue/BALANCE.md), $\rho<1.692$, and the greatest
of W distinct odd launches is at least $2W-1$. Even one
crossing implies a visit to one or a repeated input among the n
odd departures.

For bounded X every sufficiently large n gives yes. The eventual
cycle has average shortcut time per odd return $a\in(\gamma,2]$,
by multiplying $2^{a(x)}Sx=3x+1$ around it. Thus
$(A_n(X)+m)/n\to a+B\in(2,3)$. The unit target $X_n$
admits the ordinary inverse words of [PR 244, Every row (1)][every].
Their number has log base two at least
$$
      n\big((a+B)h_2(1/(a+B))-\gamma\big)+o(n),
$$
where $h_2$ is binary entropy. The parenthesis exceeds B since
$u h_2(1/u)$ increases strictly for $u>1$ and equals two at
$u=2$. This proves eventual crossing.

The two bits (2) and (5) therefore distinguish all three
possibilities in the limit. The first uses a larger shift to get
an elementary finite branching certificate. The second needs a
strict exponent improvement even for a cycle with an arbitrarily
small excess above $\gamma$. Neither gives a uniform successful
crossing horizon. The [replay](check_contacts.py) recomputes
(4), the two-gap adjustment, the small trajectories and the finite
congruence identities. No verification of [Every row][every] is
claimed here.

[packing]: https://github.com/GettysburgResearch/collatz/blob/57056632aa4c177ae13cbbe661d563364d2bb947/research/tate-20261220/PACKING.md
[every]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/EVERY_ROW.md
