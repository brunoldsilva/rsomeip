//! Definitions used by multiple examples.

#![expect(
    clippy::mod_module_files,
    reason = "no alternative for sharing definitions between examples"
)]
#![expect(
    clippy::definition_in_module_root,
    reason = "is idiomatic in example code"
)]

use rsomeip_proto::{MethodId, ServiceId};
use std::net::SocketAddr;

/// ID of the service instance.
pub const SAMPLE_SERVICE_ID: ServiceId = ServiceId::new(0x1234);

/// ID of the method.
pub const SAMPLE_METHOD_ID: MethodId = MethodId::new(0x0421);

/// Returns the address of the service provider.
pub fn stub_address() -> SocketAddr {
    ([127, 0, 0, 1], 30509).into()
}

/// Returns the address of the service consumer.
pub fn proxy_address() -> SocketAddr {
    ([127, 0, 0, 2], 30509).into()
}
