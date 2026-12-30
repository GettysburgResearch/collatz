# Stability after the first branch average

**Explore · PROPOSED.** Continue [Stability](Stability.md) and the
coalescence idea of [Signed](../cutoff/Signed.md). This time
the input is folded by $\Omega$ and then averaged against
its $3y+2$ translate. A **uniform** sum-norm inverse still holds
on invariant signed laws. At finite precision the error of
the inverse has an additional term proportional to the ratio
of the two precisions. A periodic construction shows why
one cannot just pay a fixed number of extra digits.

The result is a finite combinatorial argument with a checkable
integer table. It uses no external estimates. Recovering a
signed law from the **full** sequence of branch averages still
incurs the inverse costs of [Inverse](Inverse.md). An upper
bound on the observed quantities that rules out ordinary
Collatz failures is OPEN.

## 1. Claim

Use the shortcut $T(2x)=x$, $T(2x+1)=3x+2$ on $\mathbb Z_2$.
Define $\Omega(2x)=6x+1$, $\Omega(2x+1)=2x+1$ and $U(y)=3y+2$.
For a finite real signed Borel measure $\mu$ set
$$
 \nu=\Omega_*\mu,\qquad P_1=I+U_*,\qquad
 M_j=\|\pi_j\mu\|,\quad R_j=\|\pi_j P_1\nu\|,\quad
 E_j=\|\pi_j(\mu-T_*\mu)\|.
$$
Projection $\pi_j$ is modulo $2^j$, including the trivial
projection at $j=0$. Every norm is total variation with no
factor of one half. For integers $N>j\ge10$ we claim
$$
 \boxed{\displaystyle
 M_j\le\frac{11041+j}{N-j}\, M_N
            +277 R_N+(6073+j)E_{N-1}.}                            \tag{C38}
$$
In particular on **invariant** signed laws we have
$$
                   \|\mu\|\le277\|P_1\Omega_*\mu\|.              \tag{C39}
$$
For invariant inputs of bounded variation, an error tending
to zero at precision $N$ thus permits reconstruction in sum
norm up to any growing precision $j=o(N)$. This is a diameter
bound on the set of possible inputs. No optimization of its
constants is intended.

Two separate mergers enter. A finite dual table detects the
mass on **even** states. Long runs of odd states require an
additional argument in which the merger time grows with the
run length.

## 2. A dual table for even mass

Put $H_i(x)=U^i\Omega(x)$ for $i=0,1$. A slot consists of a
residue $x\bmod1024$ and one of the labels $i=0,1$. Let $g$
be a real function modulo 512 and $a_0,a_1$ real functions
modulo 1024, each bounded in absolute value by 138, with
$$
    \mathbf1_{x\text{ even}}\le g(Tx)-g(x)+a_0(x)+a_1(x).       \tag{C40}
$$
Require also the following pair rule. For **distinct** slots
$(x,i),(r,l)$ with $H_i(x)\equiv H_l(r)\pmod{1024}$,
if $a_i(x)+a_l(r)>0$, then any lifts $X,R\in\mathbb Z_2$
of $x,r$ having $H_i(X)=H_l(R)$ satisfy
$$
                         T^{10}X=T^{10}R.                       \tag{C41}
$$
The same implication at input and output congruence
precisions $L$ and $L-10$ holds for $L\ge10$.
Indeed $H_l$ on the chosen parity class has odd slope and
maps it bijectively onto the odd class. Thus a congruence
modulo $2^L$ can be made exact by adjusting $R$ within its
$L$-bit residue. Ten shortcut steps use at most ten digits
of precision.

The integer certificate [FoldingTable.txt](FoldingTable.txt)
lists $39g$, $39a_0$, $39a_1$ in that order from index zero.
For an exact proof of existence run
`python3 -B check_folding.py`. The [script](check_folding.py)
checks all 1,024 vertex inequalities, all 3,072 pairs in the
512 buckets of four slots each, and both merger equalities on
each of the 337 positive-score pairs.

Here is the algebra of that finite check. Use least nonnegative
representatives. Write $y=H_i(x)$, $z=H_l(r)$ without reduction,
$p=i+\mathbf1_{x\text{ even}}$, $s=l+\mathbf1_{r\text{ even}}$.
Under $X=x+1024u$, $R=r+1024w$ the outputs become
$y+1024\cdot3^p u$ and $z+1024\cdot3^s w$. If
$b=T^{10}x$, $c=T^{10}r$ with odd counts $q,v$ in those ten
steps, then the lifted endpoints become $b+3^q u$, $c+3^v w$.
The two checks
$$
            q+s=v+p,\qquad 1024\cdot 3^s(b-c)=3^v(y-z)
