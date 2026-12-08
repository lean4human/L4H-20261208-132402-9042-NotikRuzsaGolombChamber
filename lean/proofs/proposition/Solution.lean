-- trureturing-ref: 6a8f937d37846efcc7c664305f7b5038f5239c57
import Target
import D5.S3.Geometry.FiniteGeometry.NotikBoseRuzsaChamber

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  exact D5.S3.Geometry.FiniteGeometry.NotikBoseRuzsaChamber.result
    (Or.inr h)
