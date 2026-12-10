import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic as Control
import Linphone
import ConstantsCpp
import SettingsCpp
import 'qrc:/qt/qml/Linphone/view/Control/Tool/Helper/utils.js' as Utils
import 'qrc:/qt/qml/Linphone/view/Style/buttonStyle.js' as ButtonStyle

LoginLayout {
	id: mainItem
	readonly property string sipDomain: "hamsvos.cc"
	readonly property string sipServerUri: "<sip:vpntls.cc;transport=tls>"
	property bool openDirectly: SettingsCpp.assistantGoDirectlyToThirdPartySipAccountLogin
	signal goBack()
	signal goToRegister()
	property bool showBackButton: false
	
	titleContent: [
		Item {
			Layout.fillWidth: true
			implicitHeight: Math.max(signInHeading.implicitHeight, registerActions.visible ? registerActions.implicitHeight : 0)
			RowLayout {
				id: signInHeading
				anchors.centerIn: parent
				visible: !SettingsCpp.assistantHideThirdPartyAccount
	            spacing: Utils.getSizeWithScreenRatio(21)
				Button {
					id: backButton
					visible: mainItem.showBackButton
	                Layout.preferredHeight: Utils.getSizeWithScreenRatio(24)
	                Layout.preferredWidth: Utils.getSizeWithScreenRatio(24)
					icon.source: AppIcons.leftArrow
					style: ButtonStyle.noBackground
					onClicked: {
						console.debug("[SIPLoginPage] User: return")
						mainItem.goBack()
					}
					//: Return
					Accessible.name: qsTr("return_accessible_name")
				}
				Rectangle {
					Layout.preferredWidth: Utils.getSizeWithScreenRatio(46)
					Layout.preferredHeight: Layout.preferredWidth
					radius: width / 5
					color: "#0A1626"

					Image {
						anchors.fill: parent
						anchors.margins: Utils.getSizeWithScreenRatio(3)
						fillMode: Image.PreserveAspectFit
						source: "qrc:/data/image/hams-splash-logo.svg"
					}
				}
				Text {
	                Accessible.role: Accessible.Heading
	                Accessible.name: text
	                //: Compte SIP tiers
	                text: qsTr("Sign in - HAMS")
					font {
	                    pixelSize: Typography.h1.pixelSize
	                    weight: Typography.h1.weight
					}
					scaleLettersFactor: 1.1
				}
			}
			RowLayout {
				id: registerActions
				anchors.right: parent.right
				anchors.verticalCenter: parent.verticalCenter
				visible: !SettingsCpp.assistantHideCreateAccount
	            anchors.rightMargin: Utils.getSizeWithScreenRatio(51)
	            spacing: Utils.getSizeWithScreenRatio(20)
				Text {
	                Layout.rightMargin: Utils.getSizeWithScreenRatio(15)
	                //: Pas encore de compte ?
	                text: qsTr("assistant_no_account_yet")
					font {
	                    pixelSize: Typography.p1.pixelSize
	                    weight: Typography.p1.weight
					}
				}
				BigButton {
					Layout.alignment: Qt.AlignRight
	                //: S'inscrire
	                text: qsTr("Register / SignUp")
					style: ButtonStyle.main
					onClicked: {
						console.debug("[SIPLoginPage] User: go to register page")
						mainItem.goToRegister()
					}
				}
			}
		}
	]
	
	Component {
		id: firstItem
		Flickable {
			width: Utils.getSizeWithScreenRatio(361)
			contentWidth: content.implicitWidth
			contentHeight: content.implicitHeight
			clip: true
			flickableDirection: Flickable.VerticalFlick

            Control.ScrollBar.vertical: scrollbar

			ColumnLayout {
                id: content
                // rightMargin is negative margin
                width: parent.width - scrollbar.width*2
                spacing: Utils.getSizeWithScreenRatio(85)
				ColumnLayout {
					spacing: 0
					ColumnLayout {
                        spacing: Utils.getSizeWithScreenRatio(28)
						Text {
							Layout.fillWidth: true
							Layout.preferredWidth: rootStackView.width
							wrapMode: Text.WordWrap
							color: DefaultStyle.main2_900
							font {
                                pixelSize: Typography.p1.pixelSize
                                weight: Typography.p1.weight
							}
                            text: qsTr("Certaines fonctionnalités telles que les conversations de groupe, les vidéo-conférences, etc… nécessitent un compte %1.\n\nCes fonctionnalités seront masquées si vous utilisez un compte SIP tiers.\n\nPour les activer dans un projet commercial, merci de nous contacter.").arg(applicationName)
						}
					}
					SmallButton {
						id: openLinkButton
						Layout.alignment: Qt.AlignCenter
                        Layout.topMargin: Utils.getSizeWithScreenRatio(18)
						text: "linphone.org/contact"
						style: ButtonStyle.secondary
						Accessible.role: Accessible.Link
						onClicked: {
							Qt.openUrlExternally(ConstantsCpp.ContactUrl)
						}
						KeyNavigation.up: backButton
						KeyNavigation.down: createAccountButton
					}
				}
				ColumnLayout {
                    spacing: Utils.getSizeWithScreenRatio(20)
					BigButton {
						id: createAccountButton
						style: ButtonStyle.secondary
						Layout.fillWidth: true
                        //: "Créer un compte linphone"
                        text: qsTr("assistant_third_party_sip_account_create_linphone_account")
						onClicked: {
							console.debug("[SIPLoginPage] User: click register")
							mainItem.goToRegister()
						}
						KeyNavigation.up: openLinkButton
						KeyNavigation.down: continueButton
					}
					BigButton {
						id: continueButton
						Layout.fillWidth: true
                        //: "Je comprends"
                        text: qsTr("assistant_third_party_sip_account_warning_ok")
						style: ButtonStyle.main
						onClicked: {
							rootStackView.replace(secondItem)
						}
						KeyNavigation.up: createAccountButton
					}
				}
				Item {
					Layout.fillHeight: true
				}
			}
		}
	}
	Component {
		id: secondItem
		Flickable {
            id: formFlickable
			width: Utils.getSizeWithScreenRatio(385)
			contentWidth: content.implicitWidth
			contentHeight: content.implicitHeight
			clip: true
			flickableDirection: Flickable.VerticalFlick

            Control.ScrollBar.vertical: scrollbar

			RowLayout {
				id: content
				width: formFlickable.width - scrollbar.width * 2
				x: (formFlickable.width - width) / 2
				height: implicitHeight
				y: Math.max(0, (formFlickable.height - height) / 2)
				spacing: Utils.getSizeWithScreenRatio(50)
				ColumnLayout {
					spacing: Utils.getSizeWithScreenRatio(2)
					Layout.preferredWidth: Utils.getSizeWithScreenRatio(360)
					Layout.fillHeight: true
					ColumnLayout {
						spacing: Utils.getSizeWithScreenRatio(22)
						ColumnLayout {
							spacing: Utils.getSizeWithScreenRatio(10)
							FormItemLayout {
								id: username
								//: "Nom d'utilisateur"
								label: qsTr("username")
								mandatory: true
								enableErrorText: true
								Layout.fillWidth: true
								contentItem: TextField {
									id: usernameEdit
									isError: username.errorTextVisible || (LoginPageCpp.badIds && errorText.isVisible)
									width: parent.width
									KeyNavigation.down: passwordEdit
									//: "%1 mandatory"
									Accessible.name: qsTr("mandatory_field_accessible_name").arg(qsTr("username"))
								}
							}
							FormItemLayout {
								id: password
								label: qsTr("password")
								mandatory: true
								enableErrorText: true
								Layout.fillWidth: true
								contentItem: TextField {
									id: passwordEdit
									isError: password.errorTextVisible || (LoginPageCpp.badIds && errorText.isVisible)
									hidden: true
									width: parent.width
									KeyNavigation.up: usernameEdit
									accessibleName: qsTr("mandatory_field_accessible_name").arg(qsTr("password"))
								}
							}
						}
					}

					TemporaryText {
						id: errorText
						Layout.fillWidth: true
						Connections {
							target: LoginPageCpp
							function onErrorMessageChanged(error) {
								errorText.setText(error)
							}
						}
					}

					BigButton {
						id: connectionButton
						Layout.topMargin: Utils.getSizeWithScreenRatio(15)
						style: ButtonStyle.main
						property Item tabTarget
						Accessible.name: qsTr("SIGN-IN")
						contentItem: StackLayout {
							id: connectionButtonContent
							currentIndex: 0
							Text {
								text: qsTr("SIGN-IN")
								horizontalAlignment: Text.AlignHCenter
								verticalAlignment: Text.AlignVCenter

								font {
									pixelSize: Typography.b1.pixelSize
									weight: Typography.b1.weight
								}
								color: DefaultStyle.grey_0
							}
							BusyIndicator {
								implicitWidth: parent.height
								implicitHeight: parent.height
								Layout.alignment: Qt.AlignCenter
								indicatorColor: DefaultStyle.grey_0
								indicatorWidth: Utils.getSizeWithScreenRatio(25)
							}
							Connections {
								target: LoginPageCpp
								function onRegistrationStateChanged() {
									if (LoginPageCpp.registrationState != LinphoneEnums.RegistrationState.Progress) {
										connectionButton.enabled = true
										connectionButtonContent.currentIndex = 0
									}
								}
								function onErrorMessageChanged(error) {
									if (error.length != 0) {
										connectionButton.enabled = true
										connectionButtonContent.currentIndex = 0
									}
								}
							}
						}

						function trigger() {
							username.errorMessage = ""
							password.errorMessage = ""
							errorText.clear()

							loginDelay.restart()
						}
						onPressed: trigger()
						KeyNavigation.tab: tabTarget
						Timer{
							id: loginDelay
							interval: 200
							onTriggered: {
								if (usernameEdit.text.length == 0 || passwordEdit.text.length == 0) {
									if (usernameEdit.text.length == 0)
										username.errorMessage = qsTr("assistant_account_login_missing_username")
									if (passwordEdit.text.length == 0)
										password.errorMessage = qsTr("assistant_account_login_missing_password")
									return
								}
								console.debug("[SIPLoginPage] User: Log in")
								LoginPageCpp.login(usernameEdit.text, passwordEdit.text, usernameEdit.text, mainItem.sipDomain,
									LinphoneEnums.TransportType.Tls, mainItem.sipServerUri, mainItem.sipServerUri, usernameEdit.text)
								connectionButton.enabled = false
								connectionButtonContent.currentIndex = 1
							}
						}
					}
					
					Item {
						Layout.fillHeight: true
					}
				}
			}
		}
	}

	Control.StackView {
		id: rootStackView
		initialItem: mainItem.openDirectly ? secondItem : firstItem
		anchors.horizontalCenter: parent.horizontalCenter
		anchors.top: parent.top
		anchors.topMargin: Utils.getSizeWithScreenRatio(165)
		anchors.bottom: parent.bottom
		anchors.bottomMargin: Utils.getSizeWithScreenRatio(112)
		width: Math.min(mainItem.width, Utils.getSizeWithScreenRatio(385))

		ScrollBar {
			id: scrollbar
			z: 1
			active: true
			interactive: true
			policy: Control.ScrollBar.AsNeeded
		}
	}
}