$$
give (C41) by substitution. To search for a table, impose
(C40) and $a_i(x)+a_l(r)\le0$ on all pairs failing either
check, and minimize the largest absolute entry by linear
programming. One can allow extra positive slack on the odd
residues except $-1$ before scaling and rounding. The solver
is unnecessary for verification.

## 3. Control at level L

Fix $j+1\le L\le N$. Use $\lambda=|\pi_L\mu|$,
$A_L=\lambda(2\mathbb Z_2)$, $E=E_{N-1}$, and
$\delta_L=M_L-M_{L-10}$. We first prove
$$
                  A_L\le552\delta_L+138R_L+3036E.               \tag{C42}
$$
If $1\le d\le L$ then
$$
 \|(T^d)_*\pi_L\mu-\pi_{L-d}\mu\|\le dE,                         \tag{C43}
$$
where the pushforward on the left lands at precision $L-d$.
This is the telescoping identity for $\mu-T_*\mu$.

Integrate (C40) against $\lambda$. The $g$ term is at most
$138(2\delta_L+2E)$. Indeed $\lambda$ projected to $L-1$
dominates $|\pi_{L-1}\mu|$, with excess $M_L-M_{L-1}$.
The same domination holds for $T_*\lambda$ at that precision
after adding $|\pi_{L-1}(\mu-T_*\mu)|$. Subtracting this
added vector after using the domination costs at most one
more $E$ in sum norm. The function $g$ is visible already
at precision nine.

For the two score terms, send the signed mass $\pi_L\mu(X)$
to each of the two slots $(X,0),(X,1)$ at their $L$-bit
targets. At each target pair off positive and negative weights
in equal amounts, splitting weights as needed. The sum of the
unmatched absolute masses is exactly $R_L$. They cost at most
$138R_L$. Two opposite masses paired at one target always
give distinct low slots. Indeed if their labels and their
parities are equal, that branch is injective at precision
$L$, hence the two original masses coincide and cannot have
opposite signs.

Let $b$ be the total amount in pairs with positive combined
score, counted **once per pair**. By (C41) all these pairs
cancel upon pushing the two labeled copies of $\pi_L\mu$
by $T^{10}$ and discarding the label. The resulting signed
vector has norm at most $2M_L-2b$. It has norm at least
$2M_{L-10}-20E$ by (C43). Thus $b\le\delta_L+10E$.
The matched slots contribute at most $276b$ to the scores,
as all other pairs have nonpositive combined score.
Adding the bounds proves (C42).

## 4. What can hide in odd runs

For odd $y$ set $h(y)=v_2(y+1)$, allowing infinity at
$-1$. This is the number of initial consecutive odd
departures. Indeed $Ty+1=3(y+1)/2$ on odds. The map $U$
preserves $h$, and $TUy=UTy$ on odds.

At full precision $L$ split the odd target into
$F=\{1\le h<j\}$ and $G=\{h\ge j\}$. Both are already
visible modulo $2^j$. We claim that at $d=j+1$,
$$
     \|(T^d)_*((\pi_L\nu)|_F)\|
                         \le\|(\pi_L P_1\nu)|_F\|,              \tag{C44}
$$
where again the output precision is $L-d$.
For a given $h<j$ the even value $z=T^h y$ is well defined
modulo four from $y\bmod 2^L$. The subset with
$z\equiv2\pmod4$ maps bijectively by $U$ to the subset with
$z\equiv0\pmod4$, since $T^hUy=Uz$. For $z=4r+2$ both
$T^2z$ and $T^2Uz$ equal $3r+2$. On projecting to the
output precision, $T^d y=T^d Uy$ for every $y$ in the first
subset. So the two signed contributions may be combined
on the second subset **before** pushing. Their sum there is
exactly the restriction of $\pi_L P_1\nu$ to that subset.
This proves (C44) by summing over $h$. It allows even a very
long almost alternating segment under $U$.

Write $\pi_L\mu=\eta+\beta$ for its even and odd restrictions.
Then $\pi_L\nu=\Omega_*\eta+\beta$. Put
$a_F=|\eta|(\Omega^{-1}F)$, $a_G=|\eta|(\Omega^{-1}G)$.
By (C44),
$$
             \|(T^d)_*(\beta|_F)\|
                    \le a_F+\|(\pi_L P_1\nu)|_F\|.
