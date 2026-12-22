# Ancestor tests, escape and exact degree

All statements are proposed for review. They concern positive shortcut Collatz. Neither convergence nor P-completeness is established.

* [Fixed lower integers](FIXED.md) gives two growing Boolean tests. For the ordinary moving least ancestor the existence of a fixed lower integer with positive limiting success probability is equivalent to escape. A second, two-coordinate test includes nontrivial cycles as well. A positive limiting probability is precisely the case requiring degree above the square-root scale for vanishing error over the binary field.
* [Escape](ESCAPE.md) proves summable error for a distinguished start using one ternary tape across **all** clocks. [Anchor](ANCHOR.md) keeps the real affine displacement, covers cycles and gives the quantitative estimate. [Prefix](PREFIX.md) returns from trit tests to ordinary binary samples, even with unlimited incoming time for short enough prescribed prefixes.
* [Signed](SIGNED.md) treats the opposite extreme of a long initial odd run. Negative integer trajectories feeding $-1$ describe the extra ancestors. The finite enclosure for the limiting loss probability is $(0.479,0.496)$.
* [Trits](TRITS.md) and [Residue](RESIDUE.md) give rank bounds and matching approximations. Anthropic note 207 supplies the every-frequency theorem for the stronger majority and adaptive query results. The rank bounds, degree dichotomies and escape arguments are independent of this theorem.
* [Cubes](CUBES.md) gives elementary descent, parity and tripling restrictions. [Blocks](BLOCK.md) improves the exact degree obstruction in characteristic two using a finite set of ordinary tripling mergers.

## Exact replays

Run with Python 3.11 or later and assertions enabled.

~~~sh
python3 -B check.py
python3 -B signed.py
python3 -B fixed.py
python3 -B certificate.py
~~~

The checks exercise finite statements and examples. The infinite-clock conclusions depend on the written bounds.
