import QtQuick
import QtQuick as Quick
import QtQuick.Layouts
import QtQuick.Controls.Basic as Control

import Linphone
import UtilsCpp
import SettingsCpp
import 'qrc:/qt/qml/Linphone/view/Control/Tool/Helper/utils.js' as Utils
import 'qrc:/qt/qml/Linphone/view/Style/buttonStyle.js' as ButtonStyle

LoginLayout {
	id: mainItem
	property bool showBackButton: false
	signal goBack()
	signal useSIPButtonClicked()
	signal goToRegister()
	Control.StackView.onActivated: Qt.callLater(function() {
		loginTitle.forceActiveFocus(FocusNavigator.doesLastFocusWasKeyboard() ? Qt.TabFocusReason : Qt.OtherFocusReason)
	})

	titleContent: [
		BigButton {
			enabled: mainItem.showBackButton
			visible: mainItem.showBackButton
            Layout.leftMargin: Utils.getSizeWithScreenRatio(79)
			icon.source: AppIcons.leftArrow
			style: ButtonStyle.noBackground
			onClicked: {
				console.debug("[LoginLayout] User: return")
				mainItem.goBack()
			}
			//: Return
			Accessible.name: qsTr("return_accessible_name")
		}
	]
	Quick.Flickable {
			id: signInViewport
			anchors.fill: parent
			anchors.topMargin: Utils.getSizeWithScreenRatio(92)
			anchors.bottomMargin: Utils.getSizeWithScreenRatio(120)
			contentWidth: width
			contentHeight: Math.max(height, signInColumn.implicitHeight)
			flickableDirection: Flickable.VerticalFlick
			clip: true
			ColumnLayout {
				id: signInColumn
				x: (signInViewport.width - width) / 2
				y: Math.max(0, (signInViewport.height - height) / 2)
				spacing: 0
				width: implicitWidth
				height: implicitHeight
				RowLayout {
		            spacing: Utils.getSizeWithScreenRatio(15)
		            Layout.alignment: Qt.AlignHCenter
					EffectImage {
						fillMode: Image.PreserveAspectFit
						imageSource: AppIcons.profile
						colorizationColor: DefaultStyle.main2_600
		                Layout.preferredHeight: Utils.getSizeWithScreenRatio(34)
		                Layout.preferredWidth: Utils.getSizeWithScreenRatio(34)
					}
					Text {
		                id: loginTitle
		                Keys.onPressed: event => {
		                    var target = event.key === Qt.Key_Tab ? loginForm.firstField
		                               : event.key === Qt.Key_Backtab ? loginForm.firstField.nextItemInFocusChain(false) : null
		                    if (target) {
		                        target.forceActiveFocus(event.key === Qt.Key_Tab ? Qt.TabFocusReason : Qt.BacktabFocusReason)
		                        event.accepted = true
		                    }
		                }
		                Accessible.role: Accessible.Heading
		                Accessible.name: text
		                Accessible.focusable: true
		                text: qsTr("Sign in - HAMS")
						font {
		                    pixelSize: Typography.h1.pixelSize
		                    weight: Typography.h1.weight
						}
					}
				}
				LoginForm {
					id: loginForm
					Layout.alignment: Qt.AlignHCenter
					Layout.topMargin: Utils.getSizeWithScreenRatio(24)
				}
				BigButton {
					Layout.alignment: Qt.AlignHCenter
					Layout.preferredWidth: loginForm.implicitWidth
                    Layout.preferredHeight: Utils.getSizeWithScreenRatio(47)
                    Layout.topMargin: Utils.getSizeWithScreenRatio(39)
					visible: !SettingsCpp.assistantHideThirdPartyAccount
                    //: "Compte SIP tiers"
                    text: qsTr("assistant_login_third_party_sip_account_title")
					style: ButtonStyle.secondary
					onClicked: {mainItem.useSIPButtonClicked()}
				}
				RowLayout {
					visible: !SettingsCpp.assistantHideCreateAccount
		            spacing: Utils.getSizeWithScreenRatio(20)
					Layout.alignment: Qt.AlignHCenter
					Layout.topMargin: Utils.getSizeWithScreenRatio(24)

					Text {
		                Layout.rightMargin: Utils.getSizeWithScreenRatio(15)
		                //: "Pas encore de compte ?"
		                text: qsTr("assistant_no_account_yet")
		                font.pixelSize: Typography.p1.pixelSize
		                font.weight: Typography.p1.weight
					}
					BigButton {
						Layout.alignment: Qt.AlignRight
						style: ButtonStyle.main
		                //: "S'inscrire"
		                text: qsTr("assistant_account_register")
						onClicked: {
							console.debug("[LoginPage] User: go to register")
							mainItem.goToRegister()
						}
					}
				}
			}
	}
}

