"""Independently read the shared logarithm continued-fraction prefix with FLINT."""

import argparse
import ctypes
from ctypes.util import find_library
import hashlib
from pathlib import Path

import flint
from flint import arb, ctx, fmpz


def load_flint():
    bundled = Path(flint.__file__).resolve().parents[1] / "python_flint.libs"
    candidates = sorted(bundled.glob("libflint*.so*"))
    location = str(candidates[0]) if candidates else find_library("flint")
    if not location:
        raise RuntimeError("FLINT shared library required")
    library = ctypes.CDLL(location)
    word = ctypes.c_long
    pointer = ctypes.c_void_p
    if ctypes.sizeof(word) != ctypes.sizeof(pointer) or ctypes.sizeof(word) < 8:
        raise RuntimeError("This replay uses the 64-bit Unix FLINT ABI")
    declarations = {
        "fmpz_set_str": (ctypes.c_int, (pointer, ctypes.c_char_p, ctypes.c_int)),
        "fmpz_set_ui": (None, (pointer, ctypes.c_ulong)),
        "fmpz_mul_2exp": (None, (pointer, pointer, ctypes.c_ulong)),
        "fmpq_canonicalise": (None, (pointer,)),
        "fmpq_get_cfrac": (word, (pointer, pointer, pointer, word)),
        "fmpq_set_cfrac": (None, (pointer, pointer, word)),
        "fmpz_bits": (ctypes.c_ulong, (pointer,)),
        "fmpq_clear": (None, (pointer,)),
    }
    for name, (result, arguments) in declarations.items():
        function = getattr(library, name)
        function.restype = result
        function.argtypes = arguments
    return library, word


def denominator(rational, word):
    return ctypes.byref(rational, ctypes.sizeof(word))


def dyadic_endpoint(library, word, numerator, bits):
    rational = (word * 2)()
    if library.fmpz_set_str(rational, format(numerator, "x").encode(), 16):
        raise ArithmeticError("hexadecimal conversion failed")
    den = denominator(rational, word)
    library.fmpz_set_ui(den, 1)
    library.fmpz_mul_2exp(den, den, bits)
    library.fmpq_canonicalise(rational)
    return rational


def verify(bits, terms, expected_hash, maximum, final_bits):
    library, word = load_flint()
    ctx.prec = bits + 256
    gamma = arb(3).log() / arb(2).log()
    scaled_floor = (gamma * (fmpz(1) << bits)).floor().unique_fmpz()
    if scaled_floor is None:
        raise ArithmeticError("the directed Arb interval crosses a dyadic cut")
    numerator = int(scaled_floor)
    raw = numerator.to_bytes((numerator.bit_length() + 7) // 8, "big")
    digest = hashlib.sha256(raw).hexdigest()
    if digest != expected_hash:
        raise ArithmeticError("scaled logarithm checksum")
    print(f"Arb floor at {bits} bits: {digest}", flush=True)

    expansions = []
    for bound in (numerator, numerator + 1):
        rational = dyadic_endpoint(library, word, bound, bits)
        coefficients = (word * terms)()
        remainder = (word * 2)()
        length = library.fmpq_get_cfrac(coefficients, remainder, rational, terms)
        library.fmpq_clear(remainder)
        library.fmpq_clear(rational)
        if length != terms:
            raise ArithmeticError("rational endpoint stopped before the requested prefix")
        expansions.append(coefficients)

    # These positive entries are all below FLINT's immediate-integer limit.
    # Byte equality of both full arrays is an exact comparison.
    if min(expansions[0]) != 1 or max(expansions[0]) != maximum:
        raise ArithmeticError("continued-fraction extremum")
    compare = ctypes.CDLL(None).memcmp
    compare.argtypes = (ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t)
    compare.restype = ctypes.c_int
    if compare(*expansions, terms * ctypes.sizeof(word)):
        raise ArithmeticError("continued-fraction endpoints disagree")
    convergent = (word * 2)()
    library.fmpq_set_cfrac(convergent, expansions[0], terms)
    size = library.fmpz_bits(denominator(convergent, word))
    library.fmpq_clear(convergent)
    if size != final_bits:
        raise ArithmeticError("last convergent denominator size")
    print(f"Identical prefix on both endpoints: {terms} quotients")
    print(f"Largest partial quotient: {maximum}; final denominator bit length: {size}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--small", action="store_true")
    args = parser.parse_args()
    if args.small:
        verify(10000, 2750,
               "e8b0ff482687a91a773bb438860481f1944c2ac9f34e94e4c9a07e255f4779f2",
               3308, 4650)
    else:
        verify(67109888, 19599474,
               "5b34369efdda5df4a3f350066be8c78f18cb715d2a7dbd0055e0f7e324520044", 14465967, 33554441)
