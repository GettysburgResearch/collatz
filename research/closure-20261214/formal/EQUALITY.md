# When replacing the inverse choices by a Markov chain creates entropy

**Proposed theorem and explicit counterexample.** Two thresholds
for the reverse process have different equality cases. Use
$\gamma=\log_2 3$, $p$ for the odd fraction per shortcut date,
$h$ for entropy in bits per date and $h_g=h/p$ in bits per
odd gap. Use stationary ergodic parity tapes with $p>0$.

* At **mean gap** $1/p=\gamma$, the whole past is determined
  by the current trit state. This includes equality by
  [PREDICT](PREDICT.md). In fact $h_g<\gamma$ there.
* At **gap entropy** $h_g=\gamma$, there can be ambiguity.
  Below we construct an exponentially mixing finite-state gap
  source with gaps $1,2,3,4$, mean $5/2$ and Haar trit address
  on the units. Given its entire trit address, the current gap
  still has $1/3$ bit of entropy. Refreshing the choice from
  that conditional law increases the entropy rate by exactly
  $1/3$ bit per gap. At ordinary shortcut dates, predicting the
  preceding parity from all the trits has a positive cost too.

[PR 231, PREDICTION][kepler] gives recovery of gaps from the
address for $h_g<\gamma$, and covers equality for independent
gaps. An ergodic hypothesis, exponential mixing and finite
memory of a hidden chain together do not extend the latter
claim to dependent sources. Any example at equality with
positive ambiguity needs at least four gap values. With at
most three, entropy rate $\gamma$ requires three independent
uniform choices by the entropy chain rule.

The counterexample is an abstract stationary code. Its odd
fraction is too low for the ergodic limiting law of an
ordinary escape. The construction uses no entropy-dimension
theorem. [Equality.lean](Equality.lean) checks its finite tables
including the four-step transition test.

[kepler]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/PREDICTION.md

## 1. The distinction for ordinary shortcut dates

Let $Y_i$ be the trit state, with
$2Y_{i+1}=3^{e_i}Y_i+e_i$. Setting
$F=H(e_0\mid Y_0)$, $R=H(e_0\mid Y_1)$, the information
balance [INVERSE (5)](INVERSE.md) gives $F-R=h$ when
$p\ge1/\gamma$. Here $h\le H_2(p)<1\le p\gamma$, with
$H_2$ the binary entropy function. Moreover $R=0$. To see this
even at $p=1/\gamma$ use [PREDICT (2)](PREDICT.md). The bound
there for the backward label entropy given finite trits uses
the **original** $k$-step drawdown. Divided by $k$ it tends
to zero in mean, by Birkhoff, the running maximum estimate
and bounded convergence. The potentially different components
of any replacement process require no assumption. With $R=0$
and all the trits the reverse transition is deterministic and
the stationary replacement has the original law. In particular
there is no entropy creation at this equality.

Here is the version for the entire strict range $h<p\gamma$,
including dates which are even. We use the sharp gap theorem
as in [INVERSE §4](INVERSE.md), and adapt the component argument
of [PR 231, PREDICTION][kepler].

Make a stationary reverse Markov chain with the same law of
$(Y_0,e_0,Y_1)$ by sampling $e_0$ given $Y_1$ and computing
$Y_0=(2Y_1-e_0)/3^{e_0}$. At every date the past and future
edges of this chain are conditionally independent given the
state. In almost every ergodic component of the full chain
the same is true and **both** transition kernels are unchanged
almost everywhere on that component. Indeed the invariant field
is measurable from the history up to the state and also from
the future starting there, by time averages of a countable
generating family of local tests in either direction.
Conditioning on that field therefore preserves the conditional
law of the opposite half given the state. Use countably many
tests and disintegrate.

For the original trit marginal choose $h/p<d<\gamma$.
At level $m$ the union of cells of probability at least
$2^{-dm}$ has measure tending to one by INVERSE (5). It
contains at most $2^{dm}$ cells. This holds under the
replacement law by construction. Take a subsequence with
summable complement probabilities. Almost every new component
then has probability tending to one on those same unions on
the subsequence. In such a component with $p'>0$ its trit
state is forced by its parity past by the affine formula.
Its entropy per trit is at most $d$, by splitting by membership
in these unions. By the sharp gap theorem this forces
$h'/p'\le d<\gamma$, so $F'-R'=h'$ there.

On the other hand $F'=h'$ because the forward transition in the
new component is Markov given the state, and that state is a
function of the parity past. Hence $R'=0$. Components with
$p'=0$ have $R'=0$ trivially. The unchanged reverse transition
kernels imply $R=0$ under the original law, proving the claim.
This argument needs the strict inequality $h<p\gamma$. The
sparse unions need not exist at equality.

## 2. A counterexample at the entropy threshold

Here time advances **backwards from odd to odd**. Use the state
$(Y,s)$ where $Y$ is a ternary unit and $s=0,1$. Put
$r=Y\bmod 9$. Choose the gap $g=g_s(r)$ by the table and
update by

$$
   Y'=(2^gY-1)/3,\qquad s'=s\mathbin{\mathrm{xor}}{\bf1}_{r=4}.
