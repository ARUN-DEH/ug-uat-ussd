<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ChangeMPINSuccess" layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Transfers_Panel_PopupMain" top="35%">

	<Panel id="message"  styleclass="Transfers_SubPanel_Popup" layout="vertical"   sepspacing="0">
					
		<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24" >
			
			<!--<Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" >-->
				
				<Image id="successimage" imagesrc="success_icon.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
						
				<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
				<mba:out name="CHANGE_MPIN_MESSAGE" object="cache"/>
				</Label>
			<!--</Panel>-->
		</Panel> 			

		<Panel id="LinePanel"  sepspacing="0" styleclass="TransfersLine_Panel">
			<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Transfers_BuleSeparator"   />
		</Panel>

		<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
			<Button id="OK" type="button" name="OK" anchor="AndroidTab_Dashboard" value="Login" styleclass="Transfer_BlueButton_Ok" bgimagesrc="primary_action_blue.png">
			<mba:message key="ChangeMpin.Success.BtnOk"/>	
			</Button>
		</Panel>
		
		</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>


</Viewcontainer>