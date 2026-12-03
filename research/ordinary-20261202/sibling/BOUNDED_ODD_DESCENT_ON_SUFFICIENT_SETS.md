# A bounded odd clock cannot prove numerical descent on any set containing a progression

**Proposed elementary obstruction, using Monks's published sufficiency theorem only to get one known-basin member of a progression.** Let \(T(2x)=x,\ T(2x+1)=3x+2\) on the positive integers. Let \(S\) be any set of positive integers containing a full infinite arithmetic progression. For every \(B\ge0\) there are arbitrarily large \(x\in S\) for which the following is impossible: find \(y\in S\), \(y<x\), and a common future reached from \(x,y\) with at most \(B\) odd departures from each source. The two raw clocks and all runs of halvings are unrestricted.

This rules out proving Collatz by strict numerical induction on a sufficient arithmetic progression, or on a larger set containing one, with one fixed odd-step bound for each comparison. The statement permits source-dependent choices of both arms. It gives no bound on the eventual merger clocks for a fixed pair and leaves unbounded-budget or other-rank inductions open.

## Two reference values on physical comparison paths

Choose increasing positive integers \(N_l\) tending to \(-1\) modulo every power of two and to \(1\) modulo every power of three. Consider any affine rational expression \(F(N_l)>0\) connected to \(N_l\) by the **same finite diagram of ordinary steps** for infinitely many \(l\). A diagram here is an undirected path of steps with each direction and branch prescribed. Its endpoints have a common forward site with fixed clocks on this infinite subsequence. This follows by successively following each common forward site past the next one; a finite chain of fixed-clock mergers composes to a fixed-clock merger. Equivalently, if the first merger is \(T^a u=T^b v\) and the next is \(T^c v=T^d w\), advance them to the later date \(\max(b,c)\) on \(v\). There are finitely many branch words at the resulting fixed clocks, so pass to an infinite subsequence with a fixed common-future word if necessary.

Then
\[
                        F(-1)\le-1,\qquad F(1)\ge1.
\]
In particular the slope of \(F\) is at least one. Moreover \(F(-1)\) is a rational of odd denominator whose signed shortcut trajectory reaches \(-1\), with parity interpreted modulo two.

To prove this, write the common site as \(T^j N_l=T^tF(N_l)\). For large \(l\) the native \(j\) steps are all odd, giving \((3/2)^j(N_l+1)-1\). Follow the \(t\) prescribed inverse instructions \(E(v)=2v\) and \(O(v)=(2v-1)/3\). Their affine formula, composed with the native ascent, agrees with \(F\) on infinitely many distinct inputs, hence is identical to it. Both inverse instructions send the real interval \((-\infty,-1]\) into itself. They give the signed claim, and their outputs have the indicated forward parity in the rationals of odd denominator.

For the positive reference, apply the first \(r=\min(j,t)\) inverse instructions at the same time to the signed value \(-1\). This track consists of integers: the physical target initially agrees with \(-1\bmod3^j\), and an odd inverse can consume only one ternary digit. If \(e\) reverse doublings occur and the signed endpoint is \(-d\), then \(1\le d\le2^e\), since a legal odd inverse never increases the magnitude of a negative integer. The affine value at input \(1\) after those \(r\) steps is
\[
                       2\cdot3^e(3/2)^{j-r}-d\ge1 .
\]
If \(r=t\) this is the required bound. Otherwise \(r=j\), so that value is a positive integer. The corresponding physical value differs by \(3^e(N_l-1)\). With \(l\) sufficiently large every remaining instruction is ternarily legal at the positive reference, and a legal \(O\) at a positive integer produces another positive integer. This proves the bound. The positive and negative reference calculation is the all-ascent inverse-budget method; the argument below uses it across arbitrarily long chains on an arbitrary set. [Earlier all-ascent theorem](https://github.com/GettysburgResearch/collatz/blob/486b0421f34f332645c46a723033eda480718d69/research/lean-global-resolvent-20261121/overview/INVERSE_ODD_BUDGET.md)

## Entering the set

Choose \(s\) in the contained progression with \(T^I s=1\). It exists because the [arithmetic progression sufficiency theorem, Theorem 1.1](https://monks.scranton.edu/content/pubs/SufficiencyRev4.pdf) applied to \(1\) supplies a member of the same ordinary component. Write \(M\) for the progression's common difference, \(M_{\rm odd}\) for its odd part, and \(P\) for the number of odd steps on this path. Append standard laps at \(1\) so that \(I\ge v_2(M)\). By CRT choose the preceding \(N_l\) with \(N_l-1\) divisible by \(M_{\rm odd}3^l\). For \(l\ge P\),
\[
                  X_l=s+2^I(N_l-1)/3^P\in S,\qquad T^I X_l=N_l .
\]
Indeed \(X_l\equiv s\bmod M\), and its first \(I\) binary decisions agree with those of \(s\). Large \(X_l\) are in the progression even if it omits a finite initial part. This is the only place the hypothesis on \(S\) is used.

## Why an arbitrarily long chain cannot provide universal descent

Suppose every sufficiently large \(x\in S\) has a smaller same-set comparison with the stated odd budget. Start with \(X_l=F_0(N_l)\). Inductively obtain affine \(F_k\) on nested infinite subsequences, joined to \(N_l\) by fixed diagrams. On the subsequence for \(F_k\) the positive values grow without bound because the slope is at least one. Their values approach \(F_k(-1)\) in the binary integers. The signed reference reaches \(-1\), whose every step is odd. Thus there is a **finite raw time** by which the signed reference has made \(B+1\) odd departures. The same finite binary prefix holds at \(F_k(N_l)\) for all sufficiently large \(l\). If the smaller comparison meets this source at raw time \(i\) using at most \(B\) odds, \(i\) is therefore bounded on the subsequence.

The other arm's raw clock \(j\) is bounded as well. If its source is \(y<x=F_k(N_l)\), the common value obeys
\[
                   2^{-i}x\le T^i x=T^j y\le 2^{2B-j}y .
\]
Each odd step multiplies a positive integer by at most two. Hence \(j\le i+2B\). Only finitely many pairs of words remain, and one occurs for infinitely many \(l\). It gives the next fixed affine \(F_{k+1}\) by inverting that word from the common site. The finite bound on raw time can depend on the stage and word. No uniform raw bound is presumed.

Each link has slope \(2^a3^b\) for integers \(a,b\), with \(|b|\le B\) by the two odd budgets. Strict numerical descent along infinitely many increasing \(N_l\) implies that this slope is at most one. Among such slopes strictly less than one there is a largest value \(\rho_B<1\): for each of the finitely many \(b\), choose the largest admissible \(a\). Every slope of the composite \(F_k\) is at least one. Starting with the fixed finite slope of \(F_0\), only finitely many links can therefore have slope less than one. All subsequent links have slope one. Each such link is a translation by a fixed **negative integer**, since both of its physical endpoints are integers and strictly ordered. Consequently \(F_{k+1}(1)\le F_k(1)-1\) at every remaining step. This contradicts \(F_k(1)\ge1\). The proof uses ordinary positive witnesses throughout and never extracts one positive input realizing an infinite prescribed diagram.
