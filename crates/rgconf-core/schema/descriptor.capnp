# Copyright 2023--present rgconf developers
@0x9c4e7f2a8b1d3051;

# Companion schema for atomic environment descriptors and descriptor-to-Cartesian
# pullback solvers (`RgDescConfig`).
#
# Imports are relative, so `capnp compile -I crates/rgconf-core/schema` compiles
# this file alongside the core rgconf schemas. `RgConf` ordinals stay put.

using Common = import "common.capnp";
using Rg = import "rgconf.capnp";

enum DescriptorFamily {
  soap @0;
  aceNu3 @1;
  inverseDistance @2;
  morsePair @3;
  steinhardt @4;
  universalComposite @5;
  externalProvider @6;
}

struct OptDescriptorFamily {
  union {
    unset @0 :Void;
    value @1 :DescriptorFamily;
  }
}

enum RadialBasisKind {
  gto @0;
  chebyshev @1;
  sphericalBessel @2;
}

struct OptRadialBasisKind {
  union {
    unset @0 :Void;
    value @1 :RadialBasisKind;
  }
}

enum CutoffSmoothingKind {
  shiftedCosine @0;
  polynomialC2 @1;
  none @2;
}

struct OptCutoffSmoothingKind {
  union {
    unset @0 :Void;
    value @1 :CutoffSmoothingKind;
  }
}

enum AggregationKind {
  perAtom @0;
  systemMean @1;
  systemSum @2;
  speciesMean @3;
  speciesLeftover @4;
}

struct OptAggregationKind {
  union {
    unset @0 :Void;
    value @1 :AggregationKind;
  }
}

enum NormalizationKind {
  none @0;
  l2Unit @1;
  contractiveL2 @2;
}

struct OptNormalizationKind {
  union {
    unset @0 :Void;
    value @1 :NormalizationKind;
  }
}

