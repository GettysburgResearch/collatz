# Separation for labels invariant under a fixed iterate

**Proposed written extension of [rStation 212][sep].** The translation coupling, dyadic density argument and two-arm control below follow the method of that paper. We give the changes needed to keep a clock modulo $m$. This permits arbitrary phases on a cycle, whereas an invariant under a single step is constant on that cycle. We use [Mazur's positive-lower-density theorem][density] for ordinary predecessors, without rebuilding its external proof.

Use the positive shortcut $T(2n)=n$, $T(2n+1)=3n+2$. Let $f(T^m n)=f(n)$ for fixed $m\ge1$, with $f$ nonconstant. A nonconstant binary labeling suffices for separation, by taking one fiber.

## 1. Every attained value occurs on every arm

For any value of $f$, its fiber has positive lower natural density. Indeed start at a point in the fiber and advance a multiple of $m$ steps to a target $y$ prime to three. Such an iterate exists because once an odd step occurs all later values are units modulo three. A positive odd predecessor of $y$ prime to three has the form $(2^j y-1)/3$, choosing $2^j y\equiv4$ or $7\pmod9$. By [Mazur][density], a positive lower density of starts reach this odd predecessor. Passing to the shortcut cannot skip an odd target. For each such start, multiplying by one of $1,2,\ldots,2^{m-1}$ (powers of two only) makes its arrival at $y$ occur at a multiple of $m$. The scaling and multiplicity losses are bounded. This proves the density claim.

In fact the fiber has positive lower density inside each unit class modulo $3^a$, for fixed $a\ge1$. First keep a positive lower density of ternary units in the fiber. To see this, discard starts divisible by $2^{mJ}$ with $J$ a sufficiently large fixed integer. The rest become ternary units after $mJ$ steps, with at most $2^{mJ}$ preimages each and bounded change of scale.

Put $b=1+v_3(m)$. From any such unit $x$, take $b$ inverse odd steps of the kind above, each of length at most six, retaining a ternary unit. The endpoint is $(2^h x-A)/3^b$ for some $h\le6b$ and integer $A$ from a finite list. We can start the same inverse route at $2^{2mt}x$ for every $t\ge0$, using first $2mt$ inverse halvings. All the intermediate numerators still satisfy the required divisibility since $2^{2m}\equiv1\pmod{3^b}$. The last quotient may now have any prescribed residue modulo $3^a$. Indeed the powers of $2^{2m}$ run through the entire subgroup $1+3^b\mathbb Z$ modulo $3^{a+b}$, by $v_3(2^{2m\cdot 3^j}-1)=b+j$ (the binomial theorem). Append $u$ inverse halvings with $0\le u<m$, $h+u\equiv0\pmod m$. Choose the last quotient to have the required residue times $2^{-u}$. The whole inverse route has length divisible by $m$ and can be chosen from a finite list. These injective affine maps of bounded slope prove the assertion by bounded multiplicity.

Thus each value occurs with positive lower density of $n$ on an arm $3^a n+c$ with unit $c$. For $a=0$ this is immediate without the unit condition. In all other cases restrict to a binary class of $n$ forcing an odd first step, then advance to a multiple of $m$. The resulting intercept is prime to three, which finishes the argument.

## 2. A prescribed translation at clock zero

First compare the inputs $p+2^k z$ and $r+2^k z$, $0\le p<r<2^k$. Suppose they have different odd counts in the first $k$ steps, a case sufficient below. Write $d=r-p$ and let $D(X)$ count the positive $z\le X$ giving different values of $f$. We claim that for some finite $B$,
$$
                \limsup_{X\to\infty}D(X)(\log X)^B/X=\infty .
                \tag{2}
$$

The controlled translation construction of [212][sep] works with all block lengths divisible by $m$. We include the details to make clock preservation explicit. Refine the low class of $w=p+2^k z$ to a class $w_*\bmod 2^L$ where replacing $w$ by $w+d$ changes the length-$L$ odd count by some $g\ne0$. This is possible at every $L\ge k$ since each arm has fair parity on each fresh binary bit, so the expected signed count difference is unchanged.

Compare two affine arms on fresh low bits. In slope order write them as $X,Y=3^s X+c$ with $s\ge0$ and $U=|c|/3^s$. When fusion occurs it persists under ordinary steps. If the bottom arm has parity $e$, an ordinary step gives
$$
 U'\le (3^e/2)U+1/2 .
$$
This follows by substitution, including reversal at $s=0$. Thus $\sqrt U$ contracts in expectation up to an additive constant with factor $\chi=(\sqrt{1/2}+\sqrt{3/2})/2<1$.

Take $L$ a sufficiently large multiple of $m$. At the beginning of a controlled block select the lower arm for $g>0$, the higher for $g<0$, breaking ties deterministically. Add $d$ to its value only if that value lies in $w_*\bmod 2^L$, then run $L$ ordinary steps. This operation still leaves affine arms of odd slope on the unread bits. At $s>2L$ the order cannot reverse and the expected change of $s$ is $-|g|2^{-L}$ because precisely one of the $2^L$ words uses the translation. The change is always bounded by $2L$. For a sufficiently small fixed $\lambda>0$, Taylor's formula gives
$$
   \mathbb E\exp(\lambda s')\le\rho_1\exp(\lambda s)+O(1),\qquad \rho_1<1 .
$$
For $\sqrt{U'}$ retain the unrestricted ordinary expectation and add the deterministic estimate for the one translated word, whose initial $U$ increases by at most $d$. This gives coefficient $\chi^L+(\sqrt{3/2}/2)^L<1$ on $\sqrt U$, plus a bounded term.

Consequently $V=\exp(\lambda s)+\sqrt U$ contracts in expectation by a fixed factor below one outside a sufficiently large fixed sublevel. Inside that sublevel replace the controlled block by ordinary steps of a fixed length also divisible by $m$. There are finitely many states $(s,c)$ here. The elementary mergers of [Mergers §2](Mergers.md), padded by ordinary steps, give a fixed positive success probability $p_0$ and a uniform bound $M$ on the new $V$. Killing at a merged block end gives exponential decay of survival probability in the number of blocks. Indeed $V+C$ contracts uniformly on surviving arms in expectation for $C>2M/p_0$. Outside the sublevel use $V\ge1$ to absorb the added constant in a slightly worse contraction factor.

### Siblings for all residues of the clock

Write $f_a(x)=f(2^a x)$, with subscripts read modulo $m$. This convention is consistent by $f\circ T^m=f$. For $0\le a<m$ compare
$$
                2^a n,\qquad 2^a(3n+2)
$$
on a dyadic shell $2^j\le n<2^{j+1}$. First take $a$ forced halvings and then $(-a\bmod m)$ ordinary steps. Now the clock is a multiple of $m$ and the two arms have odd slopes in the remaining bits, with bounded parameters. Use the preceding construction for $O(\log(j+2))$ blocks so the unmerged fraction is $O(j^{-3})$. This is exact sampling of the requisite fresh bits since at most $O(\log j)$ low bits are read and the shell is a whole binary period at that precision.

The initial labels must agree if the arms merge and every translation preserves $f$. All comparisons occur at multiples of $m$. The translated inputs are positive and between $2^j/j^{O(1)}$ and $2^j j^{O(1)}$ for large $j$. Any single translated input can arise only $j^{O(1)}$ times since there are polynomially many binary prefixes used and on each prefix each arm is injective. Thus for some fixed $C$ the shell disagreement fractions satisfy
$$
 d_{j,a}=2^{-j}\#\{2^j\le n<2^{j+1}:f_a(n)\ne f_a(3n+2)\}
       \ll j^{-3}+j^C D(2^j j^C)/2^j .
$$
If (2) failed for a sufficiently large fixed $B$, each $\sum_j d_{j,a}$ would converge.

For binary $f$ set $F_{j,a}(x)=f_{a-j}(\lfloor 2^j x\rfloor)$ on the positive real line away from a possible zero input. Since
$$
 f_t(2n)=f_{t+1}(n),\qquad f_t(2n+1)=f_{t+1}(3n+2),
$$
summability gives convergence in local $L^1$ to binary functions $F_a$. On any fixed dyadic annulus the norm differences are bounded by constant multiples of the indicated disagreement fractions summed over clock residues. Also $F_a(2x)=F_{a+1}(x)$ almost everywhere.

The function $f_{a-j}(3\lfloor2^j x\rfloor+2)$ has the same limit by summability. It is obtained from $F_{j,a}(3x)$ by averaging over the last third of each binary cell and copying the result across the cell. These averaging operators have norm at most three in $L^1$ and converge strongly to the identity by approximation by continuous functions. Therefore $F_a(3x)=F_a(x)$. In logarithmic coordinates $F_a$ is invariant under shifts by $m\log 2$ and $\log 3$, hence constant almost everywhere by irrationality of their ratio and continuity of translations in local $L^1$. All constants coincide by the doubling relation. Taking $a=j\bmod m$ shows one color has density zero on dyadic shells and hence on the positive integers. This contradicts §1 and proves (2).

## 3. Arbitrary arms

Given distinct arms $L,M$, use [Mergers §3](Mergers.md) to make their exponent gap arbitrarily large. With two arms the minimum construction keeps them distinct throughout. Next balance as in §2 of that note, and append the bits 1 then 0. The common fractional center is now in $[1/4,1/2)$ and the absolute errors bounded. The exponents can be taken arbitrarily large with a nonzero gap. Consequently both resulting arms $3^j n+u$ have $0<u<3^j$ and $3\nmid u$, as each has undergone an odd step. If the restriction consumed $h$ bits we compare the resulting arms using $f\circ T^{(-h\bmod m)}$, which remains nonconstant.

Each such arm can be realized as the output of a binary prefix with exactly $j$ odds. Starting from $u$, use the positive inverse edge $(2^i u-1)/3$ with $2^i u\equiv4$ or $7\pmod9$. Each inverse edge takes $i$ shortcut steps, uses one odd step and multiplies the upper bound on the intercept by $2^i/3$. After $j$ edges the starting value is strictly below the power of two corresponding to the used length. Prepend even steps to equalize the two lengths to $k$, preserving the strict bound.

Now apply §2 on the two prefixes to the current label composed with $T^k$. It is again nonconstant by surjectivity. This proves (2) for the original arms because the preliminary binary restriction has fixed positive density. The same conclusion for nonbinary $f$ follows by comparison of one nontrivial fiber.

[sep]: https://rstation.ai/problems/collatz/papers/212
[density]: https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/
