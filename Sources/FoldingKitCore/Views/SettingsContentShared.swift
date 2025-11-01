import SwiftUI

struct SettingsContentShared: View {
    @ObservedObject var viewModel: SettingsViewModel
    @State private var showingAddPrivateData = false

    init(viewModel: SettingsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("This starter kit demonstrates four storage patterns:")
                        .font(.callout)
                        .foregroundColor(.secondary)
                    Text("• Local preferences (UserDefaults)")
                        .font(.callout)
                        .foregroundColor(.secondary)
                    Text("• Synced settings (iCloud Key-Value Store)")
                        .font(.callout)
                        .foregroundColor(.secondary)
                    Text("• Secure secrets (Keychain with iCloud sync)")
                        .font(.callout)
                        .foregroundColor(.secondary)
                    Text("• Modern data persistence (SwiftData)")
                        .font(.callout)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color.accentColor.opacity(0.1))
                .cornerRadius(12)

                Divider()

                VStack(alignment: .leading, spacing: 16) {
                    Text("Appearance")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Saving locally")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Picker("Dark Mode", selection: $viewModel.darkModePreference) {
                        ForEach(DarkModePreference.allCases, id: \.self) { preference in
                            Text(preference.displayName).tag(preference)
                        }
                    }
                    .pickerStyle(.segmented)
                    .labelsHidden()

                    Text("Stored in UserDefaults (this device only)")
                        .font(.callout)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                #if os(macOS)
                    .background(Color(nsColor: .controlBackgroundColor))
                #else
                    .background(Color(.systemGray6))
                #endif
                    .cornerRadius(12)

                Divider()

                VStack(alignment: .leading, spacing: 16) {
                    Text("Sample Feature")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Saving via iCloud Key-Value Store")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Toggle("Enable Sample Feature", isOn: Binding(
                        get: { viewModel.sampleFeatureEnabled },
                        set: { viewModel.setSampleFeatureEnabled($0) }
                    ))
                    .font(.body)

                    Text("This toggle syncs across all your devices using iCloud Key-Value Store.")
                        .font(.callout)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                #if os(macOS)
                    .background(Color(nsColor: .controlBackgroundColor))
                #else
                    .background(Color(.systemGray6))
                #endif
                    .cornerRadius(12)

                Divider()

                VStack(alignment: .leading, spacing: 16) {
                    Text("Private Data")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Saving via Keychain")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    PrivateDataRow(
                        hasData: viewModel.hasPrivateData,
                        dataInfo: viewModel.privateDataInfo,
                        onAdd: { showingAddPrivateData = true },
                        onDelete: { viewModel.deletePrivateData() }
                    )

                    Text("Stored securely in Keychain and syncs via iCloud Keychain.")
                        .font(.callout)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                #if os(macOS)
                    .background(Color(nsColor: .controlBackgroundColor))
                #else
                    .background(Color(.systemGray6))
                #endif
                    .cornerRadius(12)

                Divider()

                VStack(alignment: .leading, spacing: 16) {
                    Text("About")
                        .font(.title2)
                        .fontWeight(.bold)

                    HStack {
                        Text("Version")
                            .font(.body)
                        Spacer()
                        Text(AppVersion.version)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Link("Privacy Policy", destination: URL(string: "https://folding-sky.com/privacy")!)
                            .font(.body)
                        Link("Terms of Service", destination: URL(string: "https://folding-sky.com/terms")!)
                            .font(.body)
                        Link("Learn more", destination: URL(string: "https://folding-sky.com/")!)
                            .font(.body)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                #if os(macOS)
                    .background(Color(nsColor: .controlBackgroundColor))
                #else
                    .background(Color(.systemGray6))
                #endif
                    .cornerRadius(12)

                Divider()

                VStack(alignment: .leading, spacing: 16) {
                    Text("Feedback / Support")
                        .font(.title2)
                        .fontWeight(.bold)

                    VStack(alignment: .leading, spacing: 8) {
                        Link("Report an Issue", destination: URL(string: "https://folding-sky.com/support")!)
                            .font(.body)
                        Link("Email Support", destination: URL(string: "mailto:caldron.mounts-4s@icloud.com")!)
                            .font(.body)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                #if os(macOS)
                    .background(Color(nsColor: .controlBackgroundColor))
                #else
                    .background(Color(.systemGray6))
                #endif
                    .cornerRadius(12)
            }
            .frame(maxWidth: 800)
            .frame(maxWidth: .infinity)
            .padding(20)
        }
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
            VStack(alignment: .leading, spacing: 4) {
                Text("Secure Data Example")
                    .font(.body)

                if hasData, let info = dataInfo {
                    Text(info)
                        .font(.callout)
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            if hasData {
                Button(action: onDelete) {
                    Image(systemName: "trash")
                        .font(.system(size: 18))
                        .foregroundColor(.red)
                        .symbolEffect(.wiggle, options: .nonRepeating)
                }
                .buttonStyle(.borderless)
                .accessibilityIdentifier("delete_private_data")
            } else {
                Button(action: onAdd) {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 20))
                        .symbolEffect(.bounce, options: .nonRepeating)
                }
                .buttonStyle(.borderless)
                .accessibilityIdentifier("add_private_data")
            }
        }
    }
}

struct AddPrivateDataView: View {
    @ObservedObject var viewModel: SettingsViewModel
    @Environment(\.presentationMode) var presentationMode

    @State private var privateData = ""
    @State private var isSecure = true

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                Image(systemName: "key.fill")
                    .font(.title2)
                    .foregroundColor(.accentColor)
                Text("Add Private Data")
                    .font(.headline)
                Spacer()
                Button("Cancel") {
                    presentationMode.wrappedValue.dismiss()
                }
                .keyboardShortcut(.cancelAction)
                Button("Save") {
                    viewModel.savePrivateData(privateData)
                    presentationMode.wrappedValue.dismiss()
                }
                .keyboardShortcut(.defaultAction)
                .disabled(privateData.isEmpty)
                .buttonStyle(.borderedProminent)
            }
            .padding()
            #if os(macOS)
                .background(Color(nsColor: .controlBackgroundColor))
            #else
                .background(Color(.systemGray6))
            #endif

            Divider()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Secret Text")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        HStack {
                            if isSecure {
                                SecureField("Enter secret text", text: $privateData)
                                    .textFieldStyle(.roundedBorder)
                            } else {
                                TextField("Enter secret text", text: $privateData)
                                    .textFieldStyle(.roundedBorder)
                            }

                            Button(action: { isSecure.toggle() }) {
                                Image(systemName: isSecure ? "eye" : "eye.slash")
                                    .foregroundColor(.secondary)
                            }
                            .buttonStyle(.plain)
                        }
                        Text("Stored securely in Keychain and syncs via iCloud Keychain")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    Spacer()
                }
                .padding(24)
            }
        }
        .frame(minWidth: 500, minHeight: 250)
    }
}

#Preview("Settings - Default") {
    SettingsContentShared(viewModel: SettingsViewModel())
}

#Preview("Settings - Dark Mode") {
    SettingsContentShared(viewModel: {
        let vm = SettingsViewModel()
        vm.darkModePreference = .dark
        return vm
    }())
}

#Preview("Settings - Feature Enabled") {
    SettingsContentShared(viewModel: {
        let vm = SettingsViewModel()
        vm.setSampleFeatureEnabled(true)
        return vm
    }())
}

#Preview("Add Private Data") {
    AddPrivateDataView(viewModel: SettingsViewModel())
}
