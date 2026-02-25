import SwiftUI

struct MessageBubbleView: View {
    let message: Message
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        HStack(alignment: .bottom, spacing: 4) {
            if message.isFromCurrentUser { Spacer(minLength: 60) }

            VStack(alignment: message.isFromCurrentUser ? .trailing : .leading, spacing: 2) {
                Text(message.content)
                    .font(.system(size: 16))
                    .foregroundColor(bubbleTextColor)
                    .fixedSize(horizontal: false, vertical: true)

                // Timestamp + status
                HStack(spacing: 4) {
                    Text(message.timestamp.messageTimeString())
                        .font(.system(size: 11))
                        .foregroundColor(timestampColor)

                    if message.isFromCurrentUser {
                        Image(systemName: message.status.icon)
                            .font(.system(size: 11))
                            .foregroundColor(
                                message.status == .read
                                    ? (colorScheme == .dark ? AppTheme.primaryLight : AppTheme.accent)
                                    : timestampColor
                            )
                    }
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(bubbleBackground)
            .clipShape(BubbleShape(isFromCurrentUser: message.isFromCurrentUser))

            if !message.isFromCurrentUser { Spacer(minLength: 60) }
        }
        .padding(.horizontal, 4)
        .padding(.vertical, 1)
    }

    private var bubbleBackground: some View {
        Group {
            if message.isFromCurrentUser {
                colorScheme == .dark ? AppTheme.sentBubbleDark : AppTheme.sentBubble
            } else {
                colorScheme == .dark ? AppTheme.receivedBubbleDark : Color(.systemGray6)
            }
        }
    }

    private var bubbleTextColor: Color {
        .primary
    }

    private var timestampColor: Color {
        colorScheme == .dark ? Color.white.opacity(0.5) : Color.black.opacity(0.4)
    }
}

// Custom bubble shape with tail
struct BubbleShape: Shape {
    let isFromCurrentUser: Bool

    func path(in rect: CGRect) -> Path {
        let radius: CGFloat = 18
        let tailWidth: CGFloat = 8
        let tailHeight: CGFloat = 10

        var path = Path()

        if isFromCurrentUser {
            // Sent message - tail on right
            path.move(to: CGPoint(x: rect.minX + radius, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX - radius, y: rect.minY))
            path.addArc(
                center: CGPoint(x: rect.maxX - radius, y: rect.minY + radius),
                radius: radius, startAngle: .degrees(-90), endAngle: .degrees(0), clockwise: false
            )
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - tailHeight))
            // Tail
            path.addQuadCurve(
                to: CGPoint(x: rect.maxX + tailWidth, y: rect.maxY),
                control: CGPoint(x: rect.maxX, y: rect.maxY)
            )
            path.addQuadCurve(
                to: CGPoint(x: rect.maxX - radius, y: rect.maxY),
                control: CGPoint(x: rect.maxX - 4, y: rect.maxY)
            )
            path.addLine(to: CGPoint(x: rect.minX + radius, y: rect.maxY))
            path.addArc(
                center: CGPoint(x: rect.minX + radius, y: rect.maxY - radius),
                radius: radius, startAngle: .degrees(90), endAngle: .degrees(180), clockwise: false
            )
            path.addLine(to: CGPoint(x: rect.minX, y: rect.minY + radius))
            path.addArc(
                center: CGPoint(x: rect.minX + radius, y: rect.minY + radius),
                radius: radius, startAngle: .degrees(180), endAngle: .degrees(270), clockwise: false
            )
        } else {
            // Received message - tail on left
            path.move(to: CGPoint(x: rect.minX + radius, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX - radius, y: rect.minY))
            path.addArc(
                center: CGPoint(x: rect.maxX - radius, y: rect.minY + radius),
                radius: radius, startAngle: .degrees(-90), endAngle: .degrees(0), clockwise: false
            )
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - radius))
            path.addArc(
                center: CGPoint(x: rect.maxX - radius, y: rect.maxY - radius),
                radius: radius, startAngle: .degrees(0), endAngle: .degrees(90), clockwise: false
            )
            path.addLine(to: CGPoint(x: rect.minX + radius, y: rect.maxY))
            // Tail
            path.addQuadCurve(
                to: CGPoint(x: rect.minX - tailWidth, y: rect.maxY),
                control: CGPoint(x: rect.minX + 4, y: rect.maxY)
            )
            path.addQuadCurve(
                to: CGPoint(x: rect.minX, y: rect.maxY - tailHeight),
                control: CGPoint(x: rect.minX, y: rect.maxY)
            )
            path.addLine(to: CGPoint(x: rect.minX, y: rect.minY + radius))
            path.addArc(
                center: CGPoint(x: rect.minX + radius, y: rect.minY + radius),
                radius: radius, startAngle: .degrees(180), endAngle: .degrees(270), clockwise: false
            )
        }

        return path
    }
}

#Preview {
    VStack(spacing: 4) {
        MessageBubbleView(message: Message(
            content: "Hey! How are you doing? 😊",
            isFromCurrentUser: false,
            status: .read
        ))
        MessageBubbleView(message: Message(
            content: "I'm great! Just finished that project",
            isFromCurrentUser: true,
            status: .read
        ))
        MessageBubbleView(message: Message(
            content: "That's amazing! 🎉",
            isFromCurrentUser: false,
            status: .read
        ))
        MessageBubbleView(message: Message(
            content: "Thanks!",
            isFromCurrentUser: true,
            status: .delivered
        ))
    }
    .padding()
    .background(AppTheme.chatBackground)
}
