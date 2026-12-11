import AppKit

if let url = NSWorkspace.shared.urlForApplication(toOpen: URL(string: "https://example.com")!) {
    print(url.lastPathComponent)
} else {
    print("Unknown")
}
