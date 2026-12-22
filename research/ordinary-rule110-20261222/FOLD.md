# Combining many unknown answers into a single ordinary launch

**PROPOSED, using the small three- and four-point checks in [JOIN](JOIN.md) and a two-point difference alphabet.** The large strip check for general three-way placement is unnecessary here. All costs count ordinary shortcut steps on a single positive integer and use the original binary-length deadlines.

## A uniform closure statement

Take independent queries. For each, the input supplies a positive integer $x$, a unary horizon $k$, a count $q$, a list of one to four distinct binary endpoint candidates, and a Boolean label per candidate. Promise that $Q_k(x)=q$ and $T^k(x)$ is on the list. The answer to the query is the label of that unknown endpoint. Lists, labels, clocks and launches can vary between queries. In particular no common global list is imposed.

The following two aggregate tasks on promised inputs each have deterministic logspace many-one reductions to **both** $F(X)=T^{\ell(X)}(X)\bmod 2$ and $G(X)=[\exists i\in[1,\ell(X)]: T^i(X)<X]$.

1. Start with one answer and combine the running bit with each successive answer, in order. Use any separately specified Boolean gate at each step. The output length is **linear in total input length**. This includes parity of arbitrarily many answers. The linear bound uses an explicit encoding in which the lists and each unary clock are written out at their occurrence.
2. Evaluate any explicitly supplied full binary formula of logarithmic depth on these independent answers, allowing repeated references. The output length is polynomial. For uniform bookkeeping one can use a complete binary tree padded with projections to the maximum depth, which costs polynomially many nodes.

This permits functions such as XOR that are not conjunctions of the success conditions in [PR 251, PACK](https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/ordinary/PACK.md). The hypotheses differ: PACK needs no promise of a short candidate list or correct odd count. Here the candidate promise is essential to the argument. The claims also apply to the clean program format of JOIN with prescribed anchors available in logspace. No hardness of the promised input family is assumed or proved.

## 1. Making a bit and appending another

Translate all candidates relative to one selected candidate. Adding $2^k H$ at launch changes every possible endpoint by $3^q H$ so the reference can be set freely. Pad unused labels with distinct dummy offsets. Normalize the four offsets to $P_4=(0,1,3,4)$ as in JOIN §2, keeping track of the chosen order. The four-input table `GATES` in [fold.py](fold.py) gives a row $T^l(z+P_4[i])=y-b_i$ with constant count for every pattern $(b_0,b_1,b_2,b_3)$. This is a 64-case calculation. The result is a clean bit with no assumption on the paths inside the original body beyond the promise. The normalization length is linear in the candidate bit lengths.

For the next clean program of length $k$ and count $q$, change the current offsets $0,-1$ to $0,4\cdot2^k$. Then run the next program, giving the four possible offsets

$$
             0,-1,4\cdot3^q,4\cdot3^q-1
$$

in order $00,01,10,11$. Normalize these four and use the desired table. When $k=8$ and $q\ge1$ one can instead use the 26-step row in CELLS, giving $0,-1,-3^q,-3^q-1$. The cost of appending depends **only on the incoming child**, not on how long the accumulator has already run.

For the displacement use the 14-step, nine-odd alphabet of [PR 249, WIRE](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/WIRE.md). Here are the full inputs used. Take $B=2^{14}, M=3^9$ and all $\binom{14}9$ word constants as in THREE §1. Differences of constants cover every residue modulo $M$. The span is less than $200(M-B)$. Backwards from desired difference $d$, choose $C_1-C_0\equiv Bd\bmod M$ and take predecessor $(Bd+C_0-C_1)/M$. Outside $[-200,200]$ this strictly decreases magnitude with geometric contraction of the excess over 200. Within that interval every target is reachable from $-1$ in at most six such blocks. These are finite checks in `wire_data`. As in THREE §4 a bounded correction to the floor of the main multiplier times the starting difference suffices for logspace generation.

## 2. Uniform scheduling

For a sequential fold, recompute any needed row by scanning the input and accumulating clocks and counts. A crucial point is that the accumulator is always an **adjacent bit** whose incoming anchor can be changed freely. Thus an append's schedule is computable without knowing the value or inspecting the internal schedule of any earlier child. Every block stores only its description through random-access bit queries. Given any sequence of rows $(k_j,q_j,x_j,y_j)$, writing $v_j=2^{k_j}3^{-q_j}$, the launch for terminal anchor $Z$ is

