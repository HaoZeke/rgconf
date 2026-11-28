# Copyright 2023--present rgconf developers
@0x83f0480013f0bacf;

# PROVISIONAL. Rate-method configs for the methods that live in rgflux,
# pending review of their layout. Field names, ordinals, units and defaults
# may change before this file is part of a release; nothing outside a
# development branch may depend on it yet.
#
# Only HyperplaneTiConfig is defined. It is the configuration that the
# rgflux C surface reads, as encoded bytes, for fixed-plane lambda
# thermodynamic integration, the method behind rgsaddle's
# rgsaddle_hyperplane_thermodynamic_integration and
# hyperplane_thermodynamic_integration. Each union arm names one variant
# of the method; a config carries only that variant's settings.
#
# This file is not yet reached from rgconf.capnp or the parameter catalog.

using Common = import "common.capnp";

struct HyperplaneTiConfig {
  # Which estimator integrates the coupling parameter on the plane.
  plane :union {
    # thermodynamic_integration: Gauss-Legendre nodes on [0, 1], one
    # ensemble per node from the caller's sampler.
    fixed @0 :Void;
    # restricted_thermodynamic_integration: the same nodes over a sampler
    # that holds the plane and mixes the two potentials itself.
    restricted @1 :Void;
  }
  # Thermal energy kT in the energy unit of the caller's surface. The
  # rgsaddle forwards pass their kT through unchanged, so it is an energy
  # and not a temperature.
  thermalEnergy @2 :Float64 = 0.02585 $Common.mutability(restartOnly) $Common.meta(
    dimension = energy, unit = ev,
    bounds = (hasMinExclusive = true, minExclusive = 0.0)
  );
  # Gauss-Legendre node count.
  nodes @3 :UInt32 = 8 $Common.mutability(restartOnly);
  # Minimum warm-up steps at every node; the equilibration test may discard more.
  thermalize @4 :UInt32 = 500 $Common.mutability(restartOnly);
  # Steps between records.
  stride @5 :UInt32 = 5 $Common.mutability(restartOnly);
  # Records at every node.
  samples @6 :UInt32 = 2000 $Common.mutability(restartOnly);
  # Blocks for the standard error at every node.
  blocks @7 :UInt32 = 20 $Common.mutability(restartOnly);
  # Seed of the first node; node k takes seed + k.
  seed @8 :UInt64 = 1 $Common.mutability(restartOnly);
  # Name of the observable the sampler reports as dV/dlambda; empty selects
  # "potential.full_minus_harmonic".
  observable @9 :Text $Common.mutability(restartOnly);
}
