# Conditional ternary rows: the positive-source distinction

**REFUTED unrestricted candidate; exact finite identities.** This records an attempted route to a global original-source estimate.

For a binary word \(w\) of length \(h\) and odd count \(q\), write
\[
 F_w(x)=(3^q x+B_w)/2^h,\qquad
 B_w=\sum_{i=0}^{q-1}3^{q-1-i}2^{j_i},\quad j_0<\cdots<j_{q-1}.
\]
The attempted bound was a polynomial-in-\(h\) multiple of \(\binom hq/3^q\) for the maximum number of words in one residue \(B_w\bmod3^q\), near \(q=h/2\). Such a bound might have controlled endpoint counts in a no-repeat orbit, where the complete product correction is bounded away from zero. The unrestricted bound is false.

## Exact obstruction

Fix \(k\le q\) final bits all equal to one. Then
\[
 B_{u1^k}=3^k B_u+2^{h-k}(3^k-2^k)\equiv-2^h\pmod{3^k}.
\]
The \(\binom{h-k}{q-k}\) prefixes occupy at most \(3^{q-k}\) complete rows, so one row has at least \(\binom{h-k}{q-k}/3^{q-k}\) words. Its ratio to the reference scale is at least
\[
 3^k\frac{(q)_k}{(h)_k}.
\]
For even \(h\), \(q=h/2\), and \(k=\lfloor h/10\rfloor\), every factor is at least \(6/5\). The ratio is at least \((6/5)^k\), exceeding every fixed polynomial eventually. Explorer A supplied this argument; the coordinator independently reconstructed it.

## What this does not decide

An endpoint \(y\) in these rows satisfies \(y\equiv-1\pmod{3^k}\). A **positive** endpoint below \(3^k-1\) cannot occur. Thus this does not refute a restricted estimate on the actual positive endpoint window.

If a word has an integer inverse \(n=(2^h y-B_w)/3^q\) at a positive integer endpoint \(y\), all intermediate states are integers with the specified parities. This follows by reversing the affine equation modulo two one step at a time. The genuine shortcut map preserves nonpositive integers, so \(n>0\). Since \(B_w\ge0\), also \(n\le2^h y/3^q\). Distinct words give distinct integer sources by parity coding. The complete row at this positive endpoint therefore has at most
\[
 \lfloor2^h y/3^q\rfloor
\]
words. Near the central grade this is proportional to \(y\sqrt h\) relative to \(\binom hq/3^q\), with the usual Gaussian adjustment off the exact center. It does not settle the growing-window estimate.

The raw maximum-row target is rejected. Control retaining the positive endpoint window, original source interval, and actual prefix is open.

## Exact finite control

[The C++ enumerator](conditional_residues.cpp) lists every word in the specified grade using the odd-position expansion and checks the total against the binomial coefficient. The [receipt](../../reports/astra-open-horizon-20261129/CONDITIONAL_RESIDUE_CENSUS.json) covers \(h=4,6,\ldots,32\), \(q=h/2\); the largest run enumerated 601,080,390 words. An independent replay used genuine shortcut trajectories of all sources modulo \(2^h\) for each even \(h\le16\); the histogram statistics match. The all-\(h\) obstruction above does not depend on this census.

