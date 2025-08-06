
# Clip2TXT

A **one-file Swift script** that OCRs whatever image is currently on your macOS clipboard — handwriting *or* printed text — using Apple’s on-device *Vision* framework.  
Everything happens **locally**; no image or text ever leaves your Mac.

---

## ✨ Why you might want this

| Need | How Clip2TXT helps |
|------|--------------------|
| Copy handwritten notes into Mail/Pages quickly | Screenshot → run → paste text |
| Work with confidential images | Runs fully offline, no cloud OCR |
| Zero setup overhead | One script, one `chmod` |

---

## 🖥 Requirements

* macOS 12 Monterey or later  
  (handwriting mode requires macOS 14 Sonoma)  
* Xcode Command-Line Tools (run `xcode-select --install` once)

---

## 🚀 Installation

```bash
# 1  download the script
curl -L -o ~/clip2txt.swift \
  https://raw.githubusercontent.com/<your-user>/Clip2TXT/main/clip2txt.swift

# 2  make it runnable
chmod +x ~/clip2txt.swift
(or just clone / pull the repo and keep the file anywhere in your PATH)
🕹 Usage
Action	Shortcut / Command
Copy an image to the clipboard	Existing file → Preview ▷ ⌘C
Live screenshot → ⌃⌘⇧4 then Space and click
Run the OCR	~/clip2txt.swift
Paste the text	⌘V in any app
The script prints recognised lines to Terminal; they’re already on the regular clipboard so you can copy again if needed.
🔧 How it works (in 3 lines)
let cleaned = CIImage(data: data)!
            .applyingFilter("CIPhotoEffectMono")
            .applyingFilter("CIColorControls", parameters:[kCIInputContrastKey:1.3])
VNRecognizeTextRequest(revision: 3, completionHandler: …)
Grabs PNG/TIFF bytes from NSPasteboard.
Grayscale + contrast-boost via Core Image to help Vision.
Runs Vision’s .accurate text recogniser; macOS 14+ enables handwriting.
🩹 Troubleshooting
Symptom	Fix
No image in clipboard	Re-copy/screenshot, ensure you used Ctrl with ⇧⌘4
Output is garbled	Try a sharper screenshot, more zoom, or better contrast lighting
Script opens in Xcode instead of running	Make sure the first line is #!/usr/bin/env swift and the file has execute permission (chmod +x)
🤝 Contributing
PRs for:
language-selection flag
better pre-filters (deskew, denoise)
shortcut wrapper (swift run)
…are very welcome.
📜 License
Licensed under the MIT License – see LICENSE for details.
Credits
Designed by Callum Urquhart
Built on Apple Vision and Core Image frameworks.
Original how-to conversation powered by ChatGPT (2025).
Happy clipping! ✂️📝
::contentReference[oaicite:0]{index=0}
