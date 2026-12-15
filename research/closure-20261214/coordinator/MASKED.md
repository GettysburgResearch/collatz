# A 31-step drop with a growing detour even after pruning

**Proposed theorem with an exact finite check.** The obvious repair of the problem in [DETOUR](DETOUR.md) still has unbounded overhead. Let $K_{\ge x}$ be K with every term below the initial row index x removed **at every iteration**. Use either the original coordinates of [START §2](../START.md) or the compression of [LEADING](../algebra/LEADING.md).

For arbitrarily large $X$ there are $\gg X^{1/10}$ starting rows $x\asymp X$ for which

* $x-1$ first drops at positive shortcut step 31,
* a combination of eight or fewer individual equations proves descent using indices $<150x$, and
* row x of **every nonzero polynomial** of degree at most $c\log x$ in $K_{\ge x}$ survives, with $c>0$ absolute. Iterating from x reaches an index $>x^{1+1/125}$ within that depth (taking a suitable common logarithmic depth as specified below).

The mechanism is a pair of visits to the same large index at **different** depths. Individually chosen equations cancel the two visits immediately. The successive powers carry their difference to larger and larger indices. Nothing here obstructs unbounded depth or proves that all individual equations suffice in general.

## 1. Construction and calculation

Take a large h, put $R=18h$, $X=2^{20h}$ and choose
$$
 X/2\le Z<X,\qquad 2^R\mid Z,\qquad
       256Z\equiv1101+2\cdot3^{14}\pmod{3^{15}}.
$$
The Chinese remainder theorem gives $\gg X^{1/10}$ choices. Define
$$
 \begin{array}{ll}
 x=2^{14}(256Z-1101)/3^{14}, & q_i=(9/8)^i Z-4\quad(0\le i\le h),\\
 y=128Z-550,  & w=96Z-412,\\
 d=36Z-154, & e=9Z-38,\\
 f=27Z/4-28, & g=81Z/32-10,\\
 u=Z/48, & p=81Z/128-2.
 \end{array}
$$
Here $Z\equiv3\bmod9$, all variables are positive even integers, and all except $u,e,p$ are $2\bmod6$. The exceptions are $4\bmod6$. We have $x/Z\to2^{22}/3^{14}$ and
$$
                \max(2u,p)<x<\min(y,w,d,e,f,g,q_0).
$$
The first fourteen positive steps from $x-1$ are odd, reaching $256Z-1102$. The negative-magnitude reference sequence from 1102 is
$$
 1102,551,826,413,619,928,464,232,116,58,29,43,64,32,16,8,4,2,1.
$$
The positive orbit follows its parities for the displayed steps, with its coefficient of Z multiplied by $3/2$ on odd departures and $1/2$ on even ones. Through shortcut step 30, from step 14 onwards, the smallest coefficient is $243/256$ at step 30. At step 31 the value is $243Z/512-2<x-1$.

The raw binary rows are
$$
 \begin{aligned}
 K(x)&=\{y,q_0,u\}, & K(y)&=\{w\},\\
 K(w)&=\{d,e,q_1\}, & K(e)&=\{f\},\\
 K(f)&=\{g,p\}, & K(d)&=K(g)=\varnothing,\\
 K(q_i)&=\{q_{i+1}\}\quad(0\le i<h).
 \end{aligned}                                                        \tag{1}
$$
The verification is given below. With the projection J of LEADING, e is replaced by $2e$, having the identical row, p is deleted, and u still goes below x. All other entries stay. Adding the eight equation rows at
$$
                       x,y,w,d,e,f,g,q_0
$$
leaves only x and terms below x. In compressed coordinates use $2e$ in place of e. In particular, the occurrence of $q_1$ from w and the other occurrence from $q_0$ cancel. All indices here are below $150x$.

