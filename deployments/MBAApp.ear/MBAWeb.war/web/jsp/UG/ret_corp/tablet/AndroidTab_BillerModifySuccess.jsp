<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_BillerModifySuccess" layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Transfers_Panel_PopupMain" >

	<Panel id="message"  styleclass="Service_SubPanel_Popup" layout="vertical"   sepspacing="0">
		<!-- Panel for 1st label -->

		<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24" >
		<!--	<Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" >-->
				<Image id="successimage" imagesrc="success_icon.png" umeenabled="false" styleclass="TransfersSuccess_Image" />

				<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
					<mba:out name="MESSAGE_DESCRIPTION" object="cache" />
				</Label>
				<!--</Panel>-->
		 </Panel> 

		<!-- Forline -->

		<Panel id="LinePanel"  sepspacing="0" styleclass="TransfersLine_Panel">
			<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Transfers_BuleSeparator"   />
		</Panel>

		<!-- for last button -->

		<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
						<Button id="ButtonOk" type="button" value="Login" name="ButtonOk" bgimagesrc="primary_action_blue.png"
							anchor="AndroidTab_RegBillersList&amp;menuId=MODBIL&amp;BILLER_INDEX=0&amp;CLICKED=VIEWBILL" 
							  styleclass="Transfer_BlueButton_Ok">
							<mba:message key="ManageBiller.Button.OK"/>
						</Button>
				</Panel>

		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>

	</Panel>

</Viewcontainer>