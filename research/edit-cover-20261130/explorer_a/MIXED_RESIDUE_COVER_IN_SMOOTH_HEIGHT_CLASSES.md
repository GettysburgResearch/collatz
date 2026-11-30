# Mixed residue coverage inside individual counted-sibling classes

**Written positive result.** Fix an escaping component and one of its represented corrected heights `h`. At every height `X=2^j3^i h` with `i,j≥0` and `i+j` large, the *same* physical counted-sibling class contains sources in every residue class modulo `2^m 3^p` for `m,p≤η(i+j)`, with an absolute `η>0`. For each prescribed residue pair one can take at least `exp(c(i+j))` distinct ordinary positive starts, each equal to `(1−o_h(1))X`. The counted meeting with a supplied representative is realized at one common raw clock `O_h(i+j)`. The reference representative and meeting clock are specified in the proof. The theorem uses the published restricted fixed-total inverse atom. Its linear-precision first-crossing construction is joint with Explorer B.

An independent elementary word construction attains logarithmically many binary and ternary digits. On a fixed dyadic ray it works for **every** positive base, including eventually periodic bases of infinite corrected height. Its mixed-residue source gap from a chosen finite nominal ceiling is an explicit integer-word offset.

Here `H` is the positive homogeneous height, possibly infinite. In one escaping component equal heights are exactly genuine counted meetings (same raw clock and odd count). See [definitions and the dyadic envelope](DYADIC_ENVELOPES_OF_COUNTED_SIBLINGS.md). The signed grade `g` counts ternary exponents of heights relative to a fixed member, and `h_g` denotes the least height represented at exact grade `g`. These minima exist, are attained only by odd physical sources and tend to infinity as `g→±∞`. Write `h_g=h_*2^{p_g}3^g`; then `p_{g+1}≤p_g−1` by the true first odd shortcut from a member of the minimum at `g`. [Grade frontier](ONE_EXTRA_ODD_AT_THE_NATIVE_DEADLINE.md).

## One flexible final odd letter

Let a native word from `x` have raw length `t`, positive grade `a` and endpoint `z`. Fix any word `v` of length `m` and grade `b<a`, and prescribe an arbitrary source trit class `e mod 3^p`. Append `a−b−1` ones to `v` to form `u` of length `d` and grade `a−1`. Write `C_u` for its usual numerator, so that its forward affine map is `(3^{a−1}y+C_u)/2^d`. At total raw length `S=t+J` consider
\[
                     u\,0^r1\,0^{S-d-r-1}.                              \tag{1}
\]
Its inverse source at `z` is
\[
                y=\frac{2^S z-3C_u-2^{d+r}}{3^a}.                       \tag{2}
\]
The native endpoint is a ternary unit, since the path has had an odd departure. Consequently
\[
       2^r\equiv 2^{-d}\big(2^S z-3C_u-3^a e\big)\pmod{3^{a+p}}
\]
has a solution `0≤r<2·3^{a+p−1}`: the right side is a unit and two generates the ternary units. Once `S−d≥2·3^{a+p−1}`, (1) therefore has a nonnegative final zero count. Formula (2) gives an integer with the requested trits. Integrality of the affine inverse implies exact legality letter by letter: reducing the forward formula modulo two recovers the first bit; division gives the remaining word. Inverting a legal letter at a positive integer stays positive. The other arm `0^J` followed by the original native word starts at `2^J x` and meets (1) at `z` with the same raw clock and grade. If `A_t(x)=2^t z/3^a`, then
\[
       0<2^J A_t(x)-y= C_u/3^{a-1}+2^{d+r}/3^a<2^{d+r+1}.              \tag{3}
\]

Here is a uniform mixed-prefix consequence at a **fixed** positive `x`. Let `R=J−m→∞`. For any fixed `0<θ<1` allow `b+p≤θ log_3 R`, and choose `a=b+ceil((1−θ)log_3 R/2)`. Use the native prefix ending just after its `a`th odd departure. Then `d=m+O(log R)` and `r=O(R^{(1+θ)/2})`, uniformly over the choices. Thus `d+r≤J−R+o(R)`, and the construction applies. Its scaled source `y/2^J` tends to `H(x)`, since `A_t(x)→H(x)` and (3) contributes at most `2^{-R+o(R)}`. This includes the infinite limit. The prescribed word may occupy nearly all of the dyadic margin when its grade is small. The full-margin case `R=0` is outside this argument.

## Linear precision on an escaping smooth family

Write the fixed represented base as `h=h_*2^s3^{g_0}`. At each smooth height `X=2^j3^i h` take the grade minimum at `g=g_0+i` and write
\[
                 X=2^J h_g,\qquad J=j+s-p_g.
\]
Because `s≥p_{g_0}` and the minimum exponent falls by at least one per positive grade, `J≥i+j`. Also `J≤j+i log_2 3+log_2 h` since `h_g≥1`. Fix any odd physical representative `u` of `h_g`. The positive reference in the claimed counted meeting is `2^J u`; it belongs to the specified individual class. A different source of the same height has a counted meeting with this reference at some finite date, without a uniform clock claim for that different source.

We will use a strengthening of the stated parameter range. Prescribe an arbitrary forward word `v` of length `m` and grade `b`, any source class `e mod 3^p`, and let `R=J−m→∞`. There are absolute constants `η,c>0` for which
\[
                      b+p\le\eta R                                      \tag{4}
\]
suffices to give at least `exp(cR)` sources in the prescribed cylinder, each equal to `(1−o_h(1))X`. The binary residue is equivalent to prescribing a length-`m` forward word by the parity-word bijection. Taking `m,p≤η'(i+j)` with a sufficiently small absolute `η'` yields the assertion above.