$$
        \sum_j (x_j-v_jy_j)\prod_{i<j}v_i + Z\prod_i v_i .
$$

For a row combining several labels the reference is always assigned offset zero on input and the indicated reference offset at output. Any reindexing or constant change of reference is included in the two anchors. For a leaf the row is the actual launch and its reference endpoint. Every operation is on a polynomial number of bits modulo a power of two. The bitwise logspace arithmetic justification and the bounded-correction simulation are given in [THREE §4](THREE.md) and JOIN §2. To get arbitrary terminal translations there is no need to rerun the earlier queries on their actual trajectories.

For the tree, equalize the clock and count at every level. Where padding is needed, use the merger to three states from JOIN §3 on any two labels of equal Boolean value. At $P_3$ insert the three loops of THREE §4 before the last adjacent-bit readout. Any assignment of three bits is possible there by ordering the minority value first. For $0,1,1$ use 11 steps on $26+P_3$ with outputs $2,1,1$, for $1,0,0$ use 10 steps on $541+P_3$ with outputs $43,44,44$, and for a constant use 9 steps on $205+P_3$ with three equal outputs. The respective counts are 4, 4 and 3. Assign the corresponding output anchor. Compute the largest unpadded clock $U$ across the leaves and pad to $(37U,22U)$ by the loop formula. At each next level the unpadded clock and count depend only on the previous level's common pair and the gate truth table, using fixed deterministic choices. Taking the maximum over 16 possibilities requires just the previous pair of counters. Thus the next common clock is $O(1+U)$ and all clocks are polynomial at logarithmic depth. To index the row list, enumerate nodes in postorder with heap indices and recompute the two counters from the bottom for each level. This avoids nesting a logspace workspace per tree level. For a noncomplete input tree encoded by child indices, root paths of logarithmic length suffice to navigate and pad it. Use the displayed sum once for the whole list. In particular this is a uniform reduction, even though the constants in the existence proof are very large.

## 3. From the bit to the two ordinary questions

Let the final program have clock $k\ge1$ and count $q$. Specify its terminal anchor as zero modulo 2 so its parity is the answer. To align length use [Stérin's six-step padding](https://tristan.st/computing_with_collatz_2/collatz_logspace.pdf), also in [PR 249, CRITICAL §3](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/CRITICAL.md). For $U=2^k$ pick the required program start modulo $2U$ in $[9U/2,9U)$ prime to three. Two consecutive representatives suffice. Write it as $9v+c$. For residues $1,2,4,5,7,8$ respectively take $r=4,8,24,34,49,48$. Directly $T^6(64v+r)=9v+c$ and $64v+r$ has length $k+6$.

For $G$, specialize [PR 248, REDUCTION](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/programs/REDUCTION.md) to the clean bit. Use terminal anchor 1, so acceptance gives zero, rejection gives one. Put $m=k+2,s=q+1,p=8m$ and $M=2^{m+p}$. Obtain a body start $a$ to $k+p$ bits. Start two steps earlier at $y=2(2a-1)/3\bmod M$, which gives an even then an odd departure and the required residue at time two.

Take the least nonnegative $r$ with $R=3^{r+s}/2^{r+m+p}\ge1/2$. Then $R<3/4$ and $r\le2(m+p)$. Choose $v\in[M,2M)$ congruent to $3^{-r}(y+1)\bmod M$. Since $v$ is odd, $X=2^r v-1$ has length $n=r+m+p+1$. The first $r$ steps are odd and lead to $3^r v-1$. No drop is possible during the next $m$ steps since even the multiplier $(3/2)^r2^{-m}=2^p R/3^s$ exceeds one. At the end of the body the height exceeds $2^p RX$. Thus no strict drop occurs before $n-1$.

On acceptance the last $p$ programmed steps halve, so $X/2<T^{n-1}X<(R+(3/4)^{n-1})X<4X/5$ by the additive correction bound $(3/2)^{n-1}-1$. On rejection the last $p$ departures are those of 1, with exactly $p/2$ odds. Even allowing a final halving, $T^n X>3^{4m}X/4>2^{n/8}X$ because $n\le27m+1$ and $m\ge3$. This proves the two reductions, including their length bounds.

**Gap.** Independent short-list queries and formulas leave open how to preserve many independently computed answers for reuse in a circuit of polynomial depth. The left fold retains only one bit. No claim is made that the short-list promise covers arbitrary Collatz prediction.
