#!/usr/bin/env swift
import AppKit
import Vision
import CoreImage
import Foundation

// Grab image from clipboard (PNG or TIFF)
let pb = NSPasteboard.general
guard
    let data = pb.data(forType: .tiff) ?? pb.data(forType: .png),
    let ciImage = CIImage(data: data)
else {
    fputs("No image in clipboard\n", stderr)
    exit(1)
}

// --- quick cleanup: grayscale → contrast boost ---
let ctx = CIContext()
let cleaned = ciImage
    .applyingFilter("CIPhotoEffectMono")
    .applyingFilter(
        "CIColorControls",
        parameters: [kCIInputContrastKey: 1.3]
    )

guard
    let cleanedData = ctx.tiffRepresentation(
        of: cleaned,
        format: .RGBA8,
        colorSpace: CGColorSpaceCreateDeviceRGB()
    )
else {
    fputs("CIContext failed\n", stderr)
    exit(1)
}

// --- OCR with Apple Vision ---
let handler = VNImageRequestHandler(data: cleanedData, options: [:])
let request = VNRecognizeTextRequest { request, _ in
    let lines = (request.results ?? []).compactMap {
        ($0 as? VNRecognizedTextObservation)?
            .topCandidates(1)
            .first?
            .string
    }
    print(lines.joined(separator: "\n"))
}
request.recognitionLevel = .accurate
request.usesLanguageCorrection = true
if #available(macOS 14, *) {
    request.revision = VNRecognizeTextRequestRevision3   // handwriting support
}

try handler.perform([request])
