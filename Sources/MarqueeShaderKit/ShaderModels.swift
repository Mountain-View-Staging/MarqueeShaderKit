//
//  ShaderModels.swift
//  MarqueeShaderKit
//
//  Swift-side struct definitions that match Metal-side structs in FZCShaders.metal.
//  Shared across all consumers to ensure consistent memory layout.
//

import Foundation
import simd

/// Transform data for positioning zones in normalized device coordinate space.
///
/// This struct's memory layout must exactly match the Metal-side `FZCZoneTransform`
/// struct in FZCShaders.metal. It is passed to the `fzc_mapTexturePositioned` vertex
/// shader via `setVertexBytes` at buffer index 0.
///
/// **Coordinate system:**
/// - Position represents the bottom-left corner in NDC (-1 to 1)
/// - Size represents width and height in NDC units
/// - A full-screen zone would have position (-1, -1) and size (2, 2)
///
/// ```swift
/// // Full-screen zone
/// let fullScreen = FZCZoneTransform(
///     position: SIMD2<Float>(-1, -1),
///     size: SIMD2<Float>(2, 2)
/// )
/// ```
public struct FZCZoneTransform: Sendable {

    /// Bottom-left corner position in normalized device coordinates (-1 to 1).
    public var position: SIMD2<Float>

    /// Width and height in normalized device coordinate units.
    public var size: SIMD2<Float>

    /// Creates a zone transform with the specified position and size.
    ///
    /// - Parameters:
    ///   - position: Bottom-left corner in NDC space
    ///   - size: Width and height in NDC units
    public init(position: SIMD2<Float>, size: SIMD2<Float>) {
        self.position = position
        self.size = size
    }
}