struct SoapParams {
  cutoffAngstrom @0 :Float64 = 4.0 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = length,
    unit = angstrom,
    bounds = (hasMinExclusive = true, minExclusive = 0.0),
    aliases = [
      (format = "ini", section = "SOAP NEB", key = "cutoff_radius"),
      (format = "toml", section = "soap", key = "cutoff"),
      (format = "toml", section = "descriptor.soap", key = "cutoff_angstrom"),
      (format = "toml", section = "gp.descriptor", key = "cutoff")
    ],
    cliFlags = ["--soap-cutoff"],
    doc = "Radial cutoff distance for the SOAP environment sphere in Angstrom."
  );
  smoothingWidthAngstrom @1 :Float64 = 0.5 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = length,
    unit = angstrom,
    bounds = (hasMinInclusive = true, minInclusive = 0.0),
    aliases = [
      (format = "ini", section = "SOAP NEB", key = "smoothing_width"),
      (format = "toml", section = "soap", key = "smoothing_width"),
      (format = "toml", section = "descriptor.soap", key = "smoothing_width_angstrom"),
      (format = "toml", section = "gp.descriptor", key = "smoothing_width")
    ],
    cliFlags = ["--soap-smoothing-width"],
    doc = "Width of the smooth cutoff taper window in Angstrom."
  );
  gaussianWidthAngstrom @2 :Float64 = 0.3 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = length,
    unit = angstrom,
    bounds = (hasMinExclusive = true, minExclusive = 0.0),
    aliases = [
      (format = "ini", section = "SOAP NEB", key = "density_width"),
      (format = "toml", section = "soap", key = "gaussian_width"),
      (format = "toml", section = "descriptor.soap", key = "gaussian_width_angstrom"),
      (format = "toml", section = "gp.descriptor", key = "gaussian_width")
    ],
    cliFlags = ["--soap-gaussian-width"],
    doc = "Atomic Gaussian smearing width sigma in Angstrom."
  );
  maxRadial @3 :UInt32 = 6 $Common.mutability(restartOnly) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinInclusive = true, minInclusive = 1),
    aliases = [
      (format = "ini", section = "SOAP NEB", key = "max_radial"),
      (format = "toml", section = "soap", key = "max_radial"),
      (format = "toml", section = "descriptor.soap", key = "max_radial"),
      (format = "toml", section = "gp.descriptor", key = "max_radial")
    ],
    cliFlags = ["--soap-max-radial"],
    doc = "Number of radial basis functions n_max."
  );
  maxAngular @4 :UInt32 = 4 $Common.mutability(restartOnly) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinInclusive = true, minInclusive = 0),
    aliases = [
      (format = "ini", section = "SOAP NEB", key = "max_angular"),
      (format = "toml", section = "soap", key = "max_angular"),
      (format = "toml", section = "descriptor.soap", key = "max_angular"),
      (format = "toml", section = "gp.descriptor", key = "max_angular")
    ],
    cliFlags = ["--soap-max-angular"],
    doc = "Maximum spherical harmonic degree l_max."
  );
  radialBasis @5 :RadialBasisKind = gto $Common.mutability(restartOnly) $Common.meta(
    aliases = [
      (format = "toml", section = "soap", key = "radial_basis"),
      (format = "toml", section = "descriptor.soap", key = "radial_basis"),
      (format = "toml", section = "gp.descriptor", key = "radial_basis")
    ],
    cliFlags = ["--soap-radial-basis"],
    doc = "Radial basis family used to expand neighbor density."
  );
  smoothing @6 :CutoffSmoothingKind = shiftedCosine $Common.mutability(betweenStepsWithHook) $Common.meta(
    aliases = [
      (format = "toml", section = "soap", key = "smoothing"),
      (format = "toml", section = "descriptor.soap", key = "smoothing"),
      (format = "toml", section = "gp.descriptor", key = "smoothing")
    ],
    cliFlags = ["--soap-smoothing"],
    doc = "Cutoff envelope applied across smoothingWidthAngstrom."
  );
  includeL0 @7 :Bool = true $Common.mutability(restartOnly) $Common.meta(
    aliases = [
      (format = "toml", section = "soap", key = "include_l0"),
      (format = "toml", section = "descriptor.soap", key = "include_l0"),
      (format = "toml", section = "gp.descriptor", key = "include_l0")
    ],
    cliFlags = ["--soap-include-l0"],
    doc = "Include the isotropic l = 0 angular channel in the power spectrum."
  );
  centerAtomWeight @8 :Float64 = 1.0 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinInclusive = true, minInclusive = 0.0),
    aliases = [
      (format = "toml", section = "soap", key = "center_atom_weight"),
      (format = "toml", section = "descriptor.soap", key = "center_atom_weight"),
      (format = "toml", section = "gp.descriptor", key = "center_atom_weight")
    ],
    cliFlags = ["--soap-center-atom-weight"],
    doc = "Weight placed on the central atom self-density contribution."
  );
  speciesResolved @9 :Bool = true $Common.mutability(restartOnly) $Common.meta(
    aliases = [
      (format = "toml", section = "soap", key = "species_resolved"),
      (format = "toml", section = "descriptor.soap", key = "species_resolved"),
      (format = "toml", section = "gp.descriptor", key = "species_resolved")
    ],
    cliFlags = ["--soap-species-resolved"],
    doc = "Separate power spectrum channels by chemical species pairs."
  );
  autoScaleFromRnn @10 :Bool = false $Common.mutability(restartOnly) $Common.meta(
    aliases = [
      (format = "toml", section = "soap", key = "auto_scale_from_rnn"),
      (format = "toml", section = "descriptor.soap", key = "auto_scale_from_rnn"),
      (format = "toml", section = "gp.descriptor", key = "auto_scale_from_rnn")
    ],
    cliFlags = ["--soap-auto-scale-from-rnn"],
    doc = "Derive cutoff, Gaussian width, and smoothing width from the nearest-neighbor distance r_nn."
  );
  autoCutoffFactor @11 :Float64 = 1.35 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinExclusive = true, minExclusive = 0.0),
    aliases = [
      (format = "toml", section = "soap", key = "auto_cutoff_factor"),
      (format = "toml", section = "descriptor.soap", key = "auto_cutoff_factor"),
      (format = "toml", section = "gp.descriptor", key = "auto_cutoff_factor")
    ],
    cliFlags = ["--soap-auto-cutoff-factor"],
    applicability = "descriptor.soap.autoScaleFromRnn == true",
    doc = "Multiplier on r_nn when autoScaleFromRnn selects cutoffAngstrom."
  );
  autoGaussianFactor @12 :Float64 = 0.12 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinExclusive = true, minExclusive = 0.0),
    aliases = [
      (format = "toml", section = "soap", key = "auto_gaussian_factor"),
      (format = "toml", section = "descriptor.soap", key = "auto_gaussian_factor"),
      (format = "toml", section = "gp.descriptor", key = "auto_gaussian_factor")
    ],
    cliFlags = ["--soap-auto-gaussian-factor"],
    applicability = "descriptor.soap.autoScaleFromRnn == true",
    doc = "Multiplier on r_nn when autoScaleFromRnn selects gaussianWidthAngstrom."
  );
  autoSmoothingFactor @13 :Float64 = 0.15 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinInclusive = true, minInclusive = 0.0),
    aliases = [
      (format = "toml", section = "soap", key = "auto_smoothing_factor"),
      (format = "toml", section = "descriptor.soap", key = "auto_smoothing_factor"),
      (format = "toml", section = "gp.descriptor", key = "auto_smoothing_factor")
    ],
    cliFlags = ["--soap-auto-smoothing-factor"],
    applicability = "descriptor.soap.autoScaleFromRnn == true",
    doc = "Multiplier on r_nn when autoScaleFromRnn selects smoothingWidthAngstrom."
  );
  offDiagonalSqrt2 @14 :Bool = true $Common.mutability(restartOnly) $Common.meta(
    aliases = [
      (format = "toml", section = "soap", key = "off_diagonal_sqrt2"),
      (format = "toml", section = "descriptor.soap", key = "off_diagonal_sqrt2")
    ],
    cliFlags = ["--soap-off-diagonal-sqrt2"],
    doc = "Multiply off-diagonal (n, n') power-spectrum pairs by sqrt(2) to preserve Euclidean inner products."
  );
  speciesVocab @15 :List(UInt32) = [] $Common.mutability(restartOnly) $Common.meta(
    aliases = [
      (format = "toml", section = "soap", key = "species_vocab"),
      (format = "toml", section = "descriptor.soap", key = "species_vocab")
    ],
    cliFlags = ["--soap-species-vocab"],
    doc = "Sorted atomic numbers defining the fixed SOAP species channel vocabulary (empty infers from system)."
  );
}

