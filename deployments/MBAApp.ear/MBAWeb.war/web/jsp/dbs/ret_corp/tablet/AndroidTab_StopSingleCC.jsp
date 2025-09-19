<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_StopSingleCC" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">

 <!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<Image imagesrc="fb_icon_question.png" umeenabled="false"
							styleclass="Transfers_Button_Help" />
					</Panel>


					<Panel id="remarks"  styleclass="Transfers_Panel_Components">
						<Label id="label2"   
							 styleclass="Login_label_grey" >
							<mba:message key="TransferSingle.RemarksLabel"/>							
						</Label>
							<Input id="Remarks" name="Remarks" type="text"  styleclass="Login_TXTBox_Large"/>      	
       			 	</Panel>
				
					<Panel id="TxnPwd" styleclass="Transfers_Panel_Components">
						<Label id="label2"   
							 styleclass="Login_label_grey" >
							<mba:message key="TransferSingle.TransactionPassword"/>							
						</Label>
							<Input id="TxnPswd" name="TxnPswd" type="password"  styleclass="Login_TXTBox_Large"/>      	
       			    </Panel>
       			 
       			    <Panel id="ButtonPanel"  styleclass="ContactUSButton_Panel" sepspacing="0" >
						<Button id="ConfirmRq" name="ConfirmRq" type="submit" value="Login"
							styleclass="ContactUSButton" bgimagesrc="primary_action_blue.png">
							<mba:message key="TransferSingle.Button.Submit"/>
					</Button>
				</Panel>
				
			<Input type="text" id="USER_TYPE" name="USER_TYPE" value="1" hidden="1" />
			<Input type="text" id="MBLocale" name="MBLocale" value="en" hidden="1" />
			<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_StopSingleTf" hidden="1" />
       			 
       
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	
	</Panel>

</Viewcontainer>