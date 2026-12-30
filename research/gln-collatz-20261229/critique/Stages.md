# Stable recovery through any fixed number of exterior stages

**Explore · PROPOSED.** This extends [Folding](Folding.md).
The key additional observation is that **every possible
preimage** of two consecutive targets can be made to merge
at a common time, on a whole cylinder in each relevant orbit.
This permits a total-variation inverse after any fixed number
of branch averages. The base argument is elementary using the
finite certificate in Folding. A separate estimate on the
growth of constants uses the pair input of PR 248.

## 1. Result

Keep $T,\Omega,\mu,M_j,E_j,\pi_j$ as in Folding. For $i\ge1$
let
$$
  U_i(y)=3y+2^i,\qquad P_i=I+(U_i)_*,\qquad
  \eta_i=2^{-i}P_i\cdots P_1\Omega_*\mu,\qquad
  q_{i,L}=\|\pi_L\eta_i\|.
$$
The factor $2^{-i}$ normalizes the branch count. We give
integers $K_i\ge3$ for $i\ge2$. For fixed $n\ge1$ put
$$
 A=2^{\sum_{i=2}^n K_i},\qquad K=\max(\{0\}\cup\{K_i:2\le i\le n\}).
$$
For $j\ge10$ and $N\ge L_0:=\max(j+1,K)$ we claim
$$
 \begin{aligned}
 M_j\le{}&\frac{11041+j+139 AK}{N-L_0+1} M_N
           +554 A q_{n,N}\\
         &+(6073+j+139 AK)E_{N-1}.                               \tag{C48}
 \end{aligned}
$$
In particular every invariant signed measure satisfies
$$
                    \|\mu\|\le554 A\|\eta_n\|.                   \tag{C49}
$$
For $n=1$ these reduce to Folding (C38)–(C39). For $n\ge2$
one can use the following table through stage nine.

| $i$ | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| $K_i$ | 19 | 27 | 34 | 44 | 53 | 64 | 78 | 86 |

An unconditional finite algorithm supplies $K_i$ at every
stage. With the PR 248 input the choice $K_i=O(i^2)$ is
possible. The resulting constants are large. In particular
(C48) does **not** give stable inversion of the diagonal
array $J_l=2^{l-1}\pi_l\eta_{l-1}$ in
[Torsion](../cutoff/Torsion.md), where $n$ grows with the
available precision. No vanishing bound for a Collatz
observation is inferred here.

## 2. Constructing common mergers

Fix $i\ge2$. For odd $y$, start from either $y$ or $U_i y$.
Then for $r=i-1,\ldots,0$ either keep the current value
or replace it by $(z-2^r)/3$. The last choice, at $r=0$,
accounts for the two inverse parities of $\Omega$. Thus this
family consists of the $2^{i+1}$ possible original inputs of
the maps making up $\eta_{i-1}$ for the two indicated targets.
Every member is an affine expression in $y$ of the form
$3^a y+b$, with $a\in\mathbb Z$, $b\in\mathbb Z[1/3]$.

There is a cylinder $C_1$ modulo $2^{K_i}$ in
$y+2^{i-1}\equiv1\pmod8$ and another $C_5$ in
$y+2^{i-1}\equiv5\pmod8$ such that for each $y$ in either
cylinder, **all** the listed inputs have the same image under
$T^{K_i}$. The common image may depend on $y$.