struct SoapPatch {
  cutoffAngstrom @0 :Common.OptFloat64;
  smoothingWidthAngstrom @1 :Common.OptFloat64;
  gaussianWidthAngstrom @2 :Common.OptFloat64;
  maxRadial @3 :Common.OptUInt32;
  maxAngular @4 :Common.OptUInt32;
  radialBasis @5 :OptRadialBasisKind;
  smoothing @6 :OptCutoffSmoothingKind;
  includeL0 @7 :Common.OptBool;
  centerAtomWeight @8 :Common.OptFloat64;
  speciesResolved @9 :Common.OptBool;
  autoScaleFromRnn @10 :Common.OptBool;
  autoCutoffFactor @11 :Common.OptFloat64;
  autoGaussianFactor @12 :Common.OptFloat64;
  autoSmoothingFactor @13 :Common.OptFloat64;
}

struct AceParams {
  cutoffAngstrom @0 :Float64 = 4.0 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = length,
    unit = angstrom,
    bounds = (hasMinExclusive = true, minExclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.ace", key = "cutoff_angstrom")],
    cliFlags = ["--ace-cutoff"],
    doc = "Radial cutoff distance for the ACE atomic cluster expansion in Angstrom."
  );
  smoothingWidthAngstrom @1 :Float64 = 0.5 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = length,
    unit = angstrom,
    bounds = (hasMinInclusive = true, minInclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.ace", key = "smoothing_width_angstrom")],
    cliFlags = ["--ace-smoothing-width"],
    doc = "Cutoff taper width for ACE radial functions in Angstrom."
  );
  maxRadial @2 :UInt32 = 6 $Common.mutability(restartOnly) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinInclusive = true, minInclusive = 1),
    aliases = [(format = "toml", section = "descriptor.ace", key = "max_radial")],
    cliFlags = ["--ace-max-radial"],
    doc = "Number of ACE radial basis functions."
  );
  maxAngular @3 :UInt32 = 4 $Common.mutability(restartOnly) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinInclusive = true, minInclusive = 0),
    aliases = [(format = "toml", section = "descriptor.ace", key = "max_angular")],
    cliFlags = ["--ace-max-angular"],
    doc = "Maximum angular momentum degree for ACE basis functions."
  );
  correlationOrder @4 :UInt32 = 3 $Common.mutability(restartOnly) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinInclusive = true, minInclusive = 1),
    aliases = [(format = "toml", section = "descriptor.ace", key = "correlation_order")],
    cliFlags = ["--ace-correlation-order"],
    doc = "Body-order correlation degree nu for ACE (nu = 3 gives four-body invariants)."
  );
  speciesResolved @5 :Bool = true $Common.mutability(restartOnly) $Common.meta(
    aliases = [(format = "toml", section = "descriptor.ace", key = "species_resolved")],
    cliFlags = ["--ace-species-resolved"],
    doc = "Resolve ACE cluster basis channels by chemical species."
  );
  gaussianWidthAngstrom @6 :Float64 = 0.35 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = length,
    unit = angstrom,
    bounds = (hasMinExclusive = true, minExclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.ace", key = "gaussian_width_angstrom")],
    cliFlags = ["--ace-gaussian-width"],
    doc = "Gaussian width sigma for ACE radial expansion in Angstrom."
  );
  radialBasis @7 :RadialBasisKind = gto $Common.mutability(restartOnly) $Common.meta(
    aliases = [(format = "toml", section = "descriptor.ace", key = "radial_basis")],
    cliFlags = ["--ace-radial-basis"],
    doc = "Radial basis family for ACE."
  );
  smoothing @8 :CutoffSmoothingKind = shiftedCosine $Common.mutability(betweenStepsWithHook) $Common.meta(
    aliases = [(format = "toml", section = "descriptor.ace", key = "smoothing")],
    cliFlags = ["--ace-smoothing"],
    doc = "Cutoff taper envelope for ACE."
  );
  speciesVocab @9 :List(UInt32) = [] $Common.mutability(restartOnly) $Common.meta(
    aliases = [(format = "toml", section = "descriptor.ace", key = "species_vocab")],
    cliFlags = ["--ace-species-vocab"],
    doc = "Sorted atomic numbers defining the fixed ACE species channel vocabulary."
  );
}

