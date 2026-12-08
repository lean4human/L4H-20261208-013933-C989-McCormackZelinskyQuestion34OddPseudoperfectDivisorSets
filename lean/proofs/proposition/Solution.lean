-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Arith.Abundancy.McCormackZelinskyQuestion34

open D5.S3.Arith.Abundancy

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  rintro ⟨n, hOdd, hPrimitive, S, hDivisors, hOne, hSum, hReverse⟩
  apply McCormackZelinskyQuestion34.result
  refine ⟨n, hOdd, ?_, S, hDivisors, hOne, hSum, hReverse⟩
  constructor
  · intro hDeficient
    unfold ZelinskyZhangKLPrimitive.Deficient at hDeficient
    have hStrict : ArithmeticFunction.sigma 1 n < 2 * n := by
      exact_mod_cast hDeficient
    exact (not_lt_of_ge hPrimitive.1) hStrict
  · intro d hd hProper
    unfold ZelinskyZhangKLPrimitive.Deficient
    exact_mod_cast hPrimitive.2 d hd hProper
