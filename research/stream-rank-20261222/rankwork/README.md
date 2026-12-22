# Analytic rank and the Collatz hit bit

**Research proposal. Collatz remains open.** The elementary estimates and the source-qualified analytic conclusions are separated below. The starting point is [the four-factor proposal](../Collatz-Analytic-Rank.md).

| File | Main point |
|---|---|
| [DYADIC](DYADIC.md) | **No unproved Collatz inputs.** A full suffix of ordinary product parity bits stays nearly uniform after low-information communication. One exact subtable has exponential binary rank. |
| [BIAS](BIAS.md) | A translation identity removes the need for any partition-rank theorem. |
| [SPARSE](SPARSE.md) | Elementary cancellation for prescribed binary digits. The proof also covers the original unrestricted interval factors. |
| [ROOTS](ROOTS.md) | The proposed record-cone counts in PR 231 imply both ordinary inputs, density and first-hit timing. A finite list of odd checkpoints cannot certify a positive-mass low-rank selector. |
| [LATE](LATE.md) | The late-time error follows from the cell and joining arguments plus the ordinary clock. A one-sided sufficient criterion needs no clock input. |
| [CENTRAL](CENTRAL.md) | Weighted central-limit law and a conditional approximate rank lower bound even under universal convergence. |
| [INFORMATION](INFORMATION.md) | A protocol that beats the better constant predictor needs order $\log X$ bits of external information in a specified distributed model. |
| [STRIDES](STRIDES.md) | Individual prime strides and a stronger adaptive test with a separate choice of mask and translation for each sparse multiplier. |

The unresolved step in the convergence approach is to construct a selector that covers a fixed positive fraction of tuples with vanishing false positives. In the adaptive version of [STRIDES](STRIDES.md) even an $X^{-o(1)}$ fraction of multiplier tuples suffices. A special case of the original rank test selects a triple precisely when **all** completions in the last coordinate reach 1 by a specified deadline. This has partition rank at most one since the last coordinate is absent. Its success on a positive fraction along an unbounded sequence would suffice. The one-sided direction permits any finite deadline. No asymptotic lower bound for the fraction is supplied.

## Finite parity checks

[dyadic.py](dyadic.py) checks 159,754 prefix cases in 253 choices of cut parameters, exhausts 87,376 small ordinary products, and checks the exact subgroup rank by binary Gaussian elimination through $N=12$. The ranks for $N=3,\ldots,12$ are $2,3,5,9,17,33,65,129,257,513$.

For five pairs $(N,t)$ it also computes, numerically,
$\max_{\chi\ne1}\sum_y |\mathbb E_x\chi(x)[Y(x)=y]|$ using Fourier transforms on the cyclic factors of the odd-unit group. This tests the worst bounded complex function of the retained parity block. These are floating-point checks of small instances only. Both commands gave [dyadic.txt](dyadic.txt).

~~~sh
python3 -B dyadic.py
python3 -BO dyadic.py
~~~

## Other finite checks

Run the following in this directory with Python 3.11 or later. Both commands were run and gave [checks.txt](checks.txt).

~~~sh
python3 -B checks.py
python3 -BO checks.py
~~~

[checks.py](checks.py) tests the translation formula on seven four-axis tables of side two, the stopped record rule for starts through 16,384, the mixed-difference formula on 729 pairs of triples, fraction spacing in 1,500 small prime-stride examples, the transition count on 104,608 pairs of digit masks and frequencies, and a two-player example of the likelihood cap. These are finite implementation controls. In particular they do not test any upstream asymptotic assumption.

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

## Choosing the final factor after seeing the multiplier

Run `python3 -B adaptive.py` for [adaptive.txt](adaptive.txt). The optimized run with `python3 -BO adaptive.py` gave the same output. The same digit experiment now uses axes 1–3 for the multiplier and axis 0 as the completion. The deadline is $\lfloor \ln X/\nu+2\sigma\sqrt{\ln X}\rfloor$ with $\sigma$ as in [CENTRAL](CENTRAL.md). A clean multiplier means **every** completion hits 1 by that deadline. The fixed test uses fill 0 on axis 0 with translation zero. The adaptive test tries both fills on that axis and all 32 translations from 0 to 31, stopping at its first successful choice. Positions of all free bits are unchanged. Repeated multiplier values are counted with their exact tuple multiplicities.

| $n$ | Multiplier fill | Completions | Multipliers | Fixed clean | Adaptive clean |
|---:|---:|---:|---:|---:|---:|
| 14 | 0 | 8 | 8 | 5 | 8 |
| 14 | 1 | 8 | 8 | 5 | 8 |
| 21 | 0 | 16 | 64 | 44 | 64 |
| 21 | 1 | 16 | 64 | 16 | 64 |
| 26 | 0 | 128 | 512 | 6 | 175 |
| 26 | 1 | 128 | 512 | 0 | 72 |

The adaptive test succeeds on **all** multiplier tuples in four of the six rows. Yet under [CENTRAL](CENTRAL.md) and [STRIDES (2)](STRIDES.md) its clean fraction must ultimately be $O(X^{-\zeta})$ for some $\zeta>0$, even if Collatz holds. Indeed $p\Phi(2)\le\Phi(2)<1$, giving a fixed positive discrepancy for an entirely clean fibre. This provides a control against interpreting finite success as evidence for the needed asymptotic assertion. The same obstruction need not apply when the deadline exceeds the central window by a diverging number of standard deviations.
