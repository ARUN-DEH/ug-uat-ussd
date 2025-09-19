<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_InquireRegistrationStatusOTP" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

    
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" >

				
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>
					<Panel id="from" styleclass="Transfers_Panel_Components">
<Label  styleclass="Label_Middle" halign="center">				
							<mba:message key="SelfEnroll.authmsg"/>
						</Label>

</Panel>
					
		
					
					
					
				
				
					<Panel id="amount"  layout="horizontal" styleclass="SelfEnrollPanel_third"  sepspacing="0" >
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.SMSOTP"/>
						</Label>
		<Input id="SMSOTP" name="SMSOTP" type="password" styleclass="SelfEnr_TXTBox_Small" marginleft="33.5%"/>
		<Button id="SelfEnroll_GenerateOTP" name="SelfEnroll_GenerateOTP" type="submit" value="SelfEnroll_GenerateOTP"  styleclass="Login_BlueButton_Small" bgimagesrc="primary_action_blue.png" anchor="#OTP_dialog">
		<mba:message key="Selfenroll.GenerateOTP"/>
		</Button>

					</Panel>
					

	<Panel id="buttons" styleclass="SelfEnrollPanel_third"
						sepspacing="0" layout="horizontal" >
					<mba:choose>
						<mba:when test="${BUILDTYPE eq 'PWD'}">
          					<Button id="Cancel" name="Cancel" type="button"  anchor="AndroidTab_LoginRqPassword"  bgimagesrc="secondary_action_grey.png"
								styleclass="Button_rightGrey_TransferMain">
								<mba:message key="Selfenroll.Cancel.Button"/>
							</Button>
							<Button id="ContinueButton" name="ContinueButton" type="submit" value="ContinueButton" bgimagesrc="primary_action_blue.png"
							styleclass="Button_rightGrey_TransferMainRight">
								<mba:message key="Selfenroll.Continue.Button"/>
							</Button>
						</mba:when>
						<mba:otherwise>
							<Button id="Cancel" name="Cancel" type="button"  anchor="AndroidTab_LoginRq" bgimagesrc="secondary_action_grey.png"
								styleclass="Button_rightGrey_TransferMain">
								<mba:message key="Selfenroll.Cancel.Button"/>
							</Button>
							<Button id="Submit_SMSOTP" name="Submit_SMSOTP" type="submit" value="Submit_SMSOTP" bgimagesrc="primary_action_blue.png"
							styleclass="Button_rightGrey_TransferMainRight">
								<mba:message key="Selfenroll.Continue.Button"/>
						</Button>
						</mba:otherwise>
					</mba:choose>		
						
					</Panel>
						<Input type="text" name="CLICKED" id="CLICKED" value="LOGIN" hidden="1" /> 
    	<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_InquireRegistrationStatusOTP" hidden="1" />
					<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
    	<mba:mbparam/>	
    		
				</Panel>




</Viewcontainer>