After pruning, row x of the j-th power for $1\le j\le h+1$ contains $q_{j-1}$, and also $q_{j-2}$ when $j\ge3$. The remaining terms at depths one through five are respectively
$$
                   \{y\},\quad\{w\},\quad\{d,e\},\quad\{f\},\quad\{g\},
$$
with the same substitution for e in compressed coordinates. Thereafter there are no others. All $q_i$ are distinct from the listed terms and from x. For example, their leading slopes in Z have numerator $9^i$ and denominator $8^i$, and $Z$ clears these denominators with at least $15h$ powers of two left. Thus the last $q_{j-1}$ in a polynomial of positive degree j has nothing to cancel it. At degree zero the assertion is immediate. Take the depth $h+1\asymp\log x$. The claimed size follows from $(9/8)^{125}>2^{20}$. More precisely, any $c<1/(20\log 2)$ works for survival, and one can take $c$ close enough to this value that $q_{\lfloor c\log x\rfloor-1}>x^{1+1/125}$ as well.

## 2. Verification of (1)

Use the elimination of multiples of three from LEADING, including its equations (5) and (6). The rows at d and g are zero by their residues modulo eight. For w and f the last argument can be omitted by (5), since the last odd numbers are $216Z-927$ and $243Z/16-63$, both $1\bmod4$. For the $q_i$ use [DETOUR §3](DETOUR.md) directly, since $q_i+4$ is divisible by $2^{R-3i}$ and $q_i\le2^{20h}(9/8)^i$.

In all remaining eliminations let $N=aZ-b$ be the multiple of three under consideration. The following list gives **all** grade matches $(j,m)$ at each such N.

| N | Matches |
|---|---|
| $(2/3)^r(256Z-1101)$ for $2\le r\le13$ | none |
| $(2/3)(256Z-1101)$ | $(2,3),(13,735)$ |
| $256Z-1101$ | $(1,2),(3,6),(8,78),(13,1102)$ |
| $192Z-825$ | $(1,2),(7,58),(12,826)$ |
| $3Z/2-6$ | $(2,3)$ |
| $144Z-618$ | $(2,3),(4,11),(6,43),(11,619)$ |
| $9Z/4-9$ | $(1,2)$ |
| $27Z/2-57$ | $(1,2),(7,58)$ |
| $81Z/8-42$ | $(2,3),(4,11),(6,43)$ |
| $aZ$ with $a=1/32,3/64,9/128,27/256,81/512$ | none |

Indeed apply the child rule $(N+m-1)/2^j$. At x the grade-13 contribution from the penultimate argument gives u, while the last argument gives y, an odd unit, $q_0$ and $Z/32$. For y the grade-seven child $3Z/2-6$ yields only an odd unit. For w the grade-six child $9Z/4-9$ yields $q_1$. The other multiples of three requiring elimination are covered by the last line. Odd units give zero.

For completeness, all the finite calculations are in [masked_check.py](masked_check.py). Write $1+b=A/C$ in lowest terms. Here $A<2^{26}$, $C\le3^{13}$ is odd, and $S_-^{32}(A/C)\in\{1,5,7,10\}$ with intermediate values positive. These 21 checks use just the rational odd-denominator rule of DETOUR. Through grade 120, the only candidate is $m=1+((AC^{-1}-1)\bmod2^j)$, tested directly by first visit. Above that grade put $r'=\min(j,R-10)$. Since the denominator of a has at most nine powers of two, $m=A/C+2^{r'}v/C$ with integer $v\ge0$. Equality $v=0$ cannot give such a grade by the 32-step check. As in DETOUR (2), writing k for the odd count through $r'$ steps,
$$
          2^{j-r'} > (3/2)^k/C,\qquad
          k\ge 2\lfloor(r'-32)/3\rfloor .
$$
For $r'=j$ this contradicts $(3/2)^{58}>3^{13}$. Otherwise it contradicts $j\le20h+O(1)$ for large h. This proves the list. The script also compares all rows and both masked iterations at ten finite lifts.
