import Mathlib

open Set
open scoped ComplexOrder MatrixOrder Matrix.Norms.L2Operator

abbrev ConditionalTwoPositiveSpectralBound.MatrixSpace (d : ℕ) :=
  Matrix (Fin d) (Fin d) ℂ

open ConditionalTwoPositiveSpectralBound

noncomputable def ConditionalTwoPositiveSpectralBound.amplify {d : ℕ}
    (T : MatrixSpace d →ₗ[ℂ] MatrixSpace d) :
    Matrix (Fin 2 × Fin d) (Fin 2 × Fin d) ℂ →ₗ[ℂ]
      Matrix (Fin 2 × Fin d) (Fin 2 × Fin d) ℂ :=
  let basis := Module.Basis.tensorProduct (Matrix.stdBasis ℂ (Fin 2) (Fin 2))
    (Matrix.stdBasis ℂ (Fin d) (Fin d))
  let coeffs := LinearMap.toMatrix basis basis
    (TensorProduct.map (LinearMap.id : MatrixSpace 2 →ₗ[ℂ] MatrixSpace 2) T)
  let reindex := Equiv.prodProdProdComm (Fin 2) (Fin 2) (Fin d) (Fin d)
  Matrix.toLin (Matrix.stdBasis ℂ (Fin 2 × Fin d) (Fin 2 × Fin d))
    (Matrix.stdBasis ℂ (Fin 2 × Fin d) (Fin 2 × Fin d))
    (Matrix.reindex reindex reindex coeffs)

noncomputable def ConditionalTwoPositiveSpectralBound.operatorExp {d : ℕ}
    (L : MatrixSpace d →ₗ[ℂ] MatrixSpace d) (t : ℝ) :
    MatrixSpace d →ₗ[ℂ] MatrixSpace d :=
  letI : NormedRing (MatrixSpace d →L[ℂ] MatrixSpace d) :=
    ContinuousLinearMap.toNormedRing
  (NormedSpace.exp (t • L.toContinuousLinearMap)).toLinearMap

def ConditionalTwoPositiveSpectralBound.realSpectrum {d : ℕ}
    (L : MatrixSpace d →ₗ[ℂ] MatrixSpace d) : Set ℝ :=
  Complex.re '' {z : ℂ | z ∈ L.charpoly.roots}

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 0 < d → ∀ L : MatrixSpace d →ₗ[ℂ] MatrixSpace d,
    (∀ (t : ℝ), 0 ≤ t → ∀ ⦃X : Matrix (Fin 2 × Fin d) (Fin 2 × Fin d) ℂ⦄,
      X.PosSemidef → (amplify (operatorExp L t) X).PosSemidef) →
    (LinearMap.trace ℂ (MatrixSpace d) L).im = 0 ∧
      (LinearMap.trace ℂ (MatrixSpace d) L).re ≤
        (d : ℝ) * sInf (realSpectrum L) + ((d : ℝ) ^ 2 - d) * sSup (realSpectrum L)
