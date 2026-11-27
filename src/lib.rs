//! A Pure Rust library for compressing TTF and OTF fonts to WOFF2 format.
//!
//! Supports individual TrueType and OpenType fonts with SFNT flavors
//! `0x00010000` (TrueType outlines) or `OTTO` (CFF outlines). Font collections
//! (`.ttc` and `.otc`) are not supported.
//!
//! By default, [`encode`] preserves table contents, not their original order or
//! offsets. The [`EncodeOptions::transform_glyf_loca`] option is experimental
//! and can produce output that some decoders reject.
//!
//! ## Example
//!
//! ```no_run
//! use ttf2woff2::{encode, BrotliQuality};
//!
//! let ttf_data = std::fs::read("font.ttf").unwrap();
//! let woff2_data = encode(&ttf_data, BrotliQuality::default()).unwrap();
//! std::fs::write("font.woff2", &woff2_data).unwrap();
//! ```

pub use error::Error;
pub use woff2::{BrotliQuality, EncodeOptions, encode, encode_no_transform, encode_with_options};

mod error;
mod woff2;
