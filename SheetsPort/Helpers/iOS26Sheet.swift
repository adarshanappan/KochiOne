//
//  iOS26Sheet.swift
//  SheetsPort
//
//  Created by Balaji Venkatesh on 17/10/25.
//

import SwiftUI

extension View {
    @ViewBuilder
    func iOS26Sheet<SheetContent: View, SheetBackground: View>(
        minimumCornerRadius: CGFloat = 500,
        padding: CGFloat,
        isPresented: Binding<Bool>,
        @ViewBuilder sheetContent: @escaping () -> SheetContent,
        @ViewBuilder background: @escaping () -> SheetBackground
    ) -> some View {
        self
            .modifier(
                iOS26SheetModifier(
                    minimumCornerRadius: minimumCornerRadius,
                    padding: padding,
                    isPresented: isPresented,
                    sheetContent: sheetContent,
                    background: background
                )
            )
    }
}

/// View Modifier
fileprivate struct iOS26SheetModifier<SheetContent: View, SheetBackground: View>: ViewModifier {
    var minimumCornerRadius: CGFloat
    var padding: CGFloat
    @Binding var isPresented: Bool
    @ViewBuilder var sheetContent: SheetContent
    @ViewBuilder var background: SheetBackground
    /// View Properties
    @State private var progress: CGFloat = 0
    @State private var storedHeight: CGFloat = 0
    @State private var animationDuration: CGFloat = 0
    @State private var deviceCornerRadius: CGFloat = 0
    func body(content: Content) -> some View {
        content
            .sheet(isPresented: $isPresented, onDismiss: {
                /// Resetting Properties
                progress = 0
                storedHeight = 0
                animationDuration = 0
            }) {
                if #available(iOS 26, *) {
                    /// No Modification Needed!
                    sheetContent
                } else {
                    let padding = padding * (1 - progress)
                    let cornerRadius = deviceCornerRadius - padding
                    
                    GeometryReader { _ in
                        sheetContent
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                    .compositingGroup()
                    .background {
                        background
                    }
                    .clipShape(.rect(cornerRadius: cornerRadius, style: .continuous))
                    .padding([.horizontal, .bottom], padding)
                    .animation(.easeInOut(duration: animationDuration), value: progress)
                    .presentationCornerRadius(cornerRadius)
                    .presentationBackground(.clear)
                    .background(SheetHelper(cornerRadius: { radius in
                        deviceCornerRadius = max(radius, minimumCornerRadius)
                    }, height: { height in
                        /// Change this according to your own needs!
                        let maxHeight = windowSize.height * 0.7
                        let progress = max(0, min(1, (height.rounded() / maxHeight)))
                        self.progress = progress
                        
                        /// Calculating Animation Duration
                        let diff = abs(height - storedHeight)
                        let duration = max(min(diff / 100, 0.22), 0)
                        if diff > 10 && storedHeight != 0 {
                            animationDuration = duration
                        }
                        
                        storedHeight = height
                    }))
                    .ignoresSafeArea(.all, edges: .bottom)
                    /// Optional
                    .persistentSystemOverlays(.hidden)
                }
            }
    }
    
    private var windowSize: CGSize {
        if let screen = (UIApplication.shared.connectedScenes.first as? UIWindowScene)?.screen {
            return screen.bounds.size
        }
        
        return .zero
    }
}

fileprivate struct SheetHelper: UIViewRepresentable {
    var cornerRadius: (CGFloat) -> ()
    var height: (CGFloat) -> ()
    
    func makeCoordinator() -> Coordinator {
        return Coordinator()
    }
    
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .clear
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
            if let layer = view.superview?.superview?.superview?.layer {
                cornerRadius(layer.cornerRadius)
            }
        }
        
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {
        if !context.coordinator.isShadowRemoved {
            DispatchQueue.main.async {
                if let layer = uiView.superview?.superview?.superview?.layer {
                    cornerRadius(layer.cornerRadius)
                }
                
                /// Removes Drop Shadow!
                if let shadowView = uiView.dropShadowView {
                    shadowView.layer.shadowColor = UIColor.clear.cgColor
                    context.coordinator.isShadowRemoved = true
                }
            }
        }
    }
    
    func sizeThatFits(_ proposal: ProposedViewSize, uiView: UIView, context: Context) -> CGSize? {
        /// Even this works!
//        if let layer = uiView.superview?.superview?.superview?.layer {
//            cornerRadius(layer.cornerRadius)
//        }
        
        if let height = proposal.height {
            self.height(height)
        }
        return nil
    }
    
    class Coordinator: NSObject {
        var isShadowRemoved: Bool = false
    }
}

fileprivate extension UIView {
    var dropShadowView: UIView? {
        if let superview, String(describing: type(of: superview)) == "UIDropShadowView" {
            return superview
        }
        
        return superview?.dropShadowView
    }
}
