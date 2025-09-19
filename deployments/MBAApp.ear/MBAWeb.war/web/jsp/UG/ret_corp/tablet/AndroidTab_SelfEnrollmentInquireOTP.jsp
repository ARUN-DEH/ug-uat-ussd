<%@ include file="CommonInclude.jsp"%>
<Viewcontainer id="AndroidTab_SelfEnrollmentInquireOTP" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

  

			
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>



<Panel id="from" styleclass="Transfers_Panel_Components">
<Label   halign="center" styleclass="Label_Middle">				
							<mba:message key="SelfEnroll.authmsg"/>
						</Label>

</Panel>

<Panel id="from" halign="center" layout="vertical" valign="middle" border="1" bordercolor="#000000" height="50%" width="50%">



			
<Panel id="from" styleclass="Login_Panel2">

						<Label styleclass="SelfEnr_label_Question"><mba:message key="Selfenroll.msg.OTP"/>Â?</Label>

						
					</Panel>
					
				<Panel id="Mode_panel" layout="horizontal" styleclass="Login_Panel4" sepspacing="0">
				<Label id="Mode_lBL" styleclass="Login_label_grey" ><mba:message key="Selfenroll.SMSOTP"/>
				</Label>
				<Input id="OTP" name="OTP" type="password" styleclass="SelfEnr_TXTBox_Small"/>
				<Button id="BtnGenerateOTP" type="submit" name="BtnGenerateOTP" value="BtnGenerateOTP"  styleclass="Login_BlueButton_Small" bgimagesrc="primary_action_blue.png" >
				<mba:message key="Selfenroll.GenerateOTP"/>
				</Button>
				</Panel>
					
					
						<Panel id="buttons"  layout="horizontal" styleclass="Transfers_Panel_Components"    sepspacing="24"   >
						<Button id="CancelRq" name="CancelRq" type="submit"  value="CancelRq" bgimagesrc="secondary_action_grey.png"
							anchor="AndroidTab_SelectRegistrationMode" 
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="Selfenroll.Cancel.Button"/>
						</Button>
						<Button id="BtnContinue" name="BtnContinue" type="submit" value="BtnContinue" 
							bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="Selfenroll.Continue.Button"/>
						</Button>
					
				</Panel> 
				</Panel>
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_SelfEnrollmentInquireOTP" hidden="1" />

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

			</Panel>


		
</Viewcontainer>