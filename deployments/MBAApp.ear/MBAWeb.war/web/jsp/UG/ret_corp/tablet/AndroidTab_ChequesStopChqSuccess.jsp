<%@ include file="CommonInclude.jsp"%>
<Viewcontainer id="AndroidTab_ChequesStopChqSuccess"
	layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Transfers_Panel_PopupMain">


	<Panel id="message"  styleclass="Transfers_SubPanel_Popup"
			layout="vertical"   sepspacing="0" presentmodally="true">
<!-- Panel for 1st label -->
					
					 	<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24" >
					    		<!--<Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" > -->
						<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
							<mba:out name="MESSAGE_DESCRIPTION" object="cache"/>
						</Label>
					<!--</Panel>-->
				 
 </Panel> 
				




					<!-- Forline -->
						<Panel id="LinePanel"  sepspacing="0" styleclass="TransfersLine_Panel">
						<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Transfers_BuleSeparator"   />
						</Panel>
					<!-- for last button -->

					<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
						<Button id="OkCheque" type="button" value="Login" anchor="AndroidTab_ChequesStopChq&amp;RequestId=SCR&amp;menuId=CHQINQ&amp;CLICKED=STOPCHQ&amp;ACCOUNT_TYPE=OPR"
							 bgimagesrc="primary_action_blue.png"
							  styleclass="Transfer_BlueButton_Ok">
							<mba:message key="Cheques.StopCheque.Ok"/>
						</Button>
				</Panel>
       <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
		
		</Panel>

</Viewcontainer>
