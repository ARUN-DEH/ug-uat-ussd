<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ChequesChqBkReqSuccess" layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Transfers_Panel_PopupMain" >


	<Panel id="message"  styleclass="Transfers_SubPanel_Popup"
			layout="vertical"   sepspacing="0" presentmodally="true">
<!-- Panel for 1st label -->
					
					<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24" >
					    	  <!--  <Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" >-->
						<Image id="successimage" imagesrc="success_icon.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
						
						
						<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
							<mba:out name="SUCCESS_MESSAGE_CHK" object="cache"/>
						</Label>
							<!--</Panel>	-->			 
 					</Panel> 		

					<!-- Forline -->
						<Panel id="LinePanel"  sepspacing="0" styleclass="TransfersLine_Panel">
						<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Transfers_BuleSeparator"   />
						</Panel>
					<!-- for last button -->

					<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
						<Button id="OkRequest" name="OkRequest" type="button" value="OkRequest" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_ChequesChqBkReqURLRq&amp;TYPE=OPR&amp;menuId=CHQINQ&amp;CLICKED=CHQBKREQ" styleclass="Transfer_BlueButton_Ok">
						<mba:message key="ServiceReq.ServiceStatReq.BtnOk"/>
						</Button>
				</Panel>		
		</Panel>
			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   			<mba:mbparam/> 
   			
</Viewcontainer>
