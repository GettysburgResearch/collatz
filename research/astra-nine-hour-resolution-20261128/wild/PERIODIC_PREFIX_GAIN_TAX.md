# The odd-grade cost of a new inverse-gain improvement on an expanding periodic prefix

Let a nonempty shortcut word $W$ have length $\ell$, odd count $q>0$, and homogeneous gain $g=3^q/2^\ell>1$. Its unique rational periodic anchor $p$ is negative. The denominator of $p$ divides $3^q-2^\ell$, so it is prime to six. Finite parity coding gives the actual signed rational itinerary $W^\infty$ at $p$. Advancing through $r$ complete words returns $p$.

Take any positive integer $n$ physically following $W^r$, and let $y=T^{r\ell}(n)$. Its native gain is $g^r$. Consider a positive incoming path to $y$ of strictly higher forward gain whose **last forward edge differs from the native last edge**. This includes any first failure of the all-date maximum at this endpoint if all prior dates on the original prefix realized the maximum. Indeed a common last edge could be cancelled to obtain a strict improvement at the preceding date.

For each fixed $W$ there is a function $\epsilon_W(r)\to+\infty$ such that, for all sufficiently large $r$, every such strictly improving incoming path has at least

$$ rq+\frac{r\log g}{\log(3/2)}+\epsilon_W(r) $$

odd inputs. The estimate is uniform in the ordinary positive source following $W^r$. For an initial run of $r$ odd steps it requires more than $2r+\epsilon_W(r)$ incoming odd inputs after decreasing the function if necessary. The estimate controls the budget of a first improvement. It neither supplies one nor bounds a competitor already found at an earlier date.

## Signed rational transients

For clarity, a rational input of odd denominator $D$ uses the parity of its numerator. Scaling a negative periodic anchor and all its inverse states by $-D$ gives positive integers on inverse paths for the reflected shortcut with odd rule $(3B-D)/2$ and even rule $B/2$. Because the anchor is negative, both reverse rules preserve its sign. Legality over the ternary units gives actual integers after scaling by $D$.

Let $\mathcal P_{\rm exit}(p)$ consist of finite real signed inverse paths from $p$ whose first edge leaves its periodic cycle. They cannot hit that cycle again in reverse, by forward determinism. For any such path from $p$ backward to $z$ let $\gamma$ be its forward homogeneous gain. There is a constant $C_p$ for which

$$ \gamma\le C_p/|z|. $$

Indeed the forward product gives $|p|=\gamma |z|\prod(1-1/(3|x|))$, over odd departures along the transient. All factors are positive. The product is bounded below uniformly on those simple first-entry paths. To verify this directly, for $B=D|x|$ the large-$B$ logarithmic loss is bounded by a constant depending on $D$ times $1/B$. The finitely many small permitted $B$ have positive factors and occur at most once.

Here is an elementary uniform summability bound for the positive distinct $B$ in any such path. In an interval of $2^k$ consecutive original states, each length-$k$ parity word occurs at most once. For a fixed odd count $j\le3k/5$, the $k$-step endpoints lie in an interval of length at most $3^j+D(3/2)^j+2$, by the affine formula and the maximal word offset. For $j>3k/5$ use the binomial tail of the parity words. The $k$-step map is injective on the transient after removal of the final $k$ inputs before entry. Thus the number of inputs from the interval is $O_D(2^{(1-c)k}+k)$ for an absolute $c>0$. The low-count sum is bounded by a constant times $3^{3k/5}$; the high-count binomial tail is exponentially smaller than $2^k$ by Chernoff's inequality. Summing over positive dyadic shells gives the asserted reciprocal bound. This proof also works when the reflected map has other cycles.

Let $B_p(Q)$ denote the supremum of $\gamma$ over these inverse paths stopped exactly on their $Q$th odd inverse, with supremum zero if the family is empty. Then $B_p(Q)\to0$. For bounded $|z|$ there are only finitely many numerator states, and each has at most one first-entry path through the specified off-cycle branch. Thus the least $|z|$ at a cut tends to infinity with $Q$, uniformly over all paths. The same reciprocal argument bounds by a constant the gain of an off-cycle path stopped at any earlier grade, whether or not its last inverse was odd.

## Transfer to the positive endpoint

The affine difference at the endpoint is

$$ y-p=g^r(n-p)\equiv0\pmod{3^{rq}}\quad\text{in }\mathbb Z_3. $$

Every incoming inverse word at $y$ remains legal at $p$ through its first $rq$ odd inverses, or to its end if it has fewer. The first different edge leaves the signed cycle: its unique previous cycle vertex uses the native last edge. A path of grade below $rq$ therefore has gain bounded independently of $r$ and cannot beat $g^r$ for large $r$.

Cut any remaining path on its $rq$th odd inverse. The gain accumulated so far is at most $B_p(rq)$. The rest, with $d$ further odd inverses, has gain at most $(3/2)^d$, since every even inverse contributes forward gain $1/2$. Thus

$$ d>\frac{r\log g-\log B_p(rq)}{\log(3/2)}. $$

When $B_p(rq)=0$ there is no candidate. Otherwise this proves the claimed diverging additive excess.

The signed-anchor transfer is established prior work. Existing pure-rise analyses explicitly cut paths on the last available odd inverse at the negative fixed point and retain its reflected first-hit history. The distinction here is the all-periodic-word lower bound for a newly improving homogeneous-gain path, with its positive linear tax and a diverging excess independent of the supplied positive lift. [Paper 1, inverse minima and escape](https://rstation.ai/problems/collatz/papers/1) · [Paper 228, signed cut](https://rstation.ai/problems/collatz/papers/228) · [Paper 230, crest visitor budgets](https://rstation.ai/problems/collatz/papers/230).
