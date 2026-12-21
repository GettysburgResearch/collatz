# Two programmable rounds already limit moving memory

**Proposed theorem, elementary.** Encode $w$ Boolean wires, offer independent NOT controls on those wires, then offer another independent round of NOT controls. Permit a completely different nonlinear description of the memory at each of the three boundaries. A block's entire departure word can depend on every wire. In the common-continuation model below, if either round can be run with any mask in at most $K$ shortcut steps per round, then
$$
                            w=O(\log(K+1)).
$$
Both rounds are required. There is no periodicity, fixed code, low-degree assumption, bound on fan-out, small gate arity or limit on the number of control choices. The proof uses the minimum of a **different physical trajectory for each row**. This works even when very large upward and downward excursions are both allowed.

The statement concerns a route to P-completeness of first descent. XOR itself is easy. The point is that a general-purpose programmable reversible circuit construction with this interface would also have to run these two simple layers. Encoding a particular deterministic computation directly into one launch need not give this interface.

## 1. Assumptions

All launches are ordinary positive integers for $T(z)=(3^e z+e)/2$, $e=z\bmod2$, and $Q_j$ counts odd departures through $j$ steps. Put $S=\{0,1\}^w$, $N=2^w$. Write $x+u$ for bitwise XOR in $S$. Take $K\ge1$ and $P\ge 6K+8$. At boundaries $i=0,1,2$ label $x\in S$ by
$$
                    (a_i(x),b_i(x)\bmod 2^P)
$$
with nonnegative integer exponent and arbitrary integer offset. Require injectivity of these pairs at the middle and final boundaries.

At round $i=0,1$ each control $u\in S$ has its own length $1\le k_i(u)\le K$, integer $q_i(u)$ and common integer input and output translations $r_i(u),s_i(u)$. For every $x,u$ there is a launch $X=X_i(x,u)$ such that, with $k=k_i(u)$ and $Y=T^k X$,
$$
 \begin{aligned}
    X &\equiv b_i(x)+3^{a_i(x)}r_i(u)                    &&\pmod{2^{P+k}},\\
    Y &\equiv b_{i+1}(x+u)+3^{a_{i+1}(x+u)}s_i(u)        &&\pmod{2^P},\\
    Q_k(X)&=q_i(u)+a_{i+1}(x+u)-a_i(x).
 \end{aligned}                                                       \tag{1}
$$
Call the actual count $p_i(x,u)$. This is the free-continuation count law of [Reuse](REUSE.md) with new codes at every round. One may take all exponents zero. The launches used in the two rounds need not concatenate. We ask for $P$ useful bits **after** a round and $P+k$ bits at its input, as for direct composition of $k$ shortcut steps. The incoming high bits use the same fixed integer offset $b_i(x)$ across controls. In a schedule with decreasing precision take any common output precision retaining injectivity at both boundaries. If only $P$ common bits are available before and after, the theorem still applies with $P-K$ in place of $P$ provided the codes remain injective there and the resulting precision meets the hypothesis.

We prove the explicit bound
$$
                 2^w \le 10^5(K+1)^{18}.                            \tag{2}
$$
Constants and the polynomial degree are inessential. There is no lower bound on $q_i(u)$ itself, and no upper bound on the absolute exponents.

## 2. Getting actual integer differences

For a word of $k$ departures with count $p$, write
$$
                2^k Y=3^p X+C,\qquad 0\le C<3^k .
$$
Indeed a further step of parity $e$ replaces $C$ by $3^e C+e2^k$, giving $C\le3^k-2^k$ by induction. Use $C_i(x,u)$ for each row.

First, $\max a_1-\min a_1\le K$. For $x,y\in S$, compare $p_0(x,u)-p_0(y,u)$ at controls $0$ and $x+y$. These differences are in $[-K,K]$ and their difference is $2(a_1(x)-a_1(y))$.

Color $x\in S$ by
$$
   (k_0(x),p_0(0,x),a_1(x),p_1(x,0),k_1(x),p_1(0,x)).
$$
Choose a largest color class $U$. Thus $m=|U|\ge N/(K+1)^6$. On $U$ both $a_1$ and $a_2$ are constant, the latter by (1) for control zero.

For either round $i$, take $x,y\in U$ as **controls**. They have equal length $k$, equal $q_i$ by (1) at state zero, and equal output exponents at labels $x,y$. Run both controls first on state zero and then on state $x+y$. In the second pair of runs the output labels exchange. On either fixed input label $z\in\{0,x+y\}$ the counts agree between controls. Also $a_i(z)+p_i(z,x)$ is constant across the two labels $z$ by (1). Hence the input translation difference after multiplication by the two equal slopes is identical in both comparisons. The output translations also cancel on subtraction. We obtain
$$
  2^{k+1}(b_{i+1}(x)-b_{i+1}(y))\equiv
   C_i(0,x)-C_i(0,y)-C_i(x+y,x)+C_i(x+y,y)
                                                  \pmod{2^{P+k}}.   \tag{3}
$$
The right hand side is an ordinary integer divisible by $2^{k+1}$. Thus every such difference has a signed integer representative of magnitude at most $3^K$ modulo $2^{P-1}$.