Here is a constructive proof for any finite family of such
affine expressions. Impose the desired low three bits of $y$
and run three shortcut steps. After $s$ bits of $y$ have been
chosen and $s$ shortcut steps taken, each current value is
$3^{a'}w+b'$ in the unread variable $w$, where $a'$ is the
initial exponent plus the count of odd departures. Choosing
the next bit $d$ replaces the intercept by
$$
                    \frac{3^e(3^{a'}d+b')+e}2,
$$
where $e$ is the parity of $3^{a'}d+b'$. Thus $b'$ remains in
$\mathbb Z[1/3]$. At every step the bit can be chosen to give
either parity on a selected arm because the slope is odd.
Using successive odd departures one arm at a time, we may
make every exponent nonnegative and every intercept integral.
Indeed after $s$ steps the power of three multiplying the
original value is $3^q$ with $q$ its odd count, and all other
denominators are powers of two. Once these integrality conditions
hold they persist.

Take two arms and use the one of lower exponent as the current
variable $X$. The other arm is $Y=3^aX+b$ with $a\ge0$ and
$b$ an integer. Only the parity of $X$ needs to be chosen at
each step.

* For nonzero even $b$, take $X$ even, giving $(a,b/2)$.
* At $b=0$ and $a>0$, take $X$ odd, giving
  $(a,(1-3^a)/2)$ with nonzero second entry.
* For odd $b$ and $a>0$, take $X$ odd and $Y$ even, giving
  $(a-1,(b-3^{a-1})/2)$.

This reaches $a=0$ in finite time. Interchange the arms if
needed to have $b\ge0$. Keep halving positive even $b$. For
positive odd $b$ take $X$ even, giving $(1,(3b+1)/2)$. Remove
twos from the second entry until its odd part $c$ remains,
then take $X$ odd. The new pair is $(0,(c-1)/2)$ with
$0\le(c-1)/2\le(3b-1)/4<b$. Thus the two affine expressions
become equal in finite time. This equality persists for any
continuation. Repeating until there is just one expression
proves the claim. The longer of two constructed cylinder
lengths can be used for both by extending the shorter one.

For the bounded table, [check_stages.py](check_stages.py)
gives the two representatives at each stage. The command
`python3 -B check_stages.py` checks 4,080 rational paths.
It verifies both the endpoint and the final exponent, hence
agreement for every lift. One way to search for short
representatives is to extend prefixes by both choices,
identify equal lists of distinct affine expressions, and
keep a bounded number of lists prioritizing few expressions
and small exponent spread. Failure of such a search would
not imply nonexistence.

## 3. Propagating one step

Fix $L_0\le L\le N$. Abbreviate $E=E_{N-1}$ and put
$D_L=M_L-M_{L-K}+KE$. For stage $2\le i\le n$, set
$$
       C=C_1\cup C_5,\qquad U=U_i,\qquad
       \sigma=\pi_L\eta_{i-1},\qquad \lambda=|\sigma|.
$$
Read $C$ by projection at this level. Its images
$U^r C$, $0\le r<m=2^{K_i-2}$, partition the odd residues.
Indeed in the coordinate $y+2^{i-1}$ the map is multiplication
by three on the odd units. Modulo $2^{K_i}$ it has order $m$
and two orbits, separated by the classes $\{1,3\}$ and
$\{5,7\}$ modulo eight. This follows from
$v_2(3^{2^s}-1)=s+2$ for $s\ge1$ by squaring. In particular
$C$ and $UC$ are disjoint.

Take the signed contributions of $\pi_L\mu$ to $\sigma$ as
labeled slots of equal branch weight $2^{1-i}$. At each
target, cancel contributions of opposite signs locally,
leaving slots of just the sign of that entry of $\sigma$.
Weights can be split. For each $y\in C$ pair as much of the
remaining weight at $y$ as possible with weight of opposite
sign at $Uy$. Let $b$ be the total amount in these latter pairs,
counted once per pair. The unpaired mass on $C$ is bounded by
$\|\sigma+U_*\sigma\|=2q_{i,L}$. Hence
$$
                     \lambda(C)\le b+2q_{i,L}.
$$

Push the **original** labeled slots by $T^{K_i}$ on their input
coordinates to precision $L-K_i$, then discard the labels.
The displayed pairs necessarily cancel there by §2. Indeed any
representative of $y$ supplies compatible lifts of the inverse
coordinates because each inverse expression has odd slope.
Each slot was used at most once in these pairs, and all labeled
copies at an input have total absolute weight equal to that of
the input. The pushed vector has norm at most $M_L-2b$.
By Folding (C43) it has norm at least $M_{L-K_i}-K_i E$.
Thus $b\le D_L/2$. None of the initial local cancellations
at individual targets have been charged to this estimate.

By $\|\lambda-U_*\lambda\|\le2q_{i,L}$, the mass of each
$U^r C$ is at most $\lambda(C)+2q_{i,L}$, telescoping over
disjoint consecutive translates. Summing over all $m$ gives
$$
                 q_{i-1,L}\le2^{K_i}(q_{i,L}+D_L/8).             \tag{C50}
$$
Iterating and using $K_i\ge3$ gives
$q_{1,L}\le A(q_{n,N}+D_L/4)$ by a geometric sum.
Folding (C42) and (C46), with $R_L=2q_{1,L}$, now give
$$
 \begin{aligned}
 M_j\le{}&1104(M_L-M_{L-10})+554 A q_{n,N}+139 A D_L\\
        &+M_L-M_{L-j-1}+(6073+j)E .
 \end{aligned}
$$
Average over $L=L_0,\ldots,N$. For every indicated $s$ the
sum of $M_L-M_{L-s}$ is at most $sM_N$. This proves (C48).
For invariant $\mu$ take $N$ to infinity, then $j$ to infinity,
to obtain (C49).

The power of the precision ratio in (C48) is still necessary
for every fixed $n$. Indeed $q_{n,N}\le q_{1,N}$ by contraction,
so the examples in Folding (C47) still apply.

## 4. A conditional quadratic length bound

This section alone takes the scalar pair estimate of
[PR 248, Angular §1 (3)][pair] as an input. For two integer
labels $3^g w+c$ at a common fresh binary Haar variable $w$,
with nonnegative integer grades and absolute residuals at
most $B$ from a common center, their probability of failing
to join in $u$ more dates is
$$
                 \ll (1+|g-g'|+\sqrt{\log(2+B)})/\sqrt u .
$$
A join means equality as affine labels in the unread variable.
The grade and residual calculation below follows the
compression argument in that source. **Adjacent** pairs in
grade order suffice here, which saves a factor in the union
bound.

Take $y$ Haar in either of the two required classes modulo
eight. The arms of §2 initially have $|a|\le i$, denominators
dividing $3^i$, and $|b|\le O(2^i)$ by their construction.
After $s$ steps let $w$ be the unread variable and put
$\beta_s=[y]_{2^s}/2^s$ with the least nonnegative residue.
A label $3^g w+c$ has residual $F=c-3^g\beta_s$.
At the next step its residual becomes $(3^e F+e)/2$.
Each parity $e$ is fair conditional on the current prefix
after the first three dates. Thus
$$
   \mathbb E(\sqrt{|F'|}\mid\text{prefix})
          \le \rho\sqrt{|F|}+1,\qquad
   \rho=(1+\sqrt3)/(2\sqrt2)<1 .
$$
No independence across arms is needed.

Take an even $t$ of order $C i$ with $C$ sufficiently large.
At time $t/2$ the event $G$ that every arm has seen at least
$i$ odd steps has complement probability $O(e^{-c i})$ by a
binomial tail and union over $2^{i+1}$ arms. The constant
$C$ can be increased so this probability is less than $1/4$
throughout. On $G$ all grades are nonnegative and intercepts
integral. Write $W_s$ for the sum of $1+\sqrt{|F|}$ over
**distinct** labels. Its expectation at $t/2$ is $e^{O(i)}$
with an upper exponent independent of large $C$, by summing
the displayed one-arm estimate.

From $t/2$ through $t$, on $G$ there are $O(i+t)$ labels
of bounded residual, by the unit spacing at each integer
grade. Outside a sufficiently large fixed bound the conditional
expectation of $1+\sqrt{|F'|}$ is at most
$\rho'(1+\sqrt{|F|})$ for a fixed $\rho'<1$. Mergers only
decrease the weight. Consequently
$$
 \mathbb E[\mathbf1_G W_t]
   \le (\rho')^{t/2}e^{O(i)}+O(i+t)=O(i)
$$
after increasing the fixed constant $C$ as needed.

On $G$ order the distinct labels at $t$ by grade. The sum
of the adjacent grade gaps is $O(i+t)$. Also the sum of the
remaining numerators in the scalar bounds for adjacent pairs
is $O(W_t)$, since each label occurs at most twice. If every
adjacent pair joins, the whole list joins. Given the prefix,
a union bound therefore costs $O((i+t+W_t)/\sqrt u)$.
After taking expectations on $G$, choosing $u=C'i^2$ for
a sufficiently large fixed $C'$ leaves positive probability
that the entire family joins. This supplies a cylinder of
length $t+u=O(i^2)$ in each required class. In particular
$A=2^{O(n^3)}$ is available subject to the scalar input.
The argument does not prove that the short bounded witnesses
of §1 extend with linear length.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/ANGULAR.md