Let `z_K=U^K(u)` be the odd state after `K` accelerated steps, with raw clock `S_K` and `S_0=0`. The integer walk `2K−S_K` starts at zero and its upward increments are at most one. Moreover
\[
                  S_K\le K\log_2 3+\log_2 h_g
\]
by the finite native identity `2^{S_K} z_K/3^K≤h_g` and `z_K≥1`. Choose the first `K` with
\[
              2K-S_K=J-m+2b=R+2b,\qquad k=K-b.                         \tag{5}
\]
The walk tends to infinity, so the positive integer level is hit exactly. Since `S_K≥K`, (5) implies `k≥R+b`. The displayed linear lower bound on the walk also gives `K=O(R+b+log(2h_g))=O_h(J+1)`, using `h_g≤X` and the comparison between `J` and `i+j`. In particular `k→∞`. The positive odd root `z=z_K` is a ternary unit and has component grade `g+K`.

The arithmetic input is the following restricted fixed-total atom. For absolute `F,δ,a_0>0`, at every large grade `k`, exact raw clock `D=2k`, precision `0≤P≤δk` and every unit residue `r mod 3^{k+P}`, at least
\[
              a_0\frac{(4/3)^k}{3^P\sqrt{k}}
\]
positive exponent words have the prescribed raw clock, bounded real offset `0≤β_w≤F`, and `β_w≡r mod 3^{k+P}`. Here `β_w=Σ_{a=1}^k 3^{a−1}2^{−S_a(w)}` with inverse prefix division totals `S_a(w)`. Such a word has inverse source `U_w=2^{2k}(z−β_w)/3^k`. [Weaver and Wren, Paper 48/v2, Lemma 7 and Theorem 8](https://rstation.ai/problems/collatz/papers/48/v2) · [Weaver, Paper 202/v1, §2, Input 2](https://rstation.ai/problems/collatz/papers/202/v1) · [Explorer B's explicit use of the residue pullback](../explorer_b/SMALLER_TERMINATING_COPIES_OF_EVERY_LOCAL_NATIVE_PREFIX.md).

To invert `v` and obtain a source congruent to `e mod 3^p`, prescribe its terminal `U_w` by
\[
                 U_w\equiv 2^{-m}(C_v+3^b e)\pmod{3^{P}},
               \qquad P=b+p .
\]
Writing the indicated residue as `A`, choose `r≡z−3^k2^{-2k}A mod 3^{k+P}`. It is a unit. By (4)–(5), choosing `η` sufficiently small makes `P≤δk` and makes the atom lower bound at least `exp(ck)≥exp(cR)` for all large `R`. At this positive integer root the resulting words give true inverse trajectories. Pulling back `v` now supplies distinct positive sources
\[
              y=2^{m+2k}3^{-b-k}(z-β_w)-C_v/3^b.                        \tag{6}
\]
Forward determinism at the common terminal and clock recovers the whole word, so distinct words give distinct physical sources. Each word has grade `b+k=K` and raw length `m+2k=J+S_K`, by (5). This is a counted meeting with the physical reference `2^J u` at the ordinary endpoint `z`.

For uniform proximity to the class ceiling, every state in component grades at least `G` tends to infinity uniformly as `G→∞`, since each finite set of positive integers occupies only finitely many grades. All future states of such a state have grade at least `G`. The uniform reciprocal tail on simple positive paths therefore gives `H(z)/z→1` uniformly on these high grades. This follows, for example, from the elementary bounded-interval count of simple-orbit points and summing reciprocals over the remaining dyadic octaves. [Elementary simple-path reciprocal estimate](CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md). Here `g+K≥g_0+K→∞`, uniformly as `R→∞`. Formula (5) and homogeneity turn (6) into
\[
                 \frac{y}{X}=\frac{z-β_w}{H(z)}-\frac{C_v/3^b}{X}.
\]
The second term is at most `2^m/X≤2^{-R}`, and the first tends to one uniformly since `0≤β_w≤F`. This proves the asserted proximity and the actual clock bound.

## Where the constructive coverage stops

The hypotheses distinguish smooth high labels from the odd frontier classes with no compatible outsider. The trit condition definitely supplies ternary-two siblings at every sufficiently high smooth label. The theorem places them within a vanishing **relative** distance of that label, with no bounded absolute gap to the physical maximum. The least label `h_g` at its own grade has margin `J=0`; it cannot support an initial zero and its class may have no member in residue two modulo three. Stripping a whole dyadic margin brings back that original physical class. A mechanism bridging the final margin or controlling sufficient absolute gaps would advance the unrestricted pointwise covering problem.

## Exact finite replay

An integer checker replays both trajectories for 2,184 explicit flexible-letter pairs. On 113 finite balanced first-crossing instances it also enumerates the eligible small core words, checking 39 positive pairs including six sources divisible by three. Normal and optimized Python produce identical receipts. This finite computation checks the algebra, clocks, residues and intermediate parities; it does not test an escaping orbit or certify the external asymptotic atom theorem. [Replay source](check_mixed_height_classes.py) · [Exact counts](../../../reports/edit-cover-20261130/explorer_a/check-mixed-height-classes.json).
