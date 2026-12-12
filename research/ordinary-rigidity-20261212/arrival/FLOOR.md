# Prescribed first arrivals almost to the counting threshold

**Proposed written theorem.** The modulus of the starting integer may be almost as large as the interval of possible sources. The target is arbitrary, with no size bound. The statement uses [PAIR](../ramanujan/PAIR.md) in individual cells and three earlier inputs identified below. It gives lower bounds, without a comparison of the exact counts in different classes.

Use the shortcut map \(T(2v)=v,\ T(2v+1)=3v+2\), and let \(Q_s\) count odd departures among the first s steps. Fix
\[
 0<\eta<1/4,\qquad 0<\epsilon<1,\qquad C>0
\]
and a finite set of primes S including 2 and 3. Let \(n\to\infty\),
\[
    |s-2n|\le C\sqrt n,\qquad Y=2^s/3^n,\qquad
    a\text{ odd},\quad 1\le a\le Y^{1-\epsilon},
\]
where the factor of a supported outside S is \(Y^{o(1)}\). For every positive integer y coprime to three and **every** residue r modulo a there are
\[
                  \boxed{\quad\gg Y/(a\sqrt n)\quad}                  \tag{1}
\]
positive integers x with
\[
 \begin{split}
     x&\equiv r\bmod a,\qquad Y(y-\eta)<x<Yy,\\
     Q_s(x)&=n,\qquad T^s x=y,\qquad T^i x>y\quad(0\le i<s).
 \end{split}                                                         \tag{2}
\]
One may require x odd. More generally prescribe the first e parity bits with h ones, assuming
\[
                  a2^e\le Y^{1-\epsilon},\qquad
                       |e-2h|\le C\sqrt n.                          \tag{3}
\]
Then the count is \(\gg Y/(a2^e\sqrt n)\). All assertions are uniform in the sequential sense, with fixed parameters and the indicated little-oh restriction.

