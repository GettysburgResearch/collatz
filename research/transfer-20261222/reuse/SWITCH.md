# Shrinking the input coefficients of a permutation program

**PROPOSED, conditional on the polynomial-width switch compiler in [PR 248, PHYSICAL](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/programs/PHYSICAL.md).** The following is a transfer of that proposed result, not an independent verification of it. It uses only the eight-step prefix and final two endings of [LAUNCH §4](LAUNCH.md#4-one-deadline-with-two-matching-answers), independent of Anthropic note 160 and of the formula compiler.

Let $T(2z)=z$ and $T(2z+1)=3z+2$. Subject to the switch compiler, every language in $\mathrm L/\mathrm{poly}$ has, at each input length, a polynomial-length encoding

$$
    X=a+\sum_i d_i x_i,\qquad a,d_i\in\mathbb Z,\quad
    d_i\ge0,\quad \sum_i d_i\le2^{n-6}.
$$

The integer itself has binary length $n$ for every assignment. The same $X$ gives the correct answer both as parity at time $n$ and as first descent by $n$. The yes instances first descend exactly at $n$ with height in $(X/2,4X/5)$. The no instances have height above $2^{n/5}X$ at $n$. The encoding is a nonuniform $\mathrm{TC}^0$ reduction. This strengthens the form of the reduction in [PR 248, REDUCTION](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/programs/REDUCTION.md) without raising the complexity class.

## 1. What is needed from the source

Use the reversible logspace program of REDUCTION §1. It is a polynomial list of fixed and literal-controlled transpositions on polynomially many labels. Starting at 0, the answer is the final label 0 or 1. To recall why this is available, unroll a logspace computation by time with two result sinks and one selected outgoing edge per nonsink. The selected forest is connected within each result component. Multiplying its edge transpositions in any order gives one cycle per tree by joining cycles at each edge. A reversible walk for as many rounds as there are vertices counts visits to the accepting sink modulo one more than that number. Copy the zero test to an output bit and undo the walk and counter. Every transition is a fixed permutation or a product of transpositions selected by an input literal. Polynomial advice is fixed at each length.

First prepare a longer list of **potential** adjacent exchanges as described in §3. The physical hypothesis is that a fixed polynomial-length layout of such exchanges, with independent switches $u_j$, gives a polynomial clock $k$ and a launch of the form

$$
  L(u)+2^k H,\qquad L(u)=b+\sum_j c_j u_j
$$

with constants of odd denominator. On reaching output label $e\in\{0,1\}$ the endpoint is $b_e+3^{s_e} H$ with count $s_e$. The coefficients, endpoint references and exponents are fixed by the layout before the settings are chosen. The two forms are distinct, $0\le s_0\le s_1\le k$, and

$$
                 \delta=b_1-3^{s_1-s_0}b_0\in\mathbb Z,\qquad
                 |\delta|\le3^k .
$$

This is the interface from PHYSICAL and REDUCTION §2. Append a final potential switch of 0 and 1, set off, if needed to witness both labels under independent settings. Negative $c_j$ include the cases where the physical layout uses the complement of the switch.

## 2. Clean up two different output slopes

The following uses the pair rules of PHYSICAL §3. Starting at the output forms, write them in increasing exponent order as $Y$ and $3^dY+c$ with integer $c$. Initially $d=s_1-s_0$ and $c=\delta$. One more bit of $H$ chooses the first parity $x$ freely since its slope is odd, and the other parity is $y=x+c\bmod 2$. If $d'=d+y-x\ge0$ then

$$
             c'=(3^y c+y-3^{d'}x)/2 .
$$

For $d>0$ and $c=0$ take $x=1$ to create a nonzero difference. Halve nonzero even $c$ with $x=0$. On odd $c$ take $x=1$ to reduce $d$, except at $(1,1)$ where the sequence
$(1,1)\to(2,2)\to(2,1)\to(1,-1)\to(0,-1)$ avoids a collision. Magnitudes stay bounded by $\max(3^k,3^{k+1})$ for $k\ge1$, so decreasing to $d=0$ takes $O((k+1)^2)$ steps.

