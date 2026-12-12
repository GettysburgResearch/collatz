# Digit tests on one trajectory

**Proposed written results.** Use the shortcut
$T(x)=(3^e x+e)/2$, $e=x\bmod2$. All growth assertions are
asymptotic in the size of the tested positive states. Collatz
remains open.

* [BANDS](BANDS.md) gives fair frequencies in **any fixed
  integer base** on a long path in $[S,C S]$ with fixed C.
  For example, take the lowest W digits of an odd state and a
  second strip W digits wide shifted by A positions. W and A
  can diverge arbitrarily slowly, even with overlap, as long
  as the upper edges leave a fixed positive fraction of the
  digits untouched. On all but a vanishing fraction of odd
  states, the joint frequencies of fixed words approach those of
  two independent fair digit strings. The proof also controls
  logarithmic windows under local bounds on height variation.
  It uses a Fourier restriction result from PR 232.
* [CIRCLE](CIRCLE.md) is the measure argument. On stationary
  parity tapes with positive odd mass, a circle process obeying
  $2z_{i+1}=3^{e_i}z_i$ and invariant under simultaneous
  multiplication by b has a rigidity property. Under joint
  ergodicity, positive base-b entropy forces conditional Haar
  measure on every finite interval given the entire parity tape.
  The proof works for every integer $b\ge2$, using convolution
  of conditional probabilities on the preimage fibers.

The ordinary conclusions require a sufficiently long path
relative to the height, for instance a lap of a primitive
cycle with bounded spread. A path growing rapidly could fail
this hypothesis. Even for the indicated paths a spatial
frequency over growing bands gives no parity distribution at
one specified position.
