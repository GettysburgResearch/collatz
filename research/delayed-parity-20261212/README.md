# Delayed parity and ordinary Collatz trajectories

**Research proposals, 12 December 2026. Universal convergence is open.**
The shortcut is $T(2u)=u$, $T(2u+1)=3u+2$. A departure at time t
uses the parity of $T^t x$. Let $Q_n$ count odd departures before n
and let $R_n=2Q_n-n$.

## Two ways to test all ordinary inputs

**One central grade.** For even n put $Y=(4/3)^{n/2}$ and
$l=\lceil n^{2/3}\rceil$. The proposed limit
[Two parity blocks, (Z)](harmonic/BALLOT.md) is
$$
 \sum_{Y2^{-l}<x\le Y2^l}
    \frac{1_{R_n(x)=0}\,1_{R_{n+h}(x)>0\ (1\le h\le n)}}{x}
       \longrightarrow \tfrac12\log(4/3)\,d_E .
$$
Here $d_E$ is the logarithmic density of starts missing 1. It is
positive if even one such start exists, according to the
[inverse-family argument](harmonic/TAO.md). A split at $2Y$
separates extra cycles below from escape above. The external
analytic input in this route is Tao's Proposition 7.3.

**A single octave.** On $[2^m,2^{m+1})$, count starts with
$R_j>0$ at every date from 1 through $10m$ and $R_{10m}\ge m$.
The fraction is proposed to be asymptotic to a specified constant
times $d_E/\sqrt m$ in the presence of failure. See
[the ordinary octave formula](cones/OCTAVE.md) for the stronger
ordinary-density inputs and the progression version.

In either test a saving to little-o on an unbounded subsequence
would settle Collatz. That upper bound is **missing**. Binary
parities are fair through the independent input precision.
Using that fact through the rest of the tested dates would
assume the missing estimate.

## Where to start by question

| Question | Entry point | Main distinction |
|---|---|---|
| Can a single trit detect escape? | [Harmonic laws](harmonic/README.md), [martingale increments](harmonic/INCREMENTS.md) | Every fixed entry tends to zero. A moving entry may carry mass. |
| How sparse can a failure test be? | [Strict majorities](cones/README.md) | One ordinary octave and averages across octaves have different normalizations. |
| What can one see at one prescribed date? | [Reflected pairs](probe/REFLECTION.md), [fusion](probe/FUSION.md) | A first tie of odd counts can precede actual counted fusion. |
| Can three arithmetic copies stay distinct? | [Triple classification](probe/TRIPLES.md) | Explicit exceptions to a positive survival coefficient. |
| How late can a shorter start merge? | [Ordinary climbs](gates/README.md) | Necessary clocks, exact visitors and explicit decreasing mergers. |
| How far can integer grids see? | [Displacements and inverse growth](grid/README.md) | Haar bounds, ordinary sampling and finite supports. |
| What constraints survive in a narrow cycle? | [Cycle estimates](cycles/README.md) | The period, valuation and phase restrictions leave an intermediate regime open. |
| Can a component be sampled at primes? | [Moving slopes and prime inputs](slopes/README.md) | Joint-label estimates use the specified orbit-transfer and analytic inputs. |
| Can repeated-pattern exceptions be bounded effectively? | [Endpoint growth](height/README.md), [joint cancellation](height/PLACES.md) | Classical asymptotics and additional conditional effective bounds. |

## Conditional inputs and checks

The [December 12 OpenAI release](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/history.md#december-12-2026)
is a collection of preprints. The height and radical arguments use
the effective truncated Vojta inequality as an **external assumption**.
[Tensor comparisons](grid/TENSOR_GRID.md) discusses the tensor
geometry itself. None of these inputs is needed for the two-block
criterion above. Other external assumptions, including a recent
irrationality bound in parts of the cycle work, are local to their
respective claims.

This folder is an exploration on top of main at
`ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`. References to other
research branches are frozen at the linked source versions.
Those arguments retain their own proof and review status. Each
subfolder lists its finite controls. Run the Python scripts with
assertions enabled. [The Lean checks](probe/README.md) concern
specified finite arithmetic implications. The asymptotics and
their transfers are written mathematics.