For \(a=3^d\) and e fixed the admissible range reaches every fixed ratio
\(d/n<2/\log_2 3-1\) with a margin. Above this ratio the number of classes exceeds the number of integers in the entire source interval. [PR229, LOCAL](https://github.com/GettysburgResearch/collatz/blob/de94a9c561bf97849b3d829653ceb452f476a406/research/pursuit-20261211/arithmetic/LOCAL.md) gives a stronger relative comparison in a smaller range. Here we give a uniform floor in the full open range. In reverse gap notation, uniformly over individual unit residues z modulo \(3^{n+d}\) this implies
\[
 3^{n+d}\Pr(S_n=s,\ 0<Z_n<\eta,\ Z_n\equiv z\bmod 3^{n+d})
                      \gg n^{-1/2}.                                \tag{4}
\]
The gaps are independent with masses \(2^{-g}\) for positive g, \(S_i\) is their partial sum and \(Z_n=\sum_{i=1}^n3^{i-1}2^{-S_i}\).

## 1. The problem with applying a qualitative comparison directly

The total variation error in PAIR tends to zero. At a single target and pair of clocks even the desired probability is on the smaller scale \(1/\sqrt n\). We use PAIR on an earlier date t in **every small cell of starting integers**. Each cell has probability bounded below of reaching a short list of candidate states and grades. Select only those cell indices b where every candidate has already merged after an additional short run. Which b have merged depends on their low binary digits. On each good binary residue, those b which then reach the requested target are counted by a small-modulus result. Thus the qualitative error is paid only in cells which work, multiplying the rare probability.

The inputs are as follows.

* [Wren, Paper 10/v3, §4](https://rstation.ai/problems/collatz/papers/10/v3), with the real cap explained in [LOCAL, §A real cap](https://github.com/GettysburgResearch/collatz/blob/de94a9c561bf97849b3d829653ceb452f476a406/research/pursuit-20261211/arithmetic/LOCAL.md#a-real-cap-in-the-joint-atom-construction). This gives (1)–(2) at \(a=1\) with odd sources. For clarity, the selected prefixes there followed by the remaining short tail have bounded real offset. A bounded initial reverse gap, chosen large in a specified progression because two generates the unit group modulo every power of three, sends the offset into \((0,\eta)\) and reaches any specified unit cylinder.
* We also use (1)–(2), with either parity allowed, for \(a=3^d\le Y^\xi\) with some fixed small \(\xi>0\). This follows directly from LOCAL. An alternative derivation uses [PR225, local progression laws (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md) with logarithmic exponent two on the interval of (2). Compare the two exact terminal labels with \(a=1\), using \(\xi\) sufficiently small. The floor is of order \(1/\sqrt n\) and the error is \(O(n^{-2})\). The strict first-arrival assertion follows from the cap, as below.
* [PR222, sparse-family estimate](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) gives simultaneous agreement for arms \(3^u b+c\) from a common Haar binary b, with initial grade u. In particular, for all \(0\le u\le D,\ 0\le c\le 3^u+1\), failure of agreement after H shortcut steps costs \(O((D+1)/\sqrt H)\). Indeed the grade spread, log of family size and log of residual weight in that estimate are all \(O(D+1)\).
* [PAIR](../ramanujan/PAIR.md) gives total variation \(o(1)\) between the terminal labels on each such progression of spacing a and those on a whole interval containing V consecutive complete periods. It applies at time \(t\ge (\log a)/\nu+\delta\log V\) for fixed \(\delta>0\), where \(\nu=\log 2-\tfrac12\log 3\), if a is at most a fixed power of V and its part outside S is \(V^{o(1)}\). Any positive translation is allowed. Incomplete periods at both ends cost \(O(1/V)\) by deletion.

We repeatedly use the exact affine identity \(T^t x=3^{Q_t(x)}2^{-t}x+Z\), with \(0\le Z\le(3/2)^{Q_t(x)}-1\). For any candidate with the two clocks and the interval of (2), the total Z is less than \(\eta\). This forces every earlier state to exceed y. To see this, inverting an even step doubles the current integer v and keeps the residual Z. Inverting an odd step takes it to \((2v-1)/3\) and Z to \((2Z-1)/3\). The inequality \((3y+1) Z<v\) persists in both cases and holds initially since \(\eta<1/4\). An odd inversion requires \(Z\ge1/2\), so \(2v>3y+1\). Every inverse step therefore gives a state strictly above y.

## 2. Positive mass in each individual cell

We first allow either initial parity. Put
\[
 t=\lfloor(1-\epsilon/2)s\rfloor,\quad k=\lfloor t/2\rfloor,\quad
 W=2^t/3^k,\qquad R=Y/W.
\]
Thus \(\log W=(1-\epsilon/2)\log Y+O(\sqrt n)\), \(W/a\ge Y^{\epsilon/2+o(1)}\), and \(R=Y^{\epsilon/2+o(1)}\). For every integer b consider the cell
\[
                   W b\le x<W(b+1).
\]
Use only full cells strictly inside the source interval in (2). These b run through the integers in \((R(y-\eta),Ry-1)\), up to endpoint conventions.

Fix a small constant \(d_0>0\) and \(D=\lfloor d_0\sqrt n\rfloor\). On a positive fraction of the prescribed r-class in **each** cell we have
\[
       (Q_t(x),T^t x)=(k+u,3^u b+c),\qquad
                0\le u\le D,\quad 0\le c\le 3^u+1.                 \tag{5}
\]
For the unrestricted cell, take \(D/2\le u\le D\). For each of the \(\gg 3^u\) unit integers v in
\[
           3^u(b+1/3)<v<3^u(b+2/3)
\]
apply the first input with target v, clocks \(t,k+u\), and cap \(1/8\). This gives \(\gg W/(3^u\sqrt n)\) starts contained in the cell. The clocks are central with a fixed constant. They are disjoint as either u or v varies. Summing yields \(\gg_{d_0}W\) inputs in the cell satisfying (5).

Apply PAIR at t on this same cell. We have \(\log V=\log(W/a)+o(1)\gg n\) and \(\nu t=\log W+O(1)\), so the timing condition holds with a fixed margin. All restrictions on a hold relative to V. Thus the proportion on the row satisfying (5) is bounded below by a positive constant. This use of PAIR involves only a test of constant probability, even though it is uniform in b.

## 3. Counting cells where every listed continuation works

Choose \(H=\lfloor c_0 n\rfloor\), with fixed \(c_0>0\) small enough depending on \(\epsilon,\xi\). Then choose \(d_0\) sufficiently small depending on \(c_0\). For every residue \(b_0\bmod 2^H\) the H-step parity strings of all arms in (5) are fixed. Whether their endpoints and effective grades agree is fixed as well. Indeed each endpoint is affine in \((b-b_0)/2^H\) with slope \(3^{u+Q_H(3^u b_0+c)}\), so at equal effective grades the slopes agree. By the third input, and the ordinary fair parity law for the representative arm \(u=c=0\), at least half of the residues have simultaneous agreement and
\[
                           |q-H/2|\le 3\sqrt H,\qquad q=Q_H(b_0).
\]
Use the natural extension of T to zero to test the residue zero.

For each such residue write
\[
       T^H b=3^q2^{-H} b+Z_0,\qquad
       s'=s-t-H,\quad n'=n-k-q,\quad
       Y'=2^{s'}/3^{n'}=R\,3^q2^{-H}.
\]
Here \(n'\asymp n\), \(|s'-2n'|\ll\sqrt n\), and \(Z_0\) is constant on this residue. The choices can be made so
\[
                3^q\le(Y')^\xi,\qquad
                  (3/2)^H=o(Y'),\qquad 2^H=o(R)
\]
uniformly, since \(\log R\gg_\epsilon n\) and H has arbitrarily small fixed linear rate. The representative endpoint runs through one class modulo \(3^q\) with no skips as b runs through that binary residue over the integers.

By the small-modulus input at the new clocks there are
\[
                    \gg Y'/(3^q\sqrt n)= R/(2^H\sqrt n)
\]
representative endpoints w in that class lying in \((Y'(y-\eta/2),Y'y)\) and reaching y in \(s'\) steps with \(n'\) odd departures. Every such w comes from an eligible cell. Indeed \(b=(w-Z_0)2^H/3^q>R(y-\eta)\) since \(Z_0\le(3/2)^H=o(Y')\). Also \(q\ge1\) implies \(Z_0\ge 2^{-H}\), but a stronger bound is not needed. The inequality \(w<Y'y\) and nonnegativity give \(b<Ry\), and at most two b per residue need be deleted at the upper edge. The displayed lower bound grows exponentially by taking \(c_0\) sufficiently small. Thus rounding does not change its order.

Summing over the good binary residues gives \(\gg R/\sqrt n\) different b. On each such cell **all** arms of (5) attain the required pair at time s, by agreement with the representative with grade k at time t. Section 2 supplies \(\gg W/a\) actual starts in each. This proves (1), including strict arrival by the cap argument.

## 4. Initial words and ternary lifts

Fix the word in (3). Its binary cylinder and the prescribed odd residue determine one class modulo \(2^e a\). After the prefix the state is
\[
             w=3^h2^{-e}x+Z',\qquad 0\le Z'\le(3/2)^h.
\]
The image class has step \(3^h a\). Use the result just proved with remaining clocks \(s-e,n-h\), cap \(\eta/2\), and scale \(Y''=Y3^h/2^e\). Since \(e\le\log_2 Y\) and \(|e-2h|\le C\sqrt n\), the remaining counts are comparable with n, and their clocks are central. Also \(Y^\epsilon\le Y''\le Y\exp(O(\sqrt n))\), and \(Y''/(3^ha)=Y/(2^ea)\ge Y^\epsilon\), so the modulus has the required power margin. Finally
\[
              (3/2)^h/Y''=2^{e-h}/Y\le Y^{-\epsilon}.
\]
Each resulting w therefore lifts to a positive x in (2) with the indicated prefix. The count is (1) divided by \(2^e\). This also allows the one-letter word consisting of an odd departure.

For (4), choose y equal to z modulo \(3^n\), and choose r solving \(3^n r\equiv 2^s(y-z)\bmod 3^{n+d}\). For odd sources in (2), the n odd departures yield the n positive gaps read in reverse order, including the trailing even steps in the first reversed gap. The offset is \(Z_n=y-3^n x/2^s\). Distinct sources give distinct lists and each list has probability \(2^{-s}\). Thus (1) with odd starts gives (4).

This leaves open the single forward orbit question. In particular, the source interval is a factor \(Y\) up the real scale and the new predecessors in it do not furnish a smaller member of the component of y.

## Uniform power margin and finite formalization

For fixed parameters one can allow the factor outside S to be at most
\(Y^\kappa\) for **some** fixed \(\kappa>0\), at the cost of an
unspecified onset and constant. Indeed otherwise for each j there
would be a violation with \(n\ge j\), factor at most \(Y^{1/j}\), and
count below \(Y/(j a2^e\sqrt n)\). These violations would form an
admissible sequence for (1)–(3). The argument gives no numerical
\(\kappa\).

[Cells.lean](Cells.lean) uses the actual deterministic shortcut
iteration of [Window.lean](../ramanujan/Window.lean). It checks
the extension of arm agreement to a binary class, the implication
from the real cap to first arrival, and the multiplication of the
number of successful cells by the minimum number of admissible
starts per cell. The cell conditions in the last theorem are
hypotheses supplied by the written argument. The limiting and
probabilistic estimates are outside Lean.
