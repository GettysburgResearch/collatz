# Isolating a single input by ordinary Collatz mergers

**PROPOSED.** There are exact restrictions of the ordinary shortcut map on which a difference of two labels is a single spike. The first works for the eventual label, independently of distributional estimates. The second works for the finite parity predictor at each launch's own binary deadline. For descent we get a single-query spike with a larger density of free digits.

Use $T(2h)=h,\ T(2h+1)=3h+2$ and write $b(x)=\lfloor\log_2 x\rfloor+1$. All bits are numbered from zero at the low end. Polynomial degree always refers to multilinear degree on binary digits over an arbitrary field.

## 1. Exact isolation of every tripling difference

Let $f$ be **any** label invariant under $T$ on all positive integers, with values in a field. For $k\ge1$, fixed $v>0$ and $z\in\{0,1\}^k$, put
$$
   X=2^{4k+2}v+15\sum_{i=0}^{k-1}16^i z_i,\qquad
   Y=2^{4k+2}(3v)+45\sum_{i=0}^{k-1}16^i z_i.
$$
Then $Y=3X$ and
$$
     \boxed{f(X)-f(Y)=(f(v)-f(3v))\prod_{i=0}^{k-1}(1-z_i).}       \tag{1}
$$
Both inputs are literal projections. In particular 45 has bits at $0,2,3,5$, in different classes modulo four, and the two spare bits guarantee no overlap with the high word.

For zero $z$ simply halve. Otherwise remove the low zero nibbles from both inputs. If the first run of selected nibbles has length $a$, the resulting pair is $x,3x$, where
$$
                   x=2^r h-1,\qquad r=4a,\qquad h\equiv1\pmod4.
$$
This uses the two spare zeros if the run reaches the top. Then
$$
   T^r x=3^r h-1,\qquad T^r(3x)=3^{r-1}h-1.
$$
The second equality follows from the first three steps of $3x$, giving $9\cdot2^{r-3}h-1$, and $r-3$ odd steps. Two further steps bring both to $(3^r h-1)/4$ because the residues before these steps are respectively 0 and 2 modulo four. This is the same odd-run exit pattern used in [the earlier merger comparisons][M], applied here to a tripling pair. The paths have met by the common date $4k+2$.

**Application to the conjecture.** Let $f$ indicate ever reaching 1. If Collatz fails there is some $v$ with $f(v)=1,f(3v)=0$ by the following elementary form of [the directed reduction of PR 256][D]. If every hit implied a hit on tripling, then a hit at $8a-1$ would imply one at $4a-1$. Indeed $T(3(8a-1))=4(9a-1)$ and $T^2(4a-1)=9a-1$. For a hit $u$ prime to three, any $2^j4u-1$ would then hit. First multiply $2^j4u$ by a sufficiently large power of two to get $y\equiv1\bmod3$. Then $(y-1)/3$ is odd and hits by its first step, so $y-1$ hits. Repeatedly lower the power. For $a=3^j u$, $j$ steps from $2^j4u-1$ give $4a-1$. Strong induction now handles every input, because evens halve and $4a+1>1$ reaches $3a+1$ in two steps. This proves the implication used here. Only triplings of inputs $7\bmod8$ and $21\bmod32$ are required if $32\mid y$ is imposed in the second step.

For that single fixed witness $v$, at least one of the two octaves with bit lengths $4k+2+b(v)$ and $4k+2+b(3v)$ has exact degree at least $k$, for every $k$. This follows from (1) by uniqueness of multilinear representatives. Doubling preserves labels and prepends a fixed low zero, so degree on octaves is nondecreasing. Consequently if $d_n$ is the exact degree of the eventual label on bit length $n$ then
$$
   \text{Collatz fails}\quad\Longrightarrow\quad
      d_n\ge \left\lfloor(n-2-b(3v))/4\right\rfloor
      \quad(n\ge 6+b(3v)).                                      \tag{2}
$$
The field may even vary with $n$. A strict improvement below $1/4$ for the liminf of $d_n/n$ would prove convergence. There is no such upper bound here. The conclusion concerns exact degree. A single spike alone costs an exponentially small error under uniform sampling on the control cube.

