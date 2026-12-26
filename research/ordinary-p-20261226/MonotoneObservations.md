# Inverting a monotone observation at several ordinary dates

**PROPOSED.** A counterpart to [Displacement](Displacement.md) with potentially nonlinear observations and several unknown orbit states. This proof uses neither linear forms in logarithms nor periodic rational orbits.

Fix $d\ge0$ and dates $0=t_0<t_1<\dots<t_d\le N$ with $N\ge1$. Write $x_j=T^j x$ for the positive ordinary shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$. Take any integer-valued function $f$ on nonnegative integer tuples of length $d+1$, with nonnegative values, nondecreasing in each argument and strictly increasing in its **first** argument. The map
$$
                    x\longmapsto f(x,x_{t_1},\ldots,x_{t_d})
$$
can fluctuate with $x$. Nevertheless the fiber at any integer $h\ge0$ has size at most
$$
                    [3(N+1)]^{4d}.                    \tag{1}
$$
The bound is independent of the sizes of $h$ and of the coefficients of $f$. For given $h$ in binary, unary $N$ and a polynomial-time evaluator of the promised type, all solutions are listable in polynomial time for fixed $d$. Examples include arbitrary positive integer linear combinations and products of the shifted observations $1+x_{t_j}$. For strictly positive linear combinations we give a reduction to at most $d+1$ successive batches of ordinary parity queries with deterministic logspace processing in §3.

## 1. Recovering an intermediate state

Put $q_j=\sum_{i<j} e_i$ for the prefix odd count and $m_j=3^{q_j}2^{-j}$. Choose any $i$ minimizing $m_i$ on $0\le i\le t_d$. The exact identity
$$
              x_j=m_j(x+b_j),\qquad
              b_j=\frac12\sum_{s<j}e_s/m_{s+1}
$$
gives $0\le m_i b_j\le N/2$ for **every** $j\le t_d$. Hence with $a_l=m_{t_l}/m_i\ge1$ we have
$$
                  x_{t_l}=a_l(x_i+\epsilon_l),
                  \qquad |\epsilon_l|\le N/2 .
$$
Although the target orbit may have enormous rises, all these error bounds refer to a common scale.

Guess $i,q_i$ and the counts $q_{t_l}$ for $1\le l\le d$. There are at most $(N+1)^{d+2}$ such choices. Skip any choice giving an $a_l<1$. For this guess define
$$
            G(z)=f(\lfloor a_0 z\rfloor,\ldots,\lfloor a_d z\rfloor)
                          \quad(z=0,1,2,\ldots).
$$
This function is strictly increasing since $\lfloor a_0z\rfloor$ strictly increases and all other arguments are nondecreasing. It is at least $z$. Let $r$ be the largest nonnegative integer with $G(r)\le h$, discarding the guess if none exists. By monotonicity, the correct guess satisfies
$$
                  G(\max(0,x_i-N))\le h\le G(x_i+N).
$$
It follows that $|x_i-r|\le N$. There are at most $2N+1$ candidates for this intermediate integer. For the arithmetic version find $r$ by binary search in $[0,h]$.

## 2. A descending recursion on the number of dates

If $i=0$, test each proposed $x_i$ as the original launch directly. Otherwise compute the later observed values, those with $t_l\ge i$, by forward iteration from the proposed $x_i$. Substitute them into the corresponding arguments of $f$. The resulting observation still has the monotonicity properties and includes date zero. It has strictly fewer positive dates. Recurse at the same level $h$. Always verify the original equation on the returned candidate launches and remove duplicates.

At the base, a function of the first argument alone has at most one solution, found by binary search. For a correct launch one branch of every recursion is correct by §1. Choose the $d$ observed counts only once at the outset and retain them on the remaining prefix. For a correct profile, only $i,q_i$ and the candidate value have to be guessed anew. There are at most $d$ nontrivial levels, each with at most $(N+1)^2(2N+1)$ choices. Multiplying by the initial $(N+1)^d$ count profiles proves (1). All guesses that survive a search for $r$ have $x_i\le h+N$. Their iterates have bit lengths $O(N+\log(2+h))$, since one step can at most double a positive integer. This proves the time claim.

