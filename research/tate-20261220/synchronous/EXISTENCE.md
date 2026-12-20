# A permanent minimum exists in each synchronized class

Use the score and units of [CLOCK](CLOCK.md). Write $x\sim y$ when
$E_t(x)=E_t(y)$ for some common time $t$.

**Theorem.** Each such class contains exactly one permanent start. Its
members attain the same finite minimum from some date onward, where
the date may depend on the member. There is no claim of a computable
last date from a bit length.

**Proof.** Two different permanent starts cannot meet since scores of
distinct units are unequal. For existence, a class contains either a
nonrepeating reference $x$ or a reference on a cycle. In the latter
case advance a member by a multiple of its eventual period long enough
to reach the cycle, thereby retaining the synchronized class.

Use the finite gain

$$
 G_t(x)=\sum_{i<t}\phi(E_i(x))
       =t\log2+\log E_t(x)-\log L_t(x),
 \qquad
 \phi(a)=\begin{cases}\log(1+1/(3a))&a\text{ odd},\\0&a\text{ even}.\end{cases}
$$

This telescopes. At the first meeting of $y$ and $x$ at $t$, a strict
improvement requires $G_t(y)>G_t(x)$. The first $t$ inputs of $y$ are
distinct. A repeat forces periodicity starting there, impossible for
a nonrepeating reference. For a periodic reference, rewind the meeting
by using a common multiple of the periods to see that the paths were
already equal at the first repeated state.

Thus $G_t(y)\le6000$ by the [uniform bound](TAIL.md). In the cyclic
case $G_t(x)$ grows without bound because every lap includes an odd
input, giving an upper bound on first meeting times of all improvements.

Otherwise take $k$ with $G_k(x)>0$ and $m$ with
$6000(243/256)^m<G_k(x)$. Each improvement first meeting at $t\ge k$
must visit a value $a<32^m$ at some $i<t$ by the same tail bound.
For fixed $a$, two such visits at dates $i,j$ on possibly different
paths would force $E_{i+r}(x)=E_{j+r}(x)$ for all sufficiently large $r$.
Hence $i=j$. From there the paths coincide, so the first meeting
times also coincide. There are finitely many possible $a$, giving a
bound in this case too.

Let $B$ bound all first meeting dates of strict improvements. The
optimizer at $E_B(x)$ stays optimal forever. Indeed a rival beating it
at any time beats $x$ at some time at least $B$, so must already have
met $x$ by $B$. Its advantage would already hold there. This contradicts
minimality.

[Gain.lean](Gain.lean) proves the score identities and inequalities.
[Existence.lean](Existence.lean) proves *existsPermanent*, with uniqueness
from *uniqueWin*. Both proofs use only finite orbits for comparisons.
In particular one never subtracts two divergent infinite gains on a cycle.

## The two phases of the trivial cycle

[Basin.lean](Basin.lean) proves *reduction*. **All positive integers reach 1
if and only if 1 and 2 are the only permanent starts.**

Here is a useful quantitative comparison, also checked there. At the
same time and endpoint a different positive start has score at least
$4/3$ times that of 1, or $6/5$ times that of 2, respectively. For
$x>2$ we have $L_{t+1}(x)\ge(9/5)L_t(Tx)$, while the one-step
multipliers at 1 and 2 are $3/2$ and 2. For the first comparison,
$Tx=2$ forces $x=4$ among the alternatives and gives exactly $4/3$.
Otherwise the previous margin gives $(9/5)(6/5)/(3/2)\ge4/3$.
For the second, only $x=2$ maps to 1 and $(9/5)(4/3)/2=6/5$.
This proves both margins inductively starting with time zero.

Thus 1 and 2 are permanent. Any start reaching 1 meets one of the two
at a common date, so a permanent such start equals 1 or 2. Conversely
every positive start eventually enters the units, as its first odd
step suffices. If the only permanent starts are 1 and 2, class existence
then gives convergence.
