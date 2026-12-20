# Identical short descent answers, different eventual mergers

**PROPOSED obstruction, source-qualified.** We change one or two transitions of the ordinary positive shortcut map. These are countermodels for an inference about the map, **not** counterexamples to Collatz. Most of the construction is elementary. To select the changed integers on actual successful trajectories we use [FLOW (1)][F]. The density conclusions use [LAGS §3](LAGS.md) and its inputs. The one-bit statements use [FLIPS](../landing/FLIPS.md) on labels of the original map.

## 1. What can be kept exactly

Let $T(2v)=v,\ T(2v+1)=3v+2$, $\gamma=\log_2 3$, and let $\ell(u)$ be the positive integer's binary length. For any map U write $G_U(u)$ for the first strict descent date through $\ell(u)$ steps, infinity if absent. We can also record the value at the first descent.

**Claim.** Fix arbitrarily large positive integers K, M, H, an arbitrarily small $\epsilon>0$ and any $1\le c<\gamma$. There is a map U on the positive integers with all of the following properties.

1. It differs from T at just **one odd input**. Its even rule, $1\leftrightarrow 2$ cycle, and all transitions through height K are unchanged. Any prescribed finite list of finite T-orbit segments can be preserved by increasing K. For every v we have $|U(v)/T(v)-1|<\epsilon$, with $U(v)>3v/2$ at every odd v.
2. For **every** v and $0\le j\le H$, $U^j v\equiv T^j v\pmod {2M}$. In particular all these parity bits agree. The congruences can include arbitrarily many binary and ternary digits.
3. **Every launch** has the same first strict descent date and the same first lower value for the two maps through $\lfloor c\ell(v)\rfloor$ steps. In particular $G_U=G_T$ everywhere.
4. U has an additional cycle of length $L>K$ entirely above K, with largest vertex less than three times its smallest. Its q odd departures satisfy $0<L-\gamma q<\epsilon$. Every vertex on this cycle actually reaches 1 under the original T.
5. The set losing eventual success has natural density d with $0<d<\epsilon$. Nobody gains success. Both eventual outcomes have positive density for U, even without assuming all starts succeed for T. On U the rate of changing the hit-1 indicator under a random middle-third bit flip is **exactly the generic limiting rate** $2(1-C)p_U(1-p_U)$ with $p_U$ its success density and C as in [LAGS](LAGS.md).

The extra cycle is obtained by redirecting b from $T(b)=z$ to x, already a T-image. There is an extra predecessor at x and one fewer at z. Here are two variants using **two** changed odd inputs. They preserve the entire indegree function, including the even and odd predecessor counts separately.

| Variant | Odd step inequality | First strict descent through $\lfloor c\ell(v)\rfloor$ | New cycle |
|---|---|---|---|
| I | Holds at every odd state on every failing trajectory | Identical except possibly for launches in a single interval $(b,a]$ with $a/b<1+\epsilon$ | $0<L-\gamma q<\epsilon$ |
| II | One exceptional edge on the new cycle | Identical for all launches | $-\epsilon<L-\gamma q<0$ |

All other conclusions persist. In variant II the product of the nominal factors is larger than one, which the exact shortcut rule forbids on a cycle. In variant I a failing trajectory cannot use the downward adjustment. In both variants the new cycle is reached from a set of positive density.

These constructions isolate a limitation of short-descent or merger data. They do **not** preserve the exact affine identity on the whole positive domain. In particular the exact encoder in [SIGNAL](../oracle/SIGNAL.md) still tests the original T, even when its descent questions are answered by U. For a vertex on the new cycle, every sufficiently padded question gives yes for both maps. The vertex never reaches 1 under U. Thus the inference from those exact descent data back to the source orbit needs arithmetic not supplied by properties 1–5.

## 2. Choosing two near launches

Write $M_*=2^{H+1}M$ and $r=v_2(M_*)$. Choose q,L as large as needed with
$$
 \delta=L-\gamma q,\qquad 0<|\delta|\ll\min(\epsilon,1),\qquad
 \gcd(2^L-3^q,M_*)=1 .
$$
Take the positive sign for the one-edge version and variant I, the negative sign for variant II. To obtain both signs, take q and L each congruent to 1 modulo the Euler totient of the part of $M_*$ coprime to 6. Irrational rotation in these progressions gives either sign arbitrarily close to zero. The difference of powers is $2-3$ modulo that coprime part, and is a unit at 2 and 3.