## 3. Bounded batches for positive linear observations

Take $f=\sum_{l=0}^d A_l x_{t_l}$ with arbitrary binary integers $A_l>0$. In §1 one may replace $r$ by
$$
                 \left\lfloor\frac{h}{\sum_l A_l a_l}\right\rfloor ,
$$
since the unfloored quotient is within $N/2$ of $x_i$. Testing within $N+1$ suffices. After substituting computed observations subtract their contributions from $h$ and discard negative residuals. The arithmetic and guesses are now logspace, using exact integer products, sums and divisions as in [Displacement §2](Displacement.md). A batch of ordinary binary-length parity queries gives all required states at a proposed suffix by that note's padding and the affine sum on a known word.

At each recursion level issue all these suffix queries in parallel. Their launches may use the previous levels' results. Make one last batch of direct launch queries to verify the original equation on every terminal candidate. There are at most $d+1$ batches. Each list has polynomial length, and for fixed $d$ the indices, substituted constants and candidate bits can be recomputed with logarithmic work space given read-only access to the preceding answer lists.

The reduction allows **adaptive batches**, with no claim of a deterministic uniform reduction to a single query. For a general nonlinear observation only the polynomial-time assertion is intended. The evaluator of $f$ may itself have substantial complexity. None of these bounds implies P-hardness of ordinary prediction.

## 4. Why the number of observations matters

Let $g_l=t_l-t_{l-1}$. For **any** prescribed dates with $d\ge1$, some positive integer linear combination with coefficient one on $x$ has a fiber of size at least
$$
                            \prod_{l=1}^d(g_l+1).                 \tag{2}
$$
Thus for fixed $d$ and comparable gaps with $t_d=N$, one gets $\Omega_d(N^d)$ solutions. With every date observed one obtains exactly $2^N$ solutions, one in each possible parity cylinder. This construction uses unrestricted coefficient and target sizes. It is not a polynomial-length encoding of an exponential list.

Put $m=t_d$. Choose one length-$m$ word for each possible count profile at the observed dates. The incremental counts can be chosen independently between zero and $g_l$, giving (2) different profiles. For a positive representative $x_w$ of the parity cylinder of a chosen word, the launch $x_w+2^m j$ for $j\ge0$ retains the word. Its observation at date $t_l$ increases by $2^{m-t_l}3^{q_{t_l}}j$.

Choose an odd radix $R>6^m$ and define
$$
                  b_w=\sum_{l=1}^d R^l 2^{m-t_l}3^{q_{t_l}}.
$$
The digits are smaller than $R$, so these are distinct. They are odd by the last term. Let $P$ be the product of the odd parts of all positive pairwise differences of the $b_w$. Use
$$
                     f=x+P\sum_{l=1}^d R^l x_{t_l}.
$$
On the chosen cylinders the values run through arithmetic progressions with differences $D_w=2^m+P b_w$. These differences are pairwise coprime. In fact any common prime divisor would be odd and divide $P(b_w-b_{w'})$, hence divide $P$ by construction. But then it could not divide $2^m+P b_w$.

The Chinese remainder theorem now gives arbitrarily large common values of these progressions. Different cylinders yield distinct positive launches. For $d=m=N$ no larger fiber is possible, since on each parity cylinder increasing the lift strictly increases every observed value. For fixed $d$ the number of selected words is polynomial in $N$ and one can take $R=6^m+1$, so even the product construction and one sufficiently large target use only polynomially many bits.


## 5. Checks

Run **python3 -B check_monotone.py**. The replay uses actual integer trajectories, both center choices, and a direct search through $1\le x\le h$ as the exhaustive comparison. The search is only a finite test, because the algorithm itself depends polynomially on the bit length of $h$.
