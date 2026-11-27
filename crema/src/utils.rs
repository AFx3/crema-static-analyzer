// THIS FILE CONTAINS THE UTILS FUNCTIONS
use rustc_middle::mir::UnwindAction;
use std::hash::{Hash, Hasher};
use std::collections::hash_map::DefaultHasher;
use std::fs::File;
use std::io::Read;
use crate::structs::GlobalICFGOrdered;
use crate::dumpdot::dump_global_icfg_nodes_and_edges_to_dot;
use serde_json;


use std::error::Error;
use crate::utils::serde_json::Value;

// The installed parent and the selected rustc wrapper each register the same
// private file in their own process. Uninstalled callers keep their old paths.
static INSTALLED_FFI_PATH: std::sync::OnceLock<std::path::PathBuf> = std::sync::OnceLock::new();
pub const FFI_METADATA_FILENAME: &str = "ffi_functions.json";

pub fn set_installed_ffi_path(path: std::path::PathBuf) {
    assert!(path.is_absolute(), "installed FFI metadata path must be absolute");
    INSTALLED_FFI_PATH.set(path).expect("installed FFI path already set");
}

pub fn load_analysis_ffi_functions() -> Result<std::collections::HashSet<String>, Box<dyn Error>> {
    load_ffi_functions(FFI_METADATA_FILENAME)
}

pub fn load_ffi_functions(file_path: &str) -> Result<std::collections::HashSet<String>, Box<dyn Error>> {
    if let Some(path) = INSTALLED_FFI_PATH.get() {
        // A valid empty declaration list is distinct from missing or malformed input.
        return Ok(read_ffi_functions(path, true).unwrap_or_else(|error| {
            panic!("Failed to load required FFI metadata {}: {error}", path.display())
        }));
    }
    read_ffi_functions(std::path::Path::new(file_path), false)
}

fn read_ffi_functions(
    path: &std::path::Path,
    strict: bool,
) -> Result<std::collections::HashSet<String>, Box<dyn Error>> {
    let mut file = File::open(path)?;
    let mut contents = String::new();
    file.read_to_string(&mut contents)?;
    let v: Value = serde_json::from_str(&contents)?;
    let declarations = v["ffi_functions"].as_array().ok_or("Missing ffi_functions array")?;
    if strict && declarations.iter().any(|value| !value.is_string()) {
        return Err("ffi_functions must contain only strings".into());
    }
    Ok(declarations.iter().filter_map(|value| value.as_str().map(str::to_owned)).collect())
}

// dump the global ICFG nodes and edges to a DOT file (ordered icfg)
pub fn dump_dot_from_global_icfg(icfg_json_path: &std::path::Path, dot_path: &std::path::Path) {
    let mut file = match File::open(icfg_json_path) {
        Ok(f) => f,
        Err(e) => {
            eprintln!("Error opening {}: {:?}", icfg_json_path.display(), e);
            return;
        }
    };
    let mut contents = String::new();
    if let Err(e) = file.read_to_string(&mut contents) {
        eprintln!("Error reading {}: {:?}", icfg_json_path.display(), e);
        return;
    }
    let global_icfg: GlobalICFGOrdered = match serde_json::from_str(&contents) {
        Ok(g) => g,
        Err(e) => {
            eprintln!("Error parsing global ICFG JSON: {:?}", e);
            return;
        }
    };

    // dump dot icfg file with nodes and edges
    if let Err(e) = dump_global_icfg_nodes_and_edges_to_dot(&global_icfg, dot_path.to_string_lossy().as_ref()) {
        eprintln!("Error dumping global ICFG nodes/edges DOT file: {:?}", e);
    } else {
        println!("Global ICFG nodes/edges DOT file saved as {}", dot_path.display());
    }
}



pub fn unwind_action_to_string(action: &UnwindAction) -> String {
    match action {
        UnwindAction::Continue => "continue".to_string(),
        UnwindAction::Unreachable => "unreachable".to_string(),
        UnwindAction::Terminate(_) => "terminate".to_string(),
        UnwindAction::Cleanup(bb) => format!("cleanup({:?})", bb),
    }
}


// functioncompute a hash (as hex string) from any hashable value
// used to generate the dummyNode id hashing the incoming and outgoing basic block ids
pub fn compute_hash<T: Hash>(t: &T) -> String {
    let mut hasher = DefaultHasher::new();
    t.hash(&mut hasher);
    format!("{:x}", hasher.finish())
}
