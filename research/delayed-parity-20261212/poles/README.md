# Transferring bounds between two descriptions of a parity word

**PROPOSED written results.** Use the shortcut $T(2u)=u$,
$T(2u+1)=3u+2$. None of these arguments proves convergence
or rules out a primitive positive cycle of unknown length.

* [JETS](JETS.md) transfers a scalar estimate to all Taylor
  coefficients through any fixed degree of the cycle numerator
  at $(2,3)$. It gives a high Fourier moment bound at the full
  one-word determinant and single-word relative equidistribution
  at every modulus prime to six up to $\exp(cN)$. The polynomial
  upper cap in (1) cannot be removed. The proof uses the scalar
  [bridge estimate](SCALAR.md) with its stated PR 230 inputs.
  The signed Fourier sum for a single word at the full determinant
  is open.
* [check_jets.py](check_jets.py) tests the swap formula on
  534 pairs, the comparison (6) with an exact rational
  positive-definite weight on 16,128 frequency cells, and the
  one-sided-word argument on 32,766 words. It does not test the
  asymptotics. Run with Python 3 and no external dependencies.
