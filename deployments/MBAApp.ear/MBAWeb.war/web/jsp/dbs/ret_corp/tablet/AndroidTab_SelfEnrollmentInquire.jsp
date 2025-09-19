<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_SelfEnrollmentInquire" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

       
     
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>



<Panel id="from" styleclass="Transfers_Panel_Components">
<Label  styleclass="Label_Middle" halign="center">				
							<mba:message key="SelfEnroll.authmsg"/>
						</Label>

</Panel>
			

			
					<Panel id="remarks" styleclass="SelfEnrollPanel_third" halign="center">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.reqID"/>
						</Label>
						<Input id="RequestId" name="RequestId" type="text" size="25" styleclass="BP_Text_right_Transfer" />
					</Panel>


<Panel id="remarks" styleclass="SelfEnrollPanel_third" halign="center">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.CIF"/>
						</Label>
						<Input id="CustId" name="CustId" type="text" size="25" styleclass="BP_Text_right_Transfer" />
					</Panel>


<Panel id="remarks" styleclass="SelfEnrollPanel_third" halign="center">
						<Label styleclass="ACop_LBL_accDetleft">
					<mba:message key="Self.AccID"/>
						</Label>
						<Input id="AccntId" name="AccntId" type="text" size="25" styleclass="BP_Text_right_Transfer" />
					</Panel>



<Panel id="from" styleclass="Transfers_Panel_Components">
<Button id="BtnContinue" name="BtnContinue" type="submit" value="BtnContinue" halign="center"
							bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="Button.go"/>
						</Button>
</Panel>
<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_SelfEnrollmentInquire" hidden="1" />
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	

					
					
				</Panel>
		

			
				
	

</Viewcontainer>