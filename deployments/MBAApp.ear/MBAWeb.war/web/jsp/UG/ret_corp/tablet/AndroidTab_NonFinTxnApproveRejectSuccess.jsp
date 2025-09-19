<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_NonFinTxnApproveRejectSuccess"
	layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Transfers_Panel_PopupMain" top="35%">


	<Panel id="message"  styleclass="Transfers_SubPanel_Popup"
			layout="vertical"   sepspacing="0">
<!-- Panel for 1st label -->
					
					 	<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24" >
					    	<!--    <Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" > -->
						<Image id="successimage" imagesrc="success_icon.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
						
						
						<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
					<mba:out name="SUCCESS_MESSAGE" object="cache"/>
						</Label>
						<!-- </Panel>-->
				 
 </Panel> 

					<!-- Forline -->
						<Panel id="LinePanel"  sepspacing="0" styleclass="TransfersLine_Panel">
						<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Transfers_BuleSeparator"   />
						</Panel>
					<!-- for last button -->

					<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
					<mba:if test="${CLICKED eq 'BILLAPP'}">
						<Button id="OkButton" type="button" value="OkButton" 
							anchor="AndroidTab_BillerApproval&amp;CLICKED=BILLAPP&amp;menuId=CAPPQ" 
							  styleclass="Transfer_BlueButton_Ok" bgimagesrc="primary_action_blue.png">
							<mba:message key="Approvals.Btn.NonTxn.Ok"/>
						</Button>
						</mba:if>
						<mba:if test="${CLICKED eq 'BENFAPP'}">
						<Button id="OkButton" type="button" value="OkButton" 
							anchor="AndroidTab_CptyApproval&amp;CLICKED=BENFAPP&amp;menuId=CAPPQ" 
							  styleclass="Transfer_BlueButton_Ok" bgimagesrc="primary_action_blue.png">
							<mba:message key="Approvals.Btn.NonTxn.Ok"/>
						</Button>
						</mba:if>
				</Panel>

		
		</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>
