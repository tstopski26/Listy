import Foundation
import Vision
import CoreImage
import AppKit

guard CommandLine.arguments.count >= 3 else {
    fputs("Usage: optimize_photo <input_path> <output_path> [--keep-bg]\n", stderr)
    exit(1)
}

let inputPath = CommandLine.arguments[1]
let outputPath = CommandLine.arguments[2]
let keepBg = CommandLine.arguments.contains("--keep-bg")

guard let nsImage = NSImage(contentsOfFile: inputPath),
      let cgData = nsImage.tiffRepresentation,
      let bitmap = NSBitmapImageRep(data: cgData),
      let cgImage = bitmap.cgImage else {
    fputs("Failed to load image: \(inputPath)\n", stderr)
    exit(2)
}

let ciImage = CIImage(cgImage: cgImage)
let context = CIContext(options: nil)

var subjectImage = ciImage

if !keepBg {
    if #available(macOS 14.0, *) {
        let request = VNGenerateForegroundInstanceMaskRequest()
        let handler = VNImageRequestHandler(ciImage: ciImage, options: [:])
        do {
            try handler.perform([request])
            if let result = request.results?.first {
                let maskPixelBuffer = try result.generateScaledMaskForImage(forInstances: result.allInstances, from: handler)
                let maskImage = CIImage(cvPixelBuffer: maskPixelBuffer)
                let whiteBg = CIImage(color: CIColor(red: 1, green: 1, blue: 1, alpha: 1)).cropped(to: ciImage.extent)
                if let blendFilter = CIFilter(name: "CIBlendWithMask") {
                    blendFilter.setValue(ciImage, forKey: kCIInputImageKey)
                    blendFilter.setValue(whiteBg, forKey: kCIInputBackgroundImageKey)
                    blendFilter.setValue(maskImage, forKey: kCIInputMaskImageKey)
                    if let output = blendFilter.outputImage {
                        subjectImage = output.cropped(to: ciImage.extent)
                    }
                }
            }
        } catch {
            fputs("Vision mask fallback: \(error)\n", stderr)
        }
    }
}

// Square pad onto white background (min 1200x1200 or max dimension)
let extent = subjectImage.extent
let side = max(extent.width, extent.height)
let targetSide = max(side, 1200.0)
let scale = targetSide / side
let scaledW = extent.width * scale
let scaledH = extent.height * scale

let scaled = subjectImage.transformed(by: CGAffineTransform(scaleX: scale, y: scale))
let dx = (targetSide - scaledW) / 2.0 - scaled.extent.origin.x
let dy = (targetSide - scaledH) / 2.0 - scaled.extent.origin.y
let centered = scaled.transformed(by: CGAffineTransform(translationX: dx, y: dy))

let canvasRect = CGRect(x: 0, y: 0, width: targetSide, height: targetSide)
let whiteCanvas = CIImage(color: CIColor(red: 1, green: 1, blue: 1, alpha: 1)).cropped(to: canvasRect)
let finalImage = centered.composited(over: whiteCanvas).cropped(to: canvasRect)

guard let outCG = context.createCGImage(finalImage, from: canvasRect) else {
    fputs("Failed to render output CGImage\n", stderr)
    exit(3)
}

let outRep = NSBitmapImageRep(cgImage: outCG)
guard let jpegData = outRep.representation(using: .jpeg, properties: [.compressionFactor: 0.90]) else {
    fputs("Failed to encode JPEG\n", stderr)
    exit(4)
}

try jpegData.write(to: URL(fileURLWithPath: outputPath))
print("OK: \(outputPath) (\(Int(targetSide))x\(Int(targetSide)))")
