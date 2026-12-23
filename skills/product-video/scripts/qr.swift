import Vision
import AppKit
for p in CommandLine.arguments.dropFirst() {
  let r = VNDetectBarcodesRequest(); r.symbologies = [.qr]
  try? VNImageRequestHandler(url: URL(fileURLWithPath: p)).perform([r])
  print("VISION", p, (r.results ?? []).map { $0.payloadStringValue ?? "found, unreadable" })
}