struct AcePatch {
  cutoffAngstrom @0 :Common.OptFloat64;
  smoothingWidthAngstrom @1 :Common.OptFloat64;
  maxRadial @2 :Common.OptUInt32;
  maxAngular @3 :Common.OptUInt32;
  correlationOrder @4 :Common.OptUInt32;
  speciesResolved @5 :Common.OptBool;
}

struct PairParams {
  cutoffAngstrom @0 :Float64 = 6.0 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = length,
    unit = angstrom,
    bounds = (hasMinExclusive = true, minExclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.pair", key = "cutoff_angstrom")],
    cliFlags = ["--pair-cutoff"],
    doc = "Pairwise neighbor cutoff distance in Angstrom."
  );
  morseAlpha @1 :Float64 = 1.7 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinExclusive = true, minExclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.pair", key = "morse_alpha")],
    cliFlags = ["--pair-morse-alpha"],
    doc = "Exponential decay parameter alpha for Morse pair coordinates."
  );
  morseBeta @2 :Float64 = 0.01 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinInclusive = true, minInclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.pair", key = "morse_beta")],
    cliFlags = ["--pair-morse-beta"],
    doc = "Linear regularization weight beta for Morse pair coordinates."
  );
  includeMovingFrozen @3 :Bool = true $Common.mutability(restartOnly) $Common.meta(
    aliases = [(format = "toml", section = "descriptor.pair", key = "include_moving_frozen")],
    cliFlags = ["--pair-include-moving-frozen"],
    doc = "Include pairs connecting one mobile atom and one frozen atom."
  );
  eps @4 :Float64 = 1e-12 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinInclusive = true, minInclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.pair", key = "eps")],
    cliFlags = ["--pair-eps"],
    doc = "Regularization epsilon in inverse-distance 1 / sqrt(r^2 + eps)."
  );
  rEqAngstrom @5 :Float64 = 1.5 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = length,
    unit = angstrom,
    bounds = (hasMinExclusive = true, minExclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.pair", key = "r_eq_angstrom")],
    cliFlags = ["--pair-r-eq"],
    doc = "Reference equilibrium distance r_e for Morse pair coordinates in Angstrom."
  );
}