$$

| $r$ | 1 | 2 | 4 | 5 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|
| $g_0$ | 2 | 3 | 2 | 3 | 4 | 1 |
| $g_1$ | 4 | 1 | 2 | 3 | 4 | 1 |
| $Y'\bmod3$ at $s=0$ | 1 | 2 | 2 | 1 | 1 | 2 |
| $Y'\bmod3$ at $s=1$ | 2 | 1 | 2 | 1 | 1 | 2 |

Start with Haar probability on the ternary units and a fair
independent flag. Given a node $(r,s)$, the next $Y'$ is
uniform on its indicated class modulo three. Indeed on writing
$Y=r+9z$, the new variable is a fixed translate of $3\cdot2^g z$
with $z$ Haar. Thus the next node may be any of the three with
the designated flag and class, each with probability $1/3$.
On every permitted transition the digits above the new mod-nine
cell remain Haar even given the prior node. This proves the
Markov property for the sequence of nodes by induction.
Every node also has three incoming edges, giving stationarity
of the uniform node distribution and therefore of the stated
product law. Take the stationary two-sided extension.

In the directed graph a path of length four exists between
**every** ordered pair of nodes. The finite check is
[Equality.mixing](Equality.lean). Thus the fourth power of the
transition matrix has every entry at least $3^{-4}$. Iteration
contracts total variation exponentially, so the stationary
node process and its gap factor are exponentially mixing.

The gap process determines $Y$ since its first $m$ gaps give

$$
       Y\equiv\sum_{j=1}^m3^{j-1}2^{-(g_0+\cdots+g_{j-1})}
                     \pmod{3^m},
$$

where the subscripts now count successive dates. Thus the
entropy of those gaps is at least
$\log_2(2\cdot3^{m-1})$. It is at most the entropy of the
node word, $\log_2 12+(m-1)\gamma$. This proves $h_g=\gamma$.
The table gives mean $5/2$. On exactly two of the six residues
the two flags give different gaps, hence

$$
                      H(g\mid Y)=1/3.
$$

The missing flag can be recovered given $Y$ and the gap past.
Reconstruct the earlier states by the affine maps from those
past gaps. Almost surely one meets a past node with residue
one or two, where the observed gap determines its flag.
The intervening flag updates determine the present flag.

## 3. Refreshing the flag

At every step instead use a new independent fair flag in the
same table. The kernels $g\mid Y$ and the single-edge law on
$(Y,g,Y')$ are exactly the original ones. Indeed each fixed row
maps Haar to Haar, also checked by the equal count of three
source cells for each target modulo three. For $m$ gaps their
conditional entropy given the entire initial $Y$ is $m/3$ by
the chain rule. At each step the variable $Y$ then current is
known from the original one and earlier gaps, and its average
choice entropy is $1/3$. Knowing just the initial cell modulo
$3^{m+1}$ suffices for this calculation, since before every
choice at least two trits remain known.

Now the first $m$ gaps determine the initial trit cell modulo
$3^m$. Their entropy therefore lies between

$$
      \log_2(2\cdot3^{m-1})+m/3\quad\text{and}\quad
      \log_2(2\cdot3^m)+m/3.
$$

For the lower bound condition on the determined cell and
then on the entire initial state. For the upper bound pay
for the extra trit first. The resulting rate is
$\gamma+1/3$. Thus the chain with the same inverse edge law
really has greater entropy.

## 4. Ordinary dates in the example

Make a stationary tower over the original two-sided gap process
of §2, with $g$ successive levels $0\le j<g$ from the odd
arrival, going backwards. Give each level the base measure
divided by $\mathbb E g$. Move up one level or from the last
level to zero of the next gap. This preserves the measure
by counting levels, and any invariant event is determined
by an invariant event on the base, so the process is ergodic.
Return to chronological order for $e_i$ and put $e_i=1$ at
level zero. Then $p=2/5$ and $h=p\gamma$ by the gap entropy
relation in INVERSE §4.

At level $j$ the current trit state equals $2^j Y$, and the
preceding parity is one precisely at $j=g-1$. Each of the
30 node-level pairs has mass $1/30$ by the mean gap, with
the trit state uniform above its residue modulo nine. The
counts, checked by [Equality.tower](Equality.lean), are

| Current residue | 1 | 2 | 4 | 5 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|
| All levels | 6 | 8 | 4 | 4 | 2 | 6 |
| Previous parity one | 0 | 6 | 0 | 0 | 0 | 6 |
| Current parity one | 2 | 2 | 2 | 2 | 2 | 2 |

In particular

$$
             R=H(e_{-1}\mid Y_0)=\frac{8}{30}H_2(3/4)>0 .
$$

Here $F-R=p\gamma$ directly from the table, or from the exact
information balance (6) of INVERSE and the trit densities.
The shortcut reverse Markov replacement has entropy rate
$F=h+R$. Indeed at residue eight it must choose a previous
odd and successive even choices multiply the unit by two,
which cycles through all six residues modulo nine. Thus
the trit state is still determined by the parity past. In
forward time the Markov property leaves exactly the entropy
$F$ per label given that past.

