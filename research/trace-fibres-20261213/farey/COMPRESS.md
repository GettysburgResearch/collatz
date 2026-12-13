# Counting only the distances that can occur

**PROPOSED written theorem.** In the fourfold application of
[RETURN](RETURN.md), one can replace the diameter D in the ordered
maps argument by a quantity of order $D^{0.906}$, with exponent
rounded upward. The useful point is that the distance mask applies
**before** constructing any periodic profile. This also works
with changing physical increments.

Take $D\ge2$ integral. Use the notation of [RETURN](RETURN.md),
including $\alpha=\log_2 3-1$, $\eta=\log_2(1+1/(3S))$ and
$\delta_j=\min_{1\le h\le j}\|h\alpha\|$. Set

$$
\begin{aligned}
 m&=\lceil\log_3 D\rceil,
 &P&=\max(0,m-\lceil m\alpha\rceil-1),\\
 U&=3^m(7/9)^P,
 & K&=\max(m,1+\min(D,(m+1)U)),\\
 L&=\left\lceil K+3/\delta_{2K}\right\rceil,
 & N&=m+(1+\min(D,U))L .
\end{aligned}
$$

All of $m,P,U,K,L,N$ are integers. The assumptions on S are

$$
            4S>5D+1,\qquad \eta\le \delta_{2K}/(4K).                \tag{1}
$$

Take three distinct initial odd states and their odd Collatz
trajectories, and fold into $[2S,4S)$ by doubling states below $2S$.
On dates zero through N, either some ordinary odd state leaves
$[S,4S)$ or the folded diameter exceeds D.

Write
$$
 \kappa=1-(1-\alpha)\log_3(9/7)<0.906.
$$
If $\|h\alpha\|\ge c h^{-\tau}$ for positive h, with $\tau\ge1$,
the sufficient height in (1) is
$O_{c,\tau}((D^\kappa\log(2D))^{1+\tau})$.
The horizon is $O_{c,\tau}(D^{\kappa(1+\tau)}\log^\tau(2D))$.
Thus if three trajectories as above all remain in $[S,4S)$
for M steps with $X=\min(M,S)$ sufficiently large, their maximum
folded diameter at a common date satisfies

$$
       \max_{0\le j\le M}\operatorname{diam}\{Y_j,Y'_j,Y''_j\}
       \gg_{c,\tau}
       \left(\frac{X^{1/(1+\tau)}}{\log(2X)}\right)^{1/\kappa}.
$$

Existence of some finite $\tau$ uses only the logarithmic form
input cited in [RETURN §7](RETURN.md).
Since $\kappa(1+\tau)>1$, the linear height condition in (1) is
absorbed in the sufficient height. For the last inequality choose
D equal to the integer part of a sufficiently small constant
multiple of its right hand side.

## 1. The mask on observed paths

Assume the alternative fails. As in [RETURN §7](RETURN.md) the
three arms use a common winding and stay strictly ordered. Read
time backwards. A pair difference follows $d_{t+1}=R_{b_t}(d_t)$,
where $b_t\in\{1,2\}$, and has signed errors
$$
                 w_t=2^{b_t}d_t-3d_{t+1}\in\{-1,0,1\}.
$$
These are differences of the two tags at date $t+1$ in this
backwards indexing. If $b_t=1$ and a tag at that date is 2,
the corresponding label at date t is even. Indeed the label at
$t+1$ is 2 modulo 4, so its triple plus 2 is 0 modulo 4.
Consequently $w_{t-1}w_t\ge0$ whenever $t\ge1$ and $b_t=1$,
since opposite nonzero signs would move tag 2 from one arm to
the other. This is the local test of
[PR 232, Fast Sections §6](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/distances/FAST_SECTIONS.md).

For any h consecutive letters, $1\le h\le m$, the number of
twos lies between $\lfloor h\alpha\rfloor$ and
$\lceil h\alpha\rceil$. This follows by summing the actual
increments in the original direction and using
$h\eta<\delta_{2K}$, then reversing. Hence the ones are isolated.
The last assertion uses $\alpha>1/2$ for length two when $m\ge2$.

There are at most $m+1$ possible length m words. Indeed if $v_j$
counts twos in the first j positions, $0\le j\le m$, then the
numbers $v_j-j\alpha$ have range strictly less than 1 by the
same bounds on all subwords. Taking their maximum as u gives
$0\le u<1$ and $v_j=\lfloor u+j\alpha\rfloor$. Only m cuts in u
can change this word.

For each such word the number of allowed starting distances
in $[1,D]$ is at most U. There are at least P disjoint pairs of
positions ending in a one. At each pair the error alphabet has
at most seven members instead of nine. The m errors fix the
starting distance modulo $3^m$, by repeated substitution in
the defining equation and invertibility of powers of two.
Since $D\le3^m$, counting gives the assertion. Let E be the union
of the allowed starting distances over these words. It is
nonempty under our assumption and
$$
                     |E|\le\min(D,(m+1)U)\le K-1.                \tag{2}
$$
Discard the final m backward steps. All three difference paths
remain in E, including at the final retained date.

## 2. The smaller chain and the actual last word

On the chain E take the nondecreasing maps
$$
 F_{b-1}(d)=\max(\{x\in E:x\le R_b(d)\}\cup\{\min E\}),
                       \qquad b=1,2.
$$
These maps agree with $R_b$ on all observed edges. Their values
elsewhere need only be nondecreasing.

Use the decomposition of [RETURN §§2,6](RETURN.md), with the
present K and L. It gives words of length at most L and slopes
with denominators exceeding K, all in the same interval free of
fractions of denominator at most K. Each slope is in the closed
Farey interval of order K containing $\alpha$, excluding its
endpoints. Indeed the bracketing search always retains $\alpha$,
and in the grouping case the only endpoint of denominator
at most K is removed. Thus all complete words have the **same**
first m letters, given by the lower word formula at $\alpha$.
For these ordered maps the return directions agree by
[RETURN §§3,4](RETURN.md) and (2).

Let $V=\min(D,U)$. After the initial partial word, shorter than
L, there is room for $V+1$ complete words. At the start of each
one a particular path takes a value in a fixed set of at most
V elements by the common first m letters. The states there move
monotonically until fixed by all the returns. Thus after at
most $V-1$ strict moves each path is fixed. This applies separately
to both adjacent differences and their sum. On a remaining full
word the states are consequently periodic, and their rank
profiles satisfy the **original** rounding equations since all
edges of this word were observed.

For clarity, the discrepancy step of [RETURN §5](RETURN.md)
uses only that a nondecreasing pair of maps on a chain of
size less than the denominator minus one gives a rank profile
and that the rounding equations hold at every rank. In particular
the last possible jump is absent by (2). For the profile
$z_0,\ldots,z_{q-1}$ of each path it follows that
$2z_{q-1}-z_0=1$. This contradicts additivity of the distances
at all ranks and finishes the proof.

**Boundary.** This estimates a simultaneous diameter. It does
not give a bound for a single starting diameter, and it does
not show that a nonterminating orbit supplies the three required
tracks. The deterministic checks in [check_compress.py](check_compress.py)
concern the mask, its two arithmetic encodings and small compressed
chains. The asymptotic argument is on paper.

## Reproduction

From this directory with Python 3.10 or later run

```sh
python3 -X utf8 -B check_compress.py
```

This exhausts 280,482 residue tests and checks 108 compressed
chains with 884 exact closed profiles in total. It uses
`check_return.py` for elementary finite-map utilities.
