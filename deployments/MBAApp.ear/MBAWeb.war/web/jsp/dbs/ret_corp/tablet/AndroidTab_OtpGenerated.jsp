<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_OtpGenerated"
	layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true"
	styleclass="Transfers_Panel_PopupMain">

	<Panel id="message" styleclass="Transfers_SubPanel_Popup"
		layout="vertical" sepspacing="0" presentmodally="true">

		<Panel id="PanelMain" styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24">
			
				<Label id="successMsg"
					styleclass="TransfersSuccess_Label">
					OTP has been sent to your mobile number registered with bank
				</Label>
			

		</Panel>

		<Button id="OkSingle" type="button" value="Login"
			bgimagesrc="primary_action_blue.png"
			styleclass="BlueButton_Ok_single">
				<mba:message key="General.Button.Ok" /> 
			<Events>
				<Event type="click"
					action="onbackkeypressed" />
			</Events>

		</Button>

	</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
</Viewcontainer>
