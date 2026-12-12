# The number of occupied residues and consecutive weights at one exact offset

**Proposed written theorem.** Use the notation of
[Residual](../symbolic/Symbolic63Residual.md). Put \(n=128j\),
\[
 I_j=[j2^{126j},2j2^{126j})\cap\mathbb Z,\qquad
 B_w=\sum_{i<n} w_i2^i3^{\sum_{k>i}w_k},\qquad
 D_w=(B_w-2^n)3^{-j}\bmod 2^{n+1}.
\]
Take **least nonnegative** residues. Draw d uniformly in \(I_j\).
Write \(M_j(d)\) for the multiplicity of d among the \(2^n\) words
and \(p_j=\Pr(M_j(d)>0)\). Then
\[
 \boxed{\quad
           p_j\ll \frac{\mathbb E M_j}{\sqrt j}+e^{-c j}
                       \ll \frac1{\sqrt j} .\quad}                \tag{1}
\]
Here and below an unmarked c is some positive constant.
In particular, the upper bound controls actual support even if
the limiting mean is extremely small.

Combining with [Residual, §§3–6](../symbolic/Symbolic63Residual.md)
gives the following alternatives.

* If all positive starts reach 1 then \(\sqrt j\,p_j\to0\).
* If even one fails then \(p_j\asymp j^{-1/2}\). In fact there
  is a **single interval \(J_j\)** of at least \(c\sqrt j\)
  consecutive integers, contained in \([64.1j,64.6j]\), such
  that for at least a fraction \(c/\sqrt j\) of d the following
  holds. There is an **exact integer** B and a common suffix of
  length \(112j\) for which every \(q\in J_j\) is realized by
  a word of q ones with this suffix, with \(B_w=B,\ D_w=d\).
  The exact B and the suffix can depend on d.

An equivalent target with **no multiplicity or union of slices**
is thus
\[
 \liminf_{j\to\infty}
 \frac{\sqrt j}{|I_j|}
 \max_{64.1j\le q\le64.6j}
       \#\{w:\ |w|_1=q,\ D_w\in I_j\}=0 .                         \tag{2}
\]
Indeed at each fixed q, distinct words give distinct residues by
[the binary valuation argument](../symbolic/Symbolic63Residual.lean).
The normalized maximum is bounded by (1). We cannot yet make its
lower limit zero. The number of ones here is separated by at least
\(j/10\) from the fair mean. A binomial tail bound alone does
not reach the exponentially small relative width of \(I_j\).

## 1. Lowering the weight and preserving the whole offset

Take \(L=16j\). The first L bits of a uniform word are the
chronological shortcut parities at a uniform x modulo \(2^L\).
This correspondence is bijective. Include 0 among the choices.
By the counted neighbor estimate of [Tubes](TUBES.md), except
for a fraction \(O(L^{-1/2})\) of x, both comparisons succeed:
\[
 \begin{array}{c|c}
     \text{starts} & \text{number of steps to test}\\ \hline
     2x,\ 2x+1 & L+1\\
     3x,\ 3x+2 & L .
 \end{array}
\]
Success means equal endpoint and equal odd count at the indicated
time. For the first comparison conditioning on even input costs
a factor two. For the second use the two adjacent comparisons
through \(3x+1\), and multiplication by three permutes binary
classes. The estimate concerns finite parity residues, so one
could also use larger positive representatives.

After one step the first pair is \(x,3x+2\), with odd counts
zero and one. Thus the L-step words from x and \(3x\) have equal
endpoints, and the first word has **one more** one. Calling
these words v and \(v'\), the affine equations give
\[
            3^{|v|_1}x+B_v
               =3^{|v'|_1}(3x)+B_{v'},\qquad B_v=B_{v'}.
\]
The common suffix w is arbitrary since
\(B_{v w}=3^{|w|_1} B_v+2^L B_w\).
[Runs.lean](Runs.lean) checks the two comparisons imply this
replacement for **any** suffix, including the one-bit count drop.

## 2. Conditioning on an exponentially rare event

Let E be \(D_w\in I_j\) for the full word, and A be failure
of one of the two comparisons on its first L bits. We need
independence up to an error small compared with \(|I_j|/2^n\).
For some \(\rho<1/4\),
\[
                  \Pr(A\cap E)=\Pr(A)\Pr(E)+O(\rho^j).            \tag{3}
\]
To check this, use the event
\[
        Z\equiv x\pmod{3^j},\quad
                 j(3/4)^j\le R-x<2j(3/4)^j
              \quad\text{for some odd }x>0
\]
of the stationary pair. Evaluating at the affine offset of the
full word divided by \(2^n\) is exactly E for large j as in
[Residual, (11)](../symbolic/Symbolic63Residual.md).
Evaluating on the last \(112j\) bits alone gives an event
independent of A. Both evaluations differ from the stationary
event with probability \(O(\rho^j)\). Indeed use a single coupling
with independent stationary input, and truncate to m outer bits,
for \(m=112j,128j\). The probability of fewer than j ones is
at most \(2^j(3/4)^m\). The real perturbation exceeds \(2^{-4j}\)
with probability at most
\[
                  2^{2j}\left(\frac{1+\sqrt3}{2\sqrt2}\right)^m
                             \mathbb E\sqrt R .
\]
Both bounds meet the stated margin. The two boundary strips
together cost \(O(2^{-4j})\) by summing the inverse-square
density bound. This proves (3).

For each d separate its words by the pair
\((B_w,\text{last }112j\text{ bits})\).
In each group split the possible counts q into maximal intervals
of consecutive integers. Write \(K_j(d)\) for the number of these
intervals across all groups. The minimum count in each such
interval must come from failure A, or the replacement in §1
would extend it. There is exactly one word there by fixed-count
injectivity. Counting failures in (3) gives
\[
    p_j\le\mathbb E K_j
       \le\frac{2^n}{|I_j|}\Pr(A\cap E)
       \ll\frac{\mathbb E M_j}{\sqrt j}+O((4\rho)^j).
\]
The mean is bounded by [Residual, (2)](../symbolic/Symbolic63Residual.md),
proving (1).

## 3. A common interval

With a counterexample, [Residual, §§5–6](../symbolic/Symbolic63Residual.md)
gives at least \(b\sqrt j\) distinct counts in one common window
of at most \(C\sqrt j\) counts for at least a fraction
\(b/\sqrt j\) of d, for positive b and C. The window is centered
at \(64j+s_j(y)/2\) for a fixed bad y, where
\(j/4-\log_2 y\le s_j(y)\le j\). Thus it lies in the stated
range for all large j.

Discard the d with \(K_j(d)>K\) for a sufficiently large constant
K. The preceding expectation and Markov leave at least
\(b/(2\sqrt j)\) of the whole interval. For each remaining d of
interest some one group and one consecutive interval therefore
cover at least \(b\sqrt j/K\) counts inside the window.
Partition that window into consecutive blocks of length
\(\lfloor b\sqrt j/(3K)\rfloor\) and a possible shorter end.
Every such long interval contains a full block. There are only
a bounded number of blocks, so one block works for a fraction
\(\gg 1/\sqrt j\) of d. This proves the claim and (2).

**Verification boundary.** The word replacement is kernel checked.
The counted-neighbor estimate, stationary truncation, distribution
of the counts on a counterexample and asymptotic conclusions use
written proofs and outside inputs. Only (1) and the existence of a
short consecutive block argument are new steps here relative to
the earlier residual test.
