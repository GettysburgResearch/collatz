# A finite certificate for every realized affine basin pattern

**Proposed written theorem.** Combine the [two-group merger](Isolated.md) with [directed separation, rStation 225][directed]. Then the complete collection of binary words on translates of the positive Collatz basin, conditional on a failure, is recoverable without testing any hypothetical failure. It is the reversed collection of words on translates of the basin of one for the minus sign. The statement includes prescribed affine configurations and arbitrary binary prefixes, as detailed below.

## 1. Statement

Write $T_\pm(2u)=u$, $T_+(2u+1)=3u+2$, $T_-(2u+1)=3u+1$. Let $B_\pm(x)$ mean that $x$ eventually reaches one under that map. The minus basin is nonconstant because $1$ is fixed and $5,7,10$ form a separate cycle.

Fix a list of nonnegative $a_i$, signed integer offsets $c_i$ and prescribed labels $v_i\in\{0,1\}$. We allow a restriction $n\equiv r\pmod{2^l}$, with $l=0$ permitted. Consider

1. **Plus realization.** There is an integer $n\equiv r\pmod{2^l}$ with all $3^{a_i}n+c_i>0$ and $B_+(3^{a_i}n+c_i)=v_i$.
2. **Minus realization.** There is an integer $u\equiv-r\pmod{2^l}$ with all $3^{a_i}u-c_i>0$ and $B_-(3^{a_i}u-c_i)=v_i$.
3. **Finite certificate.** There is a refinement $n=2^h z+w$ of the prescribed binary class, with $0\le w<2^h$, $h\ge l$, on which the affine functions
   $$
                T_+^h(3^{a_i}(2^h z+w)+c_i)
   $$
   coincide precisely for indices with the same prescribed label.

Then **2 and 3 are equivalent**. If the positive conjecture fails, **all three are equivalent**. Condition 3 uses equality of affine functions, determined by the integer slope and intercept, with no orbit test after the finite clock $h$. It is recursively enumerable uniformly in the data. The theorem gives no algorithm for rejecting an arbitrary pattern when there is no certificate.

In any nonconstant realization regime, the same pattern and its complement each occur at arbitrarily large positive inputs. For nonconstant patterns each order has more than $X/(\log X)^A$ witnesses through $X$ on a subsequence for some comparison-dependent $A$. One can impose an arbitrary additional residue on the free argument modulo any fixed power of three. With $a_i=0$ and $c_i=0,1,\ldots,L-1$ this proves the word reversal assertion.

## 2. From an actual occurrence to a certificate

Follow the binary digits of the witnessing integer for as many steps as needed. After $h$ steps the exponent of the slope on arm $i$ is $a_i$ plus the number of odd inputs on its trajectory up to that time. This remains true if the witnessing integer is negative and the starting values are positive.

For the plus sign, every arm labeled one has $h/2+O(1)$ odd departures, since the orbit eventually alternates between one and two. A failing arm, starting at $y$, never visits either and always stays at least three. If there are $b$ odd departures,
$$
                 1\le T_+^h(y)\le y(10/3)^b 2^{-h}.
$$
Indeed each odd step uses $3+1/x\le10/3$ before the halving. Thus $b\ge h/\log_2(10/3)-O_y(1)$, with $1/\log_2(10/3)>1/2$.

For the minus sign, every arm labeled one has $h-O(1)$ odd departures, since one is fixed. Every failing arm has an unbounded number of even departures. An all-odd tail starting at $y$ would require $y-1$ divisible by arbitrarily high powers of two, since $T_-^j(y)-1=(3/2)^j(y-1)$ on such a tail.

In either case the two groups are eventually separated by an arbitrarily large gap in the slope exponents. Apply the two-group merger of [Isolated](Isolated.md), interchanging the order of the groups for the minus sign. It also holds for the minus sign since negation on signed representatives conjugates the maps while preserving parities. If the requested pattern is constant simply merge all the arms, by [Mergers §2](Mergers.md).

The sign reflection of a binary class is again a binary class. More explicitly for $u=-n$ one has $3^{a_i}u-c_i=-(3^{a_i}n+c_i)$. Replacing $-w$ by its standard residue merely translates the new free parameter by a fixed integer. Hence a certificate for the minus sign gives one for the plus sign and conversely. This proves $1\Rightarrow3$ and $2\Rightarrow3$.

## 3. Reading a certificate

When there are two distinct resulting affine arms, apply [directed separation][directed] for the relevant sign. To use the binary-prefix version on arbitrary arms, first put the two arms into the form $3^a z+c$, $0<c<3^a$, $3\nmid c$, with distinct exponents, as in [Clock labels §3](ClockLabels.md). There the high gap and balancing choices are finite restrictions and require no labels. For the minus sign one can perform these restrictions on the reflected plus pair. A plus prefix $p$ strictly between $0$ and $2^k$ with endpoint $3^a z+c$ gives a minus prefix $2^k-p$ with endpoint $3^a z+3^a-c$. All these operations preserve the equality pattern. For a single resulting arm both values of a nonconstant invariant occur arbitrarily far out by the same reduction and multiplication of a unit representative by powers of two, which cover all ternary units at each fixed precision. This proves the asserted converses and witness counts. A further residue on the free variable modulo $3^s$ preserves distinctness of the two arms and only adds $s$ to their exponents. It can therefore be imposed before the reduction to binary prefixes.

## 4. Exact limitation

The implication $3\Rightarrow1$ for even **one** nonconstant word necessarily requires an extra input. For instance the length-two word $(1,0)$ has a finite certificate using the two distinct arms $n,n+1$ at depth zero. A plus realization of this word would already disprove Collatz. What the theorem supplies is an equivalence between an entire language and a finite-certificate language *under the counterexample hypothesis*. It does not locate a single positive nonvisitor.

[directed]: https://rstation.ai/problems/collatz/papers/225