## 2. A spike at the native parity deadlines

Set $P(x)=T^{b(x)}(x)\bmod2$. For $m=4k$, $k\ge1$, take
$$
    x=15\cdot2^{m-1}-1-\sum_{i=0}^{m/2-2}4^i z_i,\qquad
    y=2x+1,\qquad z_i\in\{0,1\}.
$$
Now each free bit occurs **just once per input**. Subtraction clears designated ones in a string of low ones. The bit lengths are $m+3,m+4$. Then
$$
             P(y)-P(x)=(-1)^{k+1}\prod_i(1-z_i).                  \tag{3}
$$
Indeed $T(y)=3x+2$, so the comparison is between $x$ and $3x+2$ with a common clock of $m+3$. For odd $u$, $T(3u+2)=3T(u)+2$. For $u\equiv2\bmod4$ the pair $u,3u+2$ merges after two steps, at $(3u+2)/4$. At the first selected $i$, put $j=2i$. The first $j$ steps from $x$ are odd, and
$$
       T^j x=3^j (x+1)/2^j-1\equiv 2\pmod4
$$
since $(x+1)/2^j\equiv-1\bmod4$ and $j$ is even. Thus every nonzero control gives equality.

For zero controls, $m-1$ odd steps leave $5\cdot3^m-1$ and $5\cdot3^{m+1}-1$, with four steps left. Since $3^4\equiv17$ and $3^8\equiv1\bmod32$, the residues are $(20,30)$ for odd $k$ and $(4,14)$ for even $k$. Four steps on these residues give parity pairs $(0,1)$ and $(1,0)$. This proves (3), so one of the two native tables has degree at least $m/2-1$. No degree monotonicity in the deadline is asserted.

## 3. A single bit-length descent query

Let $S_n(x)$ be one when the $n$-bit positive launch $x$ never drops strictly below itself in the first $n$ steps. Put $p=\log_3 2$. For all sufficiently large $n$, a raw subcube of dimension at least $pn-O(\log n)$ has exactly one survivor.

Choose $s=n-\lceil\log_2(n+1)\rceil-4$ and prescribe the first $s$ departures of a baseline by the counts $q_i=\lceil pi\rceil$ for $0\le i\le s$. Prescribe all ones from then through date $n-1$. This assigns the low $n-1$ input bits uniquely by the triangular parity bijection, and set the highest input bit to one. Each prefix through $n-1$ has strictly positive multiplicative growth by the count choice. At $n$ even a final halving leaves positive growth for large $n$ because the last $n-1-s$ prescribed steps multiply by at least $3/2$ each.

Free exactly the $q_s$ raw input bits $i-1$ where $i\le s$ and $q_i=q_{i-1}+1$. At the first changed bit the earlier departures stay fixed and the $i$th changes to zero. Indeed on a prescribed prefix of length $j$ the linear coefficient is $3^{q_j}/2^j$, so a change by an odd multiple of $2^j$ toggles the next departure. Hence $Q_i=q_i-1=\lfloor pi\rfloor$. For any such perturbed launch $w$, write
$$
     T^i w=3^{Q_i}2^{-i}(w+R),\qquad
     R=\sum_{\substack{a<i\\T^a w\ {\rm odd}}}
                            2^a/3^{Q_{a+1}}.
$$
Here $R\le i$ by the earlier baseline counts and the changed departure being even. Since $3^{Q_i}\le2^i-1$,
$$
       w-T^i w \ \ge\ 2^{-i}w-i \ \ge\ 2^{n-1-s}-s>0.
$$
Thus the first changed free coordinate determines the exact first drop date. In particular on this subcube $S_n$ is a single spike and both $S_n$ and its complement have degree at least $q_s$ over every field. This construction uses no analytic estimate on linear forms.

These identities do not simulate the repeated use of a gate output or show P-hardness of either prediction question. [Replay](check.py) verifies small instances using actual trajectories.

[M]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/sources/mergers.md
[D]: https://github.com/GettysburgResearch/collatz/blob/933133d6a7c9aacca5aba7cc085049c072ad0504/research/upper-trace-20261222/SINGLE.md