At a tie orient the pair with $c>0$ and halve even differences. When $c>1$ is odd take $x=1$, exchange the order, and obtain $(1,(1-3c)/2)$. Strip powers of two, then take $x=1$ on the negative odd difference. This gives another tie of magnitude at most $(3c+1)/4<c$. Thus another $O((k+1)^2)$ steps suffice to reach a tie at displacement one. Either orientation can be chosen by a final fixed eight-step, three-odd row with word constants $(19,248)$ or $(329,46)$ and their reversals, by LAUNCH (1).

The two endpoint labels now have common total clock and count. Set the orientation so the desired answer is the offset $+1$ and rejection the offset 0. The consumed low digits of $H$ were fixed independently of the actual answer. The rest of $H$ still gives a common free terminal anchor by odd multiplication. The original $c_j$ are unchanged since all added terms in the launch are common. Therefore LAUNCH §4 gives a deadline and a required residue modulo $N=2^{n+1}$ affine in the independent switches, with coefficients $w_j$ known before the switches are assigned. The choice of the eight-step **initial** word still adjusts the constant term and leaves every $w_j$ unchanged.

## 3. A controlled three-cycle for a small nonnegative displacement

Two controlled swaps of the same two positions normally give an identity when both run. We put a third swap between them and choose which side of it runs. The two resulting products differ by a three-cycle.

Write $A=(0\,1)$ and $B=(1\,2)$. In each gadget reserve $H_0+1$ possible $A$-slots with an optional $B$-slot between every consecutive pair. Reserve space before and after for arbitrary fixed permutations by adjacent exchanges, for example repeated full sweeps of the adjacent pairs in bubble sort order. These are all **potential** slots in a layout chosen before the weights are known.

Divide $[0,N)$ into $H_0$ equal intervals. Take two $A$-slots with representatives of $w_i,w_j$ in the same interval. Turn on one $B$ strictly between them and turn off the other unused slots. The slot of larger weight receives $x$, the smaller receives $1-x$. Break ties arbitrarily. The coefficient of $x$ contributed to the launch has a representative in $[0,N/H_0]$.

The two products are $AB$ and $BA$ in some order. Append the inverse of the product at $x=0$. On zero this gives identity, on one a three-cycle. Fixed conjugation before and after gives any desired three-cycle, in either orientation. A complemented control can be implemented by a fixed cycle followed by the inverse controlled on $x$. All these extra settings contribute only to the constant term.

To compile a desired controlled transposition $(i\,j)$, add a disjoint one $(a\,b)$ on two spare labels with the same control. They need never be read. The double transposition is the product of two three-cycles, for example $(i\,a\,j)(i\,a\,b)$ with rightmost applied first. The two spare labels may be used again between operations. Fixed permutations require no gadget. This specifies the entire layout from the original program before compiling to physical switches.

If there are $g$ such three-cycle gadgets take $H_0=128\max(g,1)$. The enlargement of the layout is polynomial. The total of the nonnegative coefficients is at most $N/128$. Finally choose the initial constant by the octave argument of LAUNCH §4. The desired ordinary launch needs no modular reduction on the evaluated input. Increasing $H_0$ by any polynomial factor shrinks the relative span by that same factor.

## 4. Evidence and boundary

Run **python3 -B switches.py**. It checks 2,000 examples of the coefficient selection, all 24 labeled double transpositions on four points, and 13,324 small two-record inputs. The end-to-end affine tests in [launch.py](launch.py) concern formulas. No end-to-end polynomial-width switch compiler was replayed here. Its existence and all of its dependencies remain separate review obligations. This procedure manipulates a polynomial number of possible program labels. It gives no efficient representation of exponentially many live configurations for unrestricted circuit value.
