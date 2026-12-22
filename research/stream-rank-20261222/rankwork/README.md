# Analytic rank and the Collatz hit bit

**Research proposal. Collatz remains open.** The elementary estimates and the source-qualified analytic conclusions are separated below. The starting point is [the four-factor proposal](../Collatz-Analytic-Rank.md).

| File | Main point |
|---|---|
| [BIAS](BIAS.md) | A translation identity removes the need for any partition-rank theorem. |
| [SPARSE](SPARSE.md) | Elementary cancellation for prescribed binary digits. The proof also covers the original unrestricted interval factors. |
| [ROOTS](ROOTS.md) | The proposed record-cone counts in PR 231 imply both ordinary inputs, density and first-hit timing. A finite list of odd checkpoints cannot certify a positive-mass low-rank selector. |
| [LATE](LATE.md) | The late-time error follows from the cell and joining arguments plus the ordinary clock. A one-sided sufficient criterion needs no clock input. |
| [CENTRAL](CENTRAL.md) | Weighted central-limit law and a conditional approximate rank lower bound even under universal convergence. |
| [STRIDES](STRIDES.md) | A separate application bounds the number of prime strides with a biased progression, allowing arbitrary separate translations. |

The unresolved step in this approach is to construct a selector that covers a fixed positive fraction of tuples with vanishing false positives. A special case selects a triple precisely when **all** completions in the last coordinate reach 1 by a specified deadline. This has partition rank at most one since the last coordinate is absent. Its success on a positive fraction along an unbounded sequence would suffice. The one-sided direction permits any finite deadline. No asymptotic lower bound for the fraction is supplied.

## Finite checks

Run the following in this directory with Python 3.11 or later. Both commands were run and gave [checks.txt](checks.txt).

~~~sh
python3 checks.py
python3 -O checks.py
~~~

[checks.py](checks.py) tests the translation formula on seven four-axis tables of side two, the stopped record rule for starts through 16,384, the mixed-difference formula on 729 pairs of triples, and fraction spacing in 1,500 small prime-stride examples. These are finite implementation controls. In particular they do not test any upstream asymptotic assumption.

The sampling example uses $Y_i=2^n$, $X=2^{4n}$, free interior positions divisible by seven, and the additional top and bottom $\lfloor n/12\rfloor$ interior digits on axis zero. All other interior digits are filled with the indicated bit. Both end digits are 1. The central and late deadlines are $\lfloor\ln X/\nu\rfloor$ and $\lceil8\ln X\rceil$. A clean fibre is a triple whose **every** last-axis completion met the late deadline.

| $n$ | Fill | Tuples | Central hits | Late hits | Clean fibres / all fibres |
|---:|---:|---:|---:|---:|---:|
| 14 | 0 | 64 | 32 | 53 | 22 / 32 |
| 14 | 1 | 64 | 36 | 45 | 16 / 32 |
| 21 | 0 | 1,024 | 552 | 860 | 121 / 256 |
| 21 | 1 | 1,024 | 376 | 739 | 70 / 256 |
| 26 | 0 | 65,536 | 33,543 | 52,996 | 1,654 / 8,192 |
| 26 | 1 | 65,536 | 29,596 | 49,917 | 1,032 / 8,192 |

A missed deadline says nothing about eventual failure. The number of completions per fibre grows with the scale. These small examples do not establish persistence of clean fibres. Even the statement that the overall missed fraction tends to zero would by itself be too weak to guarantee a positive proportion of entirely clean fibres, since one miss in every fibre has vanishing total fraction.
