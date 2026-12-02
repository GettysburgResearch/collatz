# A least smooth core closes the bounded branch and forces a crossing in three runs in the valuation-one case

Write \(\operatorname{core}(x)=x/(2^{v_2(x)}3^{v_3(x)})\) for positive integers \(x\). Suppose some positive Collatz orbit misses 1. Choose the least core \(u\) of any integer whose orbit misses 1. Choose the least \(h\ge0\) with \(n=3^h u\) missing 1. Every positive integer with core less than \(u\) reaches 1, including all its multiples by arbitrary powers of two and three.

In this selection \(u\) reaches 1 and \(h\ge1\). If \(h=1\), then the entire bounded-cycle alternative of [PR205](https://github.com/GettysburgResearch/collatz/blob/32d722c5d5597846da5dad842c8ea15742abc176/research/astra-fixed-target-closure-20261124/ordinary/README.md) is impossible at **every height**. Moreover an actual odd-run entry exceeds \(2n=6u\) within at most **three** maximal odd runs from the starting site specified there. Its very next run exits through at least two even inputs. This gives a fixed run count, a subsequent physical exit, and an explicit good state \(2y+1\) attached to the crossing entry \(y\). The orbit can still grow after that exit. For \(h\ge2\) the full PR205 smaller-multiple premise at \(n\) need not hold.

Independently of \(h\), every bad odd \(z<2u-1\) has its first new entry \(y>6u\) after just one maximal odd run and one halving. The crossing entry has a nonsingleton exit. This assertion applies to **every** such \(z\) and does not require its orbit to be recurrent.

## The smaller witness from two singleton exits

Call a positive integer good if it reaches 1 and bad otherwise. For an odd \(z>1\) write \(z+1=2^m a\) with \(a\) odd. If \(3^m a\equiv1\bmod4\), the physical trajectories of \(z\) and \((z-1)/2\) meet. If \(3^m a\equiv3\bmod4\), the trajectories of \(z\) and \(2z+1\) meet, and the next odd-run entry is \(y=(3^m a-1)/2\equiv1\bmod6\). This latter exit is called singleton because exactly one even input follows the last odd input. These are the positive run identities of PR205 and apply at any height.

To see \(u\) is good, assume it bad. If \(u=1\) this is impossible. If \(u\equiv2\bmod3\), the positive odd integer \((2u-1)/3<u\) maps by one shortcut to \(u\). If \(u\equiv1\bmod3\), one of \((u-1)/2\) and \(2u+1\) is bad by the two alternatives. Both are multiples of three, and have core less than \(u\), since \((2u+1)/3<u\). For the choice \(u=1\) this uses only that 1 is good. Thus the chosen bad exponent is positive, and \(3^j u\) is good for each \(j<h\).

Now let \(z\) be bad with a singleton exit. If \(a<u\), then \(2y+1=3^m a\) is good by the core hypothesis. Consequently \(y\) has the other type of exit, and \((y-1)/2\) is bad. Since \(y\equiv1\bmod6\), this last integer is a positive multiple of three. Its core is at least \(u\), so \((y-1)/2\ge3u\), hence \(y>6u\). This is a pointwise implication with no upper cutoff on \(y\). If \(z<2u-1\), then \((z-1)/2<u\) is good, forcing the first singleton exit, and \(a\le(z+1)/2<u\), proving the assertion for all such \(z\).

## Following the actual valuation-one launch

Suppose \(n=3u\) is bad. Then \(u>1\), since 3 reaches 1. All integers up to \(u\) and all positive multiples of three below \(3u\) are good, exactly the PR205 premises. On the recentered branch, \(s=(3u-1)/2\) is odd and bad. Since \(s<2u-1\), the preceding one-run conclusion applies. In particular a bounded cycle with minimum \(s\) cannot occur. The crossing run has length at least six: if \(m\le5\), then \(2y+1=(3/2)^m(s+1)\le(243/32)(3u+1)/2<12u+1\) for \(u>5\). All \(u\le5\) with \(3u\) bad are excluded directly by the verified interval.

On the direct branch \(n\) has a singleton first exit. If its length \(m\ge2\), then \(a\le(3u+1)/4<u\), so it crosses immediately and the next exit is nonsingleton. If \(m=1\), the new bad entry is \(z=(9u+1)/4<6u\). Every bad run entry at most \(6u\) has a singleton exit because its half-neighbor \((z-1)/2\) is a smaller multiple of three. A run of length at least two from this \(z\) has \(a\le(9u+5)/16<u\) and therefore crosses. A further run of length one gives the bad entry \((27u+7)/16<2u-1\) for \(u>5\). Its next run crosses by the general one-run argument. On the recentered branch the physical merger of \(s\) and \(n\) after the first exit is the one in PR205, so the original orbit of \(n\) also exceeds \(2n\).

For comparison, if the *original*, numerically least bad multiple belongs to PR205's bounded branch, it equals \(3q\) with odd cycle minimum \(s=(3q-1)/2\). Two successive singleton exits beginning at \(s\) give a distinct bad multiple \(3^m a\) whose core is at most \(a=(s+1)/2^m\le(3q+1)/4<q\). This is an explicit smaller core in that same component. Numerical leastness alone need not force that multiple to be good. The all-height exclusion above is for the least-core selection with \(h=1\); the valuation \(h\ge2\) and the physical high crossing are separate obligations.

## Kernel-checked physical runs

[The Lean proof](LeastCoreCrossing.lean) uses the actual integer shortcut and its iterates from the pinned PR205 precursor module. It proves that the decomposition of an odd input defines a physical maximal odd run, that its successor is the stated iterate, and that the two possible exits give the claimed ordinary component comparisons. From the smooth floor it proves the one-run theorem for every small bad input and the three-run direct and one-run recentered launch conclusions. The reduction from a least core to these launch premises is the mathematical argument above.

The following reproduces the verification with the standard library of Lean 4.36.0 from a complete clone. The printed axiom lists contain only propositional extensionality, classical choice, and quotient soundness.

```sh
repo_root=$(git rev-parse --show-toplevel)
proof_dir=$(mktemp -d)
git show 26f070c38ad9edd21ed7dac6efaab6554550c2a3:research/astra-minimum-source-20261124/renewal/UpperRepresentative.lean > "$proof_dir/UpperRepresentative.lean"
(cd "$proof_dir" && lean -o UpperRepresentative.olean UpperRepresentative.lean &&
 LEAN_PATH="$proof_dir" lean "$repo_root/research/ordinary-20261202/coordinator/LeastCoreCrossing.lean")
```