Use $L>r+4$. Put $u_0=0$ and
$$
             u_j=q-\lfloor (L-j)/\gamma\rfloor
                     =\lceil(j-\delta)/\gamma\rceil
                       \quad (1\le j\le L).
$$
The increments are binary, $u_1=1,\ u_{L-2}=q-1,\ u_{L-1}=u_L=q$. Prescribe a word w of length L by moving the first increment to the end. Thus the last three bits are $1,0,1$. For each ordinary x obeying w, let
$$
             b=T^{L-1}x,\qquad z=T^L x=(3^q x+B)/2^L
$$
where B is the positive affine numerator fixed by the word. Impose $x\equiv z\bmod M_*$ by taking
$$
                   (2^L-3^q)x\equiv B\pmod {2^L M_*}.           \tag{6}
$$
There is one residue class. Its reduction modulo $2^L$ enforces w by the parity bijection. In detail the unique residue realizing w solves that reduction, and the coefficient is odd. In particular b is odd and $z=(3b+1)/2$. In the swap variants we take $3\mid M_*$ by enlarging M, so $a=(2x-1)/3$ is another odd integer with $T(a)=x$. We may make this enlargement in all versions.

Write $\alpha=2^{-\delta}$. As x grows in this fixed class,
$$
 z/x\to\alpha,\qquad b/x\to2\alpha/3,\qquad a/x\to 2/3 .
$$
For $1\le j<L$ the limiting ratio of $T^{j-1}x$ to b is
$$
                2^{\gamma u_j-j+\delta}\in(1,3).                \tag{7}
$$
Indeed the exponent is $\gamma$ times the fractional part of $(L-j)/\gamma$. The ratios are pairwise different. Thus $x,Tx,\ldots,T^{L-1}x=b$ are distinct and lie in $[b,3b)$ for all sufficiently large x. The bit before b's departure is even and the one before that odd, so the end is an odd state followed by $2b,b,z$. In particular $3\nmid b$.

For $0\le j\le r$, $T^j z$ and $T^j x$ use identical first j branches since $z\equiv x\bmod 2^r$. All these values exceed both a and b for large x. To ensure this, choose $|\delta|$ small enough at the outset depending on r. For the fixed indices $1\le j\le r+1$ one then has $u_j=\lceil j/\gamma\rceil$, and the limiting ratios in (7) approach numbers strictly above one as $\delta\to0$. The ratios comparing the z arm or changing the denominator to a only gain factors tending to one as $\delta\to0$.

## 3. Keeping the old arm high and making it an actual success

Choose $c/\gamma<\beta<1$ and let $d_0=\lfloor\beta N\rfloor$ with $N\to\infty$ after fixing the word. On the class (6), $T^r z$ varies with odd slope
$$
                    A=3^{q+Q_r(z)}M_*/2^r ,
$$
where $Q_r$ counts odd departures and is fixed there. Require $T^r z\equiv-1\bmod 2^{d_0}$. This selects one further residue, making the next $d_0$ departures odd. The resulting launches and their later states are
$$
  x=x_0+2^{L+d_0} M_* v,\qquad
  T^{r+d_0}z=B_0+3^{d_0} A v,\qquad V\le v<2V,\quad V=2^{N-d_0},
$$
where $x_0$ is the least positive representative and $0<B_0=O_{L,M_*}(3^{d_0})$ by the all-odd formula. All of $x,z,a,b$ have length $N+O_{L,M_*}(1)$. The z trajectory stays above $\max(a,b)$ through date $\lfloor c\ell(\max(a,b))\rfloor$. Indeed it does so through r by §2, increases in the odd run and can then decrease by at most a factor two per step. Even the lower bound at the end of the permitted horizon relative to $T^r z$ is at least $2^{(\gamma\beta-c)N-O_{L,M_*}(1)}$ when the remaining dates are present.

We can choose a v such that z actually reaches 1. Apply [FLOW (1)][F] to the later states with the original success mark, which has positive mean by [LAGS §3](LAGS.md). The spacing $3^{d_0}A$ is odd, supported on fixed primes and bounded by a fixed power of V. Reducing $B_0$ to the standard residue moves the v interval by only $O_{L,M_*}(1)$ terms. The limiting proportion is positive. This is the only use of the individual progression theorem. All the earlier vertices, including a and b, therefore reach 1 under T. The path from a through x to b and then z and 1 has no repetition above the trivial cycle. In particular a lies outside the list in (7) and b is not revisited under T.

