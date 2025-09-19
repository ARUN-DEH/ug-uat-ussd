<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_StopCC_Success" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" >

 <!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					
					<Panel id="message"  styleclass="Transfers_SubPanel_Popup" layout="vertical"   sepspacing="0">
					 		<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24" >
					    		<!--<Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" > -->
						<Image id="successimage" imagesrc="success_icon.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
						
						
						<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
							<mba:out name="SUCCESS_MESSAGE" object="cache"/>
						</Label>
					<!--</Panel>-->
						
					<!-- Forline -->
					<Panel id="LinePanel"  sepspacing="0" styleclass="TransfersLine_Panel">
						<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Transfers_BuleSeparator"   />
					</Panel>
					<!-- for last button -->

					<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
						<Button id="ButtonOK" name="ButtonOK" type="button" value="ButtonOK" anchor="AndroidTab_TransfersViewCC&amp;TabValue=TXNVIEW&amp;TXN_TYPE=<mba:out value="${TXN_TYPE}"/>&amp;CREDIT_ACCOUNT=0&amp;menuId=SLFT&amp;CLICKED=TXN&amp;DUMMY_TXN_TYPE=<mba:out value="${DUMMY_TXN_TYPE}"/>"  styleclass="Transfer_BlueButton_Ok">
							<mba:message key="TransferSingle.Button.ok"/>
						</Button>
				</Panel>
			
				<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	</Panel>
</Viewcontainer>
