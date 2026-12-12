# A uniform logarithmic error for simple signed paths

**Elementary written estimate.** Let D be any positive odd integer and
\[
 S_D(x)=\begin{cases}
    x/2 & x\text{ even},\\
    (3x+D)/2 & x\text{ odd}.
 \end{cases}
\]
This is the numerator map for rational Collatz with fixed denominator D. Negative integers are allowed. Every finite path \(x_0,\ldots,x_{N-1}\) with pairwise distinct states satisfies
\[
                \sum_{x_i\ne0}\frac{1}{|x_i|}\le 2004+200D.          \tag{1}
\]
In particular, if none of these states vanishes, on any subinterval the error in replacing the log change by the difference of the odd and binary clocks is bounded by a constant depending only on D, regardless of the duration of the path. The same estimate applies to one visit to each distinct point of a cycle. Counting repeated visits to a cycle requires a separate argument.

This is a signed version of the elementary distinct-image method. For bounds in arbitrary translated intervals and a stronger exponent in the positive case, see [Weaver, Paper 28, §§6–8](https://rstation.ai/problems/collatz/papers/28/v3). Here the objective is a small self-contained argument with an explicit constant that can be used for a signed remainder with arbitrary fixed D.

## Finite estimate

[Occupation.lean](Occupation.lean) uses the [signed maps](../pointwise/Pointwise63Window.lean). For \(k\ge0\) let \(Q_k(x)\) be the number of odd departures in k steps from x. An arbitrary list L with pairwise different residues modulo \(2^k\) satisfies
\[
                       \sum_{x\in L} 2^{Q_k(x)}\le 3^k.             \tag{2}
\]
For \(k=0\) the list has at most one element. Split by the first parity. Within each part the images have pairwise different residues modulo \(2^{k-1}\), since an odd multiplier cancels in the difference equation. Their contributions cost respectively one and two times the previous bound. This is theorem `Occupation.moment`.

Take a list of inputs with \(|x|<2\cdot2^k\) whose k-step images are pairwise distinct. The inputs are distinct modulo \(2^{k+2}\). For integers q and B with \(q,B\ge0\) and
\[
                2\cdot2^k 3^q+D3^k\le 2^k B                         \tag{3}
\]
we have
\[
                 \#L\le 2B+1+3^{k+2}/2^q.                           \tag{4}
\]
Indeed, for \(Q_k(x)\le q\) the affine equation and the carry bound give \(|S_D^k(x)|\le B\). There are at most \(2B+1\) such images. Each remaining input pays at least \(2^q\) in (2) with length \(k+2\). This proves (4). Theorem `Occupation.count` checks it after clearing denominators.

## Summation

For each \(k\ge0\), apply (4) to the dates with \(2^k\le|x_i|<2^{k+1}\) and \(i+k<N\). Their k-step images are distinct. The omitted final dates cost at most k additional points per shell. Set
\[
 q=\lfloor3k/5\rfloor,\qquad B=2\cdot3^q+D\lceil(3/2)^k\rceil .
\]
Then (3) holds. The number of visits to this shell is at most
\[
               k+4(1.94)^k+2D((1.5)^k+1)+1+18(1.98)^k .
\]
Here \(3^3<(194/100)^5\) and \(3^5<8(198/100)^5\), so both comparisons can be checked with integers. Weight this estimate by \(2^{-k}\) and sum. The bound is
\[
       2+\frac{4}{1-0.97}+2D(4+2)+2+\frac{18}{1-0.99}
            \le 2004+200D .
\]
This proves (1), including for arbitrarily long prefixes of a simple infinite path. Summation starting at \(k=K\) also gives a tail of size \(O_D(0.99^K)\).

## Log correction and the cycle exception

Suppose \(x_0,\ldots,x_t\) are nonzero with the departure states \(x_0,\ldots,x_{t-1}\) distinct. Then
\[
 \left|\log_2\frac{|x_t|}{|x_0|}-(\log_2 3)Q_t(x_0)+t\right|
 \le 2D\log_2(3D+1)+D(2004+200D).
\]
Even steps contribute no error. For \(|x|\ge D\), the absolute logarithm of \(|1+D/(3x)|\) is at most \(D/|x|\), by the derivative bound for \(\log_2\) on \([2/3,4/3]\). For \(0<|x|<D\) the nonzero numerator is integral, so the absolute logarithm is at most \(\log_2(3D+1)\). There are fewer than \(2D\) exceptional inputs. This argument needs no simplicity at the terminal state.

If a nonzero path repeats, split at the first repetition. Its initial part and one final partial lap incur at most twice the displayed bound. A full lap on positive states has strictly positive log correction. A full lap on negative states has strictly negative log correction, since every odd step staying negative has \(0<1+D/(3x)<1\). A cycle cannot contain both signs, because positive states stay positive. Thus the only obstruction to a uniform **lower** error bound on arbitrary nonzero signed paths is repeated traversal of a negative cycle. This includes the fixed state \(-D\).

## Verification boundary

The two finite counting inequalities and the signed affine calculations are checked in Lean. Summing the shell estimates and bounding real logarithms are written steps. The estimate concerns one simple trajectory and its distinct images. It is not a count of all possible surviving trajectories.
