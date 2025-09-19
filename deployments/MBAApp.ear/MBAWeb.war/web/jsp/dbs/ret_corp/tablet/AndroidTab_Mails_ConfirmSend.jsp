<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_Mails_ConfirmSend" layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true"
	styleclass="Transfers_Panel_PopupMain">

	<Panel id="message" styleclass="Transfers_SubPanel_Popup"
		layout="vertical" sepspacing="0" presentmodally="true">

		
				           	 
		
			<Panel id="PanelMain" styleclass="Transfers_Label_PanelMain" layout="horizontal"
				sepspacing="24">
					
				<Label id="successimage"  styleclass="TransfersSuccess_Image"  /> 
					<Label id="successMsg"
						styleclass="TransfersSuccess_Label">						
						<mba:message key="Mails.Subject.Error" />
					</Label>
				
	
			</Panel>
          <Panel id="PanelMain2"  layout="horizontal" sepspacing="24" top="25">
               
		           

		       <Button id="nosingle" name="nosingle" type="button" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMain">
				       	<mba:message key="Button.No" /> 
			            <Events>
				           <Event type="click" action="onbackkeypressed" />
			           </Events>

		         </Button> 
		         <Button id="SEND_MAIL" name="SEND_MAIL" value="SEND_MAIL" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRightsec"  type="submit" >
							<mba:message key="Button.Yes"/>
					</Button>
	
        </Panel> 
        
	</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
</Viewcontainer>
