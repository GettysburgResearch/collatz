# A fixed smaller source excludes arbitrary concatenations of four growing words

Let $M=3q>9$ be a proposed least bad multiple. Suppose its first three shortcut parity bits are $110$, with $M+5$ divisible by eight. Write $M=8b-5$ and $g=(M-9)/2=4b-7$. This one positive integer is good by the [global floor of PR195](https://github.com/GettysburgResearch/collatz/blob/51d97cbe17054415acaf95e422801a3532545033/research/astra-unconventional-20261126/cycle/GOOD_NEIGHBORS.md). At clocks 3 from $M$ and 2 from $g$ the two physical states are $x=9b-5$ and $z=3b-5=(x-10)/3$.

**Theorem.** After this initialization, the native trajectory of the selected $M$ cannot be an infinite concatenation of the four ordinary parity words in the table. The choice may change at every word boundary in any order. The conclusion allows arbitrarily many consecutive copies, bounded or unbounded runs, and arbitrary nonperiodic choices. No endpoint test on a changing parameter is required beyond recognizing the specified native word.

| Signed source naming the word | Raw parity word | Output relation for the same fixed companion |
|---|---|---|
| $-5$ | $110$ | $z=(x-10)/3$ |
| $-25$ | $11101110001$ | $z=x-9$ |
| $-37$ | $11011100011$ | $z=3x-25$ |
| $-41$ | $11100011110$ | $z=(x-10)/3$ |

Here $x,z$ in the rightmost column are the **new** ordinary states. Each word returns its signed source to itself. The short word has two odd letters, and the others have seven. All four have homogeneous growth factor strictly greater than one.

## Proof of closure under arbitrary switches

Let $\phi_0(x)=(x-10)/3$, $\phi_1(x)=x-9$, and $\phi_2(x)=3x-25$. For a signed source $p$ in the table, let $\ell$ be its period and $P$ its number of odd departures. If the next $\ell$ bits of $x$ are the word at $p$, then $x=p+2^\ell u$ with integral $u$. For an incoming map $\phi(x)=3^j x+c$, $j=-1,0,1$, the actual lower state is $\phi(p)+2^\ell 3^j u$. The rational $\phi(p)$ has odd denominator. Each of its binary parities is therefore defined, and those first $\ell$ parities agree with the true lower state. If its signed endpoint is $b$ and its odd count is $P'$, the new lower value is $b+3^{P'+j}u$. The native value is $p+3^P u$.

The following finite table gives $(b,P')$ in incoming order $\phi_0,\phi_1,\phi_2$. In each row $b$ is the outgoing map at $p$, and $P'+j-P$ is its exponent of three. This also proves the assertion if only the actual incoming map is integral on the given odd/even native state.

| $p$ | $\phi_0$ in | $\phi_1$ in | $\phi_2$ in |
|---|---|---|---|
| $-5$ | $(-5,2)$ | $(-5,1)$ | $(-5,0)$ |
| $-25$ | $(-34,8)$ | $(-34,7)$ | $(-34,6)$ |
| $-37$ | $(-136,9)$ | $(-136,8)$ | $(-136,7)$ |
| $-41$ | $(-17,7)$ | $(-17,6)$ | $(-17,5)$ |

At every boundary the same physical trajectory from $g$ remains in the declared relation. When $g$ has reached one, its current state is 1 or 2. The possible integral native boundary states under the three relations are then $13,16,10,11,9$. All reach one by direct calculation. Thus a selected $M$ has only a finite such initial sequence.

The smaller orbit gives an input-specific clock deadline without first computing any peak height of $M$. Write $t$ for the hitting time of one from the initialization state $3b-5$, and let $N$ be the total number of clocks in complete subsequent words. If $Q,Q'$ are the native and companion odd counts through all $N$ clocks, the table telescopes to $Q'-Q=j_{\rm final}-j_{\rm initial}$, where $j_{\rm initial}=-1$. In particular $Q'\ge Q\ge 7N/11$. On the good orbit $Q'\le t+(N-t+1)/2$ when $N\ge t$. It follows that every such candidate prefix has $N\le11(t+1)/3$, also when $N<t$. The contradiction at the first boundary at or beyond $t$ is stronger when that boundary is available.

The four words describe native bits alone. They give sufficient conditions on a genuine fixed selected source and a positive-entropy family of disallowed infinite itineraries. Other native words and trajectories leaving the family after a finite prefix remain possible. [Literal rational arithmetic and ordinary input replay](check_four_word_escape.py)
