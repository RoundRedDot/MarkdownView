import Foundation
import Litext
@testable import MarkdownView
import Testing

@MainActor
@Test func `Table export preserves adjacent equivalent attachments`() {
    let representation = NSAttributedString(string: "x")
    let first = TextLabel.Attachment.hold(attrString: representation)
    let second = TextLabel.Attachment.hold(attrString: representation)
    let cell = NSMutableAttributedString(attributedString: first.attributedString())
    cell.append(second.attributedString())

    #expect(TableExport.plainText(cell) == "xx")
}
