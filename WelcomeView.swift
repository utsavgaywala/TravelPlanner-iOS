import SwiftUI
import CoreData

struct WelcomeView: View {
    @Environment(\.managedObjectContext) private var context

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Spacer()

                Text("Travel Planner")
                    .font(.largeTitle)
                    .bold()

                NavigationLink("Get Started") {
                    HomeView(context: context)   // ✅ FIX
                }

                Spacer()
            }
        }
    }
}
