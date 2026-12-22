# Two Rule 110 cells and a choice of gates

**PROPOSED, finite identities checked by [cells.py](cells.py).** We use the ordinary shortcut on positive integers, $T(2z)=z$, $T(2z+1)=3z+2$, with $Q_k$ the count of odd departures at times $0,\ldots,k-1$. There is no mask or intervention. The immediate target is to *consume* nonlinear answers in another gate. This is a fixed circuit, with no hardness conclusion by itself.

## The building blocks

The Rule 110 bit $R(a,b,c)$, indexed by $4a+2b+c$ from the low end of 110, is one iff $2\le s=a+2b+2c\le 4$. For each integer $H$ for which the launch is positive,

$$
 T^8(181-s+256H)=20-R(a,b,c)+27H,\qquad Q_8=3.
$$

In order from 176 through 181 the endpoints are $20,19,19,19,20,20$, each with three odd departures. In any $k$-step row with count $q$, adding $2^k H$ to the launch preserves the departure word and adds $3^q H$ to the endpoint. This follows by induction, also for $H$ in the 2-adics. Only the finite rows need checking.

For $u=0,1$ direct iteration gives

$$
 T^{26}(61865968-u+2^{26}H)=1071459791-256u+3^{19}H,\qquad Q_{26}=19.
$$

The first answer can therefore cross another eight-step row. Let $s,t$ be the scores of two arbitrary triples, possibly overlapping, and $u,v$ their Rule 110 answers. Put $z=61865968$ and $w=1071459791$. Form the launch

$$
 X=181-s+2^8 3^{-3}(z-20)+2^{34}3^{-22}(181-t-w)+2^{42}3^{-25}(Z-20).
$$

At time 42 the result is $Z-27u-v$ with count 25. The first row leaves an offset $-u$, the second turns it into $-256u$, and the third multiplies that hidden term by $27/256$ and adds $-v$. This calculation over 2-adics specifies ordinary positive launches by taking any positive representative modulo $2^{42+h}$ to obtain the claimed output modulo $2^h$. All inverses are of odd integers. The encoder is affine in the raw inputs. In particular it does not use $u,v$.

## Exact binary combinations

Choose $Z=A+2^k H$. The following rows give $T^k(A-27u-v)=B-f(u,v)$ and $Q_k=q$ on **all four** pairs.

| $f$ | $A$ | $k$ | $q$ | $B$ |
|---|---:|---:|---:|---:|
| AND | 2483 | 13 | 5 | 74 |
| OR | 944 | 13 | 5 | 29 |
| XOR | 53452 | 17 | 7 | 893 |
| $u(1-v)$ | 38 | 14 | 6 | 2 |
| $(1-u)v$ | 15280 | 15 | 6 | 341 |

Thus the old adjacent-bit representation reappears after 55 to 59 steps, with an unused common term $3^q H$. The finite checks enumerate the four small rows for each function, independently of the launch calculation. To reproduce the search, double the clock modulus at each step and test each anchor in it for equal counts, unit output range and the requested truth table. Evaluating at negative anchors in the search is optional.

For a two-bit readout instead, take $Z=20412$. The 16-step row gives $2044-2u+v+8uv$ with count eight. In particular, reducing the input coefficients modulo $2^{60}$ gives

$$
 T^{58}(265823237115827381-s+433593905062084608t)\equiv 2u+v\pmod 4.
$$

This computes two cells with a terminal observation. It makes no claim about iterating a masked map. Chaining the eight-step block using one earlier output and two fresh inputs only permits reset to zero, reset to one, or negation of the one carried bit. A general computation needs more.

## Context

The displacement technique is related to [PR 249, WIRE](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/WIRE.md). [PR 248, WRITES](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/collective/WRITES.md) packs two ANDs. Neither is needed for these finite identities. The motivating prediction problem comes from [Stérin](https://tristan.st/blog/computing_with_collatz_2). See also [PR 251](https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/ONE_UNIT.md) for Rule 110 with a modified odd step. Here every step is ordinary.
