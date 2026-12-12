# Almost quadratic growth in windows of powers of three

The first two Lean files here prove the following theorem.

For a nonnegative integer \(n\), write \(b_j(n)\) for binary
digit \(j\) starting at \(j=0\), with \(b_{-1}=0\) and zeros
past the leading bit. Define
\[
  C_K(n)=\sum_{0\le j<K}[b_{j-1}(n)\ne b_j(n)],\qquad
  C(n)=\sum_{j\ge0}[b_{j-1}(n)\ne b_j(n)].
\]
For every real \(\eta>0\) there exists \(c_\eta>0\) such that
for **all** positive integers \(m,K\) and all odd positive \(d\),
\[
 \boxed{\sum_{0\le t<m}C_K(3^t d)
    \ \ge\ c_\eta m\min(m,K)^{1-\eta}.}                         \tag{1}
\]
In particular, for every \(b\ge0\),
\[
 2\sum_{t<m}s_2(3^{t+b})\ \ge\
 \sum_{t<m} C(3^{t+b})\ \ge\ c_\eta m^{2-\eta},
\]
where \(s_2\) counts ones. The Lean corollary records both lower
bounds, and the first inequality follows from the pointwise
lemma on changes and ones. For a count of internal transitions
omitting both end changes one subtracts \(2m\), harmless in the
asymptotic bound for \(0<\eta<1\).

