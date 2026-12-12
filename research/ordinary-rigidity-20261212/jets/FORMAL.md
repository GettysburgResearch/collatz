# The discrete part of the exponential range estimate

For an individual modulus d, the Fourier argument has a centered frequency z and transitions

    4 · next = 3^l · current + d · w.

The signed integer w records the wrap. [Wrap.lean](Wrap.lean) defines a trace of these equations grouped into arbitrary blocks with recorded times, counts and wraps.

* `Wrap.cold` compresses an interval with all wraps zero into one equation involving the elapsed time and the sum of labels. Any placement of the labels in the interval is allowed.
* `Wrap.decode` proves that two centered starts with the same compressed trace coincide once four to the power of elapsed time reaches d. This is the uniqueness assertion in the entropy code of [Section 2](EXPONENTIAL.md).
* `Wrap.forward` and `Wrap.backward` prove the congruences forced at the two ends even for shorter records.

[Clock.lean](Clock.lean) uses the recorded continuation to restrict the time of the preceding run.

* `Wrap.binary_buffer` treats two starts of the form 3^a v and 3^b v, with 4 not dividing v. Recording t more steps with the same labels and wraps forces a and b to agree modulo 2^k whenever k+4 ≤ 2t. This loses one bit compared to Section 4, which does not affect its power saving.
* `Wrap.ternary_buffer` treats two terminal values 4^a v and 4^b v with 9 not dividing v. The same trace with total label sum Q forces a and b to agree modulo 3^k if k+2 ≤ Q. This is used backwards, with the shared remainder exponent absorbed into v.
* `ord_two` and `ord_three` prove the underlying lifting estimates via first-order integral expansions.

For replay with stock Lean 4.36.0, from this directory run

```sh
tmp=$(mktemp -d)
lean -DwarningAsError=true -o "$tmp/Wrap.olean" Wrap.lean
LEAN_PATH="$tmp" lean -DwarningAsError=true Clock.lean
```

The files prove finite arithmetic statements. The gap probabilities, stopping arguments, entropy and Fourier inversion in the [exponential estimate](EXPONENTIAL.md) are written arguments.
