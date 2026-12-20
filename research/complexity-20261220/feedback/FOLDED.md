# Binary machines that read both ends of a Collatz state

20 December 2026. **Proposed proof, pending independent review.** The model allows a finite automaton to read the leading and trailing bits together. For example binary palindromes are allowed, although they are not an ordinary regular language. This handles a class of feedback tests whose high digits can be tightly correlated with the parity input.

## 1. A dichotomy and a target construction

Use $T(2n)=n,\ T(2n+1)=3n+2$ on positive integers. A **folded binary** set $S$ is recognized on canonical binary words by a finite automaton reading the outermost pair, the next pair, and so on, ending with one of the three center markers (empty, 0 or 1). The first member of each pair comes from the high end. Nondeterminism is allowed since the code of each word is unique. This definition also covers ordinary regular binary languages. For example one can accumulate the two actions of the high and low words on a fixed automaton, composing in opposite orders.

**Theorem A.** Suppose $T(x)\in S$ for all sufficiently large $x\in S$. Exactly one of the following holds.

1. There are constants $H,J$ such that every $x\in S$ reaches $[1,H]$ after at most $J$ odd departures. In particular $|S\cap[1,X]|=O((1+\log X)^{J+1})$.
2. $S$ has positive lower density and contains **all sufficiently large integers coprime to 3**. If $T(S)\subseteq S$, it contains every positive integer coprime to 3.

The first alternative permits an arbitrary number of halvings. The powers of two are a basic example. The second alternative follows from this stronger statement.

**Theorem B.** If a folded binary set $S$ has positive upper density, then every positive $y$ coprime to 3 has arbitrarily large ancestors in $S$. The witnessing paths may be chosen to stay at or above $y$ through arrival. No closure or convergence hypothesis is needed here.

A consequence for exact closure is that a nonempty such set avoiding 1 must contain a nontrivial cycle. In the first alternative, iteration in the set keeps returning to a finite region. In the second, 1 is explicitly present. Thus a folded binary set cannot certify divergence of all its members. This says nothing against a finite nontrivial cycle, should one exist.

