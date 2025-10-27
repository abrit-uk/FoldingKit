import SwiftUI

struct SettingsContentShared: View {
    @ObservedObject var viewModel: SettingsViewModel
    @State private var showingAddPrivateData = false

    init(viewModel: SettingsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        List {
            Section {
                Text("This starter kit demonstrates three storage patterns:")
                    .font(.caption).foregroundColor(.secondary)
                Text("• Local preferences (UserDefaults)")
                    .font(.caption).foregroundColor(.secondary)
                Text("• Synced settings (iCloud Key-Value Store)")
                    .font(.caption).foregroundColor(.secondary)
                Text("• Secure secrets (Keychain with iCloud sync)")
                    .font(.caption).foregroundColor(.secondary)
            }

            Section {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Appearance")
                        .font(.title3)
                        .fontWeight(.semibold)

                    Text("Saving locally")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    HStack {
                        Text("Dark Mode")
                        Spacer()
                        Picker("Dark Mode", selection: $viewModel.darkModePreference) {
                            ForEach(DarkModePreference.allCases, id: \.self) { preference in
                                Text(preference.displayName).tag(preference)
                            }
                        }
                        .pickerStyle(.segmented)
                        .frame(width: 200)
                    }

                    Text("Stored in UserDefaults (this device only)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding(.vertical, 4)
            }

            Section {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Sample Feature")
                        .font(.title3)
                        .fontWeight(.semibold)

                    Text("Saving via iCloud Key-Value Store")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Toggle("Enable Sample Feature", isOn: Binding(
                        get: { viewModel.sampleFeatureEnabled },
                        set: { viewModel.setSampleFeatureEnabled($0) }
                    ))

                    Text("This toggle syncs across all your devices using iCloud Key-Value Store.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding(.vertical, 4)
            }

            Section {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Private Data")
                        .font(.title3)
                        .fontWeight(.semibold)

                    Text("Saving via Keychain")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    PrivateDataRow(
                        hasData: viewModel.hasPrivateData,
                        dataInfo: viewModel.privateDataInfo,
                        onAdd: { showingAddPrivateData = true },
                        onDelete: { viewModel.deletePrivateData() }
                    )

                    Text("Stored securely in Keychain and syncs via iCloud Keychain.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding(.vertical, 4)
            }

            Section("About") {
                HStack {
                    Text("Version")
                    Spacer()
                    Text(AppVersion.version).foregroundColor(.secondary)
                }

                Link("Privacy Policy", destination: URL(string: "https://folding-sky.com/privacy")!)
                    .foregroundColor(.blue)
                Link("Terms of Service", destination: URL(string: "https://folding-sky.com/terms")!)
                    .foregroundColor(.blue)
                Link("Learn more", destination: URL(string: "https://folding-sky.com/")!).foregroundColor(.blue)
            }

            Section("Feedback / Support") {
                FeedbackSectionView(alignment: .leading)
                    .padding(.vertical, 4)
            }
        }
        .dismissKeyboardOnScroll()
        .scrollContentBackground(.hidden)
        .preferredColorScheme(viewModel.darkModePreference.colorScheme)
        .onReceive(NotificationCenter.default.publisher(for: .settingsDidChangeExternally)) { _ in
            viewModel.objectWillChange.send()
        }
        .onChange(of: viewModel.darkModePreference) {
            viewModel.setDarkModePreference(viewModel.darkModePreference)
        }
        .sheet(isPresented: $showingAddPrivateData) {
            AddPrivateDataView(viewModel: viewModel)
        }
    }
}

struct PrivateDataRow: View {
    let hasData: Bool
    let dataInfo: String?
    let onAdd: () -> Void
    let onDelete: () -> Void

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("Secure Data Example").font(.headline)

                if hasData, let info = dataInfo {
                    Text(info).font(.caption).foregroundColor(.secondary)
                }
            }

            Spacer()

            if hasData {
                Button(action: onDelete) {
                    Image(systemName: "trash")
                        .font(.system(size: 16))
                        .foregroundColor(.red)
                        .symbolEffect(.wiggle, options: .nonRepeating)
                }
                .buttonStyle(.borderless)
                .accessibilityIdentifier("delete_private_data")
            } else {
                Button(action: onAdd) {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 16))
                        .symbolEffect(.bounce, options: .nonRepeating)
                }
                .buttonStyle(.borderless)
                .accessibilityIdentifier("add_private_data")
            }
        }
        .padding(.vertical, 4)
    }
}

struct AddPrivateDataView: View {
    @ObservedObject var viewModel: SettingsViewModel
    @Environment(\.presentationMode) var presentationMode

    @State private var privateData = ""
    @State private var isSecure = true

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Sample Private Data")
                            .font(.headline)

                        HStack {
                            if isSecure {
                                SecureField("Enter secret text", text: $privateData)
                                    .textContentType(.password)
                            } else {
                                TextField("Enter secret text", text: $privateData)
                                    .textContentType(.password)
                            }

                            Button(action: { isSecure.toggle() }) {
                                Image(systemName: isSecure ? "eye" : "eye.slash")
                                    .foregroundColor(.secondary)
                            }
                        }

                        Text("This will be stored securely in the Keychain and sync via iCloud Keychain")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("Add Private Data")
            #if os(iOS)
                .navigationBarTitleDisplayMode(.inline)
            #endif
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Save") {
                            viewModel.savePrivateData(privateData)
                            presentationMode.wrappedValue.dismiss()
                        }
                        .disabled(privateData.isEmpty)
                    }

                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            presentationMode.wrappedValue.dismiss()
                        }
                    }
                }
        }
    }
}
