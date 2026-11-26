//
//  EditableProfileView.swift
//  bwell-swift-ios
//
//  Created by Ivan Villanueva on 30/10/25.
//

import Foundation
import SwiftUI

struct EditableProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var shouldRotate: Bool = false

    // Personal Information
    @Binding var givenName: String
    @Binding var familyName: String
    @Binding var gender: Gender

    // Contact Information
    @Binding var email: String
    @Binding var workPhone: String
    @Binding var homePhone: String
    @Binding var mobilePhone: String

    // Address Information
    @Binding var addressLineOne: String
    @Binding var addressLineTwo: String
    @Binding var city: String
    @Binding var state: String
    @Binding var postalCode: String

    // Language
    @Binding var language: String

    // Birthdate
    @Binding var selectedBirthdate: Date

    var body: some View {
        List {
            Section("Personal") {
                EditProfileTextFieldView(fieldTitle: .Profile.firstName, text: $givenName)
                EditProfileTextFieldView(fieldTitle: .Profile.lastName, text: $familyName)
                genderPickerView
                birthDateView
                EditProfileTextFieldView(fieldTitle: .Profile.language, text: $language)
            }

            Section("Contact") {
                EditProfileTextFieldView(fieldTitle: .Profile.email, text: $email)
                    .keyboardType(.emailAddress)
                EditProfileTextFieldView(fieldTitle: .Profile.work, text: $workPhone)
                    .keyboardType(.phonePad)
                EditProfileTextFieldView(fieldTitle: .Profile.home, text: $homePhone)
                    .keyboardType(.phonePad)
                EditProfileTextFieldView(fieldTitle: .Profile.mobile, text: $mobilePhone)
                    .keyboardType(.phonePad)
            }

            Section("Address") {
                EditProfileTextFieldView(fieldTitle: .Profile.addressLineOne, text: $addressLineOne)
                EditProfileTextFieldView(fieldTitle: .Profile.addressLineTwo, text: $addressLineTwo)
                EditProfileTextFieldView(fieldTitle: .Profile.city, text: $city)
                EditProfileTextFieldView(fieldTitle: .Profile.provinceState, text: $state)
                EditProfileTextFieldView(fieldTitle: .Profile.postalCode, text: $postalCode)
            }
        }
        .scrollContentBackground(.hidden)
        .background(.canvas)
    }

    @ViewBuilder
    var birthDateView: some View {
        HStack(alignment: .center) {
            Text(.Profile.birthdate)
                .foregroundStyle(.muted)
                .font(.system(size: 13))

            Spacer()

            DatePicker("",
                       selection: $selectedBirthdate,
                       in: ...Date(),
                       displayedComponents: .date
            )
            .datePickerStyle(.compact)
            .tint(.action)
        }
    }

    @ViewBuilder
    var genderPickerView: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(.Profile.gender)
                .foregroundStyle(.muted)
                .font(.system(size: 13))

            HStack {
                Text("\(gender.displayName)")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.system(size: 17))
                    .foregroundStyle(.ink)

                Spacer()

                Menu {
                    GenderMenuButton(title: "Male",
                                     genderOption: .male,
                                     currentGender: gender) { gender = .male }

                    GenderMenuButton(title: "Female",
                                     genderOption: .female,
                                     currentGender: gender) { gender = .female }

                    GenderMenuButton(title: "Other",
                                     genderOption: .other,
                                     currentGender: gender) { gender = .other }
                } label: {
                    Image(systemName: "chevron.up.chevron.down")
                        .font(.system(size: 12))
                        .foregroundStyle(Color(.systemGray4))
                }
            }
        }
    }
}

private struct EditProfileTextFieldView: View {
    var fieldTitle: LocalizedStringResource
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(fieldTitle)
                .foregroundStyle(.muted)
                .font(.system(size: 13))

            HStack(alignment: .lastTextBaseline) {
                TextField("", text: $text)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.system(size: 17))
                    .foregroundStyle(.ink)

                Spacer()

                if !text.isEmpty {
                    Button {
                        text = ""
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .rotationEffect(.degrees(45))
                            .foregroundStyle(Color(.systemGray4))
                            .frame(width: 10)
                    }
                }
            }
        }
    }
}

private struct GenderMenuButton: View {
    @Binding private var isSelected: Bool

    let title: String
    let genderOption: Gender
    let currentGender: Gender
    let action: () -> Void

    init(title: String, genderOption: Gender, currentGender: Gender, action: @escaping () -> Void) {
        self.title = title
        self.genderOption = genderOption
        self.currentGender = currentGender
        self.action = action
        _isSelected = Binding(
            get: { currentGender == genderOption },
            set: { newValue in
                if newValue {
                    action()
                }
            }
        )
    }

    var body: some View {
        Toggle(isOn: $isSelected) {
            Text(title)
                .foregroundStyle(.ink)
        }
    }
}
