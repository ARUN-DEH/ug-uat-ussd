<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BeneficiaryIMPSDeleteSuccess"
	layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Transfers_Panel_PopupMain" top="35%">


	<Panel id="message"  styleclass="Transfers_SubPanel_Popup"
			layout="vertical"   sepspacing="0">
<!-- Panel for 1st label -->
					
					 	 <Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain"   sepspacing="0" > 
					    	    <Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" >
						<Image id="successimage" imagesrc="success_icon.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
						
						
						<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
						<mba:out name="MESSAGE_DESCRIPTION" object="cache" />
						</Label>
						</Panel>
				 
 </Panel> 
				
					<!-- Forline -->
						<Panel id="LinePanel"  sepspacing="0" styleclass="TransfersLine_Panel">
						<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Transfers_BuleSeparator"   />
						</Panel>
					<!-- for last button -->

				<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
						<Button id="OKBtnDelImpsBenfSuccess" name="OKBtnDelImpsBenfSuccess" type="button" bgimagesrc="primary_action_blue.png" value="Login" 
							anchor="AndroidTab_BeneficiaryIMPSModify&amp;IMPS_BENF=0&amp;menuId=RMANCP" 
							  styleclass="Transfer_BlueButton_Ok">
							<mba:message key="IMPSManageBenf.Ok"/>
						</Button>
				</Panel>

		
		</Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Viewcontainer>
