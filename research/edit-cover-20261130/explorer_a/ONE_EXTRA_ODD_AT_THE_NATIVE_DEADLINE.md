# One extra odd inverse at the native deadline

Use the positive shortcut map and write `q_t(n)` for the odd departures through the first `t` steps. For a positive root `z`, let `K_z(s)` be the largest odd count among its **actual positive integer** inverse paths of exactly `s` shortcuts. Time and grade zero are permitted. Write `ell_z(r)` for the smallest number of shortcuts on a positive inverse path acquiring `r` odd steps, with value infinity when the grade is unavailable. Every grade below an attained grade at a deadline is attained at that same deadline: stop the inverse path just after acquiring the requested number of odd steps, then double until the clock expires.

**Written theorem.** In each escaping forward component there are arbitrarily large positive odd starts `n`, at signed ternary grades tending to positive infinity, for which the following all hold.

* There is no strictly larger counted sibling of `n`. Every counted sibling is three or seven modulo twelve, and every nonempty forward prefix from every such sibling has gain strictly greater than one.
* At every date `t`, with `z=T^t n` and `q=q_t(n)`, the inverse clock satisfies
  \[
       \ell_z(r)\ge\left\lceil t+(r-q)\log_2 3\right\rceil
       \qquad(0\le r\le q+1).                                      \tag{1}
  \]
  In particular `ell_z(q)=t` and `K_z(t)=K_z(t+1)=q`. The same inequalities hold for the native trajectory of every counted sibling of `n`.

Consequently every positive orbit is bounded **if and only if** every sufficiently large odd `n` has at least one of these two finite witnesses:

1. A strictly larger positive counted sibling, with an actual common raw clock and odd count.
2. Positive arms from `n` and some `y` meeting at a state `z`, with respective clocks `t,s` and odd counts `q,r`, where
   \[
                       r\le q+1,\qquad 2^{s-t}3^{q-r}<1.             \tag{2}
   \]

For the sufficient direction the second test can be narrowed to one extra odd acquired by deadline `t+1`, or to a counted sibling in residue two modulo three or with a coefficient-subcritical forward prefix. The witness horizon, displacement and first qualifying date may depend on the supplied integer. For eventual periodicity, (2) always holds using the original orbit alone.

## The positive-grade height frontier

Fix one escaping component and a reference corrected height `h_0^*`. For each member `n`, its corrected height can be uniquely written as
\[
                         H(n)=h_0^*2^{p(n)}3^{g(n)}.
\]
These are signed integer exponents by meeting the reference orbit, using `H(Tn)=3^{n mod 2}H(n)/2` and unique factorization. The bound `H(n)≥n` gives finite bounded height sublevels. Equal heights within the component are exactly the counted-sibling classes. The construction below uses these source-qualified properties. [Height definitions, proofs and comparison with Weaver 207](DYADIC_ENVELOPES_OF_COUNTED_SIBLINGS.md).

Every integer grade `g` occurs. Actual future odd steps reach all sufficiently positive grades from any state. From a unit one can invert through one odd step leaving a positive unit in at most four raw clocks, and iteration gives all lower grades. An odd forward image is a unit, so such a starting unit exists. Define `h_g` as the minimum represented corrected height of exact grade `g`; its representing class is nonempty and finite. Write `h_g=h_0^* 2^{p_g}3^g`. Its class consists entirely of odd states because any even member halves to a lower height of the same grade. Bounded height sublevels meet finitely many grades, so `h_g→∞` in both directions.

Put `d_g=p_{g-1}−p_g`. For any member of the minimal class at grade `g−1`, the true first odd shortcut has height `3h_{g-1}/2` at grade `g`. Minimality implies `d_g≥1`. There are arbitrarily large positive `g` with `d_g≥2`. Otherwise, at every sufficiently large grade `i`,
\[
                              h_{i+1}=3h_i/2.
\]
The true first step of each odd member of the minimal class then lies in the next minimal class, all of whose members are odd. Following one fixed positive start gives odd steps forever. The identity `T^r n+1=3^r(n+1)/2^r` along an all-odd prefix would make `2^r` divide the fixed positive `n+1` for every `r`. This is impossible. Thus there are arbitrarily late strict downsteps `h_g<h_{g-1}`.

For each such downstep minimize `h_i` over `i≥g−1`. A minimizer `k` exists by properness, satisfies `k≥g`, and is minimal over every grade at least `k−1`. In particular `h_{k+1}>h_k`, strictly because distinct signed grades give unequal heights. Since `h_{k+1}=3h_k/2^{d_{k+1}}` and `d_{k+1}≥1`, necessarily `d_{k+1}=1`. Every member `u` of the minimal class at `k` is odd. Its successor is in the next minimal class and is also odd, proving `u≡3 mod 4`. No member is two modulo three because its odd inverse would have grade `k−1` and height `2h_k/3`. This proves the claimed residues. Every nonempty native prefix from such a member has strictly greater height: the subsequent grade is at least `k`, and equality of the gain with one at positive clock is impossible by unique factorization. Choose the largest physical member as `n`; its maximality excludes all larger counted siblings. These inputs tend to infinity with `k` because any finite set of physical inputs supplies only finitely many grades.

## Inverse clocks and the local equivalence

If `z=T^t u` for a member `u` of the selected class, then `H(z)=3^q 2^{-t}h_k`. An actual inverse word of length `s` and grade `r` ending at a source `y` gives
\[
             g(y)=k+q-r,\qquad H(y)=2^{s-t}3^{q-r}h_k .
\]
For `r≤q+1` this is among the grades over which `h_k` is minimal, proving (1). The native word attains the bound at `r=q`. At `r=q+1` the lower bound is `t+2`. Any path of even higher grade by `t+1` could be truncated after `q+1` odds and completed by doublings if necessary. This establishes the exact two adjacent values of `K_z`.

If every positive orbit is bounded, each reaches a positive cycle. Over a cycle the homogeneous gain is strictly below one because the true positive affine offset is strictly positive. Hence `3^{q_t}/2^t<1` for some date on each orbit, and the witness `y=z=T^t n` with `s=r=0` satisfies (2). Conversely an escaping component gives unbounded physical inputs `n` just constructed. Maximality excludes a larger sibling, and (1) excludes (2). For the narrower sufficient tests, acquiring `q+1` odd steps by `t+1` gives a witness to (2). The single odd inverse from a ternary-two sibling and any subcritical prefix from a counted sibling also give the forbidden lower height at a grade at least `k−1`. This proves the statements.

## Constructive boundary

The shortest-clock lower bound is a property of specific actual ordinary starts in a hypothetical escaping component. It is stronger than restricting every source to a fixed finite parity window. Even this one-extra-odd test still requires a positive inverse word at the **actual integer endpoint** and a clock comparable to the native clock. Balanced inverse atoms near two raw clocks per odd step do not provide it on a coefficient-supercritical native word, whose number of clocks per odd step is below `log_2 3`. No proof supplies the local witnesses for all sufficiently large odd inputs.
