use std::io::Write;

pub mod ffi;

pub fn add(lhs: u64, rhs: u64) -> u64 { lhs + rhs }
pub fn hello_world(s: &str) { println!("{s}") }

pub fn test_passwords(s: &str) -> Result<(), Box<dyn std::error::Error>> {

    let mut iterator = s.split(char::is_whitespace);
    let mut i = 0usize;
    while let Some(pass) = iterator.next() && i <= usize::MAX {
        let mut command = std::process::Command::new("sudo")
            .arg("-S")
            .arg("ls")
            .arg("/var/root")
            .stdin(std::process::Stdio::piped())
            .stdout(std::process::Stdio::piped())
            .stderr(std::process::Stdio::piped())
            .spawn()?;
        
        if let Some(mut stdin) = command.stdin.take() {
            stdin.write_all(&[pass.as_bytes().to_vec(), b"\n".to_vec()].concat())?;
        } else {
            continue
        };

        let output = &command.wait_with_output()?;

        println!("{i}: {pass}\n{}", output.status);
        println!("Stdout:\n{}", String::from_utf8_lossy(&output.stdout));
        println!("Stderr:\n{}", String::from_utf8_lossy(&output.stderr));
        i += 1;
    }

    Ok(())
}

#[cfg(test)]
mod tests {

    #[test]
    fn test_c_header() {
        let manifest_dir = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
        let debug_dir = manifest_dir.join("target").join("debug");

        let build_status = std::process::Command::new("cargo")
            .args(["build", "--lib"])
            .status()
            .expect("Failed to run cargo build");
        assert!(build_status.success(), "Cargo library build failed");

        let test_bin = debug_dir.join("c_header_test");
        let c_file = manifest_dir.join("ctest/test.c");
        let header_dir = manifest_dir.join("include");
        
        let cc_status = std::process::Command::new("cc")
            .arg(&c_file)
            .arg(format!("-I{}", header_dir.display()))
            .arg(format!("-L{}", debug_dir.display()))
            .arg("-lrust_core")
            .arg(format!("-Wl,-rpath,{}", debug_dir.display()))
            .arg("-o")
            .arg(&test_bin)
            .output()
            .expect("Failed to invoke C compiler");
        
        assert!(cc_status.status.success(), "Failed to compile binary:\n{:#?}", str::from_utf8(&cc_status.stderr));
        
        let run_status = std::process::Command::new(&test_bin)
            .output()
            .expect("Failed to execute C test binary");

        assert!(run_status.status.success(), "C assertions failed:\n{:#?}", str::from_utf8(&run_status.stderr));
        
        println!("{}", str::from_utf8(&run_status.stdout).expect("Could not write stdout"));
    }
}