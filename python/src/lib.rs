// Copyright 2023--present rgconf developers

use pyo3::prelude::*;
use rgconf::{ConfigLayer, Profile, Resolver};

#[pyfunction]
fn abi_version() -> u32 {
    rgconf::ABI_VERSION
}

fn resolution(profile: &str, text: &str, path: &str) -> PyResult<rgconf::Resolution> {
    let profile = Profile::parse(profile)
        .map_err(|err| pyo3::exceptions::PyValueError::new_err(err.to_string()))?;
    let mut resolver = Resolver::new(profile);
    if !text.is_empty() {
        resolver
            .merge_ini(ConfigLayer::JobConfigFile, text, path)
            .map_err(|err| pyo3::exceptions::PyValueError::new_err(err.to_string()))?;
    }
    let resolution = resolver
        .resolve()
        .map_err(|err| pyo3::exceptions::PyValueError::new_err(err.to_string()))?;
    Ok(resolution)
}

#[pyfunction]
fn resolve_ini(profile: &str, text: &str, path: &str) -> PyResult<String> {
    Ok(resolution(profile, text, path)?.to_string())
}

#[pyfunction]
fn resolve_ini_fields_json(profile: &str, text: &str, path: &str) -> PyResult<String> {
    Ok(resolution(profile, text, path)?.values_json().to_string())
}

#[pyfunction]
fn resolve_lineb_ini_fields_json(profile: &str, text: &str, path: &str) -> PyResult<String> {
    let resolve = || -> Result<rgconf::Resolution, rgconf::Error> {
        let mut resolver = Resolver::new(Profile::parse(profile)?);
        resolver.merge_assignments(
            ConfigLayer::JobConfigFile,
            rgconf::input::parse_lineb_ini(text, path)?,
        )?;
        resolver.resolve()
    };
    Ok(resolve()
        .map_err(|err| pyo3::exceptions::PyValueError::new_err(err.to_string()))?
        .lineb_values_json()
        .to_string())
}

#[pymodule]
fn _core(module: &Bound<'_, PyModule>) -> PyResult<()> {
    module.add_function(wrap_pyfunction!(abi_version, module)?)?;
    module.add_function(wrap_pyfunction!(resolve_ini, module)?)?;
    module.add_function(wrap_pyfunction!(resolve_ini_fields_json, module)?)?;
    module.add_function(wrap_pyfunction!(resolve_lineb_ini_fields_json, module)?)?;
    Ok(())
}
