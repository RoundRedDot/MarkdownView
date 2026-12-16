import Foundation
import Litext
@testable import MarkdownView
import Testing

@MainActor
struct AttachmentEqualityTests {
    private func text(_ key: NSAttributedString.Key, _ value: Any) throws -> NSAttributedString {
        let result = NSAttributedString(string: "x", attributes: [key: value])
        let stored = try #require(result.attribute(key, at: 0, effectiveRange: nil))
        #expect(type(of: stored) is NSObject.Type)
        return result
    }

    @Test func `Rebuilt attachments compare by value through Foundation`() throws {
        let appearance = ContextViewAttachment.Appearance(
            kind: .code(language: "swift", content: "x"),
            theme: .default,
            size: CGSize(width: 100, height: 40),
        )
        let copy = NSAttributedString(string: "x")
        let first = ContextViewAttachment(representation: copy, appearance: appearance)
        let second = ContextViewAttachment(representation: copy, appearance: appearance)
        let changed = ContextViewAttachment(representation: .init(string: "y"), appearance: appearance)
        let original = try text(.litextAttachment, first)
        let rebuilt = try text(.litextAttachment, second)
        #expect(first !== second)
        #expect(first.hash == second.hash)
        #expect(original.isEqual(to: rebuilt))
        let different = try text(.litextAttachment, changed)
        #expect(!original.isEqual(to: different))

        let holder = TextLabel.Attachment.hold(attrString: copy)
        let other = TextLabel.Attachment.hold(attrString: copy)
        let left = try text(.litextAttachment, holder)
        let right = try text(.litextAttachment, other)
        #expect(holder !== other)
        #expect(holder.hash == other.hash)
        #expect(left.isEqual(to: right))
        #expect(!left.isEqual(to: original))
    }

    @Test func `Blockquote attributes keep group identity through Foundation`() throws {
        let group = BlockquoteGroup()
        let first = try text(.blockquoteGroup, group)
        let same = try text(.blockquoteGroup, group)
        let other = try text(.blockquoteGroup, BlockquoteGroup())
        #expect(first.isEqual(to: same))
        #expect(!first.isEqual(to: other))
    }
}