## 4. Changing the edge and checking every launch

In all versions put $U(b)=x$. In both swaps also put $U(a)=z$. Leave all other images unchanged. The list starting at x and ending at b now closes into the promised cycle. The changes are relatively smaller than $\epsilon$ by choice of $|\delta|$ and then N. For $\delta>0$ one has $x>z$ and $a>b$, giving an upward adjustment at b. Under a swap the adjustment at a leads to a successful path under U, because the original z path does not revisit a or b. For $\delta<0$ one has $x<z,\ a<b$. The congruence (6) gives $U(v)\equiv T(v)\bmod M_*$ at every v. Each composition loses at most one power of two of agreement, since T on each parity is affine over denominator two. Induction gives the stated H-date congruences.

If a first encounter with a changed edge is after a strict drop, the answer including its first value already agrees. Otherwise the launch v is no larger than that edge's source. In the one-edge version this gives $v\le b$. In variant II it also gives $v\le b$ because $a<b$. The downstream choices are the x list down to b and the z path. On either map both are at least b for the entire remaining horizon. The x list cycles on U and continues to z on T. Consequently neither path strictly drops from v within the deadline. For variant I the same argument applies whenever $v\le b$. Only $(b,a]$ can be affected, as claimed.

For a vertex t let $B_t$ be the original basin of first visits to t. The new cycle basin is $B_b$ in the one-edge version and $B_b\setminus B_a$ under a swap, since $B_a\subset B_b$. Both contain $B_{4b}$. Indeed the original path from a to b uses an odd predecessor of $2b$ and so never passes through $4b$. Conversely the path from $4b$ immediately hits $2b,b$ and cannot then reach a. The target $4b$ is coprime to three, giving positive density by [TAO (2)][T]. These are original successes. The unchanged path from 5 itself does not guarantee preservation of its entire basin, as an earlier visit to b could divert an orbit. We use $p-d>0$ as follows.

The original density of $B_b$ tends uniformly to zero as these successful b grow. Fix the finite cutoff from [LAGS §3](LAGS.md) at any desired small tolerance. All successful starts up to that cutoff have bounded forward orbits, while no failed start can hit b. Thus the indicator of visiting b vanishes through the cutoff for b sufficiently large. It has only one possible defective edge. The uniform estimate there applies. Taking the tolerance below both $\epsilon$ and half of p proves the desired bounds on d and $p_U=p-d$. The new hit-1 mark is a Boolean label of this mean, invariant under the original T outside a finite set. Therefore [FLIPS (2)](../landing/FLIPS.md) applies **without changing its proof or its map**, giving the rate in §1.

The same reasoning makes bounded tests of U success by date $5n$ agree with its eternal label outside $o(1)$ of the ordinary n-free-bit octave. Outside a changed-edge basin this follows for T by [BINARY §5](../landing/BINARY.md). The only additional successful route under a swap first hits the fixed a and then takes a fixed time to 1, so the same arrival bound applies. The extra component also gives a positive probability in the lag anomaly of [LAGS (1)](LAGS.md). We prove this directly on a fixed subfamily of the new cycle basin.

## 5. A lag witness without a cancellation assumption

For either swap every original hit of $4b$ has the same path to b under U as under T, namely first arrival at $4b$ followed by two halvings. Indeed a prior hit of a or b would put $4b$ later on their original paths, excluded above. Use the fixed first-arrival character argument [LAGS §4](LAGS.md) for the target $4b$ with modulus L. It applies to any fixed target with positive density, using its own membership label in FLIPS and first clock in CLOCKS. Thus a limiting mass
$$
            (1-C)\operatorname{dens}(B_{4b})^2 (1-3/L)>0
$$
of pairs both reach that target with clock difference outside $0,1,-1$ modulo L, by time $5n-2$ on both arms. Such pairs meet by $5n$ under U, but no meeting can have a lag within one of zero. Any such meeting would persist upon advancing equally to the cycle, contradicting the residue difference. This also proves the stated obstruction for the one-edge version.

[Finite checks](check_swap.py) illustrate the construction. Their role is to check the modular arithmetic and finite changes. They do not certify any density theorem.

[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[T]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md