$$
The other inputs under $T^d$ have total norm at most
$M_L-|\beta|(F)$. Thus (C43) gives
$$
 |\beta|(F)\le a_F+\|(\pi_L P_1\nu)|_F\|
                    +M_L-M_{L-d}+dE.                             \tag{C45}
$$
At precision $j$, $G$ is a **single** residue fixed by $U$.
Its odd absolute mass at that precision is bounded by
$$
        |\beta(G)|\le a_G+\tfrac12\|(\pi_L P_1\nu)|_G\| .
$$
Adding the even mass at precision $j$, at most $A_L$, and
using $a_F+a_G=A_L$ yields
$$
             M_j\le2A_L+R_L+M_L-M_{L-d}+dE.                       \tag{C46}
$$
The single-residue argument concerns only what remains
visible at precision $j$. The total variation within that
residue at precision $L$ could be much higher.

## 5. Averaging the two costs

Sum (C46) over $L=j+1,\ldots,N$ and apply (C42).
The $\delta_L$ sum is at most $10M_N$, and the sum of
$M_L-M_{L-d}$ is at most $dM_N$ by telescoping.
Use $R_L\le R_N$ and $d=j+1$ to get (C38). For invariant
$\mu$, first take $N\to\infty$ with fixed $j$, then
$j\to\infty$. The projected norms increase to total variation
by testing against functions of finitely many digits. This
gives (C39).

## 6. Why the ratio of precisions occurs

There are invariant laws whose signed difference has large
norm at precision $N$ even though its observed $R_N$ is
$O(1/N)$. We give an explicit family. For each $N\ge2$,
let $\mu$ be the signed measure obtained as follows.

* Use a periodic parity word of length $2N+1$ consisting of
  $N$ ones, one zero, then $N$ independent fair bits.
* Give this entire word the sign $(-1)^b$ of the first fair
  bit $b$, and average uniformly over its phases and all
  fair strings, retaining that sign.

The inverse parity coding gives a unique binary integer
for every infinite word. Indeed at any finite precision each
choice of a prefix is inverted successively by $x\mapsto2x$
and $x\mapsto(2x-1)/3$, and the resulting residues are
compatible. The shift corresponds to $T$. Thus this construction
gives a signed invariant measure of norm at most one. Equivalently
it is half the difference of the two conditional probability
laws for $b=0,1$. No ordinary orbit is asserted.

With $s=2N+1$, the exact norms at $2\le j\le N$ are
$$
                  M_j=\frac{j-1+2^{1-j}}s,
             \qquad R_j=\frac2s.                                \tag{C47}
$$
To verify this, temporarily multiply the law by $s$. A window
of $j$ consecutive parity bits has zero signed contribution
unless it includes the first fair bit. If that bit comes
first, the result is uniform mass on the residues with sign
$(-1)^x$. Its $\Omega$ image vanishes by cancellation between
uniform odd and even inputs. Otherwise the window consists
of $h$ ones, a zero, and fresh fair bits, for exactly one
phase at each $0\le h\le j-2$. This is a probability on
$h(x)=h$ with sign $(-1)^u$, where $u=T^{h+1}x$ is uniform
modulo $2^{j-h-1}$. Here $h=0$ denotes even $x$.

Each such shell carries both signs equally. The global
residue weight $2^{-j}(-1)^x$ has constant sign on that
shell and smaller absolute value per site. Thus adding it
does not change the shell norm, one. Its norm on the
remaining residues with $h(x)\ge j-1$ is $2^{1-j}$,
giving the first formula in (C47).

For $h\ge1$ the parity fold is the identity. Under $U$,
$T^h x=2u$ becomes $U(2u)=2(3u+1)$. The uniform coordinate
therefore undergoes the parity-reversing permutation
$u\mapsto3u+1$, so $P_1$ kills that shell. For $h=0$
the folded output is $6u+1$. Its $U$ translate is
$6(3u+2/3)+1$. The permutation of $u$ now preserves parity,
so $P_1$ doubles this signed mass without cancellation.
This proves (C47).

Consequently even a fixed multiple $N/j$ as $j\to\infty$
cannot generally give error tending to zero from a vanishing
$R_N$ on a bounded class of invariant measures. When
$j\to\infty$ and $j=o(N)$ the precision loss $j/N$ in
(C38) also has the correct order, even allowing any fixed
multiple of $R_N$. The example has no bearing on impossibility
of a stronger bound for a more restricted ordinary family.

The separate replay `python3 -B check_odd_run.py` verifies
(C47) by summing the 4,092 periodic strings at $2\le N\le11$,
all phases, and all stated $j$ at each $N$.
