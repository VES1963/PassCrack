use crate::{add, hello_world, test_passwords};
#[unsafe(no_mangle)]
pub extern "C" fn ext_add(lhs: u64, rhs: u64) -> u64 { add(lhs, rhs) }

#[unsafe(no_mangle)]
pub unsafe extern "C" fn ext_hello_world(s: *const std::ffi::c_char) -> *const std::ffi::c_char {
    match unsafe { std::ffi::CStr::from_ptr(s) }.to_str() {
        Ok(s) => {
            hello_world(s);
            std::ptr::null()
        },
        Err(e) => std::ffi::CString::new(e.to_string())
            .expect("Failed to construct CStr from *const c_char")
            .into_raw()
    }
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn ext_test_passwords(s: *const std::ffi::c_char) -> *const std::ffi::c_char {
    match unsafe { std::ffi::CStr::from_ptr(s) }.to_str() {
        Ok(s) => match test_passwords(s) {
            Ok(()) => std::ptr::null(),
            Err(e) => {
                std::ffi::CString::new(e.to_string())
                    .expect("Failed to construct CString from test_passwords error")
                    .into_raw()
            }
        }
        Err(e) => std::ffi::CString::new(e.to_string())
            .expect("Failed to construct CStr from *const c_char")
            .into_raw()
    }
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn free_strings(s: *const std::ffi::c_char) {
    if !s.is_null() {
        let _ = unsafe { std::ffi::CString::from_raw(s.cast_mut()) };
    }
}