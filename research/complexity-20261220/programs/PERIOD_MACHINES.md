# A direct period gap using three five-label instructions

**PROPOSED.** This example is independent of the width-growing switch proof. It uses only the three finite rows in [the first-descent note](../descent/Collatz_first_descent.md), from [Tristan Stérin's table](https://github.com/tcosmo/computing_with_collatz/blob/b224f76c1746dd23dfc081a1c21a4e3a6c291e90/NC1/a5-constants.csv). It puts a Boolean computation into the **least period** of a positive rational orbit. As in [CYCLIC](CYCLIC.md), the equivalent integer map has a growing odd additive constant. This result leaves the fixed integer problem open.

## 1. One marked cycle of instructions

Take $B=2^{59}$, $A=3^{34}$ and offsets $(d_0,\ldots,d_4)=(0,1,3,7,10)$ in order from slot zero to slot four. Let $I$ be the identity, $C=(0\,1\,2)$ and $J=(0\,1\,2\,3\,4)$. The cited rows $(r_g,w_g)$ have the property
$$
 T^{59}(r_g+BH+d_i)=w_g+AH+d_{g(i)}
$$
on the 2-adics, with exactly 34 odd departures. For $c_g=B w_g-A r_g$, the affine action on the underlying base $z\equiv r_g\bmod B$ is
$$
                  z\longmapsto (A z+c_g)/B .
$$
Direct arithmetic gives $3/2<c_g/(B-A)<5/2$ for all three rows, and $c_I(B^2-A^2)>2B^3$.

Given an arbitrary word of $m$ letters in $I,C,J$, let $q$ be the least power of two at least $2(m+8)$. Start a $q$-letter word with three copies of $C$ followed by the input word. At positions $q/2,\ldots,q/2+4$, indexed from zero, insert five copies of $J$. Fill every unused position by $I$. The product $G$ is unchanged. The padded word has least circular period $q$ since the letters at zero and $q/2$ differ and every proper divisor of $q$ divides $q/2$. Its last letter is $I$.

For this word $g_0,\ldots,g_{q-1}$ define
$$
 D=B^q-A^q,\qquad N=\sum_{j=0}^{q-1} A^{q-1-j} B^j c_{g_j}.
$$
Use the ordinary positive numerator $N$ and odd denominator $D$ with no requirement of reduction. For each cyclic rotation starting at $j$ form $N_j$ analogously and put $z_j=N_j/D$. Since the positive weights sum to $(B^q-A^q)/(B-A)$, all $3/2<z_j<5/2$. Also
$$
       B z_{j+1}=A z_j+c_{g_j},\qquad z_j\equiv r_{g_j}\pmod B .
$$
The congruence follows because $A$ and $D$ are odd. Thus the actual rational shortcut orbit has the required 59-step blocks and after $K=59q$ steps carries $z_0+d_i$ to $z_0+d_{G(i)}$. Equivalently the integer map $T_D$ with odd branch $(3x+D)/2$ carries $N+Dd_i$ to $N+Dd_{G(i)}$.

## 2. Least period

Let $\ell$ be the length of the $G$-cycle containing 0, and let $p$ be the least physical period of $N$ under $T_D$. The first $K$-multiple returning to the start is $\ell K$. Along those $\ell K$ steps the odd frequency is $34/59$. This is the frequency in one minimal lap as well, so $59\mid p$.

The residue of $T_D^{59j}(N)/D$ modulo $B$ is $r_{g_j}+d_i$ for some $i$. The fifteen possibilities are distinct, so it identifies the letter even without knowing the label. Since a shift by $59p$ physical steps preserves all states, $p$ is a circular period of the letters. Hence $q\mid p$. Coprimality gives $K\mid p$ and therefore
$$
                          p=\ell K .
$$
This argument does not assume that $D$ is the reduced denominator.

The last letter $I$ gives $z_0>c_I/B$. The numerical bound in Section 1 and $q\ge2$ give $2 B^q<N<4B^q$. Thus the binary length of $N$ is exactly $59q+2$. If desired, the integer map's parameter $D$ can be computed once from the initial length. It remains fixed throughout the orbit.

## 3. Complexity

On words whose product is either the identity or a particular five-cycle, the least period is respectively $K$ or $5K$. A word in these three generators with this promise suffices to evaluate an arbitrary NC¹ decision, by Barrington's theorem and the fixed eight-letter generator expansion in [the earlier note](../descent/Collatz_first_descent.md). One may choose a five-cycle for acceptance or rejection. The reduction from a generator word to $N,D$ uses comparisons, shifts and polynomially many iterated integer products and sums. Thus the arithmetic packing itself has uniform TC⁰ circuits by [Hesse, Allender and Barrington](https://people.cs.rutgers.edu/~allender/papers/division.pdf), with powers obtained by repeating a factor. In particular distinguishing least period $K$ from $5K$ is NC¹-hard under nonuniform TC⁰ many-one reductions. This lower bound applies already to the designated packed inputs.

For a matching upper bound on that promise, recover each $z_j$ directly. Modulo $D$ we have
$$
                   N_j\equiv A^j B^{-j}N .
$$
Each $N_j$ is the unique representative of its residue in $(3D/2,5D/2)$. This determines $z_j\bmod B$ and hence $g_j$ by the table. The constants can simply be hardwired. They also have uniform arithmetic constructions. For $1\le j<q$ take $u_j=(A^q)^{-1}\bmod B^j$. Then $(1+u_jD)/B^j$ is integral and inverts $B^j$ modulo $D$. For an odd $a$, the inverse modulo $2^b$ is given by $\sum_{k=0}^{b-1}(1-a)^k\bmod2^b$. The same identity inverts $D$ modulo $B$. All the bit lengths are polynomial. Parallel arithmetic followed by balanced composition of the letters yields the promised NC¹ upper bound. No algorithm for checking membership in the promise is needed.

## 4. A small replay

Run `python3 -B programs/check_periods.py` from the packet root. It uses the independent checks of the three rows and computes the exact least periods by direct positive integer iteration. It checks all words of length at most five, including outputs of orders other than one and five. It also exercises the elementary gap and offset rules in [PHYSICAL](PHYSICAL.md) and the cancellation from [DERANDOMIZATION](DERANDOMIZATION.md). Finite examples alone do not prove the circuit statements or the existence of the larger compiler.
