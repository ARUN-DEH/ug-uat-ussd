<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_EditSingleTfSuccess" layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Transfers_Panel_PopupMain" >
	
	<Panel id="message"  styleclass="Service_SubPanel_Popup" layout="vertical"   sepspacing="0">

			<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24" >
			
			<!--<Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" >-->
				
				<Image id="successimage" imagesrc="success_icon.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
						
				<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
					<mba:out name="MESSAGE_DESCRIPTION" object="cache"/>
				</Label>
			<!--</Panel>-->
				 
 		</Panel> 
				

		<Panel id="LinePanel"  sepspacing="0" styleclass="TransfersLine_Panel">
			
			<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Transfers_BuleSeparator"   />
		</Panel>

		<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
			<Button id="ButtonOK" name="ButtonOK" type="button" value="ButtonOK" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_TransfersViewSingleDetail&amp;TabValue=TXNVIEW&amp;TXN_TYPE=<mba:out value="${TXN_TYPE}"/>&amp;CREDIT_ACCOUNT=0&amp;menuId=SLFT&amp;CLICKED=TXN&amp;DUMMY_TXN_TYPE=<mba:out value="${DUMMY_TXN_TYPE}"/>" styleclass="Transfer_BlueButton_Ok">
				<mba:message key="TransferSingle.Button.ok"/>
			</Button>
		</Panel>

	</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Viewcontainer>