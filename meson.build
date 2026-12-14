# Copyright 2023--present rgconf developers

project(
    'rgconf',
    'c',
    version: '0.3.0',
    meson_version: '>=1.3.0',
    default_options: ['warning_level=3'],
    license: 'MIT',
)

fs = import('fs')
cargo_prog = find_program('cargo', required: true)
py = find_program('python3', 'python')
cc = meson.get_compiler('c')

so_name = host_machine.system() == 'darwin' ? 'librgconf_c_abi.dylib' : 'librgconf_c_abi.so'
profile = get_option('buildtype') == 'debug' ? 'debug' : 'release'

rgconf_cargo = custom_target(
    'rgconf-cargo',
    input: files('Cargo.toml', 'crates/rgconf-c-abi/src/lib.rs', 'include/rgconf.h'),
    output: [so_name, 'librgconf_c_abi.a'],
    command: [
        py,
        files('scripts/meson_cargo_build.py'),
        cargo_prog.full_path(),
        meson.project_source_root(),
        meson.current_build_dir() / 'cargo-target',
        profile,
        so_name,
        'librgconf_c_abi.a',
        '@OUTPUT0@',
        '@OUTPUT1@',
    ],
    install: true,
    install_dir: get_option('libdir'),
    build_by_default: true,
    build_always_stale: true,
)

install_headers('include/rgconf.h')

install_data(
    'crates/rgconf-core/schema/band.capnp',
    'crates/rgconf-core/schema/common.capnp',
    'crates/rgconf-core/schema/convergence.capnp',
    'crates/rgconf-core/schema/descriptor.capnp',
    'crates/rgconf-core/schema/dynamics.capnp',
    'crates/rgconf-core/schema/minmode.capnp',
    'crates/rgconf-core/schema/optimizer.capnp',
    'crates/rgconf-core/schema/potential.capnp',
    'crates/rgconf-core/schema/provenance.capnp',
    'crates/rgconf-core/schema/rate.capnp',
    'crates/rgconf-core/schema/refine.capnp',
    'crates/rgconf-core/schema/rgconf.capnp',
    'crates/rgconf-core/schema/surrogate.capnp',
    install_dir: get_option('datadir') / 'rgconf' / 'schema',
)

import('pkgconfig').generate(
    name: 'rgconf',
    description: 'Shared parameter resolver C ABI',
    libraries: ['-L${libdir}', '-lrgconf_c_abi'],
    variables: ['schemadir=${datadir}/rgconf/schema'],
    version: meson.project_version(),
)