Fix one reference in $U$, and choose $D_x$ representing the middle difference from it as just obtained. We have $|D_x|\le3^K$, and $b_1(x)\equiv B+D_x\bmod 2^{P-1}$ with common $B$. Each value $D_x$ has multiplicity at most two. Indeed if a difference vanishes at this reduced precision, its short representative in (3) must vanish. The two labels can differ only in the top bit of $b_1$ because the middle exponent agrees. The same proof at the terminal boundary gives the useful implication
$$
 x,y\in U,\quad b_2(x)\equiv b_2(y)\pmod{2^{P-K-1}}
        \quad\Longrightarrow\quad b_2(x)\equiv b_2(y)\pmod{2^{P-1}} .       \tag{4}
$$
In particular each such terminal residue at precision $P-K-1$ also has multiplicity at most two on $U$.

## 3. One of four trajectories must pass through a small multiplier

For two distinct labels $x,y\in U$ put $u=x+y$. Compare the two **second-round** controls $0,u$ on those labels. Control zero preserves them and control $u$ interchanges them. For fixed control $v\in\{0,u\}$ both rows have the same count $p_v$ and length $k_v$. Use
$$
       M_v=3^{p_v}/2^{k_v},\qquad
       c_{v,z}=C_1(z,v)/2^{k_v},\qquad z=x,y .
$$
Taking the input difference within each control, clearing powers of two and adding with the output differences in opposite orientations gives
$$
     (M_0+M_u)(D_x-D_y)
                  =c_{0,y}-c_{0,x}+c_{u,y}-c_{u,x}.               \tag{5}
$$
Indeed after multiplying by $2^{\max(k_0,k_u)}$ this holds modulo $2^{P-1}$. The integer difference is at most $2^K(4\cdot 3^{2K}+4\cdot3^K)<2^{P-1}$ in absolute value. Hence this is an exact identity. In contrast to the comparison in (3), the two controls here can have very different multipliers.

For a given row $(v,z)$ let $M(j)=3^{Q_j}/2^j$ be its physical prefix multiplier and $\lambda_{v,z}$ its minimum, including time zero. Iteration gives
$$
          c_{v,z}/M_v=\sum_{j<k_v}\frac{e_j}{2M(j+1)}
                                  \le K/(2\lambda_{v,z}) .
$$
Consequently if $d=|D_x-D_y|>0$, at least one of the four rows has
$$
                              \lambda_{v,z}\le K/d .                \tag{6}
$$
This estimate uses the true multiplicative minimum on a trajectory. Its date is not prescribed by the control.

## 4. Counting all pairs across a median

For $m\ge8$ choose a median cut $h$ in the ordered list of $D_x$. With multiplicity at most two there are at least $m/4$ entries strictly on each side. There are at least $m^2/16$ unordered pairs strictly crossing the cut. Assign each such pair to its mask $u=x+y$, to one witness in (6), and to its dyadic scale $\delta\le d<2\delta$. There are at most $3(K+1)$ scales since $1\le d\le2\cdot3^K$.

Fix a mask, scale, witnessing control $v\in\{0,u\}$ and date $j$ and count $p$ at a witnessing minimum. There are at most $(K+1)^2$ choices for $(j,p)$. For these rows $z$,
$$
               |D_z-h|\le2\delta,\qquad M(j)=3^p/2^j\le K/\delta.
$$
We can replace the actual input by a common sufficiently large integer plus $D_z$, preserving it modulo $2^{P-1}$, since $a_1$ is constant on $U$ and the control is fixed. This preserves all physical words and preserves final states modulo $2^{P-K-1}$ by the affine formula. At date $j$ the additive term is between zero and $j/2$, since this is a multiplier minimum. Thus the new integer states at $j$ lie in an interval of length at most $4K+K/2$. If two states there agree, all later states agree on the new lifts. Their original final states agree modulo $2^{P-K-1}$, so the output labels have the same $b_2$ at that precision as all terminal exponents here agree. By (4) at most two such labels are possible. Distinct $z$ give distinct output labels and at a fixed mask $z$ identifies its unique crossing pair. Hence there are at most $12(K+1)$ crossing pairs for these fixed choices.

There are at most $N$ masks. Summing gives
$$
            m^2/16\le N\cdot 3(K+1)\cdot 2\cdot (K+1)^2\cdot12(K+1).
$$
Use $m\ge N/(K+1)^6$ to obtain (2), including its spare factors. For $m<8$ the same bound is immediate.

## 5. Consequences and limits

A programmable circuit family allowing a choice of any independent bit flips at two successive boundaries cannot have this form with polynomial step cost and sufficiently many distinguishable bits of continuation. A round may itself consist of many small gates, provided the three identities (1) hold at its ends. For instance they compose when the common continuations match and the intervening count differences telescope. All control choices are universally quantified. The proof does **not** apply merely because one execution contains two layers of NOT gates.

For a long uniform schedule there is a useful precision observation. Suppose every successive pair of rounds supports this interface with its own codes, length bounds $K_i\ge1$ per round, and available output precision at least the sum of the later bounds, retaining injectivity down to that precision. If $w$ grows faster than $\log(2+\sum K_i)$ then no pair can satisfy the precision inequality above. Consequently for every disjoint pair of successive rounds the sum of the remaining bounds is less than $6(K_i+K_{i+1})+8$. In reverse order, once this tail is at least 16, adjoining a pair grows it by a factor at least $1+1/12$. Thus only $O(\log(2+\sum K_i))$ rounds can occur. This observation requires the stated precision and distinguishability conditions at the boundaries. A large bit length of the positive launch alone does not enforce them.

[check_masks.py](check_masks.py) tests the identities on two moving two-bit interfaces from the five-label construction with variable middle exponents. This is a finite check of the mechanism. The implication for unrestricted polynomial time remains open.
