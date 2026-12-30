# Affine independence and the binary endpoint count

**Explore · PROPOSED.** All conclusions refer to the shortcut
$T(2u)=u$, $T(2u+1)=3u+2$. Collatz is open.

* [Parity](Parity.md) gives a short pole argument and an explicit
  finite window of dates on which no real linear filter of distinct
  parity inputs $3^a n+b$ vanishes identically. Only finite binary
  tables enter this result.
* [Labels](Labels.md) uses the resulting strict positivity of a
  martingale distance form. Assuming the ordinary comparison law
  with positive variance from PR 251, it classifies real linear
  relations on the affine sections of a component label. The
  classification is **SOURCE-QUALIFIED**. Its binary rank at any
  depth is the number of distinct ordinary endpoint pairs.
* [Width](Width.md) computes the exponential rate of that endpoint
  count, including at prescribed odd weights, independently of
  the ordinary label comparison. The full rate in base two is
  approximately 0.96538444 per binary input bit. This loss in
  exponent is therefore consistent with the comparison under
  hypothetical failure of Collatz.

Run `python -B check_parity.py` in this directory for the finite
checks in [parity_replay.txt](parity_replay.txt). They include a
full-rank minor modulo 1009 on each of four input lists, coefficient
checks through date 10 for the Fourier identity, one four-input
martingale and distance test through date 10, and direct endpoint
enumeration through depth 16 checked against the independent formal
translation recursion. They do not test the ordinary asymptotic law
or the entropy limit.
