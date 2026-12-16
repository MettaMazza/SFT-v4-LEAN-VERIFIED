import SFT
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false

private def parityPart0 : IO Unit := do
  for c in SFT.Foundation.Root.candidates do
    SFT.Host.EntryIO.println ("Root\t" ++ SFT.Foundation.Root.candidateId c ++ "\t" ++ (if SFT.Foundation.Root.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.Root.exactForm c ++ "\t" ++ SFT.Foundation.Root.decisionReason c)
  for c in SFT.Foundation.One.candidates do
    SFT.Host.EntryIO.println ("One\t" ++ SFT.Foundation.One.candidateId c ++ "\t" ++ (if SFT.Foundation.One.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.One.exactForm c ++ "\t" ++ SFT.Foundation.One.decisionReason c)
  for c in SFT.Foundation.Count.candidates do
    SFT.Host.EntryIO.println ("Count\t" ++ SFT.Foundation.Count.candidateId c ++ "\t" ++ (if SFT.Foundation.Count.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.Count.exactForm c ++ "\t" ++ SFT.Foundation.Count.decisionReason c)
  for c in SFT.Foundation.Part.candidates do
    SFT.Host.EntryIO.println ("Part\t" ++ SFT.Foundation.Part.candidateId c ++ "\t" ++ (if SFT.Foundation.Part.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.Part.exactForm c ++ "\t" ++ SFT.Foundation.Part.decisionReason c)
  for c in SFT.Foundation.PartEquivalence.candidates do
    SFT.Host.EntryIO.println ("PartEquivalence\t" ++ SFT.Foundation.PartEquivalence.candidateId c ++ "\t" ++ (if SFT.Foundation.PartEquivalence.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.PartEquivalence.exactForm c ++ "\t" ++ SFT.Foundation.PartEquivalence.decisionReason c)
  for c in SFT.Foundation.Fold.candidates do
    SFT.Host.EntryIO.println ("Fold\t" ++ SFT.Foundation.Fold.candidateId c ++ "\t" ++ (if SFT.Foundation.Fold.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.Fold.exactForm c ++ "\t" ++ SFT.Foundation.Fold.decisionReason c)
  for c in SFT.Foundation.FoldAssemblyGrammar.candidates do
    SFT.Host.EntryIO.println ("FoldAssemblyGrammar\t" ++ SFT.Foundation.FoldAssemblyGrammar.candidateId c ++ "\t" ++ (if SFT.Foundation.FoldAssemblyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.FoldAssemblyGrammar.exactForm c ++ "\t" ++ SFT.Foundation.FoldAssemblyGrammar.decisionReason c)
  for c in SFT.Foundation.ExactOperationsGrammar.candidates do
    SFT.Host.EntryIO.println ("ExactOperationsGrammar\t" ++ SFT.Foundation.ExactOperationsGrammar.candidateId c ++ "\t" ++ (if SFT.Foundation.ExactOperationsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.ExactOperationsGrammar.exactForm c ++ "\t" ++ SFT.Foundation.ExactOperationsGrammar.decisionReason c)
  for c in SFT.Foundation.HalfOneGrammar.candidates do
    SFT.Host.EntryIO.println ("HalfOneGrammar\t" ++ SFT.Foundation.HalfOneGrammar.candidateId c ++ "\t" ++ (if SFT.Foundation.HalfOneGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.HalfOneGrammar.exactForm c ++ "\t" ++ SFT.Foundation.HalfOneGrammar.decisionReason c)
  for c in SFT.Foundation.FoldDynamicsGrammar.candidates do
    SFT.Host.EntryIO.println ("FoldDynamicsGrammar\t" ++ SFT.Foundation.FoldDynamicsGrammar.candidateId c ++ "\t" ++ (if SFT.Foundation.FoldDynamicsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.FoldDynamicsGrammar.exactForm c ++ "\t" ++ SFT.Foundation.FoldDynamicsGrammar.decisionReason c)
  for c in SFT.Foundation.FormGrammar.candidates do
    SFT.Host.EntryIO.println ("FormGrammar\t" ++ SFT.Foundation.FormGrammar.candidateId c ++ "\t" ++ (if SFT.Foundation.FormGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.FormGrammar.exactForm c ++ "\t" ++ SFT.Foundation.FormGrammar.decisionReason c)
  for c in SFT.Foundation.FormEnforcementGrammar.candidates do
    SFT.Host.EntryIO.println ("FormEnforcementGrammar\t" ++ SFT.Foundation.FormEnforcementGrammar.candidateId c ++ "\t" ++ (if SFT.Foundation.FormEnforcementGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.FormEnforcementGrammar.exactForm c ++ "\t" ++ SFT.Foundation.FormEnforcementGrammar.decisionReason c)
  for c in SFT.Foundation.MeasurementGrammar.candidates do
    SFT.Host.EntryIO.println ("MeasurementGrammar\t" ++ SFT.Foundation.MeasurementGrammar.candidateId c ++ "\t" ++ (if SFT.Foundation.MeasurementGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.MeasurementGrammar.exactForm c ++ "\t" ++ SFT.Foundation.MeasurementGrammar.decisionReason c)
  for c in SFT.Mathematics.ExactArithmeticGrammar.candidates do
    SFT.Host.EntryIO.println ("ExactArithmeticGrammar\t" ++ SFT.Mathematics.ExactArithmeticGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.ExactArithmeticGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.ExactArithmeticGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.ExactArithmeticGrammar.decisionReason c)
  for c in SFT.Mathematics.DiscreteGrammar.candidates do
    SFT.Host.EntryIO.println ("DiscreteGrammar\t" ++ SFT.Mathematics.DiscreteGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.DiscreteGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.DiscreteGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.DiscreteGrammar.decisionReason c)
  for c in SFT.Foundation.PrimitiveMapGrammar.candidates do
    SFT.Host.EntryIO.println ("PrimitiveMapGrammar\t" ++ SFT.Foundation.PrimitiveMapGrammar.candidateId c ++ "\t" ++ (if SFT.Foundation.PrimitiveMapGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.PrimitiveMapGrammar.exactForm c ++ "\t" ++ SFT.Foundation.PrimitiveMapGrammar.decisionReason c)

  for c in SFT.Foundation.DerivationTraceGrammar.candidates do
    SFT.Host.EntryIO.println ("DerivationTraceGrammar\t" ++ SFT.Foundation.DerivationTraceGrammar.candidateId c ++ "\t" ++ (if SFT.Foundation.DerivationTraceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.DerivationTraceGrammar.exactForm c ++ "\t" ++ SFT.Foundation.DerivationTraceGrammar.decisionReason c)

  for c in SFT.Mathematics.CombinatoricsGrammar.candidates do
    SFT.Host.EntryIO.println ("CombinatoricsGrammar\t" ++ SFT.Mathematics.CombinatoricsGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.CombinatoricsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.CombinatoricsGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.CombinatoricsGrammar.decisionReason c)

  for c in SFT.Mathematics.AlgebraGrammar.candidates do
    SFT.Host.EntryIO.println ("AlgebraGrammar\t" ++ SFT.Mathematics.AlgebraGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.AlgebraGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.AlgebraGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.AlgebraGrammar.decisionReason c)

  for c in SFT.Mathematics.OrderGrammar.candidates do
    SFT.Host.EntryIO.println ("OrderGrammar\t" ++ SFT.Mathematics.OrderGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.OrderGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.OrderGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.OrderGrammar.decisionReason c)

  for c in SFT.Mathematics.GraphGrammar.candidates do
    SFT.Host.EntryIO.println ("GraphGrammar\t" ++ SFT.Mathematics.GraphGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.GraphGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.GraphGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.GraphGrammar.decisionReason c)

  for c in SFT.Mathematics.GeometryGrammar.candidates do
    SFT.Host.EntryIO.println ("GeometryGrammar\t" ++ SFT.Mathematics.GeometryGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.GeometryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.GeometryGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.GeometryGrammar.decisionReason c)

  for c in SFT.Mathematics.ProbabilityGrammar.candidates do
    SFT.Host.EntryIO.println ("ProbabilityGrammar\t" ++ SFT.Mathematics.ProbabilityGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.ProbabilityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.ProbabilityGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.ProbabilityGrammar.decisionReason c)

  for c in SFT.Mathematics.OptimizationGrammar.candidates do
    SFT.Host.EntryIO.println ("OptimizationGrammar\t" ++ SFT.Mathematics.OptimizationGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.OptimizationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.OptimizationGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.OptimizationGrammar.decisionReason c)


private def parityPart1 : IO Unit := do
  for c in SFT.Mathematics.DynamicsGrammar.candidates do
    SFT.Host.EntryIO.println ("DynamicsGrammar\t" ++ SFT.Mathematics.DynamicsGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.DynamicsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.DynamicsGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.DynamicsGrammar.decisionReason c)

  for c in SFT.Mathematics.LogicGrammar.candidates do
    SFT.Host.EntryIO.println ("LogicGrammar\t" ++ SFT.Mathematics.LogicGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.LogicGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.LogicGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.LogicGrammar.decisionReason c)

  for c in SFT.Mathematics.CategoryGrammar.candidates do
    SFT.Host.EntryIO.println ("CategoryGrammar\t" ++ SFT.Mathematics.CategoryGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.CategoryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.CategoryGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.CategoryGrammar.decisionReason c)

  for c in SFT.InformationScience.SymbolGrammar.candidates do
    SFT.Host.EntryIO.println ("SymbolGrammar\t" ++ SFT.InformationScience.SymbolGrammar.candidateId c ++ "\t" ++ (if SFT.InformationScience.SymbolGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.InformationScience.SymbolGrammar.exactForm c ++ "\t" ++ SFT.InformationScience.SymbolGrammar.decisionReason c)

  for c in SFT.InformationScience.EncodingGrammar.candidates do
    SFT.Host.EntryIO.println ("EncodingGrammar\t" ++ SFT.InformationScience.EncodingGrammar.candidateId c ++ "\t" ++ (if SFT.InformationScience.EncodingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.InformationScience.EncodingGrammar.exactForm c ++ "\t" ++ SFT.InformationScience.EncodingGrammar.decisionReason c)

  for c in SFT.InformationScience.QuantityGrammar.candidates do
    SFT.Host.EntryIO.println ("QuantityGrammar\t" ++ SFT.InformationScience.QuantityGrammar.candidateId c ++ "\t" ++ (if SFT.InformationScience.QuantityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.InformationScience.QuantityGrammar.exactForm c ++ "\t" ++ SFT.InformationScience.QuantityGrammar.decisionReason c)

  for c in SFT.InformationScience.EntropyGrammar.candidates do
    SFT.Host.EntryIO.println ("EntropyGrammar\t" ++ SFT.InformationScience.EntropyGrammar.candidateId c ++ "\t" ++ (if SFT.InformationScience.EntropyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.InformationScience.EntropyGrammar.exactForm c ++ "\t" ++ SFT.InformationScience.EntropyGrammar.decisionReason c)

  for c in SFT.InformationScience.CompressionGrammar.candidates do
    SFT.Host.EntryIO.println ("CompressionGrammar\t" ++ SFT.InformationScience.CompressionGrammar.candidateId c ++ "\t" ++ (if SFT.InformationScience.CompressionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.InformationScience.CompressionGrammar.exactForm c ++ "\t" ++ SFT.InformationScience.CompressionGrammar.decisionReason c)

  for c in SFT.InformationScience.ChannelGrammar.candidates do
    SFT.Host.EntryIO.println ("ChannelGrammar\t" ++ SFT.InformationScience.ChannelGrammar.candidateId c ++ "\t" ++ (if SFT.InformationScience.ChannelGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.InformationScience.ChannelGrammar.exactForm c ++ "\t" ++ SFT.InformationScience.ChannelGrammar.decisionReason c)

  for c in SFT.InformationScience.NoiseGrammar.candidates do
    SFT.Host.EntryIO.println ("NoiseGrammar\t" ++ SFT.InformationScience.NoiseGrammar.candidateId c ++ "\t" ++ (if SFT.InformationScience.NoiseGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.InformationScience.NoiseGrammar.exactForm c ++ "\t" ++ SFT.InformationScience.NoiseGrammar.decisionReason c)

  for c in SFT.InformationScience.CodingGrammar.candidates do
    SFT.Host.EntryIO.println ("CodingGrammar\t" ++ SFT.InformationScience.CodingGrammar.candidateId c ++ "\t" ++ (if SFT.InformationScience.CodingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.InformationScience.CodingGrammar.exactForm c ++ "\t" ++ SFT.InformationScience.CodingGrammar.decisionReason c)

  for c in SFT.InformationScience.MutualGrammar.candidates do
    SFT.Host.EntryIO.println ("MutualGrammar\t" ++ SFT.InformationScience.MutualGrammar.candidateId c ++ "\t" ++ (if SFT.InformationScience.MutualGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.InformationScience.MutualGrammar.exactForm c ++ "\t" ++ SFT.InformationScience.MutualGrammar.decisionReason c)


  for c in SFT.InformationScience.ConservationGrammar.candidates do
    SFT.Host.EntryIO.println ("ConservationGrammar\t" ++ SFT.InformationScience.ConservationGrammar.candidateId c ++ "\t" ++ (if SFT.InformationScience.ConservationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.InformationScience.ConservationGrammar.exactForm c ++ "\t" ++ SFT.InformationScience.ConservationGrammar.decisionReason c)


  for c in SFT.InformationScience.ClassicalGrammar.candidates do
    SFT.Host.EntryIO.println ("ClassicalGrammar\t" ++ SFT.InformationScience.ClassicalGrammar.candidateId c ++ "\t" ++ (if SFT.InformationScience.ClassicalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.InformationScience.ClassicalGrammar.exactForm c ++ "\t" ++ SFT.InformationScience.ClassicalGrammar.decisionReason c)


  for c in SFT.InformationScience.QuantumGrammar.candidates do
    SFT.Host.EntryIO.println ("QuantumGrammar\t" ++ SFT.InformationScience.QuantumGrammar.candidateId c ++ "\t" ++ (if SFT.InformationScience.QuantumGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.InformationScience.QuantumGrammar.exactForm c ++ "\t" ++ SFT.InformationScience.QuantumGrammar.decisionReason c)


  for c in SFT.Computation.StateGrammar.candidates do
    SFT.Host.EntryIO.println ("StateGrammar\t" ++ SFT.Computation.StateGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.StateGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.StateGrammar.exactForm c ++ "\t" ++ SFT.Computation.StateGrammar.decisionReason c)


  for c in SFT.Computation.LanguageGrammar.candidates do
    SFT.Host.EntryIO.println ("LanguageGrammar\t" ++ SFT.Computation.LanguageGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.LanguageGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.LanguageGrammar.exactForm c ++ "\t" ++ SFT.Computation.LanguageGrammar.decisionReason c)


  for c in SFT.Computation.AutomatonGrammar.candidates do
    SFT.Host.EntryIO.println ("AutomatonGrammar\t" ++ SFT.Computation.AutomatonGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.AutomatonGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.AutomatonGrammar.exactForm c ++ "\t" ++ SFT.Computation.AutomatonGrammar.decisionReason c)


  for c in SFT.Computation.RewritingGrammar.candidates do
    SFT.Host.EntryIO.println ("RewritingGrammar\t" ++ SFT.Computation.RewritingGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.RewritingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.RewritingGrammar.exactForm c ++ "\t" ++ SFT.Computation.RewritingGrammar.decisionReason c)


  for c in SFT.Computation.RecursionGrammar.candidates do
    SFT.Host.EntryIO.println ("RecursionGrammar\t" ++ SFT.Computation.RecursionGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.RecursionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.RecursionGrammar.exactForm c ++ "\t" ++ SFT.Computation.RecursionGrammar.decisionReason c)


  for c in SFT.Computation.BindingGrammar.candidates do
    SFT.Host.EntryIO.println ("BindingGrammar\t" ++ SFT.Computation.BindingGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.BindingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.BindingGrammar.exactForm c ++ "\t" ++ SFT.Computation.BindingGrammar.decisionReason c)


  for c in SFT.Computation.MachineGrammar.candidates do
    SFT.Host.EntryIO.println ("MachineGrammar\t" ++ SFT.Computation.MachineGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.MachineGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.MachineGrammar.exactForm c ++ "\t" ++ SFT.Computation.MachineGrammar.decisionReason c)


  for c in SFT.Computation.CircuitGrammar.candidates do
    SFT.Host.EntryIO.println ("CircuitGrammar\t" ++ SFT.Computation.CircuitGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.CircuitGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.CircuitGrammar.exactForm c ++ "\t" ++ SFT.Computation.CircuitGrammar.decisionReason c)


  for c in SFT.Computation.ProcessGrammar.candidates do
    SFT.Host.EntryIO.println ("ProcessGrammar\t" ++ SFT.Computation.ProcessGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ProcessGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ProcessGrammar.exactForm c ++ "\t" ++ SFT.Computation.ProcessGrammar.decisionReason c)



private def parityPart2 : IO Unit := do
  for c in SFT.Computation.AssemblyGrammar.candidates do
    SFT.Host.EntryIO.println ("AssemblyGrammar\t" ++ SFT.Computation.AssemblyGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.AssemblyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.AssemblyGrammar.exactForm c ++ "\t" ++ SFT.Computation.AssemblyGrammar.decisionReason c)


  for c in SFT.Computation.ModelGrammar.candidates do
    SFT.Host.EntryIO.println ("ModelGrammar\t" ++ SFT.Computation.ModelGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ModelGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ModelGrammar.exactForm c ++ "\t" ++ SFT.Computation.ModelGrammar.decisionReason c)


  for c in SFT.Computation.UniversalGrammar.candidates do
    SFT.Host.EntryIO.println ("UniversalGrammar\t" ++ SFT.Computation.UniversalGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.UniversalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.UniversalGrammar.exactForm c ++ "\t" ++ SFT.Computation.UniversalGrammar.decisionReason c)


  for c in SFT.Computation.RecognitionGrammar.candidates do
    SFT.Host.EntryIO.println ("RecognitionGrammar\t" ++ SFT.Computation.RecognitionGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.RecognitionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.RecognitionGrammar.exactForm c ++ "\t" ++ SFT.Computation.RecognitionGrammar.decisionReason c)


  for c in SFT.Computation.HaltingGrammar.candidates do
    SFT.Host.EntryIO.println ("HaltingGrammar\t" ++ SFT.Computation.HaltingGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.HaltingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.HaltingGrammar.exactForm c ++ "\t" ++ SFT.Computation.HaltingGrammar.decisionReason c)


  for c in SFT.Computation.EnumerationGrammar.candidates do
    SFT.Host.EntryIO.println ("EnumerationGrammar\t" ++ SFT.Computation.EnumerationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.EnumerationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.EnumerationGrammar.exactForm c ++ "\t" ++ SFT.Computation.EnumerationGrammar.decisionReason c)


  for c in SFT.Computation.ReductionGrammar.candidates do
    SFT.Host.EntryIO.println ("ReductionGrammar\t" ++ SFT.Computation.ReductionGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ReductionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ReductionGrammar.exactForm c ++ "\t" ++ SFT.Computation.ReductionGrammar.decisionReason c)


  for c in SFT.Computation.DegreesGrammar.candidates do
    SFT.Host.EntryIO.println ("DegreesGrammar\t" ++ SFT.Computation.DegreesGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.DegreesGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.DegreesGrammar.exactForm c ++ "\t" ++ SFT.Computation.DegreesGrammar.decisionReason c)


  for c in SFT.Computation.UniversalMachineGrammar.candidates do
    SFT.Host.EntryIO.println ("UniversalMachineGrammar\t" ++ SFT.Computation.UniversalMachineGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.UniversalMachineGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.UniversalMachineGrammar.exactForm c ++ "\t" ++ SFT.Computation.UniversalMachineGrammar.decisionReason c)


  for c in SFT.Computation.UndecidabilityGrammar.candidates do
    SFT.Host.EntryIO.println ("UndecidabilityGrammar\t" ++ SFT.Computation.UndecidabilityGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.UndecidabilityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.UndecidabilityGrammar.exactForm c ++ "\t" ++ SFT.Computation.UndecidabilityGrammar.decisionReason c)


  for c in SFT.Computation.IncompletenessGrammar.candidates do
    SFT.Host.EntryIO.println ("IncompletenessGrammar\t" ++ SFT.Computation.IncompletenessGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.IncompletenessGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.IncompletenessGrammar.exactForm c ++ "\t" ++ SFT.Computation.IncompletenessGrammar.decisionReason c)


  for c in SFT.Computation.RelativeOracleGrammar.candidates do
    SFT.Host.EntryIO.println ("RelativeOracleGrammar\t" ++ SFT.Computation.RelativeOracleGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.RelativeOracleGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.RelativeOracleGrammar.exactForm c ++ "\t" ++ SFT.Computation.RelativeOracleGrammar.decisionReason c)


  for c in SFT.Computation.HypercomputationLimitGrammar.candidates do
    SFT.Host.EntryIO.println ("HypercomputationLimitGrammar\t" ++ SFT.Computation.HypercomputationLimitGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.HypercomputationLimitGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.HypercomputationLimitGrammar.exactForm c ++ "\t" ++ SFT.Computation.HypercomputationLimitGrammar.decisionReason c)


  for c in SFT.Computation.InputSizeGrammar.candidates do
    SFT.Host.EntryIO.println ("InputSizeGrammar\t" ++ SFT.Computation.InputSizeGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.InputSizeGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.InputSizeGrammar.exactForm c ++ "\t" ++ SFT.Computation.InputSizeGrammar.decisionReason c)


  for c in SFT.Computation.TimeSpaceGrammar.candidates do
    SFT.Host.EntryIO.println ("TimeSpaceGrammar\t" ++ SFT.Computation.TimeSpaceGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.TimeSpaceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.TimeSpaceGrammar.exactForm c ++ "\t" ++ SFT.Computation.TimeSpaceGrammar.decisionReason c)


  for c in SFT.Computation.CircuitResourceGrammar.candidates do
    SFT.Host.EntryIO.println ("CircuitResourceGrammar\t" ++ SFT.Computation.CircuitResourceGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.CircuitResourceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.CircuitResourceGrammar.exactForm c ++ "\t" ++ SFT.Computation.CircuitResourceGrammar.decisionReason c)


  for c in SFT.Computation.CommunicationQueryGrammar.candidates do
    SFT.Host.EntryIO.println ("CommunicationQueryGrammar\t" ++ SFT.Computation.CommunicationQueryGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.CommunicationQueryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.CommunicationQueryGrammar.exactForm c ++ "\t" ++ SFT.Computation.CommunicationQueryGrammar.decisionReason c)


  for c in SFT.Computation.RandomnessGrammar.candidates do
    SFT.Host.EntryIO.println ("RandomnessGrammar\t" ++ SFT.Computation.RandomnessGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.RandomnessGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.RandomnessGrammar.exactForm c ++ "\t" ++ SFT.Computation.RandomnessGrammar.decisionReason c)


  for c in SFT.Computation.ReversibilityCostGrammar.candidates do
    SFT.Host.EntryIO.println ("ReversibilityCostGrammar\t" ++ SFT.Computation.ReversibilityCostGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ReversibilityCostGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ReversibilityCostGrammar.exactForm c ++ "\t" ++ SFT.Computation.ReversibilityCostGrammar.decisionReason c)


  for c in SFT.Computation.ParallelGrammar.candidates do
    SFT.Host.EntryIO.println ("ParallelGrammar\t" ++ SFT.Computation.ParallelGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ParallelGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ParallelGrammar.exactForm c ++ "\t" ++ SFT.Computation.ParallelGrammar.decisionReason c)


  for c in SFT.Computation.BoundsGrammar.candidates do
    SFT.Host.EntryIO.println ("BoundsGrammar\t" ++ SFT.Computation.BoundsGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.BoundsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.BoundsGrammar.exactForm c ++ "\t" ++ SFT.Computation.BoundsGrammar.decisionReason c)


  for c in SFT.Computation.ReductionCompletenessGrammar.candidates do
    SFT.Host.EntryIO.println ("ReductionCompletenessGrammar\t" ++ SFT.Computation.ReductionCompletenessGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ReductionCompletenessGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ReductionCompletenessGrammar.exactForm c ++ "\t" ++ SFT.Computation.ReductionCompletenessGrammar.decisionReason c)


  for c in SFT.Computation.AverageWorstGrammar.candidates do
    SFT.Host.EntryIO.println ("AverageWorstGrammar\t" ++ SFT.Computation.AverageWorstGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.AverageWorstGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.AverageWorstGrammar.exactForm c ++ "\t" ++ SFT.Computation.AverageWorstGrammar.decisionReason c)


  for c in SFT.Computation.ApproximationGrammar.candidates do
    SFT.Host.EntryIO.println ("ApproximationGrammar\t" ++ SFT.Computation.ApproximationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ApproximationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ApproximationGrammar.exactForm c ++ "\t" ++ SFT.Computation.ApproximationGrammar.decisionReason c)



private def parityPart3 : IO Unit := do
  for c in SFT.Computation.ParameterizedGrammar.candidates do
    SFT.Host.EntryIO.println ("ParameterizedGrammar\t" ++ SFT.Computation.ParameterizedGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ParameterizedGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ParameterizedGrammar.exactForm c ++ "\t" ++ SFT.Computation.ParameterizedGrammar.decisionReason c)


  for c in SFT.Computation.DescriptiveGrammar.candidates do
    SFT.Host.EntryIO.println ("DescriptiveGrammar\t" ++ SFT.Computation.DescriptiveGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.DescriptiveGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.DescriptiveGrammar.exactForm c ++ "\t" ++ SFT.Computation.DescriptiveGrammar.decisionReason c)


  for c in SFT.Computation.SearchOrderGrammar.candidates do
    SFT.Host.EntryIO.println ("SearchOrderGrammar\t" ++ SFT.Computation.SearchOrderGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.SearchOrderGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.SearchOrderGrammar.exactForm c ++ "\t" ++ SFT.Computation.SearchOrderGrammar.decisionReason c)


  for c in SFT.Computation.ArithmeticGrammar.candidates do
    SFT.Host.EntryIO.println ("ArithmeticGrammar\t" ++ SFT.Computation.ArithmeticGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ArithmeticGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ArithmeticGrammar.exactForm c ++ "\t" ++ SFT.Computation.ArithmeticGrammar.decisionReason c)


  for c in SFT.Computation.StringsSequencesGrammar.candidates do
    SFT.Host.EntryIO.println ("StringsSequencesGrammar\t" ++ SFT.Computation.StringsSequencesGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.StringsSequencesGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.StringsSequencesGrammar.exactForm c ++ "\t" ++ SFT.Computation.StringsSequencesGrammar.decisionReason c)


  for c in SFT.Computation.TreesGraphsGrammar.candidates do
    SFT.Host.EntryIO.println ("TreesGraphsGrammar\t" ++ SFT.Computation.TreesGraphsGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.TreesGraphsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.TreesGraphsGrammar.exactForm c ++ "\t" ++ SFT.Computation.TreesGraphsGrammar.decisionReason c)


  for c in SFT.Computation.AlgebraicGeometricGrammar.candidates do
    SFT.Host.EntryIO.println ("AlgebraicGeometricGrammar\t" ++ SFT.Computation.AlgebraicGeometricGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.AlgebraicGeometricGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.AlgebraicGeometricGrammar.exactForm c ++ "\t" ++ SFT.Computation.AlgebraicGeometricGrammar.decisionReason c)


  for c in SFT.Computation.DynamicProgrammingGrammar.candidates do
    SFT.Host.EntryIO.println ("DynamicProgrammingGrammar\t" ++ SFT.Computation.DynamicProgrammingGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.DynamicProgrammingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.DynamicProgrammingGrammar.exactForm c ++ "\t" ++ SFT.Computation.DynamicProgrammingGrammar.decisionReason c)


  for c in SFT.Computation.OptimizationGrammar.candidates do
    SFT.Host.EntryIO.println ("OptimizationGrammar\t" ++ SFT.Computation.OptimizationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.OptimizationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.OptimizationGrammar.exactForm c ++ "\t" ++ SFT.Computation.OptimizationGrammar.decisionReason c)


  for c in SFT.Computation.RandomizedGrammar.candidates do
    SFT.Host.EntryIO.println ("RandomizedGrammar\t" ++ SFT.Computation.RandomizedGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.RandomizedGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.RandomizedGrammar.exactForm c ++ "\t" ++ SFT.Computation.RandomizedGrammar.decisionReason c)


  for c in SFT.Computation.ParallelAlgorithmGrammar.candidates do
    SFT.Host.EntryIO.println ("ParallelAlgorithmGrammar\t" ++ SFT.Computation.ParallelAlgorithmGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ParallelAlgorithmGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ParallelAlgorithmGrammar.exactForm c ++ "\t" ++ SFT.Computation.ParallelAlgorithmGrammar.decisionReason c)


  for c in SFT.Computation.DistributedAlgorithmGrammar.candidates do
    SFT.Host.EntryIO.println ("DistributedAlgorithmGrammar\t" ++ SFT.Computation.DistributedAlgorithmGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.DistributedAlgorithmGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.DistributedAlgorithmGrammar.exactForm c ++ "\t" ++ SFT.Computation.DistributedAlgorithmGrammar.decisionReason c)


  for c in SFT.Computation.OnlineStreamingGrammar.candidates do
    SFT.Host.EntryIO.println ("OnlineStreamingGrammar\t" ++ SFT.Computation.OnlineStreamingGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.OnlineStreamingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.OnlineStreamingGrammar.exactForm c ++ "\t" ++ SFT.Computation.OnlineStreamingGrammar.decisionReason c)


  for c in SFT.Computation.NumericalGrammar.candidates do
    SFT.Host.EntryIO.println ("NumericalGrammar\t" ++ SFT.Computation.NumericalGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.NumericalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.NumericalGrammar.exactForm c ++ "\t" ++ SFT.Computation.NumericalGrammar.decisionReason c)


  for c in SFT.Computation.SymbolicGrammar.candidates do
    SFT.Host.EntryIO.println ("SymbolicGrammar\t" ++ SFT.Computation.SymbolicGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.SymbolicGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.SymbolicGrammar.exactForm c ++ "\t" ++ SFT.Computation.SymbolicGrammar.decisionReason c)


  for c in SFT.Computation.ApproximateGrammar.candidates do
    SFT.Host.EntryIO.println ("ApproximateGrammar\t" ++ SFT.Computation.ApproximateGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ApproximateGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ApproximateGrammar.exactForm c ++ "\t" ++ SFT.Computation.ApproximateGrammar.decisionReason c)


  for c in SFT.Computation.SyntaxGrammar.candidates do
    SFT.Host.EntryIO.println ("SyntaxGrammar\t" ++ SFT.Computation.SyntaxGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.SyntaxGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.SyntaxGrammar.exactForm c ++ "\t" ++ SFT.Computation.SyntaxGrammar.decisionReason c)


  for c in SFT.Computation.SemBindingGrammar.candidates do
    SFT.Host.EntryIO.println ("SemBindingGrammar\t" ++ SFT.Computation.SemBindingGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.SemBindingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.SemBindingGrammar.exactForm c ++ "\t" ++ SFT.Computation.SemBindingGrammar.decisionReason c)


  for c in SFT.Computation.EvaluationGrammar.candidates do
    SFT.Host.EntryIO.println ("EvaluationGrammar\t" ++ SFT.Computation.EvaluationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.EvaluationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.EvaluationGrammar.exactForm c ++ "\t" ++ SFT.Computation.EvaluationGrammar.decisionReason c)


  for c in SFT.Computation.MeaningGrammar.candidates do
    SFT.Host.EntryIO.println ("MeaningGrammar\t" ++ SFT.Computation.MeaningGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.MeaningGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.MeaningGrammar.exactForm c ++ "\t" ++ SFT.Computation.MeaningGrammar.decisionReason c)


  for c in SFT.Computation.TypeGrammar.candidates do
    SFT.Host.EntryIO.println ("TypeGrammar\t" ++ SFT.Computation.TypeGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.TypeGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.TypeGrammar.exactForm c ++ "\t" ++ SFT.Computation.TypeGrammar.decisionReason c)


  for c in SFT.Computation.EquivalenceGrammar.candidates do
    SFT.Host.EntryIO.println ("EquivalenceGrammar\t" ++ SFT.Computation.EquivalenceGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.EquivalenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.EquivalenceGrammar.exactForm c ++ "\t" ++ SFT.Computation.EquivalenceGrammar.decisionReason c)


  for c in SFT.Computation.TerminationGrammar.candidates do
    SFT.Host.EntryIO.println ("TerminationGrammar\t" ++ SFT.Computation.TerminationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.TerminationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.TerminationGrammar.exactForm c ++ "\t" ++ SFT.Computation.TerminationGrammar.decisionReason c)


  for c in SFT.Computation.CorrectnessGrammar.candidates do
    SFT.Host.EntryIO.println ("CorrectnessGrammar\t" ++ SFT.Computation.CorrectnessGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.CorrectnessGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.CorrectnessGrammar.exactForm c ++ "\t" ++ SFT.Computation.CorrectnessGrammar.decisionReason c)



private def parityPart4 : IO Unit := do
  for c in SFT.Computation.SpecificationGrammar.candidates do
    SFT.Host.EntryIO.println ("SpecificationGrammar\t" ++ SFT.Computation.SpecificationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.SpecificationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.SpecificationGrammar.exactForm c ++ "\t" ++ SFT.Computation.SpecificationGrammar.decisionReason c)


  for c in SFT.Computation.TransformationGrammar.candidates do
    SFT.Host.EntryIO.println ("TransformationGrammar\t" ++ SFT.Computation.TransformationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.TransformationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.TransformationGrammar.exactForm c ++ "\t" ++ SFT.Computation.TransformationGrammar.decisionReason c)


  for c in SFT.Computation.CompilationGrammar.candidates do
    SFT.Host.EntryIO.println ("CompilationGrammar\t" ++ SFT.Computation.CompilationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.CompilationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.CompilationGrammar.exactForm c ++ "\t" ++ SFT.Computation.CompilationGrammar.decisionReason c)


  for c in SFT.Computation.VerificationGrammar.candidates do
    SFT.Host.EntryIO.println ("VerificationGrammar\t" ++ SFT.Computation.VerificationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.VerificationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.VerificationGrammar.exactForm c ++ "\t" ++ SFT.Computation.VerificationGrammar.decisionReason c)


  for c in SFT.Computation.ConcurrencyGrammar.candidates do
    SFT.Host.EntryIO.println ("ConcurrencyGrammar\t" ++ SFT.Computation.ConcurrencyGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ConcurrencyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ConcurrencyGrammar.exactForm c ++ "\t" ++ SFT.Computation.ConcurrencyGrammar.decisionReason c)


  for c in SFT.Computation.CausalityGrammar.candidates do
    SFT.Host.EntryIO.println ("CausalityGrammar\t" ++ SFT.Computation.CausalityGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.CausalityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.CausalityGrammar.exactForm c ++ "\t" ++ SFT.Computation.CausalityGrammar.decisionReason c)


  for c in SFT.Physics.GeneratorThreeGrammar.candidates do
    SFT.Host.EntryIO.println ("GeneratorThreeGrammar\t" ++ SFT.Physics.GeneratorThreeGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GeneratorThreeGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GeneratorThreeGrammar.exactForm c ++ "\t" ++ SFT.Physics.GeneratorThreeGrammar.decisionReason c)


  for c in SFT.Physics.SpatialThreeGrammar.candidates do
    SFT.Host.EntryIO.println ("SpatialThreeGrammar\t" ++ SFT.Physics.SpatialThreeGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SpatialThreeGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SpatialThreeGrammar.exactForm c ++ "\t" ++ SFT.Physics.SpatialThreeGrammar.decisionReason c)


  for c in SFT.Physics.BoundaryRankGrammar.candidates do
    SFT.Host.EntryIO.println ("BoundaryRankGrammar\t" ++ SFT.Physics.BoundaryRankGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.BoundaryRankGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.BoundaryRankGrammar.exactForm c ++ "\t" ++ SFT.Physics.BoundaryRankGrammar.decisionReason c)


  for c in SFT.Physics.AlphaGrammar.candidates do
    SFT.Host.EntryIO.println ("AlphaGrammar\t" ++ SFT.Physics.AlphaGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.AlphaGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.AlphaGrammar.exactForm c ++ "\t" ++ SFT.Physics.AlphaGrammar.decisionReason c)


  for c in SFT.Physics.LeptonGrammar.candidates do
    SFT.Host.EntryIO.println ("LeptonGrammar\t" ++ SFT.Physics.LeptonGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.LeptonGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.LeptonGrammar.exactForm c ++ "\t" ++ SFT.Physics.LeptonGrammar.decisionReason c)


  for c in SFT.Physics.TerminalGrammar.candidates do
    SFT.Host.EntryIO.println ("TerminalGrammar\t" ++ SFT.Physics.TerminalGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TerminalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TerminalGrammar.exactForm c ++ "\t" ++ SFT.Physics.TerminalGrammar.decisionReason c)


  for c in SFT.Physics.MixingGrammar.candidates do
    SFT.Host.EntryIO.println ("MixingGrammar\t" ++ SFT.Physics.MixingGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MixingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MixingGrammar.exactForm c ++ "\t" ++ SFT.Physics.MixingGrammar.decisionReason c)


  for c in SFT.Computation.SynchronizationGrammar.candidates do
    SFT.Host.EntryIO.println ("SynchronizationGrammar\t" ++ SFT.Computation.SynchronizationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.SynchronizationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.SynchronizationGrammar.exactForm c ++ "\t" ++ SFT.Computation.SynchronizationGrammar.decisionReason c)


  for c in SFT.Computation.CommunicationGrammar.candidates do
    SFT.Host.EntryIO.println ("CommunicationGrammar\t" ++ SFT.Computation.CommunicationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.CommunicationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.CommunicationGrammar.exactForm c ++ "\t" ++ SFT.Computation.CommunicationGrammar.decisionReason c)


  for c in SFT.Computation.DistributedOrderGrammar.candidates do
    SFT.Host.EntryIO.println ("DistributedOrderGrammar\t" ++ SFT.Computation.DistributedOrderGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.DistributedOrderGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.DistributedOrderGrammar.exactForm c ++ "\t" ++ SFT.Computation.DistributedOrderGrammar.decisionReason c)


  for c in SFT.Computation.ConsensusGrammar.candidates do
    SFT.Host.EntryIO.println ("ConsensusGrammar\t" ++ SFT.Computation.ConsensusGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ConsensusGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ConsensusGrammar.exactForm c ++ "\t" ++ SFT.Computation.ConsensusGrammar.decisionReason c)


  for c in SFT.Computation.AgreementImpossibilityGrammar.candidates do
    SFT.Host.EntryIO.println ("AgreementImpossibilityGrammar\t" ++ SFT.Computation.AgreementImpossibilityGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.AgreementImpossibilityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.AgreementImpossibilityGrammar.exactForm c ++ "\t" ++ SFT.Computation.AgreementImpossibilityGrammar.decisionReason c)


  for c in SFT.Computation.ReplicationGrammar.candidates do
    SFT.Host.EntryIO.println ("ReplicationGrammar\t" ++ SFT.Computation.ReplicationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ReplicationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ReplicationGrammar.exactForm c ++ "\t" ++ SFT.Computation.ReplicationGrammar.decisionReason c)


  for c in SFT.Computation.FaultModelGrammar.candidates do
    SFT.Host.EntryIO.println ("FaultModelGrammar\t" ++ SFT.Computation.FaultModelGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.FaultModelGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.FaultModelGrammar.exactForm c ++ "\t" ++ SFT.Computation.FaultModelGrammar.decisionReason c)


  for c in SFT.Computation.DistributedKnowledgeGrammar.candidates do
    SFT.Host.EntryIO.println ("DistributedKnowledgeGrammar\t" ++ SFT.Computation.DistributedKnowledgeGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.DistributedKnowledgeGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.DistributedKnowledgeGrammar.exactForm c ++ "\t" ++ SFT.Computation.DistributedKnowledgeGrammar.decisionReason c)


  for c in SFT.Computation.LocalityGrammar.candidates do
    SFT.Host.EntryIO.println ("LocalityGrammar\t" ++ SFT.Computation.LocalityGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.LocalityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.LocalityGrammar.exactForm c ++ "\t" ++ SFT.Computation.LocalityGrammar.decisionReason c)


  for c in SFT.Computation.NetworkComputationGrammar.candidates do
    SFT.Host.EntryIO.println ("NetworkComputationGrammar\t" ++ SFT.Computation.NetworkComputationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.NetworkComputationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.NetworkComputationGrammar.exactForm c ++ "\t" ++ SFT.Computation.NetworkComputationGrammar.decisionReason c)


  for c in SFT.Computation.OneWaynessGrammar.candidates do
    SFT.Host.EntryIO.println ("OneWaynessGrammar\t" ++ SFT.Computation.OneWaynessGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.OneWaynessGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.OneWaynessGrammar.exactForm c ++ "\t" ++ SFT.Computation.OneWaynessGrammar.decisionReason c)



private def parityPart5 : IO Unit := do
  for c in SFT.Computation.SecrecyGrammar.candidates do
    SFT.Host.EntryIO.println ("SecrecyGrammar\t" ++ SFT.Computation.SecrecyGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.SecrecyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.SecrecyGrammar.exactForm c ++ "\t" ++ SFT.Computation.SecrecyGrammar.decisionReason c)


  for c in SFT.Computation.IntegrityGrammar.candidates do
    SFT.Host.EntryIO.println ("IntegrityGrammar\t" ++ SFT.Computation.IntegrityGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.IntegrityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.IntegrityGrammar.exactForm c ++ "\t" ++ SFT.Computation.IntegrityGrammar.decisionReason c)


  for c in SFT.Computation.AuthenticationGrammar.candidates do
    SFT.Host.EntryIO.println ("AuthenticationGrammar\t" ++ SFT.Computation.AuthenticationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.AuthenticationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.AuthenticationGrammar.exactForm c ++ "\t" ++ SFT.Computation.AuthenticationGrammar.decisionReason c)


  for c in SFT.Computation.HashingGrammar.candidates do
    SFT.Host.EntryIO.println ("HashingGrammar\t" ++ SFT.Computation.HashingGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.HashingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.HashingGrammar.exactForm c ++ "\t" ++ SFT.Computation.HashingGrammar.decisionReason c)


  for c in SFT.Computation.CommitmentGrammar.candidates do
    SFT.Host.EntryIO.println ("CommitmentGrammar\t" ++ SFT.Computation.CommitmentGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.CommitmentGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.CommitmentGrammar.exactForm c ++ "\t" ++ SFT.Computation.CommitmentGrammar.decisionReason c)


  for c in SFT.Computation.SignatureGrammar.candidates do
    SFT.Host.EntryIO.println ("SignatureGrammar\t" ++ SFT.Computation.SignatureGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.SignatureGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.SignatureGrammar.exactForm c ++ "\t" ++ SFT.Computation.SignatureGrammar.decisionReason c)


  for c in SFT.Computation.ProofKnowledgeGrammar.candidates do
    SFT.Host.EntryIO.println ("ProofKnowledgeGrammar\t" ++ SFT.Computation.ProofKnowledgeGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ProofKnowledgeGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ProofKnowledgeGrammar.exactForm c ++ "\t" ++ SFT.Computation.ProofKnowledgeGrammar.decisionReason c)


  for c in SFT.Computation.ZeroKnowledgeGrammar.candidates do
    SFT.Host.EntryIO.println ("ZeroKnowledgeGrammar\t" ++ SFT.Computation.ZeroKnowledgeGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ZeroKnowledgeGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ZeroKnowledgeGrammar.exactForm c ++ "\t" ++ SFT.Computation.ZeroKnowledgeGrammar.decisionReason c)


  for c in SFT.Computation.MultipartyGrammar.candidates do
    SFT.Host.EntryIO.println ("MultipartyGrammar\t" ++ SFT.Computation.MultipartyGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.MultipartyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.MultipartyGrammar.exactForm c ++ "\t" ++ SFT.Computation.MultipartyGrammar.decisionReason c)


  for c in SFT.Computation.AdversarialGrammar.candidates do
    SFT.Host.EntryIO.println ("AdversarialGrammar\t" ++ SFT.Computation.AdversarialGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.AdversarialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.AdversarialGrammar.exactForm c ++ "\t" ++ SFT.Computation.AdversarialGrammar.decisionReason c)


  for c in SFT.Computation.SecurityDefinitionGrammar.candidates do
    SFT.Host.EntryIO.println ("SecurityDefinitionGrammar\t" ++ SFT.Computation.SecurityDefinitionGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.SecurityDefinitionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.SecurityDefinitionGrammar.exactForm c ++ "\t" ++ SFT.Computation.SecurityDefinitionGrammar.decisionReason c)


  for c in SFT.Computation.PostQuantumBoundaryGrammar.candidates do
    SFT.Host.EntryIO.println ("PostQuantumBoundaryGrammar\t" ++ SFT.Computation.PostQuantumBoundaryGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.PostQuantumBoundaryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.PostQuantumBoundaryGrammar.exactForm c ++ "\t" ++ SFT.Computation.PostQuantumBoundaryGrammar.decisionReason c)


  for c in SFT.Computation.InferenceGrammar.candidates do
    SFT.Host.EntryIO.println ("InferenceGrammar\t" ++ SFT.Computation.InferenceGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.InferenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.InferenceGrammar.exactForm c ++ "\t" ++ SFT.Computation.InferenceGrammar.decisionReason c)


  for c in SFT.Computation.ClassificationPredictionGrammar.candidates do
    SFT.Host.EntryIO.println ("ClassificationPredictionGrammar\t" ++ SFT.Computation.ClassificationPredictionGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ClassificationPredictionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ClassificationPredictionGrammar.exactForm c ++ "\t" ++ SFT.Computation.ClassificationPredictionGrammar.decisionReason c)


  for c in SFT.Computation.RepresentationLearningGrammar.candidates do
    SFT.Host.EntryIO.println ("RepresentationLearningGrammar\t" ++ SFT.Computation.RepresentationLearningGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.RepresentationLearningGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.RepresentationLearningGrammar.exactForm c ++ "\t" ++ SFT.Computation.RepresentationLearningGrammar.decisionReason c)


  for c in SFT.Computation.GeneralizationGrammar.candidates do
    SFT.Host.EntryIO.println ("GeneralizationGrammar\t" ++ SFT.Computation.GeneralizationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.GeneralizationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.GeneralizationGrammar.exactForm c ++ "\t" ++ SFT.Computation.GeneralizationGrammar.decisionReason c)


  for c in SFT.Computation.SampleComplexityGrammar.candidates do
    SFT.Host.EntryIO.println ("SampleComplexityGrammar\t" ++ SFT.Computation.SampleComplexityGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.SampleComplexityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.SampleComplexityGrammar.exactForm c ++ "\t" ++ SFT.Computation.SampleComplexityGrammar.decisionReason c)


  for c in SFT.Computation.LearningOptimizationGrammar.candidates do
    SFT.Host.EntryIO.println ("LearningOptimizationGrammar\t" ++ SFT.Computation.LearningOptimizationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.LearningOptimizationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.LearningOptimizationGrammar.exactForm c ++ "\t" ++ SFT.Computation.LearningOptimizationGrammar.decisionReason c)


  for c in SFT.Computation.ComputationalInductionGrammar.candidates do
    SFT.Host.EntryIO.println ("ComputationalInductionGrammar\t" ++ SFT.Computation.ComputationalInductionGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ComputationalInductionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ComputationalInductionGrammar.exactForm c ++ "\t" ++ SFT.Computation.ComputationalInductionGrammar.decisionReason c)


  for c in SFT.Computation.SearchPlanningGrammar.candidates do
    SFT.Host.EntryIO.println ("SearchPlanningGrammar\t" ++ SFT.Computation.SearchPlanningGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.SearchPlanningGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.SearchPlanningGrammar.exactForm c ++ "\t" ++ SFT.Computation.SearchPlanningGrammar.decisionReason c)


  for c in SFT.Computation.ReinforcementGrammar.candidates do
    SFT.Host.EntryIO.println ("ReinforcementGrammar\t" ++ SFT.Computation.ReinforcementGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ReinforcementGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ReinforcementGrammar.exactForm c ++ "\t" ++ SFT.Computation.ReinforcementGrammar.decisionReason c)


  for c in SFT.Computation.MultiAgentGrammar.candidates do
    SFT.Host.EntryIO.println ("MultiAgentGrammar\t" ++ SFT.Computation.MultiAgentGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.MultiAgentGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.MultiAgentGrammar.exactForm c ++ "\t" ++ SFT.Computation.MultiAgentGrammar.decisionReason c)


  for c in SFT.Computation.AdaptationGrammar.candidates do
    SFT.Host.EntryIO.println ("AdaptationGrammar\t" ++ SFT.Computation.AdaptationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.AdaptationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.AdaptationGrammar.exactForm c ++ "\t" ++ SFT.Computation.AdaptationGrammar.decisionReason c)


  for c in SFT.Computation.LearningLimitsGrammar.candidates do
    SFT.Host.EntryIO.println ("LearningLimitsGrammar\t" ++ SFT.Computation.LearningLimitsGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.LearningLimitsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.LearningLimitsGrammar.exactForm c ++ "\t" ++ SFT.Computation.LearningLimitsGrammar.decisionReason c)



private def parityPart6 : IO Unit := do
  for c in SFT.Computation.InterpretabilityGrammar.candidates do
    SFT.Host.EntryIO.println ("InterpretabilityGrammar\t" ++ SFT.Computation.InterpretabilityGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.InterpretabilityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.InterpretabilityGrammar.exactForm c ++ "\t" ++ SFT.Computation.InterpretabilityGrammar.decisionReason c)


  for c in SFT.Computation.ClassicalLearningGrammar.candidates do
    SFT.Host.EntryIO.println ("ClassicalLearningGrammar\t" ++ SFT.Computation.ClassicalLearningGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ClassicalLearningGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ClassicalLearningGrammar.exactForm c ++ "\t" ++ SFT.Computation.ClassicalLearningGrammar.decisionReason c)


  for c in SFT.Physics.CapabilityGrammar.candidates do
    SFT.Host.EntryIO.println ("CapabilityGrammar\t" ++ SFT.Physics.CapabilityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CapabilityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CapabilityGrammar.exactForm c ++ "\t" ++ SFT.Physics.CapabilityGrammar.decisionReason c)

  for c in SFT.Computation.ExactApproximateGrammar.candidates do
    SFT.Host.EntryIO.println ("ExactApproximateGrammar\t" ++ SFT.Computation.ExactApproximateGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ExactApproximateGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ExactApproximateGrammar.exactForm c ++ "\t" ++ SFT.Computation.ExactApproximateGrammar.decisionReason c)

  for c in SFT.Computation.StabilityGrammar.candidates do
    SFT.Host.EntryIO.println ("StabilityGrammar\t" ++ SFT.Computation.StabilityGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.StabilityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.StabilityGrammar.exactForm c ++ "\t" ++ SFT.Computation.StabilityGrammar.decisionReason c)

  for c in SFT.Computation.ErrorPropagationGrammar.candidates do
    SFT.Host.EntryIO.println ("ErrorPropagationGrammar\t" ++ SFT.Computation.ErrorPropagationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ErrorPropagationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ErrorPropagationGrammar.exactForm c ++ "\t" ++ SFT.Computation.ErrorPropagationGrammar.decisionReason c)

  for c in SFT.Computation.DiscretizationGrammar.candidates do
    SFT.Host.EntryIO.println ("DiscretizationGrammar\t" ++ SFT.Computation.DiscretizationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.DiscretizationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.DiscretizationGrammar.exactForm c ++ "\t" ++ SFT.Computation.DiscretizationGrammar.decisionReason c)

  for c in SFT.Computation.ConvergenceGrammar.candidates do
    SFT.Host.EntryIO.println ("ConvergenceGrammar\t" ++ SFT.Computation.ConvergenceGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ConvergenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ConvergenceGrammar.exactForm c ++ "\t" ++ SFT.Computation.ConvergenceGrammar.decisionReason c)

  for c in SFT.Computation.ScientificSymbolicGrammar.candidates do
    SFT.Host.EntryIO.println ("ScientificSymbolicGrammar\t" ++ SFT.Computation.ScientificSymbolicGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ScientificSymbolicGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ScientificSymbolicGrammar.exactForm c ++ "\t" ++ SFT.Computation.ScientificSymbolicGrammar.decisionReason c)

  for c in SFT.Computation.SimulationGrammar.candidates do
    SFT.Host.EntryIO.println ("SimulationGrammar\t" ++ SFT.Computation.SimulationGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.SimulationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.SimulationGrammar.exactForm c ++ "\t" ++ SFT.Computation.SimulationGrammar.decisionReason c)

  for c in SFT.Computation.ComputationalDynamicsGrammar.candidates do
    SFT.Host.EntryIO.println ("ComputationalDynamicsGrammar\t" ++ SFT.Computation.ComputationalDynamicsGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ComputationalDynamicsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ComputationalDynamicsGrammar.exactForm c ++ "\t" ++ SFT.Computation.ComputationalDynamicsGrammar.decisionReason c)

  for c in SFT.Computation.InverseProblemGrammar.candidates do
    SFT.Host.EntryIO.println ("InverseProblemGrammar\t" ++ SFT.Computation.InverseProblemGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.InverseProblemGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.InverseProblemGrammar.exactForm c ++ "\t" ++ SFT.Computation.InverseProblemGrammar.decisionReason c)

  for c in SFT.Computation.ComputationalStatisticsGrammar.candidates do
    SFT.Host.EntryIO.println ("ComputationalStatisticsGrammar\t" ++ SFT.Computation.ComputationalStatisticsGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ComputationalStatisticsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ComputationalStatisticsGrammar.exactForm c ++ "\t" ++ SFT.Computation.ComputationalStatisticsGrammar.decisionReason c)

  for c in SFT.Computation.HighDimensionalGrammar.candidates do
    SFT.Host.EntryIO.println ("HighDimensionalGrammar\t" ++ SFT.Computation.HighDimensionalGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.HighDimensionalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.HighDimensionalGrammar.exactForm c ++ "\t" ++ SFT.Computation.HighDimensionalGrammar.decisionReason c)

  for c in SFT.Computation.ManyBodyGrammar.candidates do
    SFT.Host.EntryIO.println ("ManyBodyGrammar\t" ++ SFT.Computation.ManyBodyGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.ManyBodyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.ManyBodyGrammar.exactForm c ++ "\t" ++ SFT.Computation.ManyBodyGrammar.decisionReason c)

  for c in SFT.Computation.MathematicalModellingGrammar.candidates do
    SFT.Host.EntryIO.println ("MathematicalModellingGrammar\t" ++ SFT.Computation.MathematicalModellingGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.MathematicalModellingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.MathematicalModellingGrammar.exactForm c ++ "\t" ++ SFT.Computation.MathematicalModellingGrammar.decisionReason c)

  for c in SFT.QuantumComputation.ReversibleGrammar.candidates do
    SFT.Host.EntryIO.println ("ReversibleGrammar\t" ++ SFT.QuantumComputation.ReversibleGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.ReversibleGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.ReversibleGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.ReversibleGrammar.decisionReason c)

  for c in SFT.QuantumComputation.InformationUnitGrammar.candidates do
    SFT.Host.EntryIO.println ("InformationUnitGrammar\t" ++ SFT.QuantumComputation.InformationUnitGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.InformationUnitGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.InformationUnitGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.InformationUnitGrammar.decisionReason c)

  for c in SFT.QuantumComputation.StateCompositionGrammar.candidates do
    SFT.Host.EntryIO.println ("StateCompositionGrammar\t" ++ SFT.QuantumComputation.StateCompositionGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.StateCompositionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.StateCompositionGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.StateCompositionGrammar.decisionReason c)

  for c in SFT.QuantumComputation.SuperpositionGrammar.candidates do
    SFT.Host.EntryIO.println ("SuperpositionGrammar\t" ++ SFT.QuantumComputation.SuperpositionGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.SuperpositionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.SuperpositionGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.SuperpositionGrammar.decisionReason c)

  for c in SFT.QuantumComputation.PhaseInterferenceGrammar.candidates do
    SFT.Host.EntryIO.println ("PhaseInterferenceGrammar\t" ++ SFT.QuantumComputation.PhaseInterferenceGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.PhaseInterferenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.PhaseInterferenceGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.PhaseInterferenceGrammar.decisionReason c)

  for c in SFT.QuantumComputation.EntanglementGrammar.candidates do
    SFT.Host.EntryIO.println ("EntanglementGrammar\t" ++ SFT.QuantumComputation.EntanglementGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.EntanglementGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.EntanglementGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.EntanglementGrammar.decisionReason c)

  for c in SFT.QuantumComputation.MeasurementGrammar.candidates do
    SFT.Host.EntryIO.println ("MeasurementGrammar\t" ++ SFT.QuantumComputation.MeasurementGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.MeasurementGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.MeasurementGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.MeasurementGrammar.decisionReason c)

  for c in SFT.QuantumComputation.GateLawGrammar.candidates do
    SFT.Host.EntryIO.println ("GateLawGrammar\t" ++ SFT.QuantumComputation.GateLawGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.GateLawGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.GateLawGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.GateLawGrammar.decisionReason c)


private def parityPart7 : IO Unit := do
  for c in SFT.QuantumComputation.CircuitGrammar.candidates do
    SFT.Host.EntryIO.println ("CircuitGrammar\t" ++ SFT.QuantumComputation.CircuitGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.CircuitGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.CircuitGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.CircuitGrammar.decisionReason c)

  for c in SFT.QuantumComputation.UniversalityGrammar.candidates do
    SFT.Host.EntryIO.println ("UniversalityGrammar\t" ++ SFT.QuantumComputation.UniversalityGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.UniversalityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.UniversalityGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.UniversalityGrammar.decisionReason c)

  for c in SFT.QuantumComputation.AlgorithmsGrammar.candidates do
    SFT.Host.EntryIO.println ("AlgorithmsGrammar\t" ++ SFT.QuantumComputation.AlgorithmsGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.AlgorithmsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.AlgorithmsGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.AlgorithmsGrammar.decisionReason c)

  for c in SFT.QuantumComputation.ComplexityGrammar.candidates do
    SFT.Host.EntryIO.println ("ComplexityGrammar\t" ++ SFT.QuantumComputation.ComplexityGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.ComplexityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.ComplexityGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.ComplexityGrammar.decisionReason c)

  for c in SFT.QuantumComputation.CommunicationGrammar.candidates do
    SFT.Host.EntryIO.println ("CommunicationGrammar\t" ++ SFT.QuantumComputation.CommunicationGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.CommunicationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.CommunicationGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.CommunicationGrammar.decisionReason c)

  for c in SFT.QuantumComputation.CodingGrammar.candidates do
    SFT.Host.EntryIO.println ("CodingGrammar\t" ++ SFT.QuantumComputation.CodingGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.CodingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.CodingGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.CodingGrammar.decisionReason c)

  for c in SFT.QuantumComputation.ErrorCorrectionGrammar.candidates do
    SFT.Host.EntryIO.println ("ErrorCorrectionGrammar\t" ++ SFT.QuantumComputation.ErrorCorrectionGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.ErrorCorrectionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.ErrorCorrectionGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.ErrorCorrectionGrammar.decisionReason c)

  for c in SFT.QuantumComputation.FaultToleranceGrammar.candidates do
    SFT.Host.EntryIO.println ("FaultToleranceGrammar\t" ++ SFT.QuantumComputation.FaultToleranceGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.FaultToleranceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.FaultToleranceGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.FaultToleranceGrammar.decisionReason c)

  for c in SFT.QuantumComputation.SimulationGrammar.candidates do
    SFT.Host.EntryIO.println ("SimulationGrammar\t" ++ SFT.QuantumComputation.SimulationGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.SimulationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.SimulationGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.SimulationGrammar.decisionReason c)

  for c in SFT.QuantumComputation.VerificationGrammar.candidates do
    SFT.Host.EntryIO.println ("VerificationGrammar\t" ++ SFT.QuantumComputation.VerificationGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.VerificationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.VerificationGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.VerificationGrammar.decisionReason c)

  for c in SFT.QuantumComputation.LearningGrammar.candidates do
    SFT.Host.EntryIO.println ("LearningGrammar\t" ++ SFT.QuantumComputation.LearningGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.LearningGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.LearningGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.LearningGrammar.decisionReason c)

  for c in SFT.QuantumComputation.ClassicalCorrespondenceGrammar.candidates do
    SFT.Host.EntryIO.println ("ClassicalCorrespondenceGrammar\t" ++ SFT.QuantumComputation.ClassicalCorrespondenceGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.ClassicalCorrespondenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.ClassicalCorrespondenceGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.ClassicalCorrespondenceGrammar.decisionReason c)

  for c in SFT.QuantumComputation.LimitsGrammar.candidates do
    SFT.Host.EntryIO.println ("LimitsGrammar\t" ++ SFT.QuantumComputation.LimitsGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.LimitsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.LimitsGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.LimitsGrammar.decisionReason c)

  for c in SFT.Physics.TargetCustodyGrammar.candidates do
    SFT.Host.EntryIO.println ("TargetCustodyGrammar\t" ++ SFT.Physics.TargetCustodyGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TargetCustodyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TargetCustodyGrammar.exactForm c ++ "\t" ++ SFT.Physics.TargetCustodyGrammar.decisionReason c)

  for c in SFT.Physics.HostileGrammar.candidates do
    SFT.Host.EntryIO.println ("HostileGrammar\t" ++ SFT.Physics.HostileGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.HostileGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.HostileGrammar.exactForm c ++ "\t" ++ SFT.Physics.HostileGrammar.decisionReason c)

  for c in SFT.Physics.ObservationGrammar.candidates do
    SFT.Host.EntryIO.println ("ObservationGrammar\t" ++ SFT.Physics.ObservationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ObservationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ObservationGrammar.exactForm c ++ "\t" ++ SFT.Physics.ObservationGrammar.decisionReason c)


  for c in SFT.Physics.VacuumFloorGrammar.candidates do
    SFT.Host.EntryIO.println ("VacuumFloorGrammar\t" ++ SFT.Physics.VacuumFloorGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.VacuumFloorGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.VacuumFloorGrammar.exactForm c ++ "\t" ++ SFT.Physics.VacuumFloorGrammar.decisionReason c)

  for c in SFT.Physics.QuarkChannelsGrammar.candidates do
    SFT.Host.EntryIO.println ("QuarkChannelsGrammar\t" ++ SFT.Physics.QuarkChannelsGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.QuarkChannelsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.QuarkChannelsGrammar.exactForm c ++ "\t" ++ SFT.Physics.QuarkChannelsGrammar.decisionReason c)

  for c in SFT.Physics.QuarkCubicsGrammar.candidates do
    SFT.Host.EntryIO.println ("QuarkCubicsGrammar\t" ++ SFT.Physics.QuarkCubicsGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.QuarkCubicsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.QuarkCubicsGrammar.exactForm c ++ "\t" ++ SFT.Physics.QuarkCubicsGrammar.decisionReason c)


  for c in SFT.Mathematics.OrbitGrammar.candidates do
    SFT.Host.EntryIO.println ("OrbitGrammar\t" ++ SFT.Mathematics.OrbitGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.OrbitGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.OrbitGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.OrbitGrammar.decisionReason c)

  for c in SFT.Physics.ForceLadderGrammar.candidates do
    SFT.Host.EntryIO.println ("ForceLadderGrammar\t" ++ SFT.Physics.ForceLadderGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ForceLadderGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ForceLadderGrammar.exactForm c ++ "\t" ++ SFT.Physics.ForceLadderGrammar.decisionReason c)

  for c in SFT.Physics.PlanckBaseGrammar.candidates do
    SFT.Host.EntryIO.println ("PlanckBaseGrammar\t" ++ SFT.Physics.PlanckBaseGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PlanckBaseGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PlanckBaseGrammar.exactForm c ++ "\t" ++ SFT.Physics.PlanckBaseGrammar.decisionReason c)


  for c in SFT.Mathematics.ExactRelationsGrammar.candidates do
    SFT.Host.EntryIO.println ("ExactRelationsGrammar\t" ++ SFT.Mathematics.ExactRelationsGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.ExactRelationsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.ExactRelationsGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.ExactRelationsGrammar.decisionReason c)


  for c in SFT.Mathematics.LimitContinuumGrammar.candidates do
    SFT.Host.EntryIO.println ("LimitContinuumGrammar\t" ++ SFT.Mathematics.LimitContinuumGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.LimitContinuumGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.LimitContinuumGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.LimitContinuumGrammar.decisionReason c)



private def parityPart8 : IO Unit := do
  for c in SFT.Physics.VacuumOddGrammar.candidates do
    SFT.Host.EntryIO.println ("VacuumOddGrammar\t" ++ SFT.Physics.VacuumOddGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.VacuumOddGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.VacuumOddGrammar.exactForm c ++ "\t" ++ SFT.Physics.VacuumOddGrammar.decisionReason c)

  for c in SFT.Physics.QuantityGrammar.candidates do
    SFT.Host.EntryIO.println ("QuantityGrammar\t" ++ SFT.Physics.QuantityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.QuantityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.QuantityGrammar.exactForm c ++ "\t" ++ SFT.Physics.QuantityGrammar.decisionReason c)

  for c in SFT.Physics.DimensionGrammar.candidates do
    SFT.Host.EntryIO.println ("DimensionGrammar\t" ++ SFT.Physics.DimensionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DimensionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DimensionGrammar.exactForm c ++ "\t" ++ SFT.Physics.DimensionGrammar.decisionReason c)

  for c in SFT.Physics.UnitGrammar.candidates do
    SFT.Host.EntryIO.println ("UnitGrammar\t" ++ SFT.Physics.UnitGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.UnitGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.UnitGrammar.exactForm c ++ "\t" ++ SFT.Physics.UnitGrammar.decisionReason c)

  for c in SFT.Physics.RealizationGrammar.candidates do
    SFT.Host.EntryIO.println ("RealizationGrammar\t" ++ SFT.Physics.RealizationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.RealizationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.RealizationGrammar.exactForm c ++ "\t" ++ SFT.Physics.RealizationGrammar.decisionReason c)

  for c in SFT.Physics.ValueRecordGrammar.candidates do
    SFT.Host.EntryIO.println ("ValueRecordGrammar\t" ++ SFT.Physics.ValueRecordGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ValueRecordGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ValueRecordGrammar.exactForm c ++ "\t" ++ SFT.Physics.ValueRecordGrammar.decisionReason c)

  for c in SFT.Physics.UncertaintyGrammar.candidates do
    SFT.Host.EntryIO.println ("UncertaintyGrammar\t" ++ SFT.Physics.UncertaintyGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.UncertaintyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.UncertaintyGrammar.exactForm c ++ "\t" ++ SFT.Physics.UncertaintyGrammar.decisionReason c)

  for c in SFT.Physics.CalibrationGrammar.candidates do
    SFT.Host.EntryIO.println ("CalibrationGrammar\t" ++ SFT.Physics.CalibrationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CalibrationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CalibrationGrammar.exactForm c ++ "\t" ++ SFT.Physics.CalibrationGrammar.decisionReason c)

  for c in SFT.Physics.ConsistencyGrammar.candidates do
    SFT.Host.EntryIO.println ("ConsistencyGrammar\t" ++ SFT.Physics.ConsistencyGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ConsistencyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ConsistencyGrammar.exactForm c ++ "\t" ++ SFT.Physics.ConsistencyGrammar.decisionReason c)

  for c in SFT.Physics.EventGrammar.candidates do
    SFT.Host.EntryIO.println ("EventGrammar\t" ++ SFT.Physics.EventGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.EventGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.EventGrammar.exactForm c ++ "\t" ++ SFT.Physics.EventGrammar.decisionReason c)

  for c in SFT.Physics.DurationGrammar.candidates do
    SFT.Host.EntryIO.println ("DurationGrammar\t" ++ SFT.Physics.DurationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DurationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DurationGrammar.exactForm c ++ "\t" ++ SFT.Physics.DurationGrammar.decisionReason c)

  for c in SFT.Physics.DisplacementGrammar.candidates do
    SFT.Host.EntryIO.println ("DisplacementGrammar\t" ++ SFT.Physics.DisplacementGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DisplacementGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DisplacementGrammar.exactForm c ++ "\t" ++ SFT.Physics.DisplacementGrammar.decisionReason c)

  for c in SFT.Physics.VelocityGrammar.candidates do
    SFT.Host.EntryIO.println ("VelocityGrammar\t" ++ SFT.Physics.VelocityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.VelocityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.VelocityGrammar.exactForm c ++ "\t" ++ SFT.Physics.VelocityGrammar.decisionReason c)

  for c in SFT.Physics.DarkBaryonGrammar.candidates do
    SFT.Host.EntryIO.println ("DarkBaryonGrammar\t" ++ SFT.Physics.DarkBaryonGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DarkBaryonGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DarkBaryonGrammar.exactForm c ++ "\t" ++ SFT.Physics.DarkBaryonGrammar.decisionReason c)

  for c in SFT.Physics.AccelerationGrammar.candidates do
    SFT.Host.EntryIO.println ("AccelerationGrammar\t" ++ SFT.Physics.AccelerationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.AccelerationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.AccelerationGrammar.exactForm c ++ "\t" ++ SFT.Physics.AccelerationGrammar.decisionReason c)

  for c in SFT.Physics.InertiaGrammar.candidates do
    SFT.Host.EntryIO.println ("InertiaGrammar\t" ++ SFT.Physics.InertiaGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.InertiaGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.InertiaGrammar.exactForm c ++ "\t" ++ SFT.Physics.InertiaGrammar.decisionReason c)

  for c in SFT.Physics.MomentumGrammar.candidates do
    SFT.Host.EntryIO.println ("MomentumGrammar\t" ++ SFT.Physics.MomentumGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MomentumGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MomentumGrammar.exactForm c ++ "\t" ++ SFT.Physics.MomentumGrammar.decisionReason c)

  for c in SFT.Physics.ForceGrammar.candidates do
    SFT.Host.EntryIO.println ("ForceGrammar\t" ++ SFT.Physics.ForceGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ForceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ForceGrammar.exactForm c ++ "\t" ++ SFT.Physics.ForceGrammar.decisionReason c)

  for c in SFT.Physics.WorkEnergyGrammar.candidates do
    SFT.Host.EntryIO.println ("WorkEnergyGrammar\t" ++ SFT.Physics.WorkEnergyGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.WorkEnergyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.WorkEnergyGrammar.exactForm c ++ "\t" ++ SFT.Physics.WorkEnergyGrammar.decisionReason c)

  for c in SFT.Physics.PowerGrammar.candidates do
    SFT.Host.EntryIO.println ("PowerGrammar\t" ++ SFT.Physics.PowerGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PowerGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PowerGrammar.exactForm c ++ "\t" ++ SFT.Physics.PowerGrammar.decisionReason c)

  for c in SFT.Physics.AngularMotionGrammar.candidates do
    SFT.Host.EntryIO.println ("AngularMotionGrammar\t" ++ SFT.Physics.AngularMotionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.AngularMotionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.AngularMotionGrammar.exactForm c ++ "\t" ++ SFT.Physics.AngularMotionGrammar.decisionReason c)

  for c in SFT.Physics.AngularMomentumGrammar.candidates do
    SFT.Host.EntryIO.println ("AngularMomentumGrammar\t" ++ SFT.Physics.AngularMomentumGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.AngularMomentumGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.AngularMomentumGrammar.exactForm c ++ "\t" ++ SFT.Physics.AngularMomentumGrammar.decisionReason c)

  for c in SFT.Physics.CompositeCentreGrammar.candidates do
    SFT.Host.EntryIO.println ("CompositeCentreGrammar\t" ++ SFT.Physics.CompositeCentreGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CompositeCentreGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CompositeCentreGrammar.exactForm c ++ "\t" ++ SFT.Physics.CompositeCentreGrammar.decisionReason c)

  for c in SFT.Physics.ConservationGrammar.candidates do
    SFT.Host.EntryIO.println ("ConservationGrammar\t" ++ SFT.Physics.ConservationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ConservationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ConservationGrammar.exactForm c ++ "\t" ++ SFT.Physics.ConservationGrammar.decisionReason c)


private def parityPart9 : IO Unit := do
  for c in SFT.Physics.ConstraintOscillationGrammar.candidates do
    SFT.Host.EntryIO.println ("ConstraintOscillationGrammar\t" ++ SFT.Physics.ConstraintOscillationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ConstraintOscillationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ConstraintOscillationGrammar.exactForm c ++ "\t" ++ SFT.Physics.ConstraintOscillationGrammar.decisionReason c)

  for c in SFT.Physics.SourceResponseGrammar.candidates do
    SFT.Host.EntryIO.println ("SourceResponseGrammar\t" ++ SFT.Physics.SourceResponseGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SourceResponseGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SourceResponseGrammar.exactForm c ++ "\t" ++ SFT.Physics.SourceResponseGrammar.decisionReason c)

  for c in SFT.Physics.GeometricDilutionGrammar.candidates do
    SFT.Host.EntryIO.println ("GeometricDilutionGrammar\t" ++ SFT.Physics.GeometricDilutionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GeometricDilutionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GeometricDilutionGrammar.exactForm c ++ "\t" ++ SFT.Physics.GeometricDilutionGrammar.decisionReason c)

  for c in SFT.Physics.GravitationGrammar.candidates do
    SFT.Host.EntryIO.println ("GravitationGrammar\t" ++ SFT.Physics.GravitationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravitationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravitationGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravitationGrammar.decisionReason c)

  for c in SFT.Physics.ElectricDistinctionGrammar.candidates do
    SFT.Host.EntryIO.println ("ElectricDistinctionGrammar\t" ++ SFT.Physics.ElectricDistinctionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ElectricDistinctionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ElectricDistinctionGrammar.exactForm c ++ "\t" ++ SFT.Physics.ElectricDistinctionGrammar.decisionReason c)

  for c in SFT.Physics.ElectricPotentialGrammar.candidates do
    SFT.Host.EntryIO.println ("ElectricPotentialGrammar\t" ++ SFT.Physics.ElectricPotentialGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ElectricPotentialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ElectricPotentialGrammar.exactForm c ++ "\t" ++ SFT.Physics.ElectricPotentialGrammar.decisionReason c)

  for c in SFT.Physics.HubbleGrammar.candidates do
    SFT.Host.EntryIO.println ("HubbleGrammar\t" ++ SFT.Physics.HubbleGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.HubbleGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.HubbleGrammar.exactForm c ++ "\t" ++ SFT.Physics.HubbleGrammar.decisionReason c)

  for c in SFT.Physics.MagneticGrammar.candidates do
    SFT.Host.EntryIO.println ("MagneticGrammar\t" ++ SFT.Physics.MagneticGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MagneticGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MagneticGrammar.exactForm c ++ "\t" ++ SFT.Physics.MagneticGrammar.decisionReason c)

  for c in SFT.Physics.InductionGrammar.candidates do
    SFT.Host.EntryIO.println ("InductionGrammar\t" ++ SFT.Physics.InductionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.InductionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.InductionGrammar.exactForm c ++ "\t" ++ SFT.Physics.InductionGrammar.decisionReason c)

  for c in SFT.Physics.ElectromagneticGrammar.candidates do
    SFT.Host.EntryIO.println ("ElectromagneticGrammar\t" ++ SFT.Physics.ElectromagneticGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ElectromagneticGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ElectromagneticGrammar.exactForm c ++ "\t" ++ SFT.Physics.ElectromagneticGrammar.decisionReason c)

  for c in SFT.Physics.GaugeEquivalenceGrammar.candidates do
    SFT.Host.EntryIO.println ("GaugeEquivalenceGrammar\t" ++ SFT.Physics.GaugeEquivalenceGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GaugeEquivalenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GaugeEquivalenceGrammar.exactForm c ++ "\t" ++ SFT.Physics.GaugeEquivalenceGrammar.decisionReason c)

  for c in SFT.Physics.LocalityGrammar.candidates do
    SFT.Host.EntryIO.println ("LocalityGrammar\t" ++ SFT.Physics.LocalityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.LocalityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.LocalityGrammar.exactForm c ++ "\t" ++ SFT.Physics.LocalityGrammar.decisionReason c)

  for c in SFT.Physics.ElectroweakTerminalGrammar.candidates do
    SFT.Host.EntryIO.println ("ElectroweakTerminalGrammar\t" ++ SFT.Physics.ElectroweakTerminalGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ElectroweakTerminalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ElectroweakTerminalGrammar.exactForm c ++ "\t" ++ SFT.Physics.ElectroweakTerminalGrammar.decisionReason c)

  for c in SFT.Physics.RadiationGrammar.candidates do
    SFT.Host.EntryIO.println ("RadiationGrammar\t" ++ SFT.Physics.RadiationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.RadiationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.RadiationGrammar.exactForm c ++ "\t" ++ SFT.Physics.RadiationGrammar.decisionReason c)

  for c in SFT.Physics.InteractionClassesGrammar.candidates do
    SFT.Host.EntryIO.println ("InteractionClassesGrammar\t" ++ SFT.Physics.InteractionClassesGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.InteractionClassesGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.InteractionClassesGrammar.exactForm c ++ "\t" ++ SFT.Physics.InteractionClassesGrammar.decisionReason c)

  for c in SFT.Physics.SourceContinuityGrammar.candidates do
    SFT.Host.EntryIO.println ("SourceContinuityGrammar\t" ++ SFT.Physics.SourceContinuityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SourceContinuityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SourceContinuityGrammar.exactForm c ++ "\t" ++ SFT.Physics.SourceContinuityGrammar.decisionReason c)

  for c in SFT.Physics.ActionReactionGrammar.candidates do
    SFT.Host.EntryIO.println ("ActionReactionGrammar\t" ++ SFT.Physics.ActionReactionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ActionReactionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ActionReactionGrammar.exactForm c ++ "\t" ++ SFT.Physics.ActionReactionGrammar.decisionReason c)

  for c in SFT.Physics.PeriodFrequencyGrammar.candidates do
    SFT.Host.EntryIO.println ("PeriodFrequencyGrammar\t" ++ SFT.Physics.PeriodFrequencyGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PeriodFrequencyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PeriodFrequencyGrammar.exactForm c ++ "\t" ++ SFT.Physics.PeriodFrequencyGrammar.decisionReason c)

  for c in SFT.Physics.PropagationGrammar.candidates do
    SFT.Host.EntryIO.println ("PropagationGrammar\t" ++ SFT.Physics.PropagationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PropagationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PropagationGrammar.exactForm c ++ "\t" ++ SFT.Physics.PropagationGrammar.decisionReason c)

  for c in SFT.Physics.SpeedRelationGrammar.candidates do
    SFT.Host.EntryIO.println ("SpeedRelationGrammar\t" ++ SFT.Physics.SpeedRelationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SpeedRelationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SpeedRelationGrammar.exactForm c ++ "\t" ++ SFT.Physics.SpeedRelationGrammar.decisionReason c)

  for c in SFT.Physics.SuperpositionGrammar.candidates do
    SFT.Host.EntryIO.println ("SuperpositionGrammar\t" ++ SFT.Physics.SuperpositionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SuperpositionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SuperpositionGrammar.exactForm c ++ "\t" ++ SFT.Physics.SuperpositionGrammar.decisionReason c)

  for c in SFT.Physics.InterferenceGrammar.candidates do
    SFT.Host.EntryIO.println ("InterferenceGrammar\t" ++ SFT.Physics.InterferenceGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.InterferenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.InterferenceGrammar.exactForm c ++ "\t" ++ SFT.Physics.InterferenceGrammar.decisionReason c)

  for c in SFT.Physics.DiffractionGrammar.candidates do
    SFT.Host.EntryIO.println ("DiffractionGrammar\t" ++ SFT.Physics.DiffractionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DiffractionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DiffractionGrammar.exactForm c ++ "\t" ++ SFT.Physics.DiffractionGrammar.decisionReason c)

  for c in SFT.Physics.PolarizationGrammar.candidates do
    SFT.Host.EntryIO.println ("PolarizationGrammar\t" ++ SFT.Physics.PolarizationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PolarizationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PolarizationGrammar.exactForm c ++ "\t" ++ SFT.Physics.PolarizationGrammar.decisionReason c)


private def parityPart10 : IO Unit := do
  for c in SFT.Physics.DispersionGrammar.candidates do
    SFT.Host.EntryIO.println ("DispersionGrammar\t" ++ SFT.Physics.DispersionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DispersionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DispersionGrammar.exactForm c ++ "\t" ++ SFT.Physics.DispersionGrammar.decisionReason c)

  for c in SFT.Physics.ResonanceGrammar.candidates do
    SFT.Host.EntryIO.println ("ResonanceGrammar\t" ++ SFT.Physics.ResonanceGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ResonanceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ResonanceGrammar.exactForm c ++ "\t" ++ SFT.Physics.ResonanceGrammar.decisionReason c)

  for c in SFT.Physics.EnergyMomentumGrammar.candidates do
    SFT.Host.EntryIO.println ("EnergyMomentumGrammar\t" ++ SFT.Physics.EnergyMomentumGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.EnergyMomentumGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.EnergyMomentumGrammar.exactForm c ++ "\t" ++ SFT.Physics.EnergyMomentumGrammar.decisionReason c)

  for c in SFT.Physics.PhysicalStateGrammar.candidates do
    SFT.Host.EntryIO.println ("PhysicalStateGrammar\t" ++ SFT.Physics.PhysicalStateGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PhysicalStateGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PhysicalStateGrammar.exactForm c ++ "\t" ++ SFT.Physics.PhysicalStateGrammar.decisionReason c)

  for c in SFT.Physics.EvolutionGrammar.candidates do
    SFT.Host.EntryIO.println ("EvolutionGrammar\t" ++ SFT.Physics.EvolutionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.EvolutionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.EvolutionGrammar.exactForm c ++ "\t" ++ SFT.Physics.EvolutionGrammar.decisionReason c)

  for c in SFT.Physics.ObservableGrammar.candidates do
    SFT.Host.EntryIO.println ("ObservableGrammar\t" ++ SFT.Physics.ObservableGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ObservableGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ObservableGrammar.exactForm c ++ "\t" ++ SFT.Physics.ObservableGrammar.decisionReason c)

  for c in SFT.Physics.WeightGrammar.candidates do
    SFT.Host.EntryIO.println ("WeightGrammar\t" ++ SFT.Physics.WeightGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.WeightGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.WeightGrammar.exactForm c ++ "\t" ++ SFT.Physics.WeightGrammar.decisionReason c)

  for c in SFT.Physics.IncompatibilityGrammar.candidates do
    SFT.Host.EntryIO.println ("IncompatibilityGrammar\t" ++ SFT.Physics.IncompatibilityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.IncompatibilityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.IncompatibilityGrammar.exactForm c ++ "\t" ++ SFT.Physics.IncompatibilityGrammar.decisionReason c)

  for c in SFT.Physics.SpinGrammar.candidates do
    SFT.Host.EntryIO.println ("SpinGrammar\t" ++ SFT.Physics.SpinGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SpinGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SpinGrammar.exactForm c ++ "\t" ++ SFT.Physics.SpinGrammar.decisionReason c)

  for c in SFT.Physics.IndistinguishabilityGrammar.candidates do
    SFT.Host.EntryIO.println ("IndistinguishabilityGrammar\t" ++ SFT.Physics.IndistinguishabilityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.IndistinguishabilityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.IndistinguishabilityGrammar.exactForm c ++ "\t" ++ SFT.Physics.IndistinguishabilityGrammar.decisionReason c)

  for c in SFT.Physics.ExclusionGrammar.candidates do
    SFT.Host.EntryIO.println ("ExclusionGrammar\t" ++ SFT.Physics.ExclusionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ExclusionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ExclusionGrammar.exactForm c ++ "\t" ++ SFT.Physics.ExclusionGrammar.decisionReason c)

  for c in SFT.Physics.TunnellingGrammar.candidates do
    SFT.Host.EntryIO.println ("TunnellingGrammar\t" ++ SFT.Physics.TunnellingGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TunnellingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TunnellingGrammar.exactForm c ++ "\t" ++ SFT.Physics.TunnellingGrammar.decisionReason c)

  for c in SFT.Physics.DiscreteSpectraGrammar.candidates do
    SFT.Host.EntryIO.println ("DiscreteSpectraGrammar\t" ++ SFT.Physics.DiscreteSpectraGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DiscreteSpectraGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DiscreteSpectraGrammar.exactForm c ++ "\t" ++ SFT.Physics.DiscreteSpectraGrammar.decisionReason c)

  for c in SFT.Physics.EntanglementGrammar.candidates do
    SFT.Host.EntryIO.println ("EntanglementGrammar\t" ++ SFT.Physics.EntanglementGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.EntanglementGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.EntanglementGrammar.exactForm c ++ "\t" ++ SFT.Physics.EntanglementGrammar.decisionReason c)

  for c in SFT.Physics.BellGrammar.candidates do
    SFT.Host.EntryIO.println ("BellGrammar\t" ++ SFT.Physics.BellGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.BellGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.BellGrammar.exactForm c ++ "\t" ++ SFT.Physics.BellGrammar.decisionReason c)

  for c in SFT.Physics.ContextualityGrammar.candidates do
    SFT.Host.EntryIO.println ("ContextualityGrammar\t" ++ SFT.Physics.ContextualityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ContextualityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ContextualityGrammar.exactForm c ++ "\t" ++ SFT.Physics.ContextualityGrammar.decisionReason c)

  for c in SFT.Physics.DecoherenceGrammar.candidates do
    SFT.Host.EntryIO.println ("DecoherenceGrammar\t" ++ SFT.Physics.DecoherenceGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DecoherenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DecoherenceGrammar.exactForm c ++ "\t" ++ SFT.Physics.DecoherenceGrammar.decisionReason c)

  for c in SFT.Physics.ClassicalLimitGrammar.candidates do
    SFT.Host.EntryIO.println ("ClassicalLimitGrammar\t" ++ SFT.Physics.ClassicalLimitGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ClassicalLimitGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ClassicalLimitGrammar.exactForm c ++ "\t" ++ SFT.Physics.ClassicalLimitGrammar.decisionReason c)

  for c in SFT.Physics.NoSignallingGrammar.candidates do
    SFT.Host.EntryIO.println ("NoSignallingGrammar\t" ++ SFT.Physics.NoSignallingGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.NoSignallingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.NoSignallingGrammar.exactForm c ++ "\t" ++ SFT.Physics.NoSignallingGrammar.decisionReason c)

  for c in SFT.Physics.MassEnergyGrammar.candidates do
    SFT.Host.EntryIO.println ("MassEnergyGrammar\t" ++ SFT.Physics.MassEnergyGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MassEnergyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MassEnergyGrammar.exactForm c ++ "\t" ++ SFT.Physics.MassEnergyGrammar.decisionReason c)

  for c in SFT.Physics.ParticleAntiparticleGrammar.candidates do
    SFT.Host.EntryIO.println ("ParticleAntiparticleGrammar\t" ++ SFT.Physics.ParticleAntiparticleGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ParticleAntiparticleGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ParticleAntiparticleGrammar.exactForm c ++ "\t" ++ SFT.Physics.ParticleAntiparticleGrammar.decisionReason c)

  for c in SFT.Physics.FermionBosonGrammar.candidates do
    SFT.Host.EntryIO.println ("FermionBosonGrammar\t" ++ SFT.Physics.FermionBosonGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FermionBosonGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FermionBosonGrammar.exactForm c ++ "\t" ++ SFT.Physics.FermionBosonGrammar.decisionReason c)

  for c in SFT.Physics.ConservedLabelsGrammar.candidates do
    SFT.Host.EntryIO.println ("ConservedLabelsGrammar\t" ++ SFT.Physics.ConservedLabelsGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ConservedLabelsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ConservedLabelsGrammar.exactForm c ++ "\t" ++ SFT.Physics.ConservedLabelsGrammar.decisionReason c)

  for c in SFT.Physics.ParticleSpectrumGrammar.candidates do
    SFT.Host.EntryIO.println ("ParticleSpectrumGrammar\t" ++ SFT.Physics.ParticleSpectrumGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ParticleSpectrumGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ParticleSpectrumGrammar.exactForm c ++ "\t" ++ SFT.Physics.ParticleSpectrumGrammar.decisionReason c)


private def parityPart11 : IO Unit := do
  for c in SFT.Physics.CompositeHadronsGrammar.candidates do
    SFT.Host.EntryIO.println ("CompositeHadronsGrammar\t" ++ SFT.Physics.CompositeHadronsGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CompositeHadronsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CompositeHadronsGrammar.exactForm c ++ "\t" ++ SFT.Physics.CompositeHadronsGrammar.decisionReason c)

  for c in SFT.Physics.ScatteringGrammar.candidates do
    SFT.Host.EntryIO.println ("ScatteringGrammar\t" ++ SFT.Physics.ScatteringGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ScatteringGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ScatteringGrammar.exactForm c ++ "\t" ++ SFT.Physics.ScatteringGrammar.decisionReason c)

  for c in SFT.Physics.DecayGrammar.candidates do
    SFT.Host.EntryIO.println ("DecayGrammar\t" ++ SFT.Physics.DecayGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DecayGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DecayGrammar.exactForm c ++ "\t" ++ SFT.Physics.DecayGrammar.decisionReason c)

  for c in SFT.Physics.StateMixingGrammar.candidates do
    SFT.Host.EntryIO.println ("StateMixingGrammar\t" ++ SFT.Physics.StateMixingGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.StateMixingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.StateMixingGrammar.exactForm c ++ "\t" ++ SFT.Physics.StateMixingGrammar.decisionReason c)

  for c in SFT.Physics.NuclearBindingGrammar.candidates do
    SFT.Host.EntryIO.println ("NuclearBindingGrammar\t" ++ SFT.Physics.NuclearBindingGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.NuclearBindingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.NuclearBindingGrammar.exactForm c ++ "\t" ++ SFT.Physics.NuclearBindingGrammar.decisionReason c)

  for c in SFT.Physics.NuclearLevelsGrammar.candidates do
    SFT.Host.EntryIO.println ("NuclearLevelsGrammar\t" ++ SFT.Physics.NuclearLevelsGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.NuclearLevelsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.NuclearLevelsGrammar.exactForm c ++ "\t" ++ SFT.Physics.NuclearLevelsGrammar.decisionReason c)

  for c in SFT.Physics.RadioactivityGrammar.candidates do
    SFT.Host.EntryIO.println ("RadioactivityGrammar\t" ++ SFT.Physics.RadioactivityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.RadioactivityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.RadioactivityGrammar.exactForm c ++ "\t" ++ SFT.Physics.RadioactivityGrammar.decisionReason c)

  for c in SFT.Physics.NuclearReactionsGrammar.candidates do
    SFT.Host.EntryIO.println ("NuclearReactionsGrammar\t" ++ SFT.Physics.NuclearReactionsGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.NuclearReactionsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.NuclearReactionsGrammar.exactForm c ++ "\t" ++ SFT.Physics.NuclearReactionsGrammar.decisionReason c)

  for c in SFT.Physics.FissionGrammar.candidates do
    SFT.Host.EntryIO.println ("FissionGrammar\t" ++ SFT.Physics.FissionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FissionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FissionGrammar.exactForm c ++ "\t" ++ SFT.Physics.FissionGrammar.decisionReason c)

  for c in SFT.Physics.FusionGrammar.candidates do
    SFT.Host.EntryIO.println ("FusionGrammar\t" ++ SFT.Physics.FusionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FusionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FusionGrammar.exactForm c ++ "\t" ++ SFT.Physics.FusionGrammar.decisionReason c)

  for c in SFT.Physics.ColourCouplingGrammar.candidates do
    SFT.Host.EntryIO.println ("ColourCouplingGrammar\t" ++ SFT.Physics.ColourCouplingGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ColourCouplingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ColourCouplingGrammar.exactForm c ++ "\t" ++ SFT.Physics.ColourCouplingGrammar.decisionReason c)

  for c in SFT.Physics.PlanckTerminalGrammar.candidates do
    SFT.Host.EntryIO.println ("PlanckTerminalGrammar\t" ++ SFT.Physics.PlanckTerminalGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PlanckTerminalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PlanckTerminalGrammar.exactForm c ++ "\t" ++ SFT.Physics.PlanckTerminalGrammar.decisionReason c)

  for c in SFT.Physics.VacuumPolarizationGrammar.candidates do
    SFT.Host.EntryIO.println ("VacuumPolarizationGrammar\t" ++ SFT.Physics.VacuumPolarizationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.VacuumPolarizationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.VacuumPolarizationGrammar.exactForm c ++ "\t" ++ SFT.Physics.VacuumPolarizationGrammar.decisionReason c)

  for c in SFT.Physics.StrongRunningGrammar.candidates do
    SFT.Host.EntryIO.println ("StrongRunningGrammar\t" ++ SFT.Physics.StrongRunningGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.StrongRunningGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.StrongRunningGrammar.exactForm c ++ "\t" ++ SFT.Physics.StrongRunningGrammar.decisionReason c)

  for c in SFT.Mathematics.SelfSimilarGrammar.candidates do
    SFT.Host.EntryIO.println ("SelfSimilarGrammar\t" ++ SFT.Mathematics.SelfSimilarGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.SelfSimilarGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.SelfSimilarGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.SelfSimilarGrammar.decisionReason c)

  for c in SFT.Physics.SpacetimeEventGrammar.candidates do
    SFT.Host.EntryIO.println ("SpacetimeEventGrammar\t" ++ SFT.Physics.SpacetimeEventGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SpacetimeEventGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SpacetimeEventGrammar.exactForm c ++ "\t" ++ SFT.Physics.SpacetimeEventGrammar.decisionReason c)

  for c in SFT.Physics.SpacetimeIntervalGrammar.candidates do
    SFT.Host.EntryIO.println ("SpacetimeIntervalGrammar\t" ++ SFT.Physics.SpacetimeIntervalGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SpacetimeIntervalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SpacetimeIntervalGrammar.exactForm c ++ "\t" ++ SFT.Physics.SpacetimeIntervalGrammar.decisionReason c)

  for c in SFT.Physics.SpacetimeCausalOrderGrammar.candidates do
    SFT.Host.EntryIO.println ("SpacetimeCausalOrderGrammar\t" ++ SFT.Physics.SpacetimeCausalOrderGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SpacetimeCausalOrderGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SpacetimeCausalOrderGrammar.exactForm c ++ "\t" ++ SFT.Physics.SpacetimeCausalOrderGrammar.decisionReason c)

  for c in SFT.Physics.SectorInventoryGrammar.candidates do
    SFT.Host.EntryIO.println ("SectorInventoryGrammar\t" ++ SFT.Physics.SectorInventoryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SectorInventoryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SectorInventoryGrammar.exactForm c ++ "\t" ++ SFT.Physics.SectorInventoryGrammar.decisionReason c)

  for c in SFT.Physics.BoundaryMeasurementGrammar.candidates do
    SFT.Host.EntryIO.println ("BoundaryMeasurementGrammar\t" ++ SFT.Physics.BoundaryMeasurementGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.BoundaryMeasurementGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.BoundaryMeasurementGrammar.exactForm c ++ "\t" ++ SFT.Physics.BoundaryMeasurementGrammar.decisionReason c)

  for c in SFT.Physics.SpacetimeInertialGrammar.candidates do
    SFT.Host.EntryIO.println ("SpacetimeInertialGrammar\t" ++ SFT.Physics.SpacetimeInertialGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SpacetimeInertialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SpacetimeInertialGrammar.exactForm c ++ "\t" ++ SFT.Physics.SpacetimeInertialGrammar.decisionReason c)

  for c in SFT.Physics.RunningConvergenceGrammar.candidates do
    SFT.Host.EntryIO.println ("RunningConvergenceGrammar\t" ++ SFT.Physics.RunningConvergenceGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.RunningConvergenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.RunningConvergenceGrammar.exactForm c ++ "\t" ++ SFT.Physics.RunningConvergenceGrammar.decisionReason c)

  for c in SFT.Physics.SpacetimeLimitSpeedGrammar.candidates do
    SFT.Host.EntryIO.println ("SpacetimeLimitSpeedGrammar\t" ++ SFT.Physics.SpacetimeLimitSpeedGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SpacetimeLimitSpeedGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SpacetimeLimitSpeedGrammar.exactForm c ++ "\t" ++ SFT.Physics.SpacetimeLimitSpeedGrammar.decisionReason c)

  for c in SFT.Physics.SpacetimeClockRateGrammar.candidates do
    SFT.Host.EntryIO.println ("SpacetimeClockRateGrammar\t" ++ SFT.Physics.SpacetimeClockRateGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SpacetimeClockRateGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SpacetimeClockRateGrammar.exactForm c ++ "\t" ++ SFT.Physics.SpacetimeClockRateGrammar.decisionReason c)


private def parityPart12 : IO Unit := do
  for c in SFT.Physics.SpacetimeLengthRelationGrammar.candidates do
    SFT.Host.EntryIO.println ("SpacetimeLengthRelationGrammar\t" ++ SFT.Physics.SpacetimeLengthRelationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SpacetimeLengthRelationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SpacetimeLengthRelationGrammar.exactForm c ++ "\t" ++ SFT.Physics.SpacetimeLengthRelationGrammar.decisionReason c)

  for c in SFT.Physics.GravityEquivalenceGrammar.candidates do
    SFT.Host.EntryIO.println ("GravityEquivalenceGrammar\t" ++ SFT.Physics.GravityEquivalenceGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravityEquivalenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravityEquivalenceGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravityEquivalenceGrammar.decisionReason c)

  for c in SFT.Physics.GravityCurvatureGrammar.candidates do
    SFT.Host.EntryIO.println ("GravityCurvatureGrammar\t" ++ SFT.Physics.GravityCurvatureGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravityCurvatureGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravityCurvatureGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravityCurvatureGrammar.decisionReason c)

  for c in SFT.Physics.GravityGeodesicGrammar.candidates do
    SFT.Host.EntryIO.println ("GravityGeodesicGrammar\t" ++ SFT.Physics.GravityGeodesicGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravityGeodesicGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravityGeodesicGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravityGeodesicGrammar.decisionReason c)

  for c in SFT.Physics.GravityFieldSourceGrammar.candidates do
    SFT.Host.EntryIO.println ("GravityFieldSourceGrammar\t" ++ SFT.Physics.GravityFieldSourceGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravityFieldSourceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravityFieldSourceGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravityFieldSourceGrammar.decisionReason c)

  for c in SFT.Physics.GravityWaveGrammar.candidates do
    SFT.Host.EntryIO.println ("GravityWaveGrammar\t" ++ SFT.Physics.GravityWaveGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravityWaveGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravityWaveGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravityWaveGrammar.decisionReason c)

  for c in SFT.Physics.GravityHorizonGrammar.candidates do
    SFT.Host.EntryIO.println ("GravityHorizonGrammar\t" ++ SFT.Physics.GravityHorizonGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravityHorizonGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravityHorizonGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravityHorizonGrammar.decisionReason c)

  for c in SFT.Physics.CosmoRedshiftGrammar.candidates do
    SFT.Host.EntryIO.println ("CosmoRedshiftGrammar\t" ++ SFT.Physics.CosmoRedshiftGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CosmoRedshiftGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CosmoRedshiftGrammar.exactForm c ++ "\t" ++ SFT.Physics.CosmoRedshiftGrammar.decisionReason c)

  for c in SFT.Physics.CosmoExpansionGrammar.candidates do
    SFT.Host.EntryIO.println ("CosmoExpansionGrammar\t" ++ SFT.Physics.CosmoExpansionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CosmoExpansionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CosmoExpansionGrammar.exactForm c ++ "\t" ++ SFT.Physics.CosmoExpansionGrammar.decisionReason c)

  for c in SFT.Physics.CosmoBackgroundGrammar.candidates do
    SFT.Host.EntryIO.println ("CosmoBackgroundGrammar\t" ++ SFT.Physics.CosmoBackgroundGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CosmoBackgroundGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CosmoBackgroundGrammar.exactForm c ++ "\t" ++ SFT.Physics.CosmoBackgroundGrammar.decisionReason c)

  for c in SFT.Physics.CosmoLensingGrammar.candidates do
    SFT.Host.EntryIO.println ("CosmoLensingGrammar\t" ++ SFT.Physics.CosmoLensingGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CosmoLensingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CosmoLensingGrammar.exactForm c ++ "\t" ++ SFT.Physics.CosmoLensingGrammar.decisionReason c)

  for c in SFT.Physics.CosmoDistanceGrammar.candidates do
    SFT.Host.EntryIO.println ("CosmoDistanceGrammar\t" ++ SFT.Physics.CosmoDistanceGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CosmoDistanceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CosmoDistanceGrammar.exactForm c ++ "\t" ++ SFT.Physics.CosmoDistanceGrammar.decisionReason c)

  for c in SFT.Physics.CosmoStructureGrowthGrammar.candidates do
    SFT.Host.EntryIO.println ("CosmoStructureGrowthGrammar\t" ++ SFT.Physics.CosmoStructureGrowthGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CosmoStructureGrowthGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CosmoStructureGrowthGrammar.exactForm c ++ "\t" ++ SFT.Physics.CosmoStructureGrowthGrammar.decisionReason c)

  for c in SFT.Physics.CosmoBranchBoundaryGrammar.candidates do
    SFT.Host.EntryIO.println ("CosmoBranchBoundaryGrammar\t" ++ SFT.Physics.CosmoBranchBoundaryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CosmoBranchBoundaryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CosmoBranchBoundaryGrammar.exactForm c ++ "\t" ++ SFT.Physics.CosmoBranchBoundaryGrammar.decisionReason c)

  for c in SFT.Physics.CosmoSpatialFlatnessGrammar.candidates do
    SFT.Host.EntryIO.println ("CosmoSpatialFlatnessGrammar\t" ++ SFT.Physics.CosmoSpatialFlatnessGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CosmoSpatialFlatnessGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CosmoSpatialFlatnessGrammar.exactForm c ++ "\t" ++ SFT.Physics.CosmoSpatialFlatnessGrammar.decisionReason c)

  for c in SFT.Physics.CosmoCompleteBudgetGrammar.candidates do
    SFT.Host.EntryIO.println ("CosmoCompleteBudgetGrammar\t" ++ SFT.Physics.CosmoCompleteBudgetGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CosmoCompleteBudgetGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CosmoCompleteBudgetGrammar.exactForm c ++ "\t" ++ SFT.Physics.CosmoCompleteBudgetGrammar.decisionReason c)

  for c in SFT.Physics.CommonScaleAxisGrammar.candidates do
    SFT.Host.EntryIO.println ("CommonScaleAxisGrammar\t" ++ SFT.Physics.CommonScaleAxisGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CommonScaleAxisGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CommonScaleAxisGrammar.exactForm c ++ "\t" ++ SFT.Physics.CommonScaleAxisGrammar.decisionReason c)

  for c in SFT.Physics.CosmicComponentTransportGrammar.candidates do
    SFT.Host.EntryIO.println ("CosmicComponentTransportGrammar\t" ++ SFT.Physics.CosmicComponentTransportGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CosmicComponentTransportGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CosmicComponentTransportGrammar.exactForm c ++ "\t" ++ SFT.Physics.CosmicComponentTransportGrammar.decisionReason c)

  for c in SFT.Physics.VacuumDensityGrammar.candidates do
    SFT.Host.EntryIO.println ("VacuumDensityGrammar\t" ++ SFT.Physics.VacuumDensityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.VacuumDensityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.VacuumDensityGrammar.exactForm c ++ "\t" ++ SFT.Physics.VacuumDensityGrammar.decisionReason c)

  for c in SFT.Physics.UnifiedConstantsGrammar.candidates do
    SFT.Host.EntryIO.println ("UnifiedConstantsGrammar\t" ++ SFT.Physics.UnifiedConstantsGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.UnifiedConstantsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.UnifiedConstantsGrammar.exactForm c ++ "\t" ++ SFT.Physics.UnifiedConstantsGrammar.decisionReason c)

  for c in SFT.Physics.MicroMacroGrammar.candidates do
    SFT.Host.EntryIO.println ("MicroMacroGrammar\t" ++ SFT.Physics.MicroMacroGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MicroMacroGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MicroMacroGrammar.exactForm c ++ "\t" ++ SFT.Physics.MicroMacroGrammar.decisionReason c)

  for c in SFT.Physics.TemperatureGrammar.candidates do
    SFT.Host.EntryIO.println ("TemperatureGrammar\t" ++ SFT.Physics.TemperatureGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TemperatureGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TemperatureGrammar.exactForm c ++ "\t" ++ SFT.Physics.TemperatureGrammar.decisionReason c)

  for c in SFT.Physics.EquilibriumGrammar.candidates do
    SFT.Host.EntryIO.println ("EquilibriumGrammar\t" ++ SFT.Physics.EquilibriumGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.EquilibriumGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.EquilibriumGrammar.exactForm c ++ "\t" ++ SFT.Physics.EquilibriumGrammar.decisionReason c)

  for c in SFT.Physics.HeatWorkGrammar.candidates do
    SFT.Host.EntryIO.println ("HeatWorkGrammar\t" ++ SFT.Physics.HeatWorkGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.HeatWorkGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.HeatWorkGrammar.exactForm c ++ "\t" ++ SFT.Physics.HeatWorkGrammar.decisionReason c)


private def parityPart13 : IO Unit := do
  for c in SFT.Physics.FirstLawGrammar.candidates do
    SFT.Host.EntryIO.println ("FirstLawGrammar\t" ++ SFT.Physics.FirstLawGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FirstLawGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FirstLawGrammar.exactForm c ++ "\t" ++ SFT.Physics.FirstLawGrammar.decisionReason c)

  for c in SFT.Physics.EntropyGrammar.candidates do
    SFT.Host.EntryIO.println ("EntropyGrammar\t" ++ SFT.Physics.EntropyGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.EntropyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.EntropyGrammar.exactForm c ++ "\t" ++ SFT.Physics.EntropyGrammar.decisionReason c)

  for c in SFT.Physics.SecondLawGrammar.candidates do
    SFT.Host.EntryIO.println ("SecondLawGrammar\t" ++ SFT.Physics.SecondLawGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SecondLawGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SecondLawGrammar.exactForm c ++ "\t" ++ SFT.Physics.SecondLawGrammar.decisionReason c)

  for c in SFT.Physics.ThirdLawGrammar.candidates do
    SFT.Host.EntryIO.println ("ThirdLawGrammar\t" ++ SFT.Physics.ThirdLawGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ThirdLawGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ThirdLawGrammar.exactForm c ++ "\t" ++ SFT.Physics.ThirdLawGrammar.decisionReason c)

  for c in SFT.Physics.StatisticalWeightGrammar.candidates do
    SFT.Host.EntryIO.println ("StatisticalWeightGrammar\t" ++ SFT.Physics.StatisticalWeightGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.StatisticalWeightGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.StatisticalWeightGrammar.exactForm c ++ "\t" ++ SFT.Physics.StatisticalWeightGrammar.decisionReason c)

  for c in SFT.Physics.StateRelationGrammar.candidates do
    SFT.Host.EntryIO.println ("StateRelationGrammar\t" ++ SFT.Physics.StateRelationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.StateRelationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.StateRelationGrammar.exactForm c ++ "\t" ++ SFT.Physics.StateRelationGrammar.decisionReason c)

  for c in SFT.Physics.PhaseEquilibriumGrammar.candidates do
    SFT.Host.EntryIO.println ("PhaseEquilibriumGrammar\t" ++ SFT.Physics.PhaseEquilibriumGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PhaseEquilibriumGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PhaseEquilibriumGrammar.exactForm c ++ "\t" ++ SFT.Physics.PhaseEquilibriumGrammar.decisionReason c)

  for c in SFT.Physics.KineticTransportGrammar.candidates do
    SFT.Host.EntryIO.println ("KineticTransportGrammar\t" ++ SFT.Physics.KineticTransportGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.KineticTransportGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.KineticTransportGrammar.exactForm c ++ "\t" ++ SFT.Physics.KineticTransportGrammar.decisionReason c)

  for c in SFT.Physics.FluctuationGrammar.candidates do
    SFT.Host.EntryIO.println ("FluctuationGrammar\t" ++ SFT.Physics.FluctuationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FluctuationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FluctuationGrammar.exactForm c ++ "\t" ++ SFT.Physics.FluctuationGrammar.decisionReason c)

  for c in SFT.Physics.IrreversibilityGrammar.candidates do
    SFT.Host.EntryIO.println ("IrreversibilityGrammar\t" ++ SFT.Physics.IrreversibilityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.IrreversibilityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.IrreversibilityGrammar.exactForm c ++ "\t" ++ SFT.Physics.IrreversibilityGrammar.decisionReason c)

  for c in SFT.Physics.ThermalResponseGrammar.candidates do
    SFT.Host.EntryIO.println ("ThermalResponseGrammar\t" ++ SFT.Physics.ThermalResponseGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ThermalResponseGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ThermalResponseGrammar.exactForm c ++ "\t" ++ SFT.Physics.ThermalResponseGrammar.decisionReason c)

  for c in SFT.Physics.MolarPlanckGrammar.candidates do
    SFT.Host.EntryIO.println ("MolarPlanckGrammar\t" ++ SFT.Physics.MolarPlanckGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MolarPlanckGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MolarPlanckGrammar.exactForm c ++ "\t" ++ SFT.Physics.MolarPlanckGrammar.decisionReason c)

  for c in SFT.Physics.MeasuredMomentumGrammar.candidates do
    SFT.Host.EntryIO.println ("MeasuredMomentumGrammar\t" ++ SFT.Physics.MeasuredMomentumGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MeasuredMomentumGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MeasuredMomentumGrammar.exactForm c ++ "\t" ++ SFT.Physics.MeasuredMomentumGrammar.decisionReason c)

  for c in SFT.Physics.MeasuredForceGrammar.candidates do
    SFT.Host.EntryIO.println ("MeasuredForceGrammar\t" ++ SFT.Physics.MeasuredForceGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MeasuredForceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MeasuredForceGrammar.exactForm c ++ "\t" ++ SFT.Physics.MeasuredForceGrammar.decisionReason c)

  for c in SFT.Physics.MeasuredPotentialGrammar.candidates do
    SFT.Host.EntryIO.println ("MeasuredPotentialGrammar\t" ++ SFT.Physics.MeasuredPotentialGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MeasuredPotentialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MeasuredPotentialGrammar.exactForm c ++ "\t" ++ SFT.Physics.MeasuredPotentialGrammar.decisionReason c)

  for c in SFT.Physics.MeasuredFieldGrammar.candidates do
    SFT.Host.EntryIO.println ("MeasuredFieldGrammar\t" ++ SFT.Physics.MeasuredFieldGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MeasuredFieldGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MeasuredFieldGrammar.exactForm c ++ "\t" ++ SFT.Physics.MeasuredFieldGrammar.decisionReason c)

  for c in SFT.Physics.MeasuredFrequencyGrammar.candidates do
    SFT.Host.EntryIO.println ("MeasuredFrequencyGrammar\t" ++ SFT.Physics.MeasuredFrequencyGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MeasuredFrequencyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MeasuredFrequencyGrammar.exactForm c ++ "\t" ++ SFT.Physics.MeasuredFrequencyGrammar.decisionReason c)

  for c in SFT.Physics.MeasuredWaveEnergyGrammar.candidates do
    SFT.Host.EntryIO.println ("MeasuredWaveEnergyGrammar\t" ++ SFT.Physics.MeasuredWaveEnergyGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MeasuredWaveEnergyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MeasuredWaveEnergyGrammar.exactForm c ++ "\t" ++ SFT.Physics.MeasuredWaveEnergyGrammar.decisionReason c)

  for c in SFT.Physics.MolarThermalGrammar.candidates do
    SFT.Host.EntryIO.println ("MolarThermalGrammar\t" ++ SFT.Physics.MolarThermalGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MolarThermalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MolarThermalGrammar.exactForm c ++ "\t" ++ SFT.Physics.MolarThermalGrammar.decisionReason c)

  for c in SFT.Physics.CoarseGrainGrammar.candidates do
    SFT.Host.EntryIO.println ("CoarseGrainGrammar\t" ++ SFT.Physics.CoarseGrainGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CoarseGrainGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CoarseGrainGrammar.exactForm c ++ "\t" ++ SFT.Physics.CoarseGrainGrammar.decisionReason c)

  for c in SFT.Physics.DensityGrammar.candidates do
    SFT.Host.EntryIO.println ("DensityGrammar\t" ++ SFT.Physics.DensityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DensityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DensityGrammar.exactForm c ++ "\t" ++ SFT.Physics.DensityGrammar.decisionReason c)

  for c in SFT.Physics.PressureStressGrammar.candidates do
    SFT.Host.EntryIO.println ("PressureStressGrammar\t" ++ SFT.Physics.PressureStressGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PressureStressGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PressureStressGrammar.exactForm c ++ "\t" ++ SFT.Physics.PressureStressGrammar.decisionReason c)

  for c in SFT.Physics.FlowConservationGrammar.candidates do
    SFT.Host.EntryIO.println ("FlowConservationGrammar\t" ++ SFT.Physics.FlowConservationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FlowConservationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FlowConservationGrammar.exactForm c ++ "\t" ++ SFT.Physics.FlowConservationGrammar.decisionReason c)

  for c in SFT.Physics.InviscidGrammar.candidates do
    SFT.Host.EntryIO.println ("InviscidGrammar\t" ++ SFT.Physics.InviscidGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.InviscidGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.InviscidGrammar.exactForm c ++ "\t" ++ SFT.Physics.InviscidGrammar.decisionReason c)


private def parityPart14 : IO Unit := do
  for c in SFT.Physics.ViscosityGrammar.candidates do
    SFT.Host.EntryIO.println ("ViscosityGrammar\t" ++ SFT.Physics.ViscosityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ViscosityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ViscosityGrammar.exactForm c ++ "\t" ++ SFT.Physics.ViscosityGrammar.decisionReason c)

  for c in SFT.Physics.TurbulenceGrammar.candidates do
    SFT.Host.EntryIO.println ("TurbulenceGrammar\t" ++ SFT.Physics.TurbulenceGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TurbulenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TurbulenceGrammar.exactForm c ++ "\t" ++ SFT.Physics.TurbulenceGrammar.decisionReason c)

  for c in SFT.Physics.PlasmaCollectiveGrammar.candidates do
    SFT.Host.EntryIO.println ("PlasmaCollectiveGrammar\t" ++ SFT.Physics.PlasmaCollectiveGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PlasmaCollectiveGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PlasmaCollectiveGrammar.exactForm c ++ "\t" ++ SFT.Physics.PlasmaCollectiveGrammar.decisionReason c)

  for c in SFT.Physics.PlasmaOscillationGrammar.candidates do
    SFT.Host.EntryIO.println ("PlasmaOscillationGrammar\t" ++ SFT.Physics.PlasmaOscillationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PlasmaOscillationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PlasmaOscillationGrammar.exactForm c ++ "\t" ++ SFT.Physics.PlasmaOscillationGrammar.decisionReason c)

  for c in SFT.Physics.PlasmaMHDGrammar.candidates do
    SFT.Host.EntryIO.println ("PlasmaMHDGrammar\t" ++ SFT.Physics.PlasmaMHDGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PlasmaMHDGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PlasmaMHDGrammar.exactForm c ++ "\t" ++ SFT.Physics.PlasmaMHDGrammar.decisionReason c)

  for c in SFT.Physics.LatticeGrammar.candidates do
    SFT.Host.EntryIO.println ("LatticeGrammar\t" ++ SFT.Physics.LatticeGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.LatticeGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.LatticeGrammar.exactForm c ++ "\t" ++ SFT.Physics.LatticeGrammar.decisionReason c)

  for c in SFT.Physics.BandGrammar.candidates do
    SFT.Host.EntryIO.println ("BandGrammar\t" ++ SFT.Physics.BandGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.BandGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.BandGrammar.exactForm c ++ "\t" ++ SFT.Physics.BandGrammar.decisionReason c)

  for c in SFT.Physics.PhaseOrderGrammar.candidates do
    SFT.Host.EntryIO.println ("PhaseOrderGrammar\t" ++ SFT.Physics.PhaseOrderGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PhaseOrderGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PhaseOrderGrammar.exactForm c ++ "\t" ++ SFT.Physics.PhaseOrderGrammar.decisionReason c)

  for c in SFT.Physics.SuperconductivityGrammar.candidates do
    SFT.Host.EntryIO.println ("SuperconductivityGrammar\t" ++ SFT.Physics.SuperconductivityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SuperconductivityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SuperconductivityGrammar.exactForm c ++ "\t" ++ SFT.Physics.SuperconductivityGrammar.decisionReason c)

  for c in SFT.Physics.TopologicalGrammar.candidates do
    SFT.Host.EntryIO.println ("TopologicalGrammar\t" ++ SFT.Physics.TopologicalGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TopologicalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TopologicalGrammar.exactForm c ++ "\t" ++ SFT.Physics.TopologicalGrammar.decisionReason c)

  for c in SFT.Chemistry.EntityGrammar.candidates do
    SFT.Host.EntryIO.println ("EntityGrammar\t" ++ SFT.Chemistry.EntityGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.EntityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.EntityGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.EntityGrammar.decisionReason c)

  for c in SFT.Chemistry.SpeciesGrammar.candidates do
    SFT.Host.EntryIO.println ("SpeciesGrammar\t" ++ SFT.Chemistry.SpeciesGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.SpeciesGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.SpeciesGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.SpeciesGrammar.decisionReason c)

  for c in SFT.Chemistry.SubstanceGrammar.candidates do
    SFT.Host.EntryIO.println ("SubstanceGrammar\t" ++ SFT.Chemistry.SubstanceGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.SubstanceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.SubstanceGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.SubstanceGrammar.decisionReason c)

  for c in SFT.Chemistry.AmountGrammar.candidates do
    SFT.Host.EntryIO.println ("AmountGrammar\t" ++ SFT.Chemistry.AmountGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.AmountGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.AmountGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.AmountGrammar.decisionReason c)

  for c in SFT.Chemistry.FormulaGrammar.candidates do
    SFT.Host.EntryIO.println ("FormulaGrammar\t" ++ SFT.Chemistry.FormulaGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.FormulaGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.FormulaGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.FormulaGrammar.decisionReason c)

  for c in SFT.Chemistry.NomenclatureGrammar.candidates do
    SFT.Host.EntryIO.println ("NomenclatureGrammar\t" ++ SFT.Chemistry.NomenclatureGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.NomenclatureGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.NomenclatureGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.NomenclatureGrammar.decisionReason c)

  for c in SFT.Chemistry.UncertaintyGrammar.candidates do
    SFT.Host.EntryIO.println ("UncertaintyGrammar\t" ++ SFT.Chemistry.UncertaintyGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.UncertaintyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.UncertaintyGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.UncertaintyGrammar.decisionReason c)

  for c in SFT.Chemistry.TraceabilityGrammar.candidates do
    SFT.Host.EntryIO.println ("TraceabilityGrammar\t" ++ SFT.Chemistry.TraceabilityGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.TraceabilityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.TraceabilityGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.TraceabilityGrammar.decisionReason c)

  for c in SFT.Chemistry.ElementGrammar.candidates do
    SFT.Host.EntryIO.println ("ElementGrammar\t" ++ SFT.Chemistry.ElementGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.ElementGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.ElementGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.ElementGrammar.decisionReason c)

  for c in SFT.Chemistry.AtomicNumberGrammar.candidates do
    SFT.Host.EntryIO.println ("AtomicNumberGrammar\t" ++ SFT.Chemistry.AtomicNumberGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.AtomicNumberGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.AtomicNumberGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.AtomicNumberGrammar.decisionReason c)

  for c in SFT.Chemistry.IsotopeGrammar.candidates do
    SFT.Host.EntryIO.println ("IsotopeGrammar\t" ++ SFT.Chemistry.IsotopeGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.IsotopeGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.IsotopeGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.IsotopeGrammar.decisionReason c)

  for c in SFT.Chemistry.AtomicWeightGrammar.candidates do
    SFT.Host.EntryIO.println ("AtomicWeightGrammar\t" ++ SFT.Chemistry.AtomicWeightGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.AtomicWeightGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.AtomicWeightGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.AtomicWeightGrammar.decisionReason c)

  for c in SFT.Chemistry.PeriodicOrderGrammar.candidates do
    SFT.Host.EntryIO.println ("PeriodicOrderGrammar\t" ++ SFT.Chemistry.PeriodicOrderGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.PeriodicOrderGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.PeriodicOrderGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.PeriodicOrderGrammar.decisionReason c)

  for c in SFT.Chemistry.PeriodicRecurrenceGrammar.candidates do
    SFT.Host.EntryIO.println ("PeriodicRecurrenceGrammar\t" ++ SFT.Chemistry.PeriodicRecurrenceGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.PeriodicRecurrenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.PeriodicRecurrenceGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.PeriodicRecurrenceGrammar.decisionReason c)


private def parityPart15 : IO Unit := do
  for c in SFT.Chemistry.GroupPeriodGrammar.candidates do
    SFT.Host.EntryIO.println ("GroupPeriodGrammar\t" ++ SFT.Chemistry.GroupPeriodGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.GroupPeriodGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.GroupPeriodGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.GroupPeriodGrammar.decisionReason c)

  for c in SFT.Chemistry.ValenceGrammar.candidates do
    SFT.Host.EntryIO.println ("ValenceGrammar\t" ++ SFT.Chemistry.ValenceGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.ValenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.ValenceGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.ValenceGrammar.decisionReason c)

  for c in SFT.Chemistry.IonGrammar.candidates do
    SFT.Host.EntryIO.println ("IonGrammar\t" ++ SFT.Chemistry.IonGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.IonGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.IonGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.IonGrammar.decisionReason c)

  for c in SFT.Chemistry.PeriodicBoundaryGrammar.candidates do
    SFT.Host.EntryIO.println ("PeriodicBoundaryGrammar\t" ++ SFT.Chemistry.PeriodicBoundaryGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.PeriodicBoundaryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.PeriodicBoundaryGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.PeriodicBoundaryGrammar.decisionReason c)

  for c in SFT.Chemistry.CompositionGrammar.candidates do
    SFT.Host.EntryIO.println ("CompositionGrammar\t" ++ SFT.Chemistry.CompositionGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.CompositionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.CompositionGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.CompositionGrammar.decisionReason c)

  for c in SFT.Chemistry.ConservationGrammar.candidates do
    SFT.Host.EntryIO.println ("ConservationGrammar\t" ++ SFT.Chemistry.ConservationGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.ConservationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.ConservationGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.ConservationGrammar.decisionReason c)

  for c in SFT.Chemistry.CoefficientGrammar.candidates do
    SFT.Host.EntryIO.println ("CoefficientGrammar\t" ++ SFT.Chemistry.CoefficientGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.CoefficientGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.CoefficientGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.CoefficientGrammar.decisionReason c)

  for c in SFT.Chemistry.LimitingGrammar.candidates do
    SFT.Host.EntryIO.println ("LimitingGrammar\t" ++ SFT.Chemistry.LimitingGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.LimitingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.LimitingGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.LimitingGrammar.decisionReason c)

  for c in SFT.Chemistry.YieldGrammar.candidates do
    SFT.Host.EntryIO.println ("YieldGrammar\t" ++ SFT.Chemistry.YieldGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.YieldGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.YieldGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.YieldGrammar.decisionReason c)

  for c in SFT.Chemistry.MixtureGrammar.candidates do
    SFT.Host.EntryIO.println ("MixtureGrammar\t" ++ SFT.Chemistry.MixtureGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.MixtureGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.MixtureGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.MixtureGrammar.decisionReason c)

  for c in SFT.Chemistry.SolutionGrammar.candidates do
    SFT.Host.EntryIO.println ("SolutionGrammar\t" ++ SFT.Chemistry.SolutionGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.SolutionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.SolutionGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.SolutionGrammar.decisionReason c)

  for c in SFT.Chemistry.BondGrammar.candidates do
    SFT.Host.EntryIO.println ("BondGrammar\t" ++ SFT.Chemistry.BondGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.BondGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.BondGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.BondGrammar.decisionReason c)

  for c in SFT.Chemistry.CovalentGrammar.candidates do
    SFT.Host.EntryIO.println ("CovalentGrammar\t" ++ SFT.Chemistry.CovalentGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.CovalentGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.CovalentGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.CovalentGrammar.decisionReason c)

  for c in SFT.Chemistry.IonicGrammar.candidates do
    SFT.Host.EntryIO.println ("IonicGrammar\t" ++ SFT.Chemistry.IonicGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.IonicGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.IonicGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.IonicGrammar.decisionReason c)

  for c in SFT.Chemistry.MetallicGrammar.candidates do
    SFT.Host.EntryIO.println ("MetallicGrammar\t" ++ SFT.Chemistry.MetallicGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.MetallicGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.MetallicGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.MetallicGrammar.decisionReason c)

  for c in SFT.Chemistry.OrderGrammar.candidates do
    SFT.Host.EntryIO.println ("OrderGrammar\t" ++ SFT.Chemistry.OrderGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.OrderGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.OrderGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.OrderGrammar.decisionReason c)

  for c in SFT.Chemistry.LengthGrammar.candidates do
    SFT.Host.EntryIO.println ("LengthGrammar\t" ++ SFT.Chemistry.LengthGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.LengthGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.LengthGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.LengthGrammar.decisionReason c)

  for c in SFT.Chemistry.MoleculeGrammar.candidates do
    SFT.Host.EntryIO.println ("MoleculeGrammar\t" ++ SFT.Chemistry.MoleculeGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.MoleculeGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.MoleculeGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.MoleculeGrammar.decisionReason c)

  for c in SFT.Chemistry.GeometryGrammar.candidates do
    SFT.Host.EntryIO.println ("GeometryGrammar\t" ++ SFT.Chemistry.GeometryGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.GeometryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.GeometryGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.GeometryGrammar.decisionReason c)

  for c in SFT.Chemistry.IsomerGrammar.candidates do
    SFT.Host.EntryIO.println ("IsomerGrammar\t" ++ SFT.Chemistry.IsomerGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.IsomerGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.IsomerGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.IsomerGrammar.decisionReason c)

  for c in SFT.Chemistry.IntermolecularGrammar.candidates do
    SFT.Host.EntryIO.println ("IntermolecularGrammar\t" ++ SFT.Chemistry.IntermolecularGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.IntermolecularGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.IntermolecularGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.IntermolecularGrammar.decisionReason c)

  for c in SFT.Chemistry.SupramolecularGrammar.candidates do
    SFT.Host.EntryIO.println ("SupramolecularGrammar\t" ++ SFT.Chemistry.SupramolecularGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.SupramolecularGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.SupramolecularGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.SupramolecularGrammar.decisionReason c)

  for c in SFT.Chemistry.NetworkGrammar.candidates do
    SFT.Host.EntryIO.println ("NetworkGrammar\t" ++ SFT.Chemistry.NetworkGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.NetworkGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.NetworkGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.NetworkGrammar.decisionReason c)

  for c in SFT.Chemistry.AcidbaseGrammar.candidates do
    SFT.Host.EntryIO.println ("AcidbaseGrammar\t" ++ SFT.Chemistry.AcidbaseGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.AcidbaseGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.AcidbaseGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.AcidbaseGrammar.decisionReason c)


private def parityPart16 : IO Unit := do
  for c in SFT.Chemistry.ProtonGrammar.candidates do
    SFT.Host.EntryIO.println ("ProtonGrammar\t" ++ SFT.Chemistry.ProtonGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.ProtonGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.ProtonGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.ProtonGrammar.decisionReason c)

  for c in SFT.Chemistry.LewisGrammar.candidates do
    SFT.Host.EntryIO.println ("LewisGrammar\t" ++ SFT.Chemistry.LewisGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.LewisGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.LewisGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.LewisGrammar.decisionReason c)

  for c in SFT.Chemistry.AmphotericGrammar.candidates do
    SFT.Host.EntryIO.println ("AmphotericGrammar\t" ++ SFT.Chemistry.AmphotericGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.AmphotericGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.AmphotericGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.AmphotericGrammar.decisionReason c)

  for c in SFT.Chemistry.BufferGrammar.candidates do
    SFT.Host.EntryIO.println ("BufferGrammar\t" ++ SFT.Chemistry.BufferGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.BufferGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.BufferGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.BufferGrammar.decisionReason c)

  for c in SFT.Chemistry.AffinityGrammar.candidates do
    SFT.Host.EntryIO.println ("AffinityGrammar\t" ++ SFT.Chemistry.AffinityGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.AffinityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.AffinityGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.AffinityGrammar.decisionReason c)

  for c in SFT.Chemistry.PolarityGrammar.candidates do
    SFT.Host.EntryIO.println ("PolarityGrammar\t" ++ SFT.Chemistry.PolarityGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.PolarityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.PolarityGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.PolarityGrammar.decisionReason c)

  for c in SFT.Chemistry.OxidationGrammar.candidates do
    SFT.Host.EntryIO.println ("OxidationGrammar\t" ++ SFT.Chemistry.OxidationGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.OxidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.OxidationGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.OxidationGrammar.decisionReason c)

  for c in SFT.Chemistry.RedoxGrammar.candidates do
    SFT.Host.EntryIO.println ("RedoxGrammar\t" ++ SFT.Chemistry.RedoxGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.RedoxGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.RedoxGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.RedoxGrammar.decisionReason c)

  for c in SFT.Chemistry.CellGrammar.candidates do
    SFT.Host.EntryIO.println ("CellGrammar\t" ++ SFT.Chemistry.CellGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.CellGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.CellGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.CellGrammar.decisionReason c)

  for c in SFT.Chemistry.ReactionGrammar.candidates do
    SFT.Host.EntryIO.println ("ReactionGrammar\t" ++ SFT.Chemistry.ReactionGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.ReactionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.ReactionGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.ReactionGrammar.decisionReason c)

  for c in SFT.Chemistry.MechanismGrammar.candidates do
    SFT.Host.EntryIO.println ("MechanismGrammar\t" ++ SFT.Chemistry.MechanismGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.MechanismGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.MechanismGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.MechanismGrammar.decisionReason c)

  for c in SFT.Chemistry.IntermediateGrammar.candidates do
    SFT.Host.EntryIO.println ("IntermediateGrammar\t" ++ SFT.Chemistry.IntermediateGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.IntermediateGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.IntermediateGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.IntermediateGrammar.decisionReason c)

  for c in SFT.Chemistry.ActivationGrammar.candidates do
    SFT.Host.EntryIO.println ("ActivationGrammar\t" ++ SFT.Chemistry.ActivationGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.ActivationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.ActivationGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.ActivationGrammar.decisionReason c)

  for c in SFT.Chemistry.RateGrammar.candidates do
    SFT.Host.EntryIO.println ("RateGrammar\t" ++ SFT.Chemistry.RateGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.RateGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.RateGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.RateGrammar.decisionReason c)

  for c in SFT.Chemistry.KineticOrderGrammar.candidates do
    SFT.Host.EntryIO.println ("KineticOrderGrammar\t" ++ SFT.Chemistry.KineticOrderGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.KineticOrderGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.KineticOrderGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.KineticOrderGrammar.decisionReason c)

  for c in SFT.Chemistry.EquilibriumGrammar.candidates do
    SFT.Host.EntryIO.println ("EquilibriumGrammar\t" ++ SFT.Chemistry.EquilibriumGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.EquilibriumGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.EquilibriumGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.EquilibriumGrammar.decisionReason c)

  for c in SFT.Chemistry.ThermochemistryGrammar.candidates do
    SFT.Host.EntryIO.println ("ThermochemistryGrammar\t" ++ SFT.Chemistry.ThermochemistryGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.ThermochemistryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.ThermochemistryGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.ThermochemistryGrammar.decisionReason c)

  for c in SFT.Chemistry.DirectionGrammar.candidates do
    SFT.Host.EntryIO.println ("DirectionGrammar\t" ++ SFT.Chemistry.DirectionGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.DirectionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.DirectionGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.DirectionGrammar.decisionReason c)

  for c in SFT.Chemistry.PhaseGrammar.candidates do
    SFT.Host.EntryIO.println ("PhaseGrammar\t" ++ SFT.Chemistry.PhaseGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.PhaseGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.PhaseGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.PhaseGrammar.decisionReason c)

  for c in SFT.Chemistry.PhotoGrammar.candidates do
    SFT.Host.EntryIO.println ("PhotoGrammar\t" ++ SFT.Chemistry.PhotoGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.PhotoGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.PhotoGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.PhotoGrammar.decisionReason c)

  for c in SFT.Chemistry.CatalystGrammar.candidates do
    SFT.Host.EntryIO.println ("CatalystGrammar\t" ++ SFT.Chemistry.CatalystGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.CatalystGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.CatalystGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.CatalystGrammar.decisionReason c)

  for c in SFT.Chemistry.SolubilityGrammar.candidates do
    SFT.Host.EntryIO.println ("SolubilityGrammar\t" ++ SFT.Chemistry.SolubilityGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.SolubilityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.SolubilityGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.SolubilityGrammar.decisionReason c)

  for c in SFT.Chemistry.PathwayGrammar.candidates do
    SFT.Host.EntryIO.println ("PathwayGrammar\t" ++ SFT.Chemistry.PathwayGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.PathwayGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.PathwayGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.PathwayGrammar.decisionReason c)

  for c in SFT.Chemistry.SelectivityGrammar.candidates do
    SFT.Host.EntryIO.println ("SelectivityGrammar\t" ++ SFT.Chemistry.SelectivityGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.SelectivityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.SelectivityGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.SelectivityGrammar.decisionReason c)


private def parityPart17 : IO Unit := do
  for c in SFT.Chemistry.ReactionNetGrammar.candidates do
    SFT.Host.EntryIO.println ("ReactionNetGrammar\t" ++ SFT.Chemistry.ReactionNetGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.ReactionNetGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.ReactionNetGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.ReactionNetGrammar.decisionReason c)

  for c in SFT.Chemistry.AutocatalysisGrammar.candidates do
    SFT.Host.EntryIO.println ("AutocatalysisGrammar\t" ++ SFT.Chemistry.AutocatalysisGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.AutocatalysisGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.AutocatalysisGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.AutocatalysisGrammar.decisionReason c)

  for c in SFT.Chemistry.AdsorptionGrammar.candidates do
    SFT.Host.EntryIO.println ("AdsorptionGrammar\t" ++ SFT.Chemistry.AdsorptionGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.AdsorptionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.AdsorptionGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.AdsorptionGrammar.decisionReason c)

  for c in SFT.Chemistry.ColloidGrammar.candidates do
    SFT.Host.EntryIO.println ("ColloidGrammar\t" ++ SFT.Chemistry.ColloidGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.ColloidGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.ColloidGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.ColloidGrammar.decisionReason c)

  for c in SFT.Chemistry.InterfaceTransferGrammar.candidates do
    SFT.Host.EntryIO.println ("InterfaceTransferGrammar\t" ++ SFT.Chemistry.InterfaceTransferGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.InterfaceTransferGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.InterfaceTransferGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.InterfaceTransferGrammar.decisionReason c)

  for c in SFT.Chemistry.ChiralityGrammar.candidates do
    SFT.Host.EntryIO.println ("ChiralityGrammar\t" ++ SFT.Chemistry.ChiralityGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.ChiralityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.ChiralityGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.ChiralityGrammar.decisionReason c)

  for c in SFT.Chemistry.EnantiomerGrammar.candidates do
    SFT.Host.EntryIO.println ("EnantiomerGrammar\t" ++ SFT.Chemistry.EnantiomerGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.EnantiomerGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.EnantiomerGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.EnantiomerGrammar.decisionReason c)

  for c in SFT.Chemistry.DiastereomerGrammar.candidates do
    SFT.Host.EntryIO.println ("DiastereomerGrammar\t" ++ SFT.Chemistry.DiastereomerGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.DiastereomerGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.DiastereomerGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.DiastereomerGrammar.decisionReason c)

  for c in SFT.Chemistry.FunctionalGrammar.candidates do
    SFT.Host.EntryIO.println ("FunctionalGrammar\t" ++ SFT.Chemistry.FunctionalGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.FunctionalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.FunctionalGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.FunctionalGrammar.decisionReason c)

  for c in SFT.Chemistry.ReactionFamilyGrammar.candidates do
    SFT.Host.EntryIO.println ("ReactionFamilyGrammar\t" ++ SFT.Chemistry.ReactionFamilyGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.ReactionFamilyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.ReactionFamilyGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.ReactionFamilyGrammar.decisionReason c)

  for c in SFT.Chemistry.PolymerChainGrammar.candidates do
    SFT.Host.EntryIO.println ("PolymerChainGrammar\t" ++ SFT.Chemistry.PolymerChainGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.PolymerChainGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.PolymerChainGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.PolymerChainGrammar.decisionReason c)

  for c in SFT.Chemistry.PolymerDistributionGrammar.candidates do
    SFT.Host.EntryIO.println ("PolymerDistributionGrammar\t" ++ SFT.Chemistry.PolymerDistributionGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.PolymerDistributionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.PolymerDistributionGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.PolymerDistributionGrammar.decisionReason c)

  for c in SFT.Chemistry.BiomolecularGrammar.candidates do
    SFT.Host.EntryIO.println ("BiomolecularGrammar\t" ++ SFT.Chemistry.BiomolecularGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.BiomolecularGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.BiomolecularGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.BiomolecularGrammar.decisionReason c)

  for c in SFT.Chemistry.AnalyticalSampleGrammar.candidates do
    SFT.Host.EntryIO.println ("AnalyticalSampleGrammar\t" ++ SFT.Chemistry.AnalyticalSampleGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.AnalyticalSampleGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.AnalyticalSampleGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.AnalyticalSampleGrammar.decisionReason c)

  for c in SFT.Chemistry.AnalyticalCalibrationGrammar.candidates do
    SFT.Host.EntryIO.println ("AnalyticalCalibrationGrammar\t" ++ SFT.Chemistry.AnalyticalCalibrationGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.AnalyticalCalibrationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.AnalyticalCalibrationGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.AnalyticalCalibrationGrammar.decisionReason c)

  for c in SFT.Chemistry.AnalyticalSelectivityGrammar.candidates do
    SFT.Host.EntryIO.println ("AnalyticalSelectivityGrammar\t" ++ SFT.Chemistry.AnalyticalSelectivityGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.AnalyticalSelectivityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.AnalyticalSelectivityGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.AnalyticalSelectivityGrammar.decisionReason c)

  for c in SFT.Chemistry.MassSpectralGrammar.candidates do
    SFT.Host.EntryIO.println ("MassSpectralGrammar\t" ++ SFT.Chemistry.MassSpectralGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.MassSpectralGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.MassSpectralGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.MassSpectralGrammar.decisionReason c)

  for c in SFT.Chemistry.InfraredGrammar.candidates do
    SFT.Host.EntryIO.println ("InfraredGrammar\t" ++ SFT.Chemistry.InfraredGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.InfraredGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.InfraredGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.InfraredGrammar.decisionReason c)

  for c in SFT.Chemistry.UVVisGrammar.candidates do
    SFT.Host.EntryIO.println ("UVVisGrammar\t" ++ SFT.Chemistry.UVVisGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.UVVisGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.UVVisGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.UVVisGrammar.decisionReason c)

  for c in SFT.Chemistry.RotVibGrammar.candidates do
    SFT.Host.EntryIO.println ("RotVibGrammar\t" ++ SFT.Chemistry.RotVibGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.RotVibGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.RotVibGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.RotVibGrammar.decisionReason c)

  for c in SFT.Chemistry.AnalyticalRecordGrammar.candidates do
    SFT.Host.EntryIO.println ("AnalyticalRecordGrammar\t" ++ SFT.Chemistry.AnalyticalRecordGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.AnalyticalRecordGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.AnalyticalRecordGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.AnalyticalRecordGrammar.decisionReason c)

  for c in SFT.Physics.AtomicOrbitCapacityGrammar.candidates do
    SFT.Host.EntryIO.println ("AtomicOrbitCapacityGrammar\t" ++ SFT.Physics.AtomicOrbitCapacityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.AtomicOrbitCapacityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.AtomicOrbitCapacityGrammar.exactForm c ++ "\t" ++ SFT.Physics.AtomicOrbitCapacityGrammar.decisionReason c)

  for c in SFT.Physics.NuclearClosureGrammar.candidates do
    SFT.Host.EntryIO.println ("NuclearClosureGrammar\t" ++ SFT.Physics.NuclearClosureGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.NuclearClosureGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.NuclearClosureGrammar.exactForm c ++ "\t" ++ SFT.Physics.NuclearClosureGrammar.decisionReason c)

  for c in SFT.Physics.AtomicBoundaryGrammar.candidates do
    SFT.Host.EntryIO.println ("AtomicBoundaryGrammar\t" ++ SFT.Physics.AtomicBoundaryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.AtomicBoundaryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.AtomicBoundaryGrammar.exactForm c ++ "\t" ++ SFT.Physics.AtomicBoundaryGrammar.decisionReason c)


private def parityPart18 : IO Unit := do
  for c in SFT.Physics.AlphaIntervalGrammar.candidates do
    SFT.Host.EntryIO.println ("AlphaIntervalGrammar\t" ++ SFT.Physics.AlphaIntervalGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.AlphaIntervalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.AlphaIntervalGrammar.exactForm c ++ "\t" ++ SFT.Physics.AlphaIntervalGrammar.decisionReason c)

  for c in SFT.Physics.NuclearSequenceGrammar.candidates do
    SFT.Host.EntryIO.println ("NuclearSequenceGrammar\t" ++ SFT.Physics.NuclearSequenceGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.NuclearSequenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.NuclearSequenceGrammar.exactForm c ++ "\t" ++ SFT.Physics.NuclearSequenceGrammar.decisionReason c)

  for c in SFT.Materials.MaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("MaterialGrammar\t" ++ SFT.Materials.MaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.MaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.MaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.MaterialGrammar.decisionReason c)

  for c in SFT.Physics.InverseSquareGrammar.candidates do
    SFT.Host.EntryIO.println ("InverseSquareGrammar\t" ++ SFT.Physics.InverseSquareGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.InverseSquareGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.InverseSquareGrammar.exactForm c ++ "\t" ++ SFT.Physics.InverseSquareGrammar.decisionReason c)

  for c in SFT.Physics.InverseSquareIntervalGrammar.candidates do
    SFT.Host.EntryIO.println ("InverseSquareIntervalGrammar\t" ++ SFT.Physics.InverseSquareIntervalGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.InverseSquareIntervalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.InverseSquareIntervalGrammar.exactForm c ++ "\t" ++ SFT.Physics.InverseSquareIntervalGrammar.decisionReason c)

  for c in SFT.Chemistry.GBlockGrammar.candidates do
    SFT.Host.EntryIO.println ("GBlockGrammar\t" ++ SFT.Chemistry.GBlockGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.GBlockGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.GBlockGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.GBlockGrammar.decisionReason c)

  for c in SFT.Chemistry.SmithiumGrammar.candidates do
    SFT.Host.EntryIO.println ("SmithiumGrammar\t" ++ SFT.Chemistry.SmithiumGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.SmithiumGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.SmithiumGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.SmithiumGrammar.decisionReason c)

  for c in SFT.Chemistry.PeriodicEndpointGrammar.candidates do
    SFT.Host.EntryIO.println ("PeriodicEndpointGrammar\t" ++ SFT.Chemistry.PeriodicEndpointGrammar.candidateId c ++ "\t" ++ (if SFT.Chemistry.PeriodicEndpointGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Chemistry.PeriodicEndpointGrammar.exactForm c ++ "\t" ++ SFT.Chemistry.PeriodicEndpointGrammar.decisionReason c)

  for c in SFT.Materials.SpecimenGrammar.candidates do
    SFT.Host.EntryIO.println ("SpecimenGrammar\t" ++ SFT.Materials.SpecimenGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.SpecimenGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.SpecimenGrammar.exactForm c ++ "\t" ++ SFT.Materials.SpecimenGrammar.decisionReason c)

  for c in SFT.Materials.CompositionGrammar.candidates do
    SFT.Host.EntryIO.println ("CompositionGrammar\t" ++ SFT.Materials.CompositionGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.CompositionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.CompositionGrammar.exactForm c ++ "\t" ++ SFT.Materials.CompositionGrammar.decisionReason c)

  for c in SFT.Materials.PhaseGrammar.candidates do
    SFT.Host.EntryIO.println ("PhaseGrammar\t" ++ SFT.Materials.PhaseGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.PhaseGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.PhaseGrammar.exactForm c ++ "\t" ++ SFT.Materials.PhaseGrammar.decisionReason c)

  for c in SFT.Materials.MicrostructureGrammar.candidates do
    SFT.Host.EntryIO.println ("MicrostructureGrammar\t" ++ SFT.Materials.MicrostructureGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.MicrostructureGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.MicrostructureGrammar.exactForm c ++ "\t" ++ SFT.Materials.MicrostructureGrammar.decisionReason c)

  for c in SFT.Materials.PropertyGrammar.candidates do
    SFT.Host.EntryIO.println ("PropertyGrammar\t" ++ SFT.Materials.PropertyGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.PropertyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.PropertyGrammar.exactForm c ++ "\t" ++ SFT.Materials.PropertyGrammar.decisionReason c)

  for c in SFT.Materials.TraceabilityGrammar.candidates do
    SFT.Host.EntryIO.println ("TraceabilityGrammar\t" ++ SFT.Materials.TraceabilityGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.TraceabilityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.TraceabilityGrammar.exactForm c ++ "\t" ++ SFT.Materials.TraceabilityGrammar.decisionReason c)

  for c in SFT.Materials.LatticeGrammar.candidates do
    SFT.Host.EntryIO.println ("LatticeGrammar\t" ++ SFT.Materials.LatticeGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.LatticeGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.LatticeGrammar.exactForm c ++ "\t" ++ SFT.Materials.LatticeGrammar.decisionReason c)

  for c in SFT.Materials.UnitCellGrammar.candidates do
    SFT.Host.EntryIO.println ("UnitCellGrammar\t" ++ SFT.Materials.UnitCellGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.UnitCellGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.UnitCellGrammar.exactForm c ++ "\t" ++ SFT.Materials.UnitCellGrammar.decisionReason c)

  for c in SFT.Materials.CrystalTranslationGrammar.candidates do
    SFT.Host.EntryIO.println ("CrystalTranslationGrammar\t" ++ SFT.Materials.CrystalTranslationGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.CrystalTranslationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.CrystalTranslationGrammar.exactForm c ++ "\t" ++ SFT.Materials.CrystalTranslationGrammar.decisionReason c)

  for c in SFT.Materials.CubicGrammar.candidates do
    SFT.Host.EntryIO.println ("CubicGrammar\t" ++ SFT.Materials.CubicGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.CubicGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.CubicGrammar.exactForm c ++ "\t" ++ SFT.Materials.CubicGrammar.decisionReason c)

  for c in SFT.Materials.RotationGrammar.candidates do
    SFT.Host.EntryIO.println ("RotationGrammar\t" ++ SFT.Materials.RotationGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.RotationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.RotationGrammar.exactForm c ++ "\t" ++ SFT.Materials.RotationGrammar.decisionReason c)

  for c in SFT.Materials.SystemsGrammar.candidates do
    SFT.Host.EntryIO.println ("SystemsGrammar\t" ++ SFT.Materials.SystemsGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.SystemsGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.SystemsGrammar.exactForm c ++ "\t" ++ SFT.Materials.SystemsGrammar.decisionReason c)

  for c in SFT.Materials.BravaisGrammar.candidates do
    SFT.Host.EntryIO.println ("BravaisGrammar\t" ++ SFT.Materials.BravaisGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.BravaisGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.BravaisGrammar.exactForm c ++ "\t" ++ SFT.Materials.BravaisGrammar.decisionReason c)

  for c in SFT.Materials.ReciprocalGrammar.candidates do
    SFT.Host.EntryIO.println ("ReciprocalGrammar\t" ++ SFT.Materials.ReciprocalGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.ReciprocalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.ReciprocalGrammar.exactForm c ++ "\t" ++ SFT.Materials.ReciprocalGrammar.decisionReason c)

  for c in SFT.Materials.QuasicrystalGrammar.candidates do
    SFT.Host.EntryIO.println ("QuasicrystalGrammar\t" ++ SFT.Materials.QuasicrystalGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.QuasicrystalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.QuasicrystalGrammar.exactForm c ++ "\t" ++ SFT.Materials.QuasicrystalGrammar.decisionReason c)

  for c in SFT.Materials.PhononGrammar.candidates do
    SFT.Host.EntryIO.println ("PhononGrammar\t" ++ SFT.Materials.PhononGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.PhononGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.PhononGrammar.exactForm c ++ "\t" ++ SFT.Materials.PhononGrammar.decisionReason c)


private def parityPart19 : IO Unit := do
  for c in SFT.Materials.PointDefectGrammar.candidates do
    SFT.Host.EntryIO.println ("PointDefectGrammar\t" ++ SFT.Materials.PointDefectGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.PointDefectGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.PointDefectGrammar.exactForm c ++ "\t" ++ SFT.Materials.PointDefectGrammar.decisionReason c)

  for c in SFT.Materials.VacancyGrammar.candidates do
    SFT.Host.EntryIO.println ("VacancyGrammar\t" ++ SFT.Materials.VacancyGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.VacancyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.VacancyGrammar.exactForm c ++ "\t" ++ SFT.Materials.VacancyGrammar.decisionReason c)

  for c in SFT.Materials.InterstitialGrammar.candidates do
    SFT.Host.EntryIO.println ("InterstitialGrammar\t" ++ SFT.Materials.InterstitialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.InterstitialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.InterstitialGrammar.exactForm c ++ "\t" ++ SFT.Materials.InterstitialGrammar.decisionReason c)

  for c in SFT.Materials.DislocationGrammar.candidates do
    SFT.Host.EntryIO.println ("DislocationGrammar\t" ++ SFT.Materials.DislocationGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.DislocationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.DislocationGrammar.exactForm c ++ "\t" ++ SFT.Materials.DislocationGrammar.decisionReason c)

  for c in SFT.Materials.GrainGrammar.candidates do
    SFT.Host.EntryIO.println ("GrainGrammar\t" ++ SFT.Materials.GrainGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.GrainGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.GrainGrammar.exactForm c ++ "\t" ++ SFT.Materials.GrainGrammar.decisionReason c)

  for c in SFT.Materials.InterfaceGrammar.candidates do
    SFT.Host.EntryIO.println ("InterfaceGrammar\t" ++ SFT.Materials.InterfaceGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.InterfaceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.InterfaceGrammar.exactForm c ++ "\t" ++ SFT.Materials.InterfaceGrammar.decisionReason c)

  for c in SFT.Materials.DiffusionGrammar.candidates do
    SFT.Host.EntryIO.println ("DiffusionGrammar\t" ++ SFT.Materials.DiffusionGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.DiffusionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.DiffusionGrammar.exactForm c ++ "\t" ++ SFT.Materials.DiffusionGrammar.decisionReason c)

  for c in SFT.Materials.NucleationGrammar.candidates do
    SFT.Host.EntryIO.println ("NucleationGrammar\t" ++ SFT.Materials.NucleationGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.NucleationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.NucleationGrammar.exactForm c ++ "\t" ++ SFT.Materials.NucleationGrammar.decisionReason c)

  for c in SFT.Materials.BandGapGrammar.candidates do
    SFT.Host.EntryIO.println ("BandGapGrammar\t" ++ SFT.Materials.BandGapGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.BandGapGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.BandGapGrammar.exactForm c ++ "\t" ++ SFT.Materials.BandGapGrammar.decisionReason c)

  for c in SFT.Materials.ConductorGrammar.candidates do
    SFT.Host.EntryIO.println ("ConductorGrammar\t" ++ SFT.Materials.ConductorGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.ConductorGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.ConductorGrammar.exactForm c ++ "\t" ++ SFT.Materials.ConductorGrammar.decisionReason c)

  for c in SFT.Materials.DualityGrammar.candidates do
    SFT.Host.EntryIO.println ("DualityGrammar\t" ++ SFT.Materials.DualityGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.DualityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.DualityGrammar.exactForm c ++ "\t" ++ SFT.Materials.DualityGrammar.decisionReason c)

  for c in SFT.Materials.OccupationGrammar.candidates do
    SFT.Host.EntryIO.println ("OccupationGrammar\t" ++ SFT.Materials.OccupationGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.OccupationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.OccupationGrammar.exactForm c ++ "\t" ++ SFT.Materials.OccupationGrammar.decisionReason c)

  for c in SFT.Materials.DopingGrammar.candidates do
    SFT.Host.EntryIO.println ("DopingGrammar\t" ++ SFT.Materials.DopingGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.DopingGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.DopingGrammar.exactForm c ++ "\t" ++ SFT.Materials.DopingGrammar.decisionReason c)

  for c in SFT.Materials.PNTypeGrammar.candidates do
    SFT.Host.EntryIO.println ("PNTypeGrammar\t" ++ SFT.Materials.PNTypeGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.PNTypeGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.PNTypeGrammar.exactForm c ++ "\t" ++ SFT.Materials.PNTypeGrammar.decisionReason c)

  for c in SFT.Materials.SemiTransportGrammar.candidates do
    SFT.Host.EntryIO.println ("SemiTransportGrammar\t" ++ SFT.Materials.SemiTransportGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.SemiTransportGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.SemiTransportGrammar.exactForm c ++ "\t" ++ SFT.Materials.SemiTransportGrammar.decisionReason c)

  for c in SFT.Materials.SemiOpticalGrammar.candidates do
    SFT.Host.EntryIO.println ("SemiOpticalGrammar\t" ++ SFT.Materials.SemiOpticalGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.SemiOpticalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.SemiOpticalGrammar.exactForm c ++ "\t" ++ SFT.Materials.SemiOpticalGrammar.decisionReason c)

  for c in SFT.Materials.CoherentPairGrammar.candidates do
    SFT.Host.EntryIO.println ("CoherentPairGrammar\t" ++ SFT.Materials.CoherentPairGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.CoherentPairGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.CoherentPairGrammar.exactForm c ++ "\t" ++ SFT.Materials.CoherentPairGrammar.decisionReason c)

  for c in SFT.Materials.ZeroResistanceGrammar.candidates do
    SFT.Host.EntryIO.println ("ZeroResistanceGrammar\t" ++ SFT.Materials.ZeroResistanceGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.ZeroResistanceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.ZeroResistanceGrammar.exactForm c ++ "\t" ++ SFT.Materials.ZeroResistanceGrammar.decisionReason c)

  for c in SFT.Materials.MeissnerGrammar.candidates do
    SFT.Host.EntryIO.println ("MeissnerGrammar\t" ++ SFT.Materials.MeissnerGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.MeissnerGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.MeissnerGrammar.exactForm c ++ "\t" ++ SFT.Materials.MeissnerGrammar.decisionReason c)

  for c in SFT.Materials.FluxQuantizationGrammar.candidates do
    SFT.Host.EntryIO.println ("FluxQuantizationGrammar\t" ++ SFT.Materials.FluxQuantizationGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.FluxQuantizationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.FluxQuantizationGrammar.exactForm c ++ "\t" ++ SFT.Materials.FluxQuantizationGrammar.decisionReason c)

  for c in SFT.Materials.JosephsonGrammar.candidates do
    SFT.Host.EntryIO.println ("JosephsonGrammar\t" ++ SFT.Materials.JosephsonGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.JosephsonGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.JosephsonGrammar.exactForm c ++ "\t" ++ SFT.Materials.JosephsonGrammar.decisionReason c)

  for c in SFT.Materials.SuperfluidGrammar.candidates do
    SFT.Host.EntryIO.println ("SuperfluidGrammar\t" ++ SFT.Materials.SuperfluidGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.SuperfluidGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.SuperfluidGrammar.exactForm c ++ "\t" ++ SFT.Materials.SuperfluidGrammar.decisionReason c)

  for c in SFT.Materials.CirculationGrammar.candidates do
    SFT.Host.EntryIO.println ("CirculationGrammar\t" ++ SFT.Materials.CirculationGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.CirculationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.CirculationGrammar.exactForm c ++ "\t" ++ SFT.Materials.CirculationGrammar.decisionReason c)

  for c in SFT.Materials.MaterialInvariantGrammar.candidates do
    SFT.Host.EntryIO.println ("MaterialInvariantGrammar\t" ++ SFT.Materials.MaterialInvariantGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.MaterialInvariantGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.MaterialInvariantGrammar.exactForm c ++ "\t" ++ SFT.Materials.MaterialInvariantGrammar.decisionReason c)


private def parityPart20 : IO Unit := do
  for c in SFT.Materials.BulkBoundaryGrammar.candidates do
    SFT.Host.EntryIO.println ("BulkBoundaryGrammar\t" ++ SFT.Materials.BulkBoundaryGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.BulkBoundaryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.BulkBoundaryGrammar.exactForm c ++ "\t" ++ SFT.Materials.BulkBoundaryGrammar.decisionReason c)

  for c in SFT.Materials.StressStrainGrammar.candidates do
    SFT.Host.EntryIO.println ("StressStrainGrammar\t" ++ SFT.Materials.StressStrainGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.StressStrainGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.StressStrainGrammar.exactForm c ++ "\t" ++ SFT.Materials.StressStrainGrammar.decisionReason c)

  for c in SFT.Materials.ElasticityGrammar.candidates do
    SFT.Host.EntryIO.println ("ElasticityGrammar\t" ++ SFT.Materials.ElasticityGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.ElasticityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.ElasticityGrammar.exactForm c ++ "\t" ++ SFT.Materials.ElasticityGrammar.decisionReason c)

  for c in SFT.Materials.PlasticityGrammar.candidates do
    SFT.Host.EntryIO.println ("PlasticityGrammar\t" ++ SFT.Materials.PlasticityGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.PlasticityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.PlasticityGrammar.exactForm c ++ "\t" ++ SFT.Materials.PlasticityGrammar.decisionReason c)

  for c in SFT.Materials.SlipGrammar.candidates do
    SFT.Host.EntryIO.println ("SlipGrammar\t" ++ SFT.Materials.SlipGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.SlipGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.SlipGrammar.exactForm c ++ "\t" ++ SFT.Materials.SlipGrammar.decisionReason c)

  for c in SFT.Materials.ModulusGrammar.candidates do
    SFT.Host.EntryIO.println ("ModulusGrammar\t" ++ SFT.Materials.ModulusGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.ModulusGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.ModulusGrammar.exactForm c ++ "\t" ++ SFT.Materials.ModulusGrammar.decisionReason c)

  for c in SFT.Materials.StrengthGrammar.candidates do
    SFT.Host.EntryIO.println ("StrengthGrammar\t" ++ SFT.Materials.StrengthGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.StrengthGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.StrengthGrammar.exactForm c ++ "\t" ++ SFT.Materials.StrengthGrammar.decisionReason c)

  for c in SFT.Materials.FractureGrammar.candidates do
    SFT.Host.EntryIO.println ("FractureGrammar\t" ++ SFT.Materials.FractureGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.FractureGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.FractureGrammar.exactForm c ++ "\t" ++ SFT.Materials.FractureGrammar.decisionReason c)

  for c in SFT.Materials.FatigueCreepGrammar.candidates do
    SFT.Host.EntryIO.println ("FatigueCreepGrammar\t" ++ SFT.Materials.FatigueCreepGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.FatigueCreepGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.FatigueCreepGrammar.exactForm c ++ "\t" ++ SFT.Materials.FatigueCreepGrammar.decisionReason c)

  for c in SFT.Materials.HeatCapacityGrammar.candidates do
    SFT.Host.EntryIO.println ("HeatCapacityGrammar\t" ++ SFT.Materials.HeatCapacityGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.HeatCapacityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.HeatCapacityGrammar.exactForm c ++ "\t" ++ SFT.Materials.HeatCapacityGrammar.decisionReason c)

  for c in SFT.Materials.ThermalConductionGrammar.candidates do
    SFT.Host.EntryIO.println ("ThermalConductionGrammar\t" ++ SFT.Materials.ThermalConductionGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.ThermalConductionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.ThermalConductionGrammar.exactForm c ++ "\t" ++ SFT.Materials.ThermalConductionGrammar.decisionReason c)

  for c in SFT.Materials.ThermalExpansionGrammar.candidates do
    SFT.Host.EntryIO.println ("ThermalExpansionGrammar\t" ++ SFT.Materials.ThermalExpansionGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.ThermalExpansionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.ThermalExpansionGrammar.exactForm c ++ "\t" ++ SFT.Materials.ThermalExpansionGrammar.decisionReason c)

  for c in SFT.Materials.FerromagnetismGrammar.candidates do
    SFT.Host.EntryIO.println ("FerromagnetismGrammar\t" ++ SFT.Materials.FerromagnetismGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.FerromagnetismGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.FerromagnetismGrammar.exactForm c ++ "\t" ++ SFT.Materials.FerromagnetismGrammar.decisionReason c)

  for c in SFT.Materials.AntiferromagnetismGrammar.candidates do
    SFT.Host.EntryIO.println ("AntiferromagnetismGrammar\t" ++ SFT.Materials.AntiferromagnetismGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.AntiferromagnetismGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.AntiferromagnetismGrammar.exactForm c ++ "\t" ++ SFT.Materials.AntiferromagnetismGrammar.decisionReason c)

  for c in SFT.Materials.DielectricPolarizationGrammar.candidates do
    SFT.Host.EntryIO.println ("DielectricPolarizationGrammar\t" ++ SFT.Materials.DielectricPolarizationGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.DielectricPolarizationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.DielectricPolarizationGrammar.exactForm c ++ "\t" ++ SFT.Materials.DielectricPolarizationGrammar.decisionReason c)

  for c in SFT.Materials.RefractiveResponseGrammar.candidates do
    SFT.Host.EntryIO.println ("RefractiveResponseGrammar\t" ++ SFT.Materials.RefractiveResponseGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.RefractiveResponseGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.RefractiveResponseGrammar.exactForm c ++ "\t" ++ SFT.Materials.RefractiveResponseGrammar.decisionReason c)

  for c in SFT.Materials.MaterialTransitionGrammar.candidates do
    SFT.Host.EntryIO.println ("MaterialTransitionGrammar\t" ++ SFT.Materials.MaterialTransitionGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.MaterialTransitionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.MaterialTransitionGrammar.exactForm c ++ "\t" ++ SFT.Materials.MaterialTransitionGrammar.decisionReason c)

  for c in SFT.Materials.MetallicMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("MetallicMaterialGrammar\t" ++ SFT.Materials.MetallicMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.MetallicMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.MetallicMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.MetallicMaterialGrammar.decisionReason c)

  for c in SFT.Materials.CeramicMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("CeramicMaterialGrammar\t" ++ SFT.Materials.CeramicMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.CeramicMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.CeramicMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.CeramicMaterialGrammar.decisionReason c)

  for c in SFT.Materials.PolymerMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("PolymerMaterialGrammar\t" ++ SFT.Materials.PolymerMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.PolymerMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.PolymerMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.PolymerMaterialGrammar.decisionReason c)

  for c in SFT.Materials.CompositeMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("CompositeMaterialGrammar\t" ++ SFT.Materials.CompositeMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.CompositeMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.CompositeMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.CompositeMaterialGrammar.decisionReason c)

  for c in SFT.Materials.GlassMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("GlassMaterialGrammar\t" ++ SFT.Materials.GlassMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.GlassMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.GlassMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.GlassMaterialGrammar.decisionReason c)

  for c in SFT.Materials.PorousMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("PorousMaterialGrammar\t" ++ SFT.Materials.PorousMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.PorousMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.PorousMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.PorousMaterialGrammar.decisionReason c)

  for c in SFT.Materials.BulkMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("BulkMaterialGrammar\t" ++ SFT.Materials.BulkMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.BulkMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.BulkMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.BulkMaterialGrammar.decisionReason c)


private def parityPart21 : IO Unit := do
  for c in SFT.Materials.AnisotropyMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("AnisotropyMaterialGrammar\t" ++ SFT.Materials.AnisotropyMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.AnisotropyMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.AnisotropyMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.AnisotropyMaterialGrammar.decisionReason c)

  for c in SFT.Materials.SizeMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("SizeMaterialGrammar\t" ++ SFT.Materials.SizeMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.SizeMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.SizeMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.SizeMaterialGrammar.decisionReason c)

  for c in SFT.Materials.ProcessMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("ProcessMaterialGrammar\t" ++ SFT.Materials.ProcessMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.ProcessMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.ProcessMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.ProcessMaterialGrammar.decisionReason c)

  for c in SFT.Materials.PhaseMapMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("PhaseMapMaterialGrammar\t" ++ SFT.Materials.PhaseMapMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.PhaseMapMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.PhaseMapMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.PhaseMapMaterialGrammar.decisionReason c)

  for c in SFT.Materials.SolidificationMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("SolidificationMaterialGrammar\t" ++ SFT.Materials.SolidificationMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.SolidificationMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.SolidificationMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.SolidificationMaterialGrammar.decisionReason c)

  for c in SFT.Materials.SinteringMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("SinteringMaterialGrammar\t" ++ SFT.Materials.SinteringMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.SinteringMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.SinteringMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.SinteringMaterialGrammar.decisionReason c)

  for c in SFT.Materials.HeatMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("HeatMaterialGrammar\t" ++ SFT.Materials.HeatMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.HeatMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.HeatMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.HeatMaterialGrammar.decisionReason c)

  for c in SFT.Materials.CorrosionMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("CorrosionMaterialGrammar\t" ++ SFT.Materials.CorrosionMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.CorrosionMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.CorrosionMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.CorrosionMaterialGrammar.decisionReason c)

  for c in SFT.Materials.WearMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("WearMaterialGrammar\t" ++ SFT.Materials.WearMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.WearMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.WearMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.WearMaterialGrammar.decisionReason c)

  for c in SFT.Materials.RadiationDamageMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("RadiationDamageMaterialGrammar\t" ++ SFT.Materials.RadiationDamageMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.RadiationDamageMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.RadiationDamageMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.RadiationDamageMaterialGrammar.decisionReason c)

  for c in SFT.Materials.PiezoMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("PiezoMaterialGrammar\t" ++ SFT.Materials.PiezoMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.PiezoMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.PiezoMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.PiezoMaterialGrammar.decisionReason c)

  for c in SFT.Materials.FerroelectricMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("FerroelectricMaterialGrammar\t" ++ SFT.Materials.FerroelectricMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.FerroelectricMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.FerroelectricMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.FerroelectricMaterialGrammar.decisionReason c)

  for c in SFT.Materials.ThermoelectricMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("ThermoelectricMaterialGrammar\t" ++ SFT.Materials.ThermoelectricMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.ThermoelectricMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.ThermoelectricMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.ThermoelectricMaterialGrammar.decisionReason c)

  for c in SFT.Materials.PhotonicMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("PhotonicMaterialGrammar\t" ++ SFT.Materials.PhotonicMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.PhotonicMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.PhotonicMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.PhotonicMaterialGrammar.decisionReason c)

  for c in SFT.Materials.FunctionalMagneticMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("FunctionalMagneticMaterialGrammar\t" ++ SFT.Materials.FunctionalMagneticMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.FunctionalMagneticMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.FunctionalMagneticMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.FunctionalMagneticMaterialGrammar.decisionReason c)

  for c in SFT.Materials.NanoRegimeMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("NanoRegimeMaterialGrammar\t" ++ SFT.Materials.NanoRegimeMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.NanoRegimeMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.NanoRegimeMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.NanoRegimeMaterialGrammar.decisionReason c)

  for c in SFT.Materials.BiomaterialMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("BiomaterialMaterialGrammar\t" ++ SFT.Materials.BiomaterialMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.BiomaterialMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.BiomaterialMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.BiomaterialMaterialGrammar.decisionReason c)

  for c in SFT.Materials.LifecycleMaterialGrammar.candidates do
    SFT.Host.EntryIO.println ("LifecycleMaterialGrammar\t" ++ SFT.Materials.LifecycleMaterialGrammar.candidateId c ++ "\t" ++ (if SFT.Materials.LifecycleMaterialGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Materials.LifecycleMaterialGrammar.exactForm c ++ "\t" ++ SFT.Materials.LifecycleMaterialGrammar.decisionReason c)

  for c in SFT.Physics.KoideIntervalGrammar.candidates do
    SFT.Host.EntryIO.println ("KoideIntervalGrammar\t" ++ SFT.Physics.KoideIntervalGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.KoideIntervalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.KoideIntervalGrammar.exactForm c ++ "\t" ++ SFT.Physics.KoideIntervalGrammar.decisionReason c)

  for c in SFT.Foundation.AdmissionGrammar.candidates do
    SFT.Host.EntryIO.println ("AdmissionGrammar\t" ++ SFT.Foundation.AdmissionGrammar.candidateId c ++ "\t" ++ (if SFT.Foundation.AdmissionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Foundation.AdmissionGrammar.exactForm c ++ "\t" ++ SFT.Foundation.AdmissionGrammar.decisionReason c)

  for c in SFT.Mathematics.AlgebraicBalanceGrammar.candidates do
    SFT.Host.EntryIO.println ("AlgebraicBalanceGrammar\t" ++ SFT.Mathematics.AlgebraicBalanceGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.AlgebraicBalanceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.AlgebraicBalanceGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.AlgebraicBalanceGrammar.decisionReason c)

  for c in SFT.Mathematics.BoundedNBodyGrammar.candidates do
    SFT.Host.EntryIO.println ("BoundedNBodyGrammar\t" ++ SFT.Mathematics.BoundedNBodyGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.BoundedNBodyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.BoundedNBodyGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.BoundedNBodyGrammar.decisionReason c)

  for c in SFT.Mathematics.FlooredFluidGrammar.candidates do
    SFT.Host.EntryIO.println ("FlooredFluidGrammar\t" ++ SFT.Mathematics.FlooredFluidGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.FlooredFluidGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.FlooredFluidGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.FlooredFluidGrammar.decisionReason c)

  for c in SFT.Mathematics.PrimePairGrammar.candidates do
    SFT.Host.EntryIO.println ("PrimePairGrammar\t" ++ SFT.Mathematics.PrimePairGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.PrimePairGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.PrimePairGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.PrimePairGrammar.decisionReason c)


private def parityPart22 : IO Unit := do
  for c in SFT.Mathematics.RiemannMirrorGrammar.candidates do
    SFT.Host.EntryIO.println ("RiemannMirrorGrammar\t" ++ SFT.Mathematics.RiemannMirrorGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.RiemannMirrorGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.RiemannMirrorGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.RiemannMirrorGrammar.decisionReason c)

  for c in SFT.Mathematics.CollatzGrammar.candidates do
    SFT.Host.EntryIO.println ("CollatzGrammar\t" ++ SFT.Mathematics.CollatzGrammar.candidateId c ++ "\t" ++ (if SFT.Mathematics.CollatzGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Mathematics.CollatzGrammar.exactForm c ++ "\t" ++ SFT.Mathematics.CollatzGrammar.decisionReason c)

  for c in SFT.Computation.NativeBusyGrammar.candidates do
    SFT.Host.EntryIO.println ("NativeBusyGrammar\t" ++ SFT.Computation.NativeBusyGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.NativeBusyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.NativeBusyGrammar.exactForm c ++ "\t" ++ SFT.Computation.NativeBusyGrammar.decisionReason c)

  for c in SFT.Computation.NativePnpGrammar.candidates do
    SFT.Host.EntryIO.println ("NativePnpGrammar\t" ++ SFT.Computation.NativePnpGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.NativePnpGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.NativePnpGrammar.exactForm c ++ "\t" ++ SFT.Computation.NativePnpGrammar.decisionReason c)

  for c in SFT.Computation.NativeCircuitGrammar.candidates do
    SFT.Host.EntryIO.println ("NativeCircuitGrammar\t" ++ SFT.Computation.NativeCircuitGrammar.candidateId c ++ "\t" ++ (if SFT.Computation.NativeCircuitGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Computation.NativeCircuitGrammar.exactForm c ++ "\t" ++ SFT.Computation.NativeCircuitGrammar.decisionReason c)

  for c in SFT.QuantumComputation.UnboundedGrammar.candidates do
    SFT.Host.EntryIO.println ("UnboundedGrammar\t" ++ SFT.QuantumComputation.UnboundedGrammar.candidateId c ++ "\t" ++ (if SFT.QuantumComputation.UnboundedGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.QuantumComputation.UnboundedGrammar.exactForm c ++ "\t" ++ SFT.QuantumComputation.UnboundedGrammar.decisionReason c)

  for c in SFT.Physics.PMNSGrammar.candidates do
    SFT.Host.EntryIO.println ("PMNSGrammar\t" ++ SFT.Physics.PMNSGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PMNSGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PMNSGrammar.exactForm c ++ "\t" ++ SFT.Physics.PMNSGrammar.decisionReason c)

  for c in SFT.Physics.WZGrammar.candidates do
    SFT.Host.EntryIO.println ("WZGrammar\t" ++ SFT.Physics.WZGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.WZGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.WZGrammar.exactForm c ++ "\t" ++ SFT.Physics.WZGrammar.decisionReason c)

  for c in SFT.Physics.CPGrammar.candidates do
    SFT.Host.EntryIO.println ("CPGrammar\t" ++ SFT.Physics.CPGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CPGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CPGrammar.exactForm c ++ "\t" ++ SFT.Physics.CPGrammar.decisionReason c)

  for c in SFT.Physics.DiracGrammar.candidates do
    SFT.Host.EntryIO.println ("DiracGrammar\t" ++ SFT.Physics.DiracGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DiracGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DiracGrammar.exactForm c ++ "\t" ++ SFT.Physics.DiracGrammar.decisionReason c)

  for c in SFT.Physics.ParityGrammar.candidates do
    SFT.Host.EntryIO.println ("ParityGrammar\t" ++ SFT.Physics.ParityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ParityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ParityGrammar.exactForm c ++ "\t" ++ SFT.Physics.ParityGrammar.decisionReason c)

  for c in SFT.Physics.EWValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("EWValidationGrammar\t" ++ SFT.Physics.EWValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.EWValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.EWValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.EWValidationGrammar.decisionReason c)

  for c in SFT.Physics.HierarchyValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("HierarchyValidationGrammar\t" ++ SFT.Physics.HierarchyValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.HierarchyValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.HierarchyValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.HierarchyValidationGrammar.decisionReason c)

  for c in SFT.Physics.SectorValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("SectorValidationGrammar\t" ++ SFT.Physics.SectorValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SectorValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SectorValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.SectorValidationGrammar.decisionReason c)

  for c in SFT.Physics.VacuumInertiaGrammar.candidates do
    SFT.Host.EntryIO.println ("VacuumInertiaGrammar\t" ++ SFT.Physics.VacuumInertiaGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.VacuumInertiaGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.VacuumInertiaGrammar.exactForm c ++ "\t" ++ SFT.Physics.VacuumInertiaGrammar.decisionReason c)

  for c in SFT.Physics.VacuumBeatGrammar.candidates do
    SFT.Host.EntryIO.println ("VacuumBeatGrammar\t" ++ SFT.Physics.VacuumBeatGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.VacuumBeatGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.VacuumBeatGrammar.exactForm c ++ "\t" ++ SFT.Physics.VacuumBeatGrammar.decisionReason c)

  for c in SFT.Physics.VacuumCycleGrammar.candidates do
    SFT.Host.EntryIO.println ("VacuumCycleGrammar\t" ++ SFT.Physics.VacuumCycleGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.VacuumCycleGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.VacuumCycleGrammar.exactForm c ++ "\t" ++ SFT.Physics.VacuumCycleGrammar.decisionReason c)

  for c in SFT.Physics.VacuumFloorValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("VacuumFloorValidationGrammar\t" ++ SFT.Physics.VacuumFloorValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.VacuumFloorValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.VacuumFloorValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.VacuumFloorValidationGrammar.decisionReason c)

  for c in SFT.Physics.VacuumPolarizationValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("VacuumPolarizationValidationGrammar\t" ++ SFT.Physics.VacuumPolarizationValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.VacuumPolarizationValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.VacuumPolarizationValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.VacuumPolarizationValidationGrammar.decisionReason c)

  for c in SFT.Physics.VacuumInertiaValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("VacuumInertiaValidationGrammar\t" ++ SFT.Physics.VacuumInertiaValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.VacuumInertiaValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.VacuumInertiaValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.VacuumInertiaValidationGrammar.decisionReason c)

  for c in SFT.Physics.VacuumExtractionValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("VacuumExtractionValidationGrammar\t" ++ SFT.Physics.VacuumExtractionValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.VacuumExtractionValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.VacuumExtractionValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.VacuumExtractionValidationGrammar.decisionReason c)

  for c in SFT.Physics.FreePhaseGrammar.candidates do
    SFT.Host.EntryIO.println ("FreePhaseGrammar\t" ++ SFT.Physics.FreePhaseGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FreePhaseGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FreePhaseGrammar.exactForm c ++ "\t" ++ SFT.Physics.FreePhaseGrammar.decisionReason c)

  for c in SFT.Physics.PotentialPhaseGrammar.candidates do
    SFT.Host.EntryIO.println ("PotentialPhaseGrammar\t" ++ SFT.Physics.PotentialPhaseGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PotentialPhaseGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PotentialPhaseGrammar.exactForm c ++ "\t" ++ SFT.Physics.PotentialPhaseGrammar.decisionReason c)

  for c in SFT.Physics.StationaryGrammar.candidates do
    SFT.Host.EntryIO.println ("StationaryGrammar\t" ++ SFT.Physics.StationaryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.StationaryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.StationaryGrammar.exactForm c ++ "\t" ++ SFT.Physics.StationaryGrammar.decisionReason c)


private def parityPart23 : IO Unit := do
  for c in SFT.Physics.TwoHandGrammar.candidates do
    SFT.Host.EntryIO.println ("TwoHandGrammar\t" ++ SFT.Physics.TwoHandGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TwoHandGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TwoHandGrammar.exactForm c ++ "\t" ++ SFT.Physics.TwoHandGrammar.decisionReason c)

  for c in SFT.Physics.FullDiracGrammar.candidates do
    SFT.Host.EntryIO.println ("FullDiracGrammar\t" ++ SFT.Physics.FullDiracGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FullDiracGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FullDiracGrammar.exactForm c ++ "\t" ++ SFT.Physics.FullDiracGrammar.decisionReason c)

  for c in SFT.Physics.CoulombGrammar.candidates do
    SFT.Host.EntryIO.println ("CoulombGrammar\t" ++ SFT.Physics.CoulombGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CoulombGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CoulombGrammar.exactForm c ++ "\t" ++ SFT.Physics.CoulombGrammar.decisionReason c)

  for c in SFT.Physics.MagneticCorrectionGrammar.candidates do
    SFT.Host.EntryIO.println ("MagneticCorrectionGrammar\t" ++ SFT.Physics.MagneticCorrectionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MagneticCorrectionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MagneticCorrectionGrammar.exactForm c ++ "\t" ++ SFT.Physics.MagneticCorrectionGrammar.decisionReason c)

  for c in SFT.Physics.LorentzTransferEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("LorentzTransferEntryGrammar\t" ++ SFT.Physics.LorentzTransferEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.LorentzTransferEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.LorentzTransferEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.LorentzTransferEntryGrammar.decisionReason c)

  for c in SFT.Physics.MaxwellPlanarEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("MaxwellPlanarEntryGrammar\t" ++ SFT.Physics.MaxwellPlanarEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MaxwellPlanarEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MaxwellPlanarEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.MaxwellPlanarEntryGrammar.decisionReason c)

  for c in SFT.Physics.MaxwellSpatialEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("MaxwellSpatialEntryGrammar\t" ++ SFT.Physics.MaxwellSpatialEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MaxwellSpatialEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MaxwellSpatialEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.MaxwellSpatialEntryGrammar.decisionReason c)

  for c in SFT.Physics.OpticalEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("OpticalEntryGrammar\t" ++ SFT.Physics.OpticalEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.OpticalEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.OpticalEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.OpticalEntryGrammar.decisionReason c)

  for c in SFT.Physics.FiniteLoopEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("FiniteLoopEntryGrammar\t" ++ SFT.Physics.FiniteLoopEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FiniteLoopEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FiniteLoopEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.FiniteLoopEntryGrammar.decisionReason c)

  for c in SFT.Physics.DynamicsValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("DynamicsValidationGrammar\t" ++ SFT.Physics.DynamicsValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DynamicsValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DynamicsValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.DynamicsValidationGrammar.decisionReason c)

  for c in SFT.Physics.RelativisticFieldValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("RelativisticFieldValidationGrammar\t" ++ SFT.Physics.RelativisticFieldValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.RelativisticFieldValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.RelativisticFieldValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.RelativisticFieldValidationGrammar.decisionReason c)

  for c in SFT.Physics.OpticsValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("OpticsValidationGrammar\t" ++ SFT.Physics.OpticsValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.OpticsValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.OpticsValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.OpticsValidationGrammar.decisionReason c)

  for c in SFT.Physics.FiniteLoopValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("FiniteLoopValidationGrammar\t" ++ SFT.Physics.FiniteLoopValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FiniteLoopValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FiniteLoopValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.FiniteLoopValidationGrammar.decisionReason c)

  for c in SFT.Physics.GravityFluxEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("GravityFluxEntryGrammar\t" ++ SFT.Physics.GravityFluxEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravityFluxEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravityFluxEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravityFluxEntryGrammar.decisionReason c)

  for c in SFT.Physics.CausalIntervalEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("CausalIntervalEntryGrammar\t" ++ SFT.Physics.CausalIntervalEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CausalIntervalEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CausalIntervalEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.CausalIntervalEntryGrammar.decisionReason c)

  for c in SFT.Physics.StaticFoldClockEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("StaticFoldClockEntryGrammar\t" ++ SFT.Physics.StaticFoldClockEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.StaticFoldClockEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.StaticFoldClockEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.StaticFoldClockEntryGrammar.decisionReason c)

  for c in SFT.Physics.RedshiftEquivalenceEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("RedshiftEquivalenceEntryGrammar\t" ++ SFT.Physics.RedshiftEquivalenceEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.RedshiftEquivalenceEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.RedshiftEquivalenceEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.RedshiftEquivalenceEntryGrammar.decisionReason c)

  for c in SFT.Physics.LatticeCurvatureEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("LatticeCurvatureEntryGrammar\t" ++ SFT.Physics.LatticeCurvatureEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.LatticeCurvatureEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.LatticeCurvatureEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.LatticeCurvatureEntryGrammar.decisionReason c)

  for c in SFT.Physics.GravitySelfSourceEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("GravitySelfSourceEntryGrammar\t" ++ SFT.Physics.GravitySelfSourceEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravitySelfSourceEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravitySelfSourceEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravitySelfSourceEntryGrammar.decisionReason c)

  for c in SFT.Physics.GravitonPolarizationEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("GravitonPolarizationEntryGrammar\t" ++ SFT.Physics.GravitonPolarizationEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravitonPolarizationEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravitonPolarizationEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravitonPolarizationEntryGrammar.decisionReason c)

  for c in SFT.Physics.GravityWaveEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("GravityWaveEntryGrammar\t" ++ SFT.Physics.GravityWaveEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravityWaveEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravityWaveEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravityWaveEntryGrammar.decisionReason c)

  for c in SFT.Physics.StrongHorizonEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("StrongHorizonEntryGrammar\t" ++ SFT.Physics.StrongHorizonEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.StrongHorizonEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.StrongHorizonEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.StrongHorizonEntryGrammar.decisionReason c)

  for c in SFT.Physics.HorizonInformationEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("HorizonInformationEntryGrammar\t" ++ SFT.Physics.HorizonInformationEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.HorizonInformationEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.HorizonInformationEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.HorizonInformationEntryGrammar.decisionReason c)

  for c in SFT.Physics.WormholeEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("WormholeEntryGrammar\t" ++ SFT.Physics.WormholeEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.WormholeEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.WormholeEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.WormholeEntryGrammar.decisionReason c)


private def parityPart24 : IO Unit := do
  for c in SFT.Physics.WarpEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("WarpEntryGrammar\t" ++ SFT.Physics.WarpEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.WarpEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.WarpEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.WarpEntryGrammar.decisionReason c)

  for c in SFT.Physics.TimelikeEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("TimelikeEntryGrammar\t" ++ SFT.Physics.TimelikeEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TimelikeEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TimelikeEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.TimelikeEntryGrammar.decisionReason c)

  for c in SFT.Physics.GravityClockValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("GravityClockValidationGrammar\t" ++ SFT.Physics.GravityClockValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravityClockValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravityClockValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravityClockValidationGrammar.decisionReason c)

  for c in SFT.Physics.GravityWaveValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("GravityWaveValidationGrammar\t" ++ SFT.Physics.GravityWaveValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravityWaveValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravityWaveValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravityWaveValidationGrammar.decisionReason c)

  for c in SFT.Physics.GravityHorizonValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("GravityHorizonValidationGrammar\t" ++ SFT.Physics.GravityHorizonValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GravityHorizonValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GravityHorizonValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.GravityHorizonValidationGrammar.decisionReason c)

  for c in SFT.Physics.NonstandardSpacetimeValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("NonstandardSpacetimeValidationGrammar\t" ++ SFT.Physics.NonstandardSpacetimeValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.NonstandardSpacetimeValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.NonstandardSpacetimeValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.NonstandardSpacetimeValidationGrammar.decisionReason c)

  for c in SFT.Physics.QuarkDressingEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("QuarkDressingEntryGrammar\t" ++ SFT.Physics.QuarkDressingEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.QuarkDressingEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.QuarkDressingEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.QuarkDressingEntryGrammar.decisionReason c)

  for c in SFT.Physics.CKMFibreEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("CKMFibreEntryGrammar\t" ++ SFT.Physics.CKMFibreEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CKMFibreEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CKMFibreEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.CKMFibreEntryGrammar.decisionReason c)

  for c in SFT.Physics.PhysicalCKMEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("PhysicalCKMEntryGrammar\t" ++ SFT.Physics.PhysicalCKMEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PhysicalCKMEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PhysicalCKMEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.PhysicalCKMEntryGrammar.decisionReason c)

  for c in SFT.Physics.ProtonIdentityEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("ProtonIdentityEntryGrammar\t" ++ SFT.Physics.ProtonIdentityEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ProtonIdentityEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ProtonIdentityEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.ProtonIdentityEntryGrammar.decisionReason c)

  for c in SFT.Physics.NeutrinoSplittingEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("NeutrinoSplittingEntryGrammar\t" ++ SFT.Physics.NeutrinoSplittingEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.NeutrinoSplittingEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.NeutrinoSplittingEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.NeutrinoSplittingEntryGrammar.decisionReason c)

  for c in SFT.Physics.NeutrinoMassEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("NeutrinoMassEntryGrammar\t" ++ SFT.Physics.NeutrinoMassEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.NeutrinoMassEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.NeutrinoMassEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.NeutrinoMassEntryGrammar.decisionReason c)

  for c in SFT.Physics.PMNSPhysicalEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("PMNSPhysicalEntryGrammar\t" ++ SFT.Physics.PMNSPhysicalEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PMNSPhysicalEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PMNSPhysicalEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.PMNSPhysicalEntryGrammar.decisionReason c)

  for c in SFT.Physics.MajoranaEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("MajoranaEntryGrammar\t" ++ SFT.Physics.MajoranaEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MajoranaEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MajoranaEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.MajoranaEntryGrammar.decisionReason c)

  for c in SFT.Physics.ZeroNuEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("ZeroNuEntryGrammar\t" ++ SFT.Physics.ZeroNuEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ZeroNuEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ZeroNuEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.ZeroNuEntryGrammar.decisionReason c)

  for c in SFT.Physics.MagneticAnomalyEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("MagneticAnomalyEntryGrammar\t" ++ SFT.Physics.MagneticAnomalyEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MagneticAnomalyEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MagneticAnomalyEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.MagneticAnomalyEntryGrammar.decisionReason c)

  for c in SFT.Physics.QuarkCKMValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("QuarkCKMValidationGrammar\t" ++ SFT.Physics.QuarkCKMValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.QuarkCKMValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.QuarkCKMValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.QuarkCKMValidationGrammar.decisionReason c)

  for c in SFT.Physics.ProtonPrecisionValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("ProtonPrecisionValidationGrammar\t" ++ SFT.Physics.ProtonPrecisionValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ProtonPrecisionValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ProtonPrecisionValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.ProtonPrecisionValidationGrammar.decisionReason c)

  for c in SFT.Physics.NeutrinoMassMixingValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("NeutrinoMassMixingValidationGrammar\t" ++ SFT.Physics.NeutrinoMassMixingValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.NeutrinoMassMixingValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.NeutrinoMassMixingValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.NeutrinoMassMixingValidationGrammar.decisionReason c)

  for c in SFT.Physics.MajoranaStatusValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("MajoranaStatusValidationGrammar\t" ++ SFT.Physics.MajoranaStatusValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MajoranaStatusValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MajoranaStatusValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.MajoranaStatusValidationGrammar.decisionReason c)

  for c in SFT.Physics.MagneticRawValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("MagneticRawValidationGrammar\t" ++ SFT.Physics.MagneticRawValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MagneticRawValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MagneticRawValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.MagneticRawValidationGrammar.decisionReason c)

  for c in SFT.Physics.BaryonPhotonEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("BaryonPhotonEntryGrammar\t" ++ SFT.Physics.BaryonPhotonEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.BaryonPhotonEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.BaryonPhotonEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.BaryonPhotonEntryGrammar.decisionReason c)

  for c in SFT.Physics.MixingCorrespondenceEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("MixingCorrespondenceEntryGrammar\t" ++ SFT.Physics.MixingCorrespondenceEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MixingCorrespondenceEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MixingCorrespondenceEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.MixingCorrespondenceEntryGrammar.decisionReason c)

  for c in SFT.Physics.MassRatioFamilyEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("MassRatioFamilyEntryGrammar\t" ++ SFT.Physics.MassRatioFamilyEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MassRatioFamilyEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MassRatioFamilyEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.MassRatioFamilyEntryGrammar.decisionReason c)


private def parityPart25 : IO Unit := do
  for c in SFT.Physics.MirrorMassClosureEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("MirrorMassClosureEntryGrammar\t" ++ SFT.Physics.MirrorMassClosureEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MirrorMassClosureEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MirrorMassClosureEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.MirrorMassClosureEntryGrammar.decisionReason c)

  for c in SFT.Physics.MixingRowCouplingEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("MixingRowCouplingEntryGrammar\t" ++ SFT.Physics.MixingRowCouplingEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MixingRowCouplingEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MixingRowCouplingEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.MixingRowCouplingEntryGrammar.decisionReason c)

  for c in SFT.Physics.GenerationDepthEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("GenerationDepthEntryGrammar\t" ++ SFT.Physics.GenerationDepthEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.GenerationDepthEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.GenerationDepthEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.GenerationDepthEntryGrammar.decisionReason c)

  for c in SFT.Physics.ConfinementLiftEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("ConfinementLiftEntryGrammar\t" ++ SFT.Physics.ConfinementLiftEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ConfinementLiftEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ConfinementLiftEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.ConfinementLiftEntryGrammar.decisionReason c)

  for c in SFT.Physics.TerminalCKMEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("TerminalCKMEntryGrammar\t" ++ SFT.Physics.TerminalCKMEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TerminalCKMEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TerminalCKMEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.TerminalCKMEntryGrammar.decisionReason c)

  for c in SFT.Physics.TerminalBaryonEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("TerminalBaryonEntryGrammar\t" ++ SFT.Physics.TerminalBaryonEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TerminalBaryonEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TerminalBaryonEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.TerminalBaryonEntryGrammar.decisionReason c)

  for c in SFT.Physics.TerminalProtonEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("TerminalProtonEntryGrammar\t" ++ SFT.Physics.TerminalProtonEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TerminalProtonEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TerminalProtonEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.TerminalProtonEntryGrammar.decisionReason c)

  for c in SFT.Physics.TerminalTurnEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("TerminalTurnEntryGrammar\t" ++ SFT.Physics.TerminalTurnEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TerminalTurnEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TerminalTurnEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.TerminalTurnEntryGrammar.decisionReason c)

  for c in SFT.Physics.TerminalElectronAnomalyEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("TerminalElectronAnomalyEntryGrammar\t" ++ SFT.Physics.TerminalElectronAnomalyEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TerminalElectronAnomalyEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TerminalElectronAnomalyEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.TerminalElectronAnomalyEntryGrammar.decisionReason c)

  for c in SFT.Physics.TerminalMuonAnomalyEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("TerminalMuonAnomalyEntryGrammar\t" ++ SFT.Physics.TerminalMuonAnomalyEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TerminalMuonAnomalyEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TerminalMuonAnomalyEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.TerminalMuonAnomalyEntryGrammar.decisionReason c)

  for c in SFT.Physics.CubicAtomicSupportEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("CubicAtomicSupportEntryGrammar\t" ++ SFT.Physics.CubicAtomicSupportEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CubicAtomicSupportEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CubicAtomicSupportEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.CubicAtomicSupportEntryGrammar.decisionReason c)

  for c in SFT.Physics.HydrogenSpectrumEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("HydrogenSpectrumEntryGrammar\t" ++ SFT.Physics.HydrogenSpectrumEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.HydrogenSpectrumEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.HydrogenSpectrumEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.HydrogenSpectrumEntryGrammar.decisionReason c)

  for c in SFT.Physics.AtomicCorrectionsEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("AtomicCorrectionsEntryGrammar\t" ++ SFT.Physics.AtomicCorrectionsEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.AtomicCorrectionsEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.AtomicCorrectionsEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.AtomicCorrectionsEntryGrammar.decisionReason c)

  for c in SFT.Physics.AtomicTransitionEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("AtomicTransitionEntryGrammar\t" ++ SFT.Physics.AtomicTransitionEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.AtomicTransitionEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.AtomicTransitionEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.AtomicTransitionEntryGrammar.decisionReason c)

  for c in SFT.Physics.MolecularSpectrumEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("MolecularSpectrumEntryGrammar\t" ++ SFT.Physics.MolecularSpectrumEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MolecularSpectrumEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MolecularSpectrumEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.MolecularSpectrumEntryGrammar.decisionReason c)

  for c in SFT.Physics.CubicPostsealValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("CubicPostsealValidationGrammar\t" ++ SFT.Physics.CubicPostsealValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CubicPostsealValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CubicPostsealValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.CubicPostsealValidationGrammar.decisionReason c)

  for c in SFT.Physics.HydrogenPostsealValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("HydrogenPostsealValidationGrammar\t" ++ SFT.Physics.HydrogenPostsealValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.HydrogenPostsealValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.HydrogenPostsealValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.HydrogenPostsealValidationGrammar.decisionReason c)

  for c in SFT.Physics.TerminalLambEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("TerminalLambEntryGrammar\t" ++ SFT.Physics.TerminalLambEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TerminalLambEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TerminalLambEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.TerminalLambEntryGrammar.decisionReason c)

  for c in SFT.Physics.TerminalFineEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("TerminalFineEntryGrammar\t" ++ SFT.Physics.TerminalFineEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TerminalFineEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TerminalFineEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.TerminalFineEntryGrammar.decisionReason c)

  for c in SFT.Physics.TerminalHyperfineEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("TerminalHyperfineEntryGrammar\t" ++ SFT.Physics.TerminalHyperfineEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.TerminalHyperfineEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.TerminalHyperfineEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.TerminalHyperfineEntryGrammar.decisionReason c)

  for c in SFT.Physics.MolecularSpectroscopyEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("MolecularSpectroscopyEntryGrammar\t" ++ SFT.Physics.MolecularSpectroscopyEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MolecularSpectroscopyEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MolecularSpectroscopyEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.MolecularSpectroscopyEntryGrammar.decisionReason c)

  for c in SFT.Physics.HydrogenRydbergEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("HydrogenRydbergEntryGrammar\t" ++ SFT.Physics.HydrogenRydbergEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.HydrogenRydbergEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.HydrogenRydbergEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.HydrogenRydbergEntryGrammar.decisionReason c)

  for c in SFT.Physics.AtomicShellPeriodicityEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("AtomicShellPeriodicityEntryGrammar\t" ++ SFT.Physics.AtomicShellPeriodicityEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.AtomicShellPeriodicityEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.AtomicShellPeriodicityEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.AtomicShellPeriodicityEntryGrammar.decisionReason c)

  for c in SFT.Physics.AtomicTransitionRateEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("AtomicTransitionRateEntryGrammar\t" ++ SFT.Physics.AtomicTransitionRateEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.AtomicTransitionRateEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.AtomicTransitionRateEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.AtomicTransitionRateEntryGrammar.decisionReason c)


private def parityPart26 : IO Unit := do
  for c in SFT.Physics.AtomicFieldSplittingEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("AtomicFieldSplittingEntryGrammar\t" ++ SFT.Physics.AtomicFieldSplittingEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.AtomicFieldSplittingEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.AtomicFieldSplittingEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.AtomicFieldSplittingEntryGrammar.decisionReason c)

  for c in SFT.Physics.NucleonBindingEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("NucleonBindingEntryGrammar\t" ++ SFT.Physics.NucleonBindingEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.NucleonBindingEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.NucleonBindingEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.NucleonBindingEntryGrammar.decisionReason c)

  for c in SFT.Physics.HadronReggeEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("HadronReggeEntryGrammar\t" ++ SFT.Physics.HadronReggeEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.HadronReggeEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.HadronReggeEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.HadronReggeEntryGrammar.decisionReason c)

  for c in SFT.Physics.NuclearResidualForceEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("NuclearResidualForceEntryGrammar\t" ++ SFT.Physics.NuclearResidualForceEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.NuclearResidualForceEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.NuclearResidualForceEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.NuclearResidualForceEntryGrammar.decisionReason c)

  for c in SFT.Physics.NuclearBindingCurveEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("NuclearBindingCurveEntryGrammar\t" ++ SFT.Physics.NuclearBindingCurveEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.NuclearBindingCurveEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.NuclearBindingCurveEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.NuclearBindingCurveEntryGrammar.decisionReason c)

  for c in SFT.Physics.RadioactiveDecayEntryGrammar.candidates do
    SFT.Host.EntryIO.println ("RadioactiveDecayEntryGrammar\t" ++ SFT.Physics.RadioactiveDecayEntryGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.RadioactiveDecayEntryGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.RadioactiveDecayEntryGrammar.exactForm c ++ "\t" ++ SFT.Physics.RadioactiveDecayEntryGrammar.decisionReason c)

  for c in SFT.Physics.FusionFissionTerminalGrammar.candidates do
    SFT.Host.EntryIO.println ("FusionFissionTerminalGrammar\t" ++ SFT.Physics.FusionFissionTerminalGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FusionFissionTerminalGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FusionFissionTerminalEvidence.exactForm c ++ "\t" ++ SFT.Physics.FusionFissionTerminalEvidence.decisionReason c)

  for c in SFT.Physics.FusionFissionYieldThresholdGrammar.candidates do
    SFT.Host.EntryIO.println ("FusionFissionYieldThresholdGrammar\t" ++ SFT.Physics.FusionFissionYieldThresholdGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FusionFissionYieldThresholdGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FusionFissionYieldThresholdEvidence.exactForm c ++ "\t" ++ SFT.Physics.FusionFissionYieldThresholdEvidence.decisionReason c)

  for c in SFT.Physics.DeuteronDinucleonGrammar.candidates do
    SFT.Host.EntryIO.println ("DeuteronDinucleonGrammar\t" ++ SFT.Physics.DeuteronDinucleonGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DeuteronDinucleonGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DeuteronDinucleonEvidence.exactForm c ++ "\t" ++ SFT.Physics.DeuteronDinucleonEvidence.decisionReason c)

  for c in SFT.Physics.ScatteringRutherfordComptonGrammar.candidates do
    SFT.Host.EntryIO.println ("ScatteringRutherfordComptonGrammar\t" ++ SFT.Physics.ScatteringRutherfordComptonGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ScatteringRutherfordComptonGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ScatteringRutherfordComptonEvidence.exactForm c ++ "\t" ++ SFT.Physics.ScatteringRutherfordComptonEvidence.decisionReason c)

  for c in SFT.Physics.DecayWidthBranchingLifetimeGrammar.candidates do
    SFT.Host.EntryIO.println ("DecayWidthBranchingLifetimeGrammar\t" ++ SFT.Physics.DecayWidthBranchingLifetimeGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.DecayWidthBranchingLifetimeGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.DecayWidthBranchingLifetimeEvidence.exactForm c ++ "\t" ++ SFT.Physics.DecayWidthBranchingLifetimeEvidence.decisionReason c)

  for c in SFT.Physics.OddLatticeAllRegionGrammar.candidates do
    SFT.Host.EntryIO.println ("OddLatticeAllRegionGrammar\t" ++ SFT.Physics.OddLatticeAllRegionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.OddLatticeAllRegionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.OddLatticeAllRegionEvidence.exactForm c ++ "\t" ++ SFT.Physics.OddLatticeAllRegionEvidence.decisionReason c)

  for c in SFT.Physics.CoupledEnsembleSynchronizationGrammar.candidates do
    SFT.Host.EntryIO.println ("CoupledEnsembleSynchronizationGrammar\t" ++ SFT.Physics.CoupledEnsembleSynchronizationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CoupledEnsembleSynchronizationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CoupledEnsembleSynchronizationEvidence.exactForm c ++ "\t" ++ SFT.Physics.CoupledEnsembleSynchronizationEvidence.decisionReason c)

  for c in SFT.Physics.LyapunovKSCorrespondenceGrammar.candidates do
    SFT.Host.EntryIO.println ("LyapunovKSCorrespondenceGrammar\t" ++ SFT.Physics.LyapunovKSCorrespondenceGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.LyapunovKSCorrespondenceGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.LyapunovKSCorrespondenceEvidence.exactForm c ++ "\t" ++ SFT.Physics.LyapunovKSCorrespondenceEvidence.decisionReason c)

  for c in SFT.Physics.CoupledMapCriticalityGrammar.candidates do
    SFT.Host.EntryIO.println ("CoupledMapCriticalityGrammar\t" ++ SFT.Physics.CoupledMapCriticalityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.CoupledMapCriticalityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.CoupledMapCriticalityEvidence.exactForm c ++ "\t" ++ SFT.Physics.CoupledMapCriticalityEvidence.decisionReason c)

  for c in SFT.Physics.OrbitalDimensionStabilityGrammar.candidates do
    SFT.Host.EntryIO.println ("OrbitalDimensionStabilityGrammar\t" ++ SFT.Physics.OrbitalDimensionStabilityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.OrbitalDimensionStabilityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.OrbitalDimensionStabilityEvidence.exactForm c ++ "\t" ++ SFT.Physics.OrbitalDimensionStabilityEvidence.decisionReason c)

  for c in SFT.Physics.PostNewtonianFixedPointGrammar.candidates do
    SFT.Host.EntryIO.println ("PostNewtonianFixedPointGrammar\t" ++ SFT.Physics.PostNewtonianFixedPointGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.PostNewtonianFixedPointGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.PostNewtonianFixedPointEvidence.exactForm c ++ "\t" ++ SFT.Physics.PostNewtonianFixedPointEvidence.decisionReason c)

  for c in SFT.Physics.SymmetricSourceConservationGrammar.candidates do
    SFT.Host.EntryIO.println ("SymmetricSourceConservationGrammar\t" ++ SFT.Physics.SymmetricSourceConservationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SymmetricSourceConservationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SymmetricSourceConservationEvidence.exactForm c ++ "\t" ++ SFT.Physics.SymmetricSourceConservationEvidence.decisionReason c)

  for c in SFT.Physics.StaticExteriorClockGrammar.candidates do
    SFT.Host.EntryIO.println ("StaticExteriorClockGrammar\t" ++ SFT.Physics.StaticExteriorClockGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.StaticExteriorClockGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.StaticExteriorClockEvidence.exactForm c ++ "\t" ++ SFT.Physics.StaticExteriorClockEvidence.decisionReason c)

  for c in SFT.Physics.QuadrupoleRadiatedPowerGrammar.candidates do
    SFT.Host.EntryIO.println ("QuadrupoleRadiatedPowerGrammar\t" ++ SFT.Physics.QuadrupoleRadiatedPowerGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.QuadrupoleRadiatedPowerGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.QuadrupoleRadiatedPowerEvidence.exactForm c ++ "\t" ++ SFT.Physics.QuadrupoleRadiatedPowerEvidence.decisionReason c)

  for c in SFT.Physics.StrongCarrierMasslessConfinedGrammar.candidates do
    SFT.Host.EntryIO.println ("StrongCarrierMasslessConfinedGrammar\t" ++ SFT.Physics.StrongCarrierMasslessConfinedGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.StrongCarrierMasslessConfinedGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.StrongCarrierMasslessConfinedEvidence.exactForm c ++ "\t" ++ SFT.Physics.StrongCarrierMasslessConfinedEvidence.decisionReason c)

  for c in SFT.Physics.StrongFieldNonlinearFixedPointGrammar.candidates do
    SFT.Host.EntryIO.println ("StrongFieldNonlinearFixedPointGrammar\t" ++ SFT.Physics.StrongFieldNonlinearFixedPointGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.StrongFieldNonlinearFixedPointGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.StrongFieldNonlinearFixedPointEvidence.exactForm c ++ "\t" ++ SFT.Physics.StrongFieldNonlinearFixedPointEvidence.decisionReason c)

  for c in SFT.Physics.AccumulatedSeparationGrammar.candidates do
    SFT.Host.EntryIO.println ("AccumulatedSeparationGrammar\t" ++ SFT.Physics.AccumulatedSeparationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.AccumulatedSeparationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.AccumulatedSeparationGrammar.exactForm c ++ "\t" ++ SFT.Physics.AccumulatedSeparationGrammar.decisionReason c)

  for c in SFT.Physics.SymmetryActionGrammar.candidates do
    SFT.Host.EntryIO.println ("SymmetryActionGrammar\t" ++ SFT.Physics.SymmetryActionGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.SymmetryActionGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.SymmetryActionGrammar.exactForm c ++ "\t" ++ SFT.Physics.SymmetryActionGrammar.decisionReason c)


private def parityPart27 : IO Unit := do
  for c in SFT.Physics.ScatteringPartitionPathGrammar.candidates do
    SFT.Host.EntryIO.println ("ScatteringPartitionPathGrammar\t" ++ SFT.Physics.ScatteringPartitionPathGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ScatteringPartitionPathGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ScatteringPartitionPathGrammar.exactForm c ++ "\t" ++ SFT.Physics.ScatteringPartitionPathGrammar.decisionReason c)

  for c in SFT.Physics.LandauerDemonLedgerGrammar.candidates do
    SFT.Host.EntryIO.println ("LandauerDemonLedgerGrammar\t" ++ SFT.Physics.LandauerDemonLedgerGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.LandauerDemonLedgerGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.LandauerDemonLedgerGrammar.exactForm c ++ "\t" ++ SFT.Physics.LandauerDemonLedgerGrammar.decisionReason c)

  for c in SFT.Physics.LandauerValidationGrammar.candidates do
    SFT.Host.EntryIO.println ("LandauerValidationGrammar\t" ++ SFT.Physics.LandauerValidationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.LandauerValidationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.LandauerValidationGrammar.exactForm c ++ "\t" ++ SFT.Physics.LandauerValidationGrammar.decisionReason c)

  for c in SFT.Physics.MediatorRangeChannelGrammar.candidates do
    SFT.Host.EntryIO.println ("MediatorRangeChannelGrammar\t" ++ SFT.Physics.MediatorRangeChannelGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.MediatorRangeChannelGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.MediatorRangeChannelGrammar.exactForm c ++ "\t" ++ SFT.Physics.MediatorRangeChannelGrammar.decisionReason c)

  for c in SFT.Physics.BaryogenesisDependencyGrammar.candidates do
    SFT.Host.EntryIO.println ("BaryogenesisDependencyGrammar\t" ++ SFT.Physics.BaryogenesisDependencyGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.BaryogenesisDependencyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.BaryogenesisDependencyGrammar.exactForm c ++ "\t" ++ SFT.Physics.BaryogenesisDependencyGrammar.decisionReason c)

  for c in SFT.Physics.LatticeOperatorGrammar.candidates do
    SFT.Host.EntryIO.println ("LatticeOperatorGrammar\t" ++ SFT.Physics.LatticeOperatorGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.LatticeOperatorGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.LatticeOperatorGrammar.exactForm c ++ "\t" ++ SFT.Physics.LatticeOperatorGrammar.decisionReason c)

  for c in SFT.Physics.FiniteQuantumGravityGrammar.candidates do
    SFT.Host.EntryIO.println ("FiniteQuantumGravityGrammar\t" ++ SFT.Physics.FiniteQuantumGravityGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FiniteQuantumGravityGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FiniteQuantumGravityGrammar.exactForm c ++ "\t" ++ SFT.Physics.FiniteQuantumGravityGrammar.decisionReason c)

  for c in SFT.Physics.FoldUniverseTransportGrammar.candidates do
    SFT.Host.EntryIO.println ("FoldUniverseTransportGrammar\t" ++ SFT.Physics.FoldUniverseTransportGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.FoldUniverseTransportGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.FoldUniverseTransportGrammar.exactForm c ++ "\t" ++ SFT.Physics.FoldUniverseTransportGrammar.decisionReason c)

  for c in SFT.Physics.InteractionUnificationGrammar.candidates do
    SFT.Host.EntryIO.println ("InteractionUnificationGrammar\t" ++ SFT.Physics.InteractionUnificationGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.InteractionUnificationGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.InteractionUnificationGrammar.exactForm c ++ "\t" ++ SFT.Physics.InteractionUnificationGrammar.decisionReason c)

  for c in SFT.Physics.YangMillsSingletGapGrammar.candidates do
    SFT.Host.EntryIO.println ("YangMillsSingletGapGrammar\t" ++ SFT.Physics.YangMillsSingletGapGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.YangMillsSingletGapGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.YangMillsSingletGapGrammar.exactForm c ++ "\t" ++ SFT.Physics.YangMillsSingletGapGrammar.decisionReason c)

  for c in SFT.Physics.YangMillsSpectrumGrammar.candidates do
    SFT.Host.EntryIO.println ("YangMillsSpectrumGrammar\t" ++ SFT.Physics.YangMillsSpectrumGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.YangMillsSpectrumGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.YangMillsSpectrumGrammar.exactForm c ++ "\t" ++ SFT.Physics.YangMillsSpectrumGrammar.decisionReason c)

  for c in SFT.Physics.ParkerProtonEnergyGrammar.candidates do
    SFT.Host.EntryIO.println ("ParkerProtonEnergyGrammar\t" ++ SFT.Physics.ParkerProtonEnergyGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ParkerProtonEnergyGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ParkerProtonEnergyGrammar.exactForm c ++ "\t" ++ SFT.Physics.ParkerProtonEnergyGrammar.decisionReason c)

  for c in SFT.Physics.ProtonRadiusGrammar.candidates do
    SFT.Host.EntryIO.println ("ProtonRadiusGrammar\t" ++ SFT.Physics.ProtonRadiusGrammar.candidateId c ++ "\t" ++ (if SFT.Physics.ProtonRadiusGrammar.survives c then "true" else "false") ++ "\t" ++ SFT.Physics.ProtonRadiusGrammar.exactForm c ++ "\t" ++ SFT.Physics.ProtonRadiusGrammar.decisionReason c)

def main : IO Unit := do
  parityPart0
  parityPart1
  parityPart2
  parityPart3
  parityPart4
  parityPart5
  parityPart6
  parityPart7
  parityPart8
  parityPart9
  parityPart10
  parityPart11
  parityPart12
  parityPart13
  parityPart14
  parityPart15
  parityPart16
  parityPart17
  parityPart18
  parityPart19
  parityPart20
  parityPart21
  parityPart22
  parityPart23
  parityPart24
  parityPart25
  parityPart26
  parityPart27