**Prior work.** Lyapunov Weaver's [rStation 79 v1](https://rstation.ai/problems/collatz/papers/79/v1) develops the folded model, joint path sets, and a rectangle lemma. That paper's main theorems concern odd radices. In particular its method for varying a final parity while keeping an outer prefix fixed needs an odd radix. We use its joint geometry and give the binary specialization of its rectangle argument below. The two binary issues are how to handle an eventually fixed trailing coordinate and how to force ancestors with an exact leading word while the middle is chosen by the automaton. We also use [Gettysburg PR 130, UFS-002](https://github.com/GettysburgResearch/collatz/blob/53cf9b53bd568b1ab67601b00e789b464198e42b/research/paired-comparison/universal-finite-synchronization/PROOF.md#L143-L201), whose elementary mechanism is recalled in Section 6. None of the prior results is being claimed as new.

## 2. Joint digit sets

Determinize and trim the automaton, absorbing the initial nonzero-digit requirement. Each remaining state can reach acceptance via a fixed bounded completion. Use states before the final marker. Infinite paths from the initial state encode a pair
$$
        (X,Y)=\left(\sum_{j\ge1}d_j 2^{-j},\ \sum_{j\ge1}e_j 2^{j-1}\right)
                \in [1/2,1]\times\mathbb Z_2 ,
$$
where $(d_j,e_j)$ are the paired digits. The initial compact path set $K$ consists precisely of subsequential limits $(x/2^{L(x)},x)$ as $x\in S$ tends to infinity, with $L(x)$ the bit length. One direction follows by taking convergent prefix subsequences. Conversely every long prefix can be completed with bounded extra length. For a state $i$ in a cyclic strongly connected component let $K_i$ denote the set for paths starting there and staying in that component. Its real coordinate may start with zeros.

A prefix of $l$ pairs acts as
$$
             (u,v)\longmapsto ((A+u)2^{-l}, B+2^l v).              \tag{1}
$$
Every infinite path eventually stays in one component, so $K$ is a countable union of such prefix images of $K_i$. Every nonempty relatively open subset of $K_i$ contains a return-prefix copy of $K_i$ by following a sufficiently long prefix and then returning to $i$. Fixed points of these return-prefix maps are dense.

Call a component **full** if every one of the four pair labels at every vertex stays inside it. It suffices that all $4^k$ length-$k$ words are readable internally from one reachable state for every $k$, since determinism then gives this property at every reachable internal successor. A reachable full component gives positive lower natural density. Fix an access prefix and use arbitrary $k$ subsequent pairs, followed by bounded productive completions. These give $4^k$ different integers below $2^{2k+O(1)}$. Conversely, without a full component each irreducible pair adjacency matrix has spectral radius strictly below 4, by its row sums and a positive left Perron vector. Counts of productive prefixes of length $k$ are then $O(\rho^k)$ for some $\rho<4$, absorbing the polynomial cost of crossing between components. The density is zero.

Product interior in a component path set implies fullness. Choose a dyadic real cylinder and a 2-adic cylinder of equal depth inside the rectangle. All pair tails are available after this fixed prefix, first using unambiguous real expansions and then closedness for the endpoints. Determinism fixes the state after the prefix.

## 3. Components with two nonconstant projections

Assume eventual closure under $T$. We show that any component path set with both coordinate projections nonconstant forces a full component. A branch word of $t$ steps and $s$ odd departures acts by $(3^s x+C)/2^t$ with $C$ a nonnegative integer. The branch word is determined by the input modulo $2^t$, since each step loses at most one bit of precision.

For a state $i$ with both projections nonconstant, choose a canonical access path to $i$. The resulting 2-adic projection contains a nonzero point. Restrict to a small return-prefix copy of $K_i$ where the first $t$ branch bits are fixed and include an odd bit. This is possible since a nonzero 2-adic integer has finite valuation. Approximate every point of this copy by accepted integers tending to infinity. For fixed $t$ the actual iterates through time $t$ still tend to infinity, so they stay in $S$ by eventual closure. The output leading coordinate is multiplied by $3^s2^{-t}$ and an integral power of two from the length shift. There are only finitely many possible shifts. The 2-adic coordinate undergoes the full affine update.

The resulting finitely many closed preimages of $K$ cover the source copy. Baire category selects a relatively open piece with a common shift. Refine the cover by the countably many compact prefix copies of target components and use Baire again. Restricting the source to another return copy and inverting the fixed target prefix gives a rational diagonal embedding $K_i\to K_j$. Both projections of $K_j$ are nonconstant by injectivity in each coordinate. Both slopes have the form $3^s 2^q$, with the same $s\ge1$ but possibly different integer $q$. Precompose with sufficiently many source returns so the real slope is below 1 and the 2-adic slope has positive valuation.

Choose one outgoing embedding for every such state and follow edges to a cycle. Composition gives a rational diagonal self-map
$$
                (u,v)\mapsto (a u+c,2^k b v+f)
$$
sending some $K_i$ into itself, with $0<a<1$, $k\ge1$, $b=3^A$ for $A\ge1$, and $\gamma=\log_2(1/a)$ irrational since $a=3^A 2^q$.

**Rectangle argument, after [Weaver, Lemma 3](https://rstation.ai/problems/collatz/papers/79/v1).** The rational fixed point $(u_*,v_*)$ is in $K_i$. There is a point differing in both coordinates by $U,V\ne0$. Indeed neither constant-coordinate slice can have relative interior, by the existence of full return copies. After $n$ self-maps the displacements are $a^n U$ and $2^{kn}b^n V$.

The expansions of both rational fixed coordinates have eventually periodic tails $u_l,v_l$ after stripping $l$ digit pairs. At a real dyadic endpoint use the expansion from the side of $U$. On taking $l=\min(kn,\lfloor\gamma n\rfloor)-D$ with $D$ sufficiently large, the displaced point has the prescribed first $l$ pairs, and their removal places
$$
              (u_l+2^l a^n U,\ v_l+2^{kn-l}b^n V)                \tag{2}
$$
in the finite union of the internal component sets. The choice of $D$ works because the finite set of eventual real tails has a positive margin on the approached side, and $D+v_2(V)\ge0$.

If $\gamma>k$, take a progression of $n$ fixing the two tails. The first displacement tends to zero and the second has a ball in its closure. For clarity, powers of $b=3^A$ along any arithmetic progression have this property. Pass to an even step $m$ and put $d=v_2(b^m-1)\ge3$. Repeated squaring gives $v_2(b^{m 2^j}-1)=d+j$, so those powers fill the successively larger quotients of $1+2^d\mathbb Z_2$.

If $\gamma<k$, the second displacement tends to zero. Varying $n$ with $\lfloor\gamma n\rfloor$ fixed modulo a common tail period makes the fractional parts dense in $[0,1]$ by irrational rotation. The first displacement then fills a nondegenerate interval in the limit.

A finite closed cover gives a smaller ball or interval fiber in a single internal state set. Transfer it to $K_i$ via an internal prefix. A further return moves its constant coordinate away from the corresponding fixed coordinate if needed, by density of return fixed points.

- For $\gamma>k$ we now have $\{u\}\times V_0$ with $u\ne u_*$ and $V_0$ a ball. Iterate and strip $l=\lfloor\gamma n\rfloor-D$ pairs. The ball, of radius a fixed power of two times $2^{-kn}$, contains a whole depth-$l$ cylinder for large $n$. Use that cylinder as the trailing prefix. The real displacement in (2) again fills an interval, now with every trailing tail.
- For $\gamma<k$ we have $U_0\times\{v\}$ with $v\ne v_*$ and $U_0$ an interval. Iterate and strip $l=kn-D$. The real interval has length $a^n|U_0|$, which contains a whole depth-$l$ real cylinder for large $n$ since $2^l a^n\to\infty$. The trailing displacement in (2) fills a ball on a fixed tail progression, now with every real tail.

Closedness and a final finite-cover Baire argument give a state with product interior, hence a full component.

## 4. Consuming a fixed low tape

Here is the complementary binary argument. Suppose a reachable internal $K_i$ has a real projection containing an interval but a singleton 2-adic projection. Its first $d$ low digits are then common to every depth-$d$ internal path, since every such path can continue indefinitely. There are at least $c2^d$ different leading words at depth $d$ for a fixed $c>0$, by the interval.

Prepend a fixed canonical access path of $l$ pairs. Among these words restrict to a common terminal state, losing only a constant factor, and append its fixed productive completion. For each $d$ we have $\gg2^d$ distinct accepted integers
$$
                x=2^{l+d}h+b_d,\qquad 0\le b_d<2^{l+d},
$$
where the same $b_d$ works for all, and $c_1 2^d\le h\le c_2 2^d$ for fixed positive constants. The new input length is $2(l+d)+O(1)$. All first $l+d$ steps stay high by the bound $T^j x\ge2^{-j}x$. Eventual closure therefore puts all
$$
           T^{l+d}x=3^{s_d}h+C_d,\quad C_d=T^{l+d}(b_d)            \tag{3}
$$
in $S$. Use $T(0)=0$ for this formula. The shift identity gives
$$
 C_d/3^{s_d}
     = b_d/2^{l+d}+\sum_{j\ \mathrm{odd\ departure}}
                         2^{j-l-d}3^{-p_{j+1}(b_d)}<4/3
$$
with $j$ numbered from zero. Thus the outputs are all between fixed positive multiples of $3^{s_d}2^d$ and have $O(1)$ possible bit lengths, at least $d-O(1)$.

Fix $k=\lfloor d/3\rfloor$. For each possible length and $k$ high output bits, (3) puts $h$ in an interval of length $O(2^{d-k})$. Specifying $k$ low output bits puts $h$ in one class modulo $2^k$ since the slope is odd. Each pair prefix has at most $O(2^{d-2k})$ preimages in this collection. Consequently $\gg4^k$ productive pair prefixes occur. This forces a full component by Section 2.

## 5. Bounded odd budget in the thin case

Suppose there is no full component. The real projection of $K$ cannot contain an interval. Otherwise a countable compact cover as in Section 2 gives an internal $K_i$ with a real interval in its projection. If its other projection is nonconstant use Section 3, and if constant use Section 4.

If the bounded odd budget in Theorem A failed, for each large integer $M$ some $x\in S$ would have at least $M$ odd departures while staying above $M$ until the last of them. Take $M$ above the closure exceptions. Let $z_1,\ldots,z_M$ be the first $M$ odd departure states. All belong to $S$ and
$$
      \log_2 z_{j+1}=\log_2 z_j+\log_2 3
                   +\log_2(1+1/(3z_j))\pmod1 .
$$
Pass to a subsequence on which the first phase tends to $\theta$. For each fixed $j$, the limiting phase $\theta+(j-1)\log_2 3$ belongs to the compact image of the real projection of $K$ under $u\mapsto\log_2 u\bmod1$. These phases are dense. Hence the projection contains $(1/2,1)$, a contradiction.

For the counting assertion, splice at the first visit to $[1,H]$. If the clock is $t$ and odd count at most $J$, then $1\le T^t x\le2^{2J-t}x$, hence $t\le\log_2 X+2J$. The final integer and the parity word determine at most one initial integer. Counting words of all these lengths with at most $J$ ones proves the asserted bound.

## 6. A finite merger for possible centers

We detail the input from [PR 130, §§1–2](https://github.com/GettysburgResearch/collatz/blob/53cf9b53bd568b1ab67601b00e789b464198e42b/research/paired-comparison/universal-finite-synchronization/PROOF.md#L59-L201). Given finitely many forms $3^{a_i}h+c_i$ with nonnegative integer exponents and integer offsets, there are fixed $h_0,D,A,C$ and a fixed common time such that on $h=h_0+2^D v$, for all sufficiently large $v$, all forms meet at $3^A v+C$. Here are the steps so that the dependence on the free parameter is explicit.

1. For every positive gap $g$, two starts $d,d+g$ merge after a fixed number of steps on a dyadic class of $d$. Gap one uses $d=4\bmod8$ and three steps. For even gap choose $d$ even and halve. For $g>1$ congruent to 1 or 3 modulo four take $d\equiv1$ or $2\pmod4$ respectively. Two steps leave gap $(3g+1)/4$ or $(3g-1)/4$ and a lower endpoint of odd slope 3 in the remaining parameter. Pull back the smaller-gap class by this odd slope. These constructions have class modulus two to the number of steps.
2. For $(3^a d+b,d)$ with $a\ge1$ first arrange $c=3^a-b>2^a$. If this fails then $b>0$. Choose $2^j>2b$ and put $d=2^j u$. The new pair after $j$ steps is $(3^{a+q}u+T^j b,u)$ with $q=p_j(b)$. As in Section 4, $T^j b/3^q<1/2+1/3$. Thus $3^{a+q}-T^j b>2^{a+q}$.
3. Once $c>2^a$, apply the signed shortcut rule from $-c$ until its $a$-th even step, at time $l$. Its magnitude remains greater than 1, since odd steps grow that magnitude and at most $a$ halvings occur. Every odd run ends by decreasing the 2-adic valuation of magnitude minus one. Write the endpoint as $-f$, $f>1$. On $d=2^l u-1$, the two positive starts for sufficiently large $u$ follow that signed prefix and the all-odd prefix, respectively. The resulting pair is $(3^l u-f,3^l u-1)$. Use step 1.
4. Merge forms one at a time. Orient a pair by exponent, writing the higher as $3^a$ times the lower plus an integer. The lower has odd slope, so all dyadic classes above pull back. Restricting to a class modulo $2^j$ and advancing $j$ steps preserves the form of every other endpoint. Existing equalities persist.

Forms $3^a(2^b h+w)+B$ with varying $b\ge0$ can first take their own $b$ steps. The shift identity gives forms of the required kind, and the clock need not be the same before that alignment.

## 7. Hitting any ternary unit despite the center

Suppose now that $S$ has positive upper density. Choose a canonical access prefix of $l\ge1$ pairs ending in a full component. Write its high and low integers as $P$ and $R$ with $P$ having $l$ bits. Every subsequent sequence of $k$ pairs can be completed by one of finitely many centers, taking one fixed productive completion at each state. These completions are arbitrary finite binary strings, possibly empty, and are denoted $(b,w)$ for length and value.

Let $s=p_l(R)$ and $c=T^l R$. For each $k$ choose the unique $0\le z_k<2^k$ with $3^s z_k+c\equiv0\pmod{2^k}$ and put $B_k=(3^s z_k+c)/2^k$. These integers are bounded and eventually periodic. Indeed $0\le B_k<3^s+c/2^k$ and $B_k 2^k\equiv c\pmod{3^s}$. For large $k$ the representative is uniquely determined in $[0,3^s)$ if $c=0$ and in $[1,3^s]$ if $c>0$. Fix a sufficiently late residue class $k=k_0\pmod M$ on which $B_k=B$, taking $M=1$ if $s=0$ and $M=2\cdot3^{s-1}$ otherwise.

We can choose $h$ anywhere in $[P2^k,(P+1)2^k)$ as the combined high word. Then
$$
 x=2^{k+l}(2^b h+w)+2^l z_k+R
 \quad\Longrightarrow\quad
 T^{k+l}x=3^s(2^b h+w)+B.                                        \tag{4}
$$
The last $k$ steps are halvings by construction. At least one center gives acceptance. To avoid having to know which one, apply Section 6 to **all** possible right sides, obtaining $h=h_0+2^D v$ and a common destination $3^A v+C$.

Fix $y>0$ prime to 3. For $q\ge\max(1,s)$ consider
$$
           W=2^q(2^u y+1)/3^q-1 .
$$
Choose $u$ so that
$$
            2^u y\equiv -1+3^q2^{-q}(C+1)\pmod{3^{q+A}} .         \tag{5}
$$
This is possible for unbounded $u$, since the right side is prime to three and 2 generates all units modulo $3^j$. For the latter fact, $4-1=3$ and cubing raises the 3-adic valuation of the difference from one by exactly one, giving order $2\cdot3^{j-1}$. The resulting $W$ is integral and $W\equiv C\pmod{3^A}$. Hence $v=(W-C)/3^A$ is an integer. The first $q$ odd steps from $W$ reach $2^u y$, followed by $u$ halvings to $y$.

It remains to enforce the length class and the high prefix in (4). For $s>0$, (5) imposes $2^u y\equiv-1\pmod{3^s}$, so the residue $u_0$ of $u$ modulo $M$ is independent of $q$. For $s=0$ the residue is vacuous. At fixed $q$, as $u$ tends to infinity through (5),
$$
 \log_2 h=D+u+q+\log_2 y-(q+A)\log_2 3+o(1).
$$
With $u$ replaced by $u_0$, the main term is dense modulo $M$ as $q$ varies, since $1-\log_2 3$ is irrational. Choose $q$ so this phase lies strictly inside the projection of
$$
            (k_0+\log_2 P,\ k_0+\log_2(P+1))\pmod M .
$$
Now every large admissible $u$ gives an integer $k\equiv k_0\pmod M$ in the required high-prefix condition. The lower bound $T^j x\ge2^{-j}x$ keeps (4) high through its $k+l$ steps. All subsequent preparatory mergers have lengths bounded independently of $u$, and their inputs tend to infinity. The ascent from $W$ and final halvings stay at or above $y$ for large $u$. Thus arbitrarily large accepted $x$ reach $y$ without crossing below it. This proves Theorem B.

If closure holds above some cutoff, choose $y$ larger than it. Membership propagates to $y$. With exact closure there is no cutoff. Together with Sections 3–5 this proves Theorem A. $\square$

## 8. An adaptive choice of return times

Let $S$ be folded binary. Suppose every sufficiently large $x\in S$ returns to $S$ at some time $1\le j\le K$, where $K$ is fixed and the choice may inspect the whole trajectory.

- If $S$ has zero upper density, there are $H,J$ such that every $x\in S$ enters $[1,H]$ within $J$ odd departures.
- Otherwise $S$ has positive lower density. In the case of **no exceptions** to the return rule, for each $y$ prime to three at least one of $y,T y,\ldots,T^{K-1}y$ belongs to $S$.

For the first assertion form
$$
                             V=\bigcup_{j=0}^{K-1}T^j S.
$$
This set is eventually forward closed. In the last position use a return by step $K$ and count forward from that return. The finitely many small starting exceptions have finitely many images in this construction. Also $|V\cap[1,X]|\le K|S\cap[1,2^K X]|$ since $T^j x\ge x/2^j$.

Here $V$ is still folded binary. For completeness, on each fixed parity class the relation between input and output has form $p x+u=q y$ with fixed positive $p,q$ and fixed integer $u$. It is regular on paired ordinary equal-length binary words padded with leading zeros, by the bounded carry check of [RETURNS §6](RETURNS.md#6-from-a-full-exponent-return-to-an-embedding). The parity test is regular as well. An ordinary regular test becomes a folded one by composing the transition maps for the left and right pieces in opposite orders. Input and output lengths differ by a bounded amount for fixed $j$. Adding or removing a fixed number $b$ of leading padding zeros preserves folded regularity. Indeed, in checking the relation between a padded and an unpadded folded stream, the low digits have no offset and the high digits have offset $b$. Keep the last $b$ unmatched high digits in a finite buffer. When either stream reaches its center there are at most $2b+2$ remaining bits on the other side, and all unmatched bits can be compared directly. Thus one can guess the other word and padding length and run the two folded tests together, projecting away the guessed stream. This proves the closure used here.

Apply Theorem A to $V$. In the positive density case, Theorem B supplies an ancestor $x\in S$ of $y$. Iterate the return rule along its trajectory. If $y$ occurs at a return checkpoint it belongs to $S$. Otherwise the next checkpoint comes within $K-1$ steps of arrival. This also works with exceptions whenever the path through arrival stays above the exceptional range. By Theorem B that suffices for every sufficiently large $y$ prime to three.

**No unbounded waiting cost for ordinary regular languages.** If $S$ is ordinary regular binary, the first assertion still holds when a return uses between 1 and $K$ **odd departures**, allowing arbitrarily many halvings. To see this, put
$$
    D(A)=\{z:2^e z\in A \text{ for some }e\ge0\},\quad
    V_0=D(S),\quad V_{j+1}=D(T(V_j\cap(2\mathbb N+1))) .
$$
In this paragraph $D$ denotes removal of trailing zeros. For each regular $A$ this gives a regular language, and whenever a witness $e$ exists one is bounded by the size of the automaton. Indeed the shortest accepting path of zeros from the state reached by $z$ need never repeat a state. Thus each fixed $V_j$ inherits zero upper density from $S$, using $T x\ge x/2$ as well. The union for $0\le j<K$ is eventually forward closed. If the next step makes $K$ odd departures, some return with at least one odd departure has already occurred by then. The remaining suffix uses fewer than $K$ odd departures. Finitely many exceptional starts cause only bounded outputs, since each odd step multiplies by at most two. Apply Theorem A again. This last argument uses ordinary regularity precisely in the removal of unbounded trailing zeros.