struct PairPatch {
  cutoffAngstrom @0 :Common.OptFloat64;
  morseAlpha @1 :Common.OptFloat64;
  morseBeta @2 :Common.OptFloat64;
  includeMovingFrozen @3 :Common.OptBool;
}

struct SteinhardtParams {
  cutoffAngstrom @0 :Float64 = 3.5 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = length,
    unit = angstrom,
    bounds = (hasMinExclusive = true, minExclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.steinhardt", key = "cutoff_angstrom")],
    cliFlags = ["--steinhardt-cutoff"],
    doc = "First-shell neighbor cutoff for Steinhardt bond-orientational order parameters in Angstrom."
  );
  lValues @1 :List(UInt32) = [4, 6, 8] $Common.mutability(restartOnly) $Common.meta(
    aliases = [(format = "toml", section = "descriptor.steinhardt", key = "l_values")],
    cliFlags = ["--steinhardt-l-values"],
    doc = "Spherical harmonic degrees l included in the Steinhardt Q_l feature vector."
  );
  voronoiWeighted @2 :Bool = false $Common.mutability(restartOnly) $Common.meta(
    aliases = [(format = "toml", section = "descriptor.steinhardt", key = "voronoi_weighted")],
    cliFlags = ["--steinhardt-voronoi-weighted"],
    doc = "Weight neighbor bond directions by Voronoi facet areas."
  );
  averagedQbar @3 :Bool = true $Common.mutability(restartOnly) $Common.meta(
    aliases = [(format = "toml", section = "descriptor.steinhardt", key = "averaged_qbar")],
    cliFlags = ["--steinhardt-averaged-qbar"],
    doc = "Compute locally averaged Lechner-Dellago q_bar_l invariants."
  );
  smoothing @4 :CutoffSmoothingKind = shiftedCosine $Common.mutability(betweenStepsWithHook) $Common.meta(
    aliases = [(format = "toml", section = "descriptor.steinhardt", key = "smoothing")],
    cliFlags = ["--steinhardt-smoothing"],
    doc = "Cutoff taper envelope for smooth Steinhardt bond weights."
  );
  smoothingWidthAngstrom @5 :Float64 = 0.5 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = length,
    unit = angstrom,
    bounds = (hasMinInclusive = true, minInclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.steinhardt", key = "smoothing_width_angstrom")],
    cliFlags = ["--steinhardt-smoothing-width"],
    doc = "Cutoff taper width for smooth Steinhardt weights in Angstrom."
  );
  normEps @6 :Float64 = 1e-12 $Common.mutability(betweenStepsWithHook) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinInclusive = true, minInclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.steinhardt", key = "norm_eps")],
    cliFlags = ["--steinhardt-norm-eps"],
    doc = "Smooth norm floor epsilon for differentiable Steinhardt q_l."
  );
}

struct SteinhardtPatch {
  cutoffAngstrom @0 :Common.OptFloat64;
  lValues @1 :Common.OptUInt32List;
  voronoiWeighted @2 :Common.OptBool;
  averagedQbar @3 :Common.OptBool;
}

