# Exact optimal suffix sources and unbounded loss from a fixed-width commitment

**PROPOSED written theorem.** Use ordinary positive shortcut paths and ordinary unit-cost Levenshtein distance. Let \(L_b\) contain all words of paths ending at the fixed positive integer \(b\), including the empty word. Write \(D(w)=\operatorname{dist}(w,L_1)\). Let \(E_j(w)\) be the set of positive starts of comparison paths to 1 of cost at most \(j\); \(E_j=\varnothing\) for negative budgets. Every \(E_j\) is finite, since comparison length is at most \(|w|+j\). Put \(A(w)=E_{D(w)}(w)\). This set includes every co-optimal source, including multiples of three. Define
\[
 P_0(Y)=\{2v:v\in Y\},\qquad
 P_1(Y)=\{(2v-1)/3:v\in Y,\ v\equiv2\pmod3\}.
\]

## Exact update

Taking a suffix of an accepted word preserves acceptance. Cutting an alignment immediately after a prefix of native letters gives
\[
 D(uw)\ge D(w),\quad D(0w)=D(w),\quad A(0w)=P_0(A(w)).
\]
For \(d=D(w)\), an initial odd has the following two cases:
\[
\begin{array}{ll}
 P_1(A(w))\ne\varnothing:
 &D(1w)=d,\quad A(1w)=P_1(A(w)),\\[2mm]
 P_1(A(w))=\varnothing:
 &D(1w)=d+1,\quad
 A(1w)=A(w)\cup P_0(A(w))\cup P_1(E_{d+1}(w)).
\end{array}                                                           \tag{1}
\]
Indeed, an optimizer with unchanged cost must match the initial native bit without spending an edit, because the remaining suffix already costs at least \(d\). Conversely a lawful preimage gives this match. When cost increases, a deletion of the initial native one supplies the new upper bound. The possible first columns for an alignment of cost \(d+1\) are a deletion, a substitution by zero, or a matched one whose suffix costs at most \(d+1\). A leading comparison-only insertion would leave native word \(1w\) to align at cost at most \(d\), which is impossible in this case. This proves equality in (1). The same argument gives the even formula and includes the empty suffix.

As a consequence, \(D_{2^k x}(k+t)=D_x(t)\) exactly, and all first \(k\) prefixes of that seed are all-zero words. The scalar series of [the sublevel theorem](GLOBAL_EDIT_SUBLEVEL_COUNTS.md) therefore obeys \(\sum_{N\ge0}q^{D_{2^kx}(N)}= k+\sum_{N\ge0}q^{D_x(N)}\) in the extended nonnegative reals. Prepending an odd charges exactly one when every optimal suffix source lacks residue 2 modulo three.

One extra edit always admits both unit residue classes: \(E_{d+1}(w)\) contains a unit and its double. Take an optimal displayed comparator. If it contains an odd departure, write its initial bits as \(0^v1\) leading to the successor \(u=(3h+1)/2\) of the first odd \(h\). This \(u\) is a unit modulo three. Deleting that odd comparison letter, or substituting a zero for it, produces starts \(2^v u\) and \(2^{v+1}u\) with the original remaining suffix. Their costs are at most \(d+1\) by the triangle inequality. An all-zero comparison has starting power of two; it and its double qualify by prepending one zero. This bounded budget slack gives no uniform control of the trits of an optimal source.

## No fixed list of co-optimal boundary sources is sufficient

Fix any positive width \(B\). There is a finite suffix \(w\) with \(D(w)=1\) such that **every** selection \(Y\subset A(w)\) with \(1\le |Y|\le B\) admits arbitrarily long prefixes \(U_N\) for which
\[
 D(U_Nw)=1,\qquad
 \min_{y\in Y}\operatorname{dist}(U_N,L_y)\gg_B \log N-O_B(1).           \tag{2}
\]
Here \(U_N\) is an actual inverse word ending at one omitted standard-basin source. The entire native word \(U_Nw\) also has a positive standard-basin realization. These native realizations can change with \(N\). The claim concerns a rule that commits to its selected co-optimal sources at this boundary and later only prepends paths ending there. An exact algorithm retaining other boundary states or revisiting that decision is outside the assertion.

Take \(M=B+1,\ m=18M,\ w=10^m\). An exact path with this word would start at \((2^{m+1}-1)/3\), which is nonintegral since \(m\) is even. Deleting the first one works, so \(D(w)=1\). For
\[
                 i=5+18k,\qquad 0\le k<M,
\]
insert one one to form \(v_i=10^i10^{m-i}\), of length \(m+2\). Its two odd sources in chronological order are
\[
 z_i=(2^{m+2}-2^{i+1}-3)/9,\qquad
 u_i=(2^{m-i+1}-1)/3 .                                                  \tag{3}
\]
They satisfy \(3z_i+1=2^{i+1}u_i\) and \(3u_i+1=2^{m-i+1}\). Here \(m-i\equiv13\pmod{18}\), so \(u_i\) is a positive odd integer, prime to three. Since \(2^{18}\equiv1\pmod{27}\) and \(2^6\equiv10\pmod{27}\), the numerator for \(z_i\) is \(18\bmod27\). Thus the \(z_i\) are distinct positive odd integers congruent to 2 modulo 3. Each first hits 1 at exactly \(m+2\), since the final power of two \(2^{m-i}\) is larger than 2 and both odd sources exceed 1. In particular all \(z_i\) belong to \(A(w)\).

