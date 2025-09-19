<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="Common_Error"
	layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true"
	styleclass="Transfers_Panel_PopupMain">

	<Panel id="message" styleclass="Transfers_SubPanel_Popup"
		layout="vertical" sepspacing="0" presentmodally="true">

		<Panel id="PanelMain" styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24">
			<!--<Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" >-->

	        <!--   <Label id="successimage"  styleclass="TransfersSuccess_Image"  />  -->
				<Label id="successMsg"
					styleclass="TransfersSuccess_Label">
					<mba:out name="ERROR_MESSAGE" object="cache" />
				</Label>
			<!-- </Panel> -->

		</Panel>

		<Button id="OkSingle" name="OkSingle" type="button" value="Login"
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