struct PullbackParams {
  tikhonovDamping @0 :Float64 = 0.01 $Common.mutability(mutableLive) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinInclusive = true, minInclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.pullback", key = "tikhonov_damping")],
    cliFlags = ["--pullback-tikhonov-damping"],
    doc = "Tikhonov regularization parameter for damped Gauss-Newton descriptor pullback."
  );
  maxCartMoveAngstrom @1 :Float64 = 0.05 $Common.mutability(mutableLive) $Common.meta(
    dimension = length,
    unit = angstrom,
    bounds = (hasMinExclusive = true, minExclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.pullback", key = "max_cart_move_angstrom")],
    cliFlags = ["--pullback-max-cart-move"],
    doc = "Maximum Cartesian displacement norm per pullback step in Angstrom."
  );
  removeTranslation @2 :Bool = true $Common.mutability(mutableLive) $Common.meta(
    aliases = [(format = "toml", section = "descriptor.pullback", key = "remove_translation")],
    cliFlags = ["--pullback-remove-translation"],
    doc = "Project net center-of-mass translation out of Cartesian pullback steps."
  );
  maxGnIterations @3 :UInt32 = 20 $Common.mutability(mutableLive) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinInclusive = true, minInclusive = 1),
    aliases = [(format = "toml", section = "descriptor.pullback", key = "max_gn_iterations")],
    cliFlags = ["--pullback-max-gn-iterations"],
    doc = "Maximum Gauss-Newton iterations for inverting a descriptor step to Cartesian coordinates."
  );
  residualTol @4 :Float64 = 1e-4 $Common.mutability(mutableLive) $Common.meta(
    dimension = dimensionless,
    unit = none,
    bounds = (hasMinExclusive = true, minExclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.pullback", key = "residual_tol")],
    cliFlags = ["--pullback-residual-tol"],
    doc = "Stopping tolerance on the descriptor-space residual norm."
  );
  lengthScaleAngstrom @5 :Float64 = 1.0 $Common.mutability(mutableLive) $Common.meta(
    dimension = length,
    unit = angstrom,
    bounds = (hasMinExclusive = true, minExclusive = 0.0),
    aliases = [(format = "toml", section = "descriptor.pullback", key = "length_scale_angstrom")],
    cliFlags = ["--pullback-length-scale"],
    doc = "Canonical length scale normalizing trust-region steps in Angstrom."
  );
}

struct PullbackPatch {
  tikhonovDamping @0 :Common.OptFloat64;
  maxCartMoveAngstrom @1 :Common.OptFloat64;
  removeTranslation @2 :Common.OptBool;
  maxGnIterations @3 :Common.OptUInt32;
  residualTol @4 :Common.OptFloat64;
}

struct DescriptorConfig {
  family @0 :DescriptorFamily = soap $Common.mutability(restartOnly) $Common.meta(
    aliases = [
      (format = "toml", section = "descriptor", key = "family"),
      (format = "toml", section = "gp.descriptor", key = "family")
    ],
    cliFlags = ["--descriptor-family"],
    doc = "Active atomic environment descriptor family."
  );
  aggregation @1 :AggregationKind = perAtom $Common.mutability(restartOnly) $Common.meta(
    aliases = [
      (format = "toml", section = "descriptor", key = "aggregation"),
      (format = "toml", section = "gp.descriptor", key = "aggregation")
    ],
    cliFlags = ["--descriptor-aggregation"],
    doc = "Reduction applied across per-atom descriptor vectors."
  );
  normalization @2 :NormalizationKind = none $Common.mutability(restartOnly) $Common.meta(
    aliases = [
      (format = "toml", section = "descriptor", key = "normalization"),
      (format = "toml", section = "gp.descriptor", key = "normalization")
    ],
    cliFlags = ["--descriptor-normalization"],
    doc = "Vector normalization applied to the descriptor output."
  );
  soap @3 :SoapParams;
  ace @4 :AceParams;
  pair @5 :PairParams;
  steinhardt @6 :SteinhardtParams;
  externalProvider @7 :Text = "" $Common.mutability(restartOnly) $Common.meta(
    aliases = [
      (format = "toml", section = "descriptor", key = "external_provider"),
      (format = "toml", section = "gp.descriptor", key = "external_provider")
    ],
    cliFlags = ["--descriptor-external-provider"],
    applicability = "descriptor.family == externalProvider",
    doc = "Provider identifier used when family is externalProvider."
  );
}

struct DescriptorPatch {
  family @0 :OptDescriptorFamily;
  aggregation @1 :OptAggregationKind;
  normalization @2 :OptNormalizationKind;
  soap @3 :SoapPatch;
  ace @4 :AcePatch;
  pair @5 :PairPatch;
  steinhardt @6 :SteinhardtPatch;
  externalProvider @7 :Common.OptText;
}

# Companion root for descriptor-aware consumers. Keeps RgConf ordinals unchanged.
struct RgDescConfig {
  canonical @0 :Rg.RgConf;
  descriptor @1 :DescriptorConfig;
  pullback @2 :PullbackParams;
}