This is an alternative proof of the first two bounds in
[DENSE.md](../DENSE.md). Its vertical runs come from a centered
distance to a dyadic lattice. It handles all columns, including
the two lowest, without assuming a separate boundary estimate.
The run method and a lower bound of order \(m^{3/2}\) for total
changes of the initial powers are due to
[Jessica Liu, §§4–9](https://aixiv.online/pdf/2612.03224v3).

For consecutive positive odd Collatz states let
\(L(n)=1+\lfloor\log_2 n\rfloor\).
A third Lean file proves the stronger finite inequality
\[
 \boxed{\sum_{t<N}\min(L(X_t),N-t)^{1-\eta}
          \ \le\ D_\eta \sum_{t<N} C(X_t)}                         \tag{7}
\]
for every \(N\), as well as the high-interval and complete-period
estimates in [DENSE.md](../DENSE.md). See [ORBIT.md](ORBIT.md)
for these statements and the proof.

## Formal statements

[PowerArray.lean](PowerArray.lean) defines the binary statistic
using Lean's ordinary natural-number testBit. It proves the
finite array estimates and then derives the lower bound from
one integer statement named Budget.

[PowerArithmetic.lean](PowerArithmetic.lean) proves that integer
statement using the formalized Subspace Theorem, and discharges
the hypothesis. [PowerOrbit.lean](PowerOrbit.lean) uses the same result and
[RunTransfer.lean](../RunTransfer.lean) for the trajectory
estimates. The main declarations have the following names.

| Declaration | Result |
|---|---|
| PowerChanges.dense | (1) with all quantifiers shown above |
| PowerChanges.powers | Lower bounds for total changes and twice the number of ones |
| PowerChanges.change_ones | \(C(n)\le2s_2(n)\) |
| PowerChanges.Small.budget | Uniform integer estimate (4) below |
| PowerChanges.orbit | (7) and its two corollaries |

The existence of a constant is qualitative. Neither the theorem
nor the code gives an effective \(c_\eta\). This result is about
binary digit changes. It gives no proof of Collatz convergence.

## Replaying the proofs

The arithmetic file uses
[Ralf Stephan's Subspace-Theorems](https://github.com/rwst/Subspace-Theorems/tree/30cdebcd87e4d990b3f08e1b3828b3bda7883c06)
at the commit pinned below, including its Lake manifest. This
requires Lean 4.35.0-rc3 and Mathlib at commit
5e0c4e5239cb0a2d86d68a884bf52cfd963fce22. Use a separate
checkout of that project for these files. From this
directory, with Git, elan, and Python 3 installed, run

    here="$PWD"
    work="$(mktemp -d)"
    git clone https://github.com/rwst/Subspace-Theorems.git "$work/st"
    cd "$work/st"
    git checkout --detach 30cdebcd87e4d990b3f08e1b3828b3bda7883c06
    lake exe cache get
    lake build DiophantineApproximation.SubspaceTheorem DiophantineApproximation.RationalPlaces DiophantineApproximation.SAdicHeight
    lake env python3 "$here/replay.py"

If the dependencies are already built, run the last command
from that checkout with the absolute path to
[replay.py](replay.py). The script uses a fresh directory,
compiles with warnings treated as errors, and checks nine
printed axiom lists against the set consisting of propext,
Classical.choice and Quot.sound. These are also the only
axioms reported by the three final theorems in the local replay.

## Proof of the powers result

### 1. Vertical runs

Fix \(d\) as in (1). For \(q,t,j\ge0\), write \(L(q,t,j)\) if
there is an integer \(k\) with
\[
       4|3^td-k2^{j+1}|\,3^q < 2^{j+1}.                          \tag{2}
\]
Oddness implies \(L(q,t,j)\Rightarrow q<j+1\). Also
\[
       L(q+1,t,j)\iff L(0,t,j)\ \land\ L(q,t+1,j).
\]
Indeed the two asserted centers on the right must have
coefficients \(k,3k\). After tripling the earlier center, they
are multiples of \(2^{j+1}\) with distance strictly less than
\((3/4+1/4)2^{j+1}\). The converse follows by tripling.
Thus (2) describes a run of at least \(q+1\) successive rows
satisfying \(L(0,\cdot,j)\).

Consider initial cells \(0\le t<m,\ 0\le j<K\). Write \(S(q)\)
for their number failing \(L(q,t,j)\), and \(B(q)\) for the
number satisfying it where the run starts, meaning \(t=0\) or
\(L(0,t-1,j)\) fails. Conditions at future rows still use (2)
even if those rows lie outside the rectangle. Set \(E=S(0)\).
Then
\[
 \begin{split}
 S(K)&=mK,\quad m\le E\le2\sum_{t<m}C_K(3^td),\\
 B(0)&\le E+K,\qquad S(Y)\le S(X)+YB(X).                        \tag{3}
 \end{split}
\]
For \(j\ge2\) equal bits at \(j-1,j\) place the residue below
the first quarter or in the last quarter of its modulus.
Oddness excludes equality at the quarter boundaries. Column
zero always changes and always fails (2), so one extra
possible failure at \(j=1\) costs at most a factor of two.
The start of each run can be charged to its preceding failure
or to the initial row. The extra cells counted by \(S(Y)\)
and absent from \(S(X)\) can only be in the last \(Y\) places
of a run of length at least \(X+1\), proving (3).

### 2. An integer estimate

Fix \(A\ge1\). For all sufficiently large \(J\), put \(H=AJ\).
Suppose \(0\le h\le H\) and there are at most \(8A\) distinct
nonzero integers \(Z_i\), all congruent modulo \(3^h\).
Suppose natural numbers \(b_i\le 8H\) and \(w_i\) satisfy
\[
       2^{b_i}\mid Z_i,\qquad
       |Z_i|\,2^{J+w_i}\le 2^{b_i}3^h .
\]
Then, uniformly in all this data,
\[
                        \sum_i w_i\le 2h.                         \tag{4}
\]

In dimension one the assertion follows from
\(|Z_i|\ge2^{b_i}\). Fix a dimension \(r\) from 2 to \(8A\).
Use the rational Subspace Theorem with coordinate forms at
infinity and 2, and forms \(Z_1,Z_i-Z_1\ (i>1)\) at 3. Each
system is independent. With \(|p|_p=1/p\), the product of all
local absolute values is at most
\[
 (3^h)^r\,2^{-rJ-\sum_i w_i}\,3^{-h(r-1)}
          \le 3^h 2^{-J-\sum_i w_i}.
\]
If (4) fails, the latter is at most \(2^{-J}\). Since
\(\|Z\|_\infty\le2^{(10A+1)J}\), this is at most
\(\|Z\|_\infty^{-1/(10A+1)}\). The Subspace Theorem puts
all these vectors in a fixed finite union of proper rational
subspaces. The unnormalized integer form used here follows
from [Evertse and Ferretti, §1.1](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
In Lean, the projective height is at most each of
\(\|Z\|_\infty\) and
\(\|Z\|_\infty\|Z\|_2\|Z\|_3\), since the remaining factors
are at most one. The latter product to the power \(r\) is
exactly the denominator in the formal theorem's normalized
product.

For \(i\ne j\) with \(b_i\le b_j\),
\[
  2^J|Z_i|\le2^{b_i}3^h\le |Z_i-Z_j|\le |Z_i|+|Z_j|.
\]
The middle inequality follows by simultaneous divisibility.
In any fixed nonzero linear relation, choose \(j\) with
largest \(b_j\) among the terms with nonzero coefficient.
For large \(J\) the term at \(j\) dominates the sum of the
others in absolute value. This excludes a defining relation
of each proper subspace. There are finitely many dimensions,
so the lower threshold for \(J\) is uniform.

### 3. The rows before a long run

Suppose a run of length at least \(16H+1\) starts at
\((t,j)\), where \(t\ge H\). In (2) its coefficient \(k\)
is prime to 3, since otherwise the previous row would
satisfy \(L(0,t-1,j)\). Also \(j\ge16H\). Put
\(B=j-8H\). For \(1\le h\le H\), set \(x=3^{t-h}d\).
We claim that at least \(4H\) columns of \([B,j)\) fail
\(L(J,t-h,i)\).

Group the columns satisfying this condition by their
center \(z=\ell_i2^{i+1}\) in (2). Two such columns at
distance at most \(J\) have the same center. Indeed, both
centers are multiples of the smaller modulus and each lies
within one quarter of it from \(x\), by \(2^J\le3^J\).
Partitioning the band into \(8A\) pieces of length \(J\)
shows that there are at most \(8A\) groups.

In one group let \(r,i\) be its minimum and maximum
columns, and \(w\) its size. Set
\[
  b=i-B,\quad v=z/2^{B+1},\quad
  Z=k2^{8H}-3^h v.
\]
These integers are distinct across groups, congruent modulo
\(3^h\), nonzero by \(3\nmid k\), and divisible by \(2^b\)
in the respective groups. By (2) at the group's minimum
and at the later run start,
\[
 4|x-z|\,2^J<2^{r+1},\qquad
 4|3^h x-k2^{j+1}|\,2^J<2^{r+1}.
\]
The second bound uses \(j-r+J\le16H\).
Subtract the errors, multiplying the first by \(3^h\).
The resulting difference is \(2^{B+1} Z\), and
\(w+r\le i+1\) gives
\[
                       |Z|\,2^{J+w}\le2^b3^h.
\]
By (4) the number of columns satisfying the condition is
at most \(2h\le2H\), sufficient for the claim.

### 4. Summation

Each start considered in §3 accounts for at least
\(4H^2\) incidences with cells counted by \(S(J)\).
Each such cell is used at most \(8H\) times. There are at most
\(8H\) possible start columns, and two starts in the same
column are more than \(16H\) rows apart. Starts before
time \(H\) number at most \(K\). Thus
\[
 H B(16H)\le2S(J)+HK,\qquad
 S(32H)\le S(16H)+64S(J)+32HK,                                   \tag{5}
\]
where the last step uses (3).

Take \(R=2^\eta>1\) and \(A=2^a\) with
\(2^{a+4}\ge128,\ (R-1)R^{a+4}\ge64\).
For a constant \(C\) depending on \(\eta\) only, induction gives
\[
                  S(2^n)\le CE R^n+4\cdot2^n K.                  \tag{6}
\]
For bounded \(n\) use \(S(Y)\le E+Y(E+K)\) from (3).
For the step to \(n+1\), take \(J=2^{n-a-4}\) so that
\(2^n=16H\), once \(J\) reaches the threshold of (4).
Inserting (6) at both smaller scales into (5), the coefficient
of \(CE\) is at most \(R^n+64R^{n-a-4}\le R^{n+1}\).
The coefficient of \(2^nK\) is at most
\(4+256/2^{a+4}+2\le8\).

Finally set \(N=\min(m,K)\). For \(N\ge16\) apply (6) in
the narrower rectangle of width \(D\), the greatest power
of two at most \(N/16\). Then \(D>N/32\),
\(S(D)=mD\) and \(4D^2\le mD/4\). The initial failure count
for this rectangle is at most \(E\) for the original width.
It follows that \(mN\ll_\eta E N^\eta\), which gives (1)
by (3). For \(N<16\) the units bit suffices. The corollary
for powers follows by taking \(d=3^b,\ K=m\) and observing
that each one contributes to at most two changes.
