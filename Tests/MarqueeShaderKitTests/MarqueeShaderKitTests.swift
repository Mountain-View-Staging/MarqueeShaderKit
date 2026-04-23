import XCTest
@testable import MarqueeShaderKit

final class MarqueeShaderKitTests: XCTestCase {

    func testShaderConstantsAreDefined() {
        XCTAssertEqual(MarqueeShaderFunction.vertexFullScreen, "fzc_mapTexture")
        XCTAssertEqual(MarqueeShaderFunction.vertexPositioned, "fzc_mapTexturePositioned")
        XCTAssertEqual(MarqueeShaderFunction.fragmentDisplay, "fzc_displayTexture")
    }

    func testFZCZoneTransformInit() {
        let transform = FZCZoneTransform(
            position: SIMD2<Float>(-1, -1),
            size: SIMD2<Float>(2, 2)
        )
        XCTAssertEqual(transform.position.x, -1.0)
        XCTAssertEqual(transform.position.y, -1.0)
        XCTAssertEqual(transform.size.x, 2.0)
        XCTAssertEqual(transform.size.y, 2.0)
    }
}
