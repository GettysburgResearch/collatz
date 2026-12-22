# Which adaptive oracle computations fit the fixed list?

**PROPOSED corollary of [GLOBAL](../GLOBAL.md) and [BRANCH](../BRANCH.md).** Let $F$ and $G$ be the two ordinary binary-length problems of [COMPILER](COMPILER.md). Specify an oracle machine model to avoid ambiguity about what the query tape can remember.

Consider a deterministic polynomial-time machine with logarithmic work space, a read-only data tape, and a **single write-only query tape cleared immediately after each call**. Answers are individual bits, provided only when the query is complete. The machine may use both $F$ and $G$. Fix a convention for malformed queries, for instance answer zero. Advice on a read-only tape is allowed for the nonuniform version. Time and query lengths have fixed polynomial bounds.

Every such computation admits the following reductions to just one of $F,G$, chosen in advance.

* With advice, there is a deterministic logarithmic-space many-one reduction with polynomial advice. In particular the deterministic logarithmic-space oracle class with polynomial advice is unchanged whether the oracle menu is $F$, $G$, or both.
* For a uniform machine there is a logarithmic-work-space reduction with the reusable random string of GLOBAL, correct simultaneously for all inputs of the given length with probability $1-n^{-c}$ for any fixed $c$.
* If the list of potential query strings described below has nonuniform $\mathrm{TC}^0$ bit generation, the fixed-constants many-one reduction itself is in nonuniform $\mathrm{TC}^0$.

## Proof

Consider a configuration just after a query clears the tape, or the initial configuration. Include the date, answer state, all head positions and work tape. There are polynomially many such descriptions for each input length. The variable contents of the read-only input and advice are fixed while that instance runs and are not part of the index.

Starting from each such description in turn, simulate the ordinary deterministic machine on the supplied input until its next oracle call, halt or time cap. No oracle response is received in this segment. The entire next query, its type and its length therefore depend only on the input, advice and the start index. A logspace transducer can output them by scanning all potential start descriptions, padding the words to a common polynomial size. Use a dummy for a missing or malformed query and preserve the required answer convention. Unreachable configurations do not need to be identified.

This provides a polynomial list of potential queries before any answers are known. An ordinary deterministic logspace postprocessor simulates the actual machine, remembering the index of the last empty-tape start. At each request it reads the corresponding prelisted answer, updates the start description and continues. A query of variable binary length is handled by supplying its positive launch padded on the high side with zeros, together with its original length, and selecting the correct date or range of dates in the postprocessor. The entire list has deterministic logspace bit access. Apply GLOBAL and compose with this preprocessing by rescanning. Alternatively, for fixed length and fixed advice choose one successful random string as further polynomial advice. This proves the assertions. The converse oracle-class inclusions use one call to evaluate the output of the many-one reduction.

The list can depend on the raw input. What matters is that no answer is used in the **generation** of the list. This reasoning does not include separate persistent query buffers that can retain a partially written long query across arbitrary intervening calls. It also does not turn unrestricted logspace preprocessing into $\mathrm{TC}^0$ preprocessing or give deterministic uniform many-one reductions.