Each \(z_i\) is incomparable under forward reachability with **every other** member of \(A(w)\). No such member can reach \(z_i\), since its own first-hit clock is at most \(m+2\). To check the other direction, (1) with the all-zero suffix shows that the only possible even optimal sources are \(2^m,2^{m+1}\). The even states between the two native odds in (3) have odd part \(u_i>1\), and all subsequent powers of two are at most \(2^{m-i}\). The only odd descendants of \(z_i\) are \(u_i\) and 1. The first-hit clock of \(u_i\) is \(m-i+1\le m-4\) with one odd departure. A comparison path from \(u_i\) at one edit from \(w\) would have length at least \(m\), hence at least two later laps of \(1,2\) and at least three odd departures in total. One edit from \(w\) allows at most two. The same count excludes 1 since \(m\ge18\). This proves incomparability.

Choose any omitted \(z_i\). From a positive ternary unit \(z\), some \(1\le e\le4\) satisfies \(2^e z\in\{4,7\}\bmod9\). The first exponent giving residue 1 modulo three is 1 or 2; if its residue is 1 modulo nine, add two. The block of \(e-1\) reverse even steps followed by one reverse odd step reaches the positive odd unit \((2^ez-1)/3\). Using the least such \(e\) repeatedly gives an ordinary infinite inverse ray rooted at \(z_i\) with at most three consecutive reverse zeros. Let \(U_N\) be the forward word of its first \(N\) reverse steps. Prepend this very path to the comparison \(v_i\) and use suffix closure to obtain \(D(U_Nw)=1\).

Fix \(y\in Y\). Read any comparison to \(U_N\) backwards starting at \(y\), along an arbitrary cost-\(s\) alignment. Its two arms cannot meet at any vertex because a meeting would put \(z_i,y\) on the same forward path, contrary to incomparability. After \(j\) columns both states are at most \(2^j\max(y,z_i)\). On a subsequent matching run of length \(L\) and grade \(a\) the nonzero difference at this near, forward-terminal end is divisible by \(3^a\). Every four consecutive native letters contain an odd letter, so
\[
              L\le 4+4\log_3(2^j\max(y,z_i)).
\]
After the run and one edited column, total columns are at most \((1+4\log_3 2)j+C_{y,z_i}\). Iterating over at most \(s+1\) runs yields \(N\le C'_{y,z_i}(1+4\log_3 2)^{s+1}\). The finite set of possible pairs for the chosen \(B\) gives (2) uniformly in the selected list.

For the native realization statement, every finite binary word of length \(n\) and positive grade \(a\), with affine intercept numerator \(C\), admits a standard-basin realization. Its required end class \(2^{-n}C\bmod3^a\) is a unit since the last odd contributes a power of two modulo three. The powers of two exhaust the units modulo \(3^a\), as follows for example from \(v_3(4^r-1)=1+v_3(r)\). Choose a power of two in the required class and lift the word backwards. The odd divisions are integral successively by full divisibility, and every legal inverse step from a positive target remains positive. Every resulting source reaches 1. All-zero words use a power-of-two source directly.

The co-optimal recursion leaves an unresolved upper-bound question about the frequency of charged suffixes on one ordinary forward orbit. The family (2) shows why following one favorable residue or any fixed number of tied witnesses can discard the sole inexpensive continuation, even with globally optimal cost one.

**Exact replay.** [The independent checker](check_optimal_suffix.py) enumerates the complete optimal and one-extra-edit layers for all 255 binary words of lengths zero through seven by listing actual ordinary inverse paths. The empty comparison bounds the needed depths by \(2|w|+1\). It verifies 75 free and 52 charged odd updates, all corresponding even updates, and the two-unit one-extra-edit property. For \(m=18,36,\ldots,216\) it independently enumerates the complete radius-one ball and actually inverts each comparison word at 1. It verifies 78 private roots against 4,056 other-optimal-source pairs and constructs a 180-step ordinary extension at each private root. [Receipt](../../../reports/edit-cover-20261130/explorer_a/check-optimal-suffix.json)

**Native horizon of this obstruction.** In this explicit construction every positive realization of \(U_Nw\) has initial source at least \(2^N\) for all sufficiently large \(N\) at fixed \(M,i\). The standard path with prefix \(U_N\) and terminal \(z_i\) starts at some \(r_N\le 2^N z_i/3^{a_N}\), where \(a_N\ge\lfloor N/4\rfloor\). Thus \(r_N<2^N\) eventually. Every native realization of \(U_N\) is congruent to \(r_N\bmod2^N\). The value \(r_N\) itself reaches \(z_i\) there, whose next letters include the second odd of \(v_i\) before the end of \(w\); hence it does not realize \(U_Nw\). Every positive realization must be at least \(r_N+2^N\). This proves the increasing-source limitation quantitatively. The family supplies no fixed-seed, post-native-horizon obstruction to a source-dependent selector.
