import SwiftUI

struct ProfileView: View {
    var body: some View {
        VStack(spacing: 20) {

            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundColor(.gray)

            Text("Utsav Gaywala")
                .font(.title2)
                .bold()

            Label("utsav@email.com", systemImage: "envelope")
                .foregroundColor(.secondary)

            Spacer()
        }
        .padding()
        .navigationTitle("Profile")
    }
}
