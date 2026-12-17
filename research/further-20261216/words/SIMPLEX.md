# A finite dictionary bound from EffectiveSubspace

**Proposed written theorem.** Assume the rational special case ES below of the published [EffectiveSubspace statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/EffectiveSubspace.lean). [Sutherland's verification](https://math.mit.edu/~drew/alpoge-anon-claude/index.html) reports independent checks of the published statement. This note uses the precise mathematical assertion. It does not verify the imported project or formalize the deduction.

Use the shortcut map and binary logarithms. Write \(p_N(n)\) for the number of distinct length-\(n\) factors among the first \(N\) departure parities. Given an integer \(C\ge1\), set
\[
 K=4096(C+1),\quad k=32K,\quad
 n_0=2^{2^{2^{20k}}},\qquad P=K\lfloor n/3\rfloor.
\]
For every \(n\ge n_0\) the following assertions hold.

1. If \(x_0\le 2^n\) and \(x_j\ge 2^{n/5}\) for \(0\le j<P\), then \(p_P(n)>Cn\). In particular an initial value \(2^{n-1}\le x_0\le 2^n\) with \(p_P(n)\le Cn\) drops below \(2^{n/5}\) during the prefix. There is no simplicity assumption here.
2. Put \(N=4(C+1)(P+2n)\). If \(x_0\le 2^{\lfloor n/4\rfloor}\) and the first \(N\) states are distinct, then \(p_N(n)>Cn\).
3. For each ordinary positive escape the complexity of its entire parity sequence satisfies \(p(n)\gg n\log\log\log n\), with an absolute implied constant. The same lower bound holds in a prefix of length \(O(n(\log\log\log n)^2)\) once \(n\) also exceeds four times the binary log of the initial state plus four. After its last crossing above \(2^{n/4}\), a window of length \(O(n\log\log\log n)\) beginning there already suffices.

The target itself is limited. A parity word with many distinct factors passes the test. Its odd frequency could still be high.

**Precedents.** Weaver's [Paper 173](https://rstation.ai/problems/collatz/papers/173/v1) gives qualitative superlinear complexity for aperiodic rational trajectories. This proof uses the finite dictionary and prefix alternative of [PR 229](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/complexity/PREFIX.md), the ordering by real size of [PR 237](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/GREEDY.md), the simplex and recursive descent in [PR 241, SCALES](https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/sc/SCALES.md), and the idea of repeatedly imposing bounded equations in the effective sparse-powers argument of PR 232, section/EFFECTIVE.md. SCALES obtains the same iterated-log lower rate on a set of logarithmic density one. Here a bound on the last exceptional scale gives the rate at every sufficiently large length. The simplex has singly exponential size in the number of instructions. A finite gap among pair heights separates its monomials. No priority claim is intended.

## 1. The arithmetic input

Put \(S=\{\infty,2,3\}\) with \(|p|_p=p^{-1}\). Write \(h(x)\) for the binary log of the projective height of a rational vector, \(h(a)=h(1,a)\) for a scalar, and \(H_L=\max_L h(1,L)\) for the rows of a list of linear forms. The height of a nonzero vector is the log of the maximum absolute coordinate after scaling to primitive integers.

**ES.** In dimension \(r\ge2\), take a list of \(s\) rational forms and choose \(r\) independent forms from it at each place of S. Let \(u\ge1\) be integral and put
\[
 B(r,s,u)=2^{(16(r+s+1))^{3r+70}\,2^7u^6(\lfloor\log(2u)\rfloor+1)^7}.
\]
For a nonzero rational vector \(x\), if
\[
 \prod_{v\in S}\prod_{i=1}^r
 \frac{|L_{vi}(x)|_v}{\|x\|_v}\le 2^{-(r+1/u)h(x)},\qquad
 h(x)> B(r,s,u)(6+H_L),
\]
there is a nonzero integer vector \(y\) with
\[
 y\cdot x=0,\qquad \log\|y\|_\infty\le 4^r(r+1)^2(2+H_L).
\]
Indeed specialize to the rationals, the finite places over 2 and 3, and the theorem parameter \(u-1\). The field discriminant is 1. Conversion from natural logs to binary permits the constants 6 and 2. If \(x\) is integral outside S then \(\prod_{v\in S}\|x\|_v\ge 2^{h(x)}\), so the unnormalized product bound \(2^{-h(x)/u}\) suffices.

## 2. A finite arithmetic lemma

Use any integer \(k\ge100\), and let
\[
 R=2^{10k},\quad E=2^{R^{20R}},\qquad n\ge 2^{2^{2^{20k}}}=2^{2^{R^2}}.
\]
Take at most \(k\) terms in the identity
\[
 Z=z+\sum_{i=1}^{l} U_i b_{s_i}\ne0,\quad l\le k,
\]
where \(z\) is a positive integer, the \(U_i\) are positive S-units, and the \(b_s\) are nonzero rational numbers integral outside S. Use one label per dictionary entry, discarding unused labels. Suppose all these individual inputs have scalar height \(\le 2kn\) and
\[
 |U_i b_{s_i}|\le z\,2^{-n/16}.
\]
Write \(c(b)=\sum_{v\in S}\log |b|_v\ge0\). We claim
\[
 \boxed{\quad v_2(Z)\le 2\Big(\log z+\sum_s c(b_s)\Big)+n/128.\quad} \tag{1}
\]
Only the labels are charged, independently of their multiplicities.

We record large margins for the estimates below. One has
\[
 n\ge E^{100R},\qquad
 B(r,s,R^3)\le E\quad(2\le r\le R,\ s\le 2R),
 \qquad 2^{40R^2}<E.
\]
For the first inequality take two logs and use \(\log(100R)+20R\log R<R^2\). For the second, \(16(3R+1)\le R^2\), \(3R+70\le4R\), and the remaining factors in the exponent have product at most \(R^{30}\).

### 2.1. Choosing a small set of shifts

Let \(\mathcal P_j\) consist of products of at most \(j\) of the \(U_i\), with repetition allowed and including 1. By commutativity
\[
 |\mathcal P_{16k}|\le {17k\choose k}\le (17e)^k<2^{6k}.
\]
Each member has scalar height at most \(32k^2 n\). Among the \(R^2\) disjoint intervals
\[
 (E^{6j},E^{6(j+1)}]\qquad (0\le j<R^2)
\]
one contains no pair height \(h(M/M')\) for members of \(\mathcal P_{16k}\). In fact the number of ordered pairs is less than \(2^{12k}<R^2\). Use the left endpoint \(D\) of that gap. In all size estimates below we use \(E^{10}D<\sqrt n\). This follows directly by taking two logs of \(E^{6R^2+10}\), which gives \(\log(6R^2+10)+20R\log R<R^2-1\).

Declare two products equivalent if their ratio has height at most \(D\). Subadditivity of height and the empty gap give transitivity. Choose one representative per class, of shortest product length, with 1 representing its class. Write \(A_j\) for the representatives of the classes meeting \(\mathcal P_j\). Some \(0\le j<16k\) has \(|A_{j+1}|\le2|A_j|\), since otherwise the final set would have more than \(2^{16k}\) elements. Put \(A=A_j\), \(B=A_{j+1}\). Thus
\[
 \begin{split}
 &1\in A\subseteq B,\qquad |B|\le2|A|,\\
 &M\in A\quad\Longrightarrow\quad
 MU_i=d_{M,i}M'\quad(M'\in B,\ h(d_{M,i})\le D),\\
 &M\ne M'\in B\quad\Longrightarrow\quad h(M/M')>E^6D .
 \end{split} \tag{2}
\]
No congruence property for multiplication of whole equivalence classes is needed. We multiply only the chosen representatives.

### 2.2. No small relation and no large real cancellation

For any subset of B and any nonzero coefficient row of integers with log maximum at most \(E D\), we have
\[
       \left|\sum_M a_M M\right|
                  \ge 2^{-n/64}\max_{a_M\ne0} M .                 \tag{3}
\]

First no zero relation with integer coefficients of log maximum \(\le E^2 D\) can hold. Remove zero terms. A relation with two terms contradicts the pair height gap. Given one with \(d\ge3\) terms of log coefficient bound \(L\), eliminate its last coordinate and use the first \(d-1\) monomials as the ES vector. Use as the form list all \(d\) coordinates on that hyperplane, so \(H_L\le L\). At each place omit a largest coordinate of the full vector. These are frames because every coefficient in the relation is nonzero. Each coordinate is an S-unit, so the unnormalized product is \(2^{-h(\mathrm{full})}\). It suffices for ES with \(u=R^3\), since projection cannot increase projective height. The reduced vector height exceeds \(E^6D\) by the gap. ES therefore shortens the relation, with a new log coefficient bound at most \(4^R(R+1)^2(2+L)\). In fewer than R steps all these bounds stay below \(E^3 D\), as each multiplies \(1+L\) by at most \(2^{5R}\). Thus every size condition \(h>B(6+H_L)\) used above holds, and eventually the two-term contradiction is reached. One-term relations are impossible.

For (3) the one-term case is immediate. Otherwise retain the nonzero support and use coordinate forms everywhere, except at infinity where one largest coordinate is replaced by the proposed combination. The form has height at most \(E D\), and its corresponding coefficient is nonzero. Failure of (3) would give unnormalized product below \(2^{-n/64}\). The vector height is at most \(R\cdot 32k^2 n<R^3 n/128\) by the scalar height bounds. It exceeds \(E^6 D\). ES supplies a zero relation of log coefficient bound at most \(E^2 D\), already excluded.

### 2.3. The basis at every iteration

Take the following list of coordinates of an actual rational vector \(Y\).
\[
                 Mz,\quad Mb_s\qquad(M\in B,\ \text{all labels }s).
\]
There are at most \((k+1)2^{6k}<R\) coordinates. Denote the corresponding coordinate functionals by their displayed names. They will be restricted to a rational linear subspace \(V\) containing \(Y\), initially the whole coordinate space. At each step we have independent integral equations defining \(V\) with log coefficient bound \(L\), initially zero.

Assign weight \(\log(Mz)-n/32\) to an initial-state coordinate and \(\log|Mb_s|\) to any other coordinate. Greedily choose a basis of \(V^*\) from the coordinate functionals in order of increasing weight. Ties can be broken arbitrarily. Expressing an omitted coordinate in this basis uses determinants of order less than R in the defining equations. All such expressions have a common nonzero integer denominator with numerator and denominator log bounds \(R^2(1+L)\). Indeed the coefficient submatrix on omitted coordinates is invertible, and the same determinant serves for every row. An omitted coordinate uses only earlier basis coordinates by the greedy rule.

For every \(M\in A\), the row
\[
                Mz+\sum_i d_{M,i}M' b_{s_i}                       \tag{4}
\]
takes value \(MZ\) on Y. Here each \(M'\) is as in (2). The row in the selected basis, and each ordinary coordinate row, has affine height at most
\[
                       H=R^3(1+L+D).                             \tag{5}
\]
This follows by multiplying the preceding common denominator by the product of the at most k denominators of the ratios in (4), and adding at most \(k+1\) terms.

At every stage below \(H\le E D\). In fact adjoining one ES equation on selected coordinates requires only
\[
 L_{\mathrm{new}}\le L+4^R(R+1)^2(2+H).
\]
This multiplies \(1+L+D\) by at most \(2^{8R}\). There are fewer than R iterations, giving the asserted bound by \(2^{40R^2}<E\).

**Every initial-state coordinate is selected.** If \(Mz\) were skipped, clear the common denominator in its expression using earlier coordinates. The initial-state part, evaluated at Y, has magnitude at least \(2^{-n/64}Mz\) by (3), as its coefficient on \(Mz\) is nonzero. The remaining terms have magnitude in total at most
\(R\,2^{E D-n/32}Mz\), smaller than this lower bound. This is a contradiction.

The nonleading coordinates in (4) all have magnitude at most \(2^{D-n/16}Mz\). Thus each comes strictly earlier than \(Mz\). Consequently replacing **all** the selected \(Mz\) with \(M\in A\) by (4) simultaneously is a triangular basis change with diagonal one.

### 2.4. Decreasing rank

Suppose (1) fails. Let \(x\) be the vector of selected coordinates evaluated at Y, of dimension \(r=\dim V\). Its height satisfies
\[
              n/256<h(x)<R^3 n/128 .
\]
For the upper bound sum the scalar heights, at most \(R(32k^2+2k)n\). For the lower bound use the selected coordinate z and form (4) for \(M=1\). Their ratio has scalar height
\[
 h(Z/z)\ge v_2(Z)-v_2(z)>n/128.
\]
Evaluating (4) on a primitive integer vector proportional to x gives \(h(Z/z)\le h(x)+H+\log R\), proving the lower bound. Rank one is already impossible.

Use the original basis at infinity and three, and the changed basis at two, with at most \(2R\) forms. Before any change each coordinate of type \(Mb\) contributes \(c(b)\) to the binary log of the unnormalized local product, since M is an S-unit. These costs are nonnegative. The total log after replacement is at most
\[
 \begin{split}
 |B|\Big(c(z)+\sum_s c(b_s)\Big)
    -|A|\big(v_2(Z)-v_2(z)\big)
   &\le |A|\left(2\log z+2\sum_s c(b_s)-v_2(Z)\right)\\
   &<-n/128 .
 \end{split}
\]
Here \(c(z)=\log z-v_2(z)-v_3(z)\log3\). The product condition of ES with \(u=R^3\) follows by integrality outside S. Its size condition follows from (5), \(B(r,s,u)\le E\), and \(h(x)>n/256\). Hence there is a new nonzero equation in the selected coordinates. It is independent on the current subspace, so intersecting with its kernel lowers the dimension. All coefficient bounds used in §2.3 continue to hold. Iteration reaches the already impossible rank one and proves (1).

## 3. A finite dictionary for few factors

For completeness this is the combinatorial construction of [PR 229](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/complexity/Symbolic63Dictionary.md). Write \(m=\lfloor n/3\rfloor\), \(d=\lfloor m/16\rfloor\). If the \(P=Km\) bits have at most \(Cn\) distinct n-factors, then there are at most \(Cn+2\le5Cm\) distinct \(3m\)-factors by extension to the right. Set aside the first cell of m bits and the last two cells.

For each other cell \([a+m,a+2m)\) consider the \(3m\)-factors at \(a+u\), \(0\le u\le d\). Choose a maximal collection of such neighborhoods whose factors are all distinct, including within neighborhoods. There are at most \(80C\) chosen neighborhoods. Store \([b+m+d,b+2m-d)\) for every chosen b.

If two factors in one neighborhood agree, the difference \(r\le d\) of their starts is a period of the central cell. Let s be the greatest multiple of r at most d. Then \(m/32<s\le d\), because \(s>d/2\) and s is integral. Store the prefix of length s and that of length \(m\bmod s\), omitting an empty prefix. They reproduce the cell with at most 32 copies.

Otherwise maximality supplies a match between \(a+u\) and \(b+v\) for a chosen neighborhood b. Its stored central substring equals the part of the current cell from offset \(d+u-v\) to offset \(m-d+u-v\). Store both remaining edges, whose total length is \(2d\). Together with the first and last cells stored literally, the dictionary has total length at most \(3m+80Cm+2d(K-3)<P/4\) and writes the word with at most \(32K=k\) copies of whole entries.

## 4. Application to shortcut trajectories

For each dictionary entry of length l and odd count q its affine formula is \(2^l y=3^q x+F\), with \(0\le F\le3^l-2^l\) by induction on the word, appending an odd bit by \(F\mapsto 3F+2^l\) and an even bit by leaving F unchanged. Use \(b_s=F/3^q\), omitting zero corrections. If the copy starts at date j, put \(U_i=2^j3^{-Q_j}\), where \(Q_j\) counts odd departures before date j. Then
\[
 z=x_0,\qquad Z=2^P3^{-Q_P}x_P=z+\sum_i U_i b_{s_i}.
\]
All individual input heights are at most \(2kn\), and
\[
 \sum_s c(b_s)\le \log(3) P/4.
\]
Moreover
\[
 \frac{Z}{z}=\prod_{j<P,\ x_j\text{ odd}}\left(1+\frac{1}{3x_j}\right)
 \le \exp(P2^{-n/5}/3).
\]
Here \(P\le kn\), and the displayed threshold on n gives \(\exp(P2^{-n/5}/3)-1<2^{-n/16}\). Nonnegativity bounds each term \(U_i b_{s_i}\) by \(Z-z\). Formula (1) now gives
\[
              P\le v_2(Z)\le 2n+\tfrac12\log(3)P+n/128<P,
\]
since \(P\ge K n/4\). This proves the first assertion.

For assertion 2 divide the first N states into \(4(C+1)\) intervals of length \(P+2n\). If one interval has no state at most \(2^{\lfloor n/4\rfloor}\) among its first \(P+1\) dates, start just after the latest previous low state. The next P states all exceed this floor and the first is at most twice the floor. Assertion 1 applies. Otherwise in each interval start at one low date in its first \(P+1\) dates and take \(\lfloor n/2\rfloor\) consecutive starts from there. Every selected state is less than \(2^n\), and the corresponding n-factors fit inside the interval. Equal n-factors force congruence modulo \(2^n\) by the affine identity and oddness of its slope numerator. Simplicity therefore gives more than \(Cn\) distinct factors.

Finally let \(C=\lfloor (\log\log\log n)/(40\cdot32\cdot4096)\rfloor\). When \(C\ge1\) one has \(20k\le\log\log\log n\). This proves assertion 3 by assertion 2, or by applying assertion 1 after the last low state of an escape.
