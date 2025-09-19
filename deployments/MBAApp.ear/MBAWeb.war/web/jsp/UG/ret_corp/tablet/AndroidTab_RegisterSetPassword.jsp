<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_RegisterSetPassword" layout="vertical" bgimagesrc="fb_login_bg.png">

         <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
         
			
     	
			<%@include file="AndroidTab_HeaderNonLoggedin.jsp" %>	
		
	
	<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
	
	 	
     	
			<%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>	
		
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help" >
					<mba:Help/>
					</Panel>



<Panel id="from" styleclass="Transfers_Panel_Components">
<Label  styleclass="Label_Middle" halign="center">				
							<mba:message key="PWD.set"/>
						</Label>

</Panel>
			
			
			 <PWD_STRENGTH_INDICATOR id="PWD_STRENGTH_INDICATOR" 
		PWD_FIELDS="<mba:out name="PWD_FIELDS" object="cache"/>" />" 
	
	
		<PWD_STRENGTH_RULES_CUSTOM id="PWD_STRENGTH_RULES_CUSTOM"
			WEAK_PWD_RULE="<mba:out name="WEAK_PWD_RULE" object="cache"/>" 
		FAIR_PWD_RULE="<mba:out name="FAIR_PWD_RULE" object="cache"/>" 
		STRONG_PWD_RULE="<mba:out name="STRONG_PWD_RULE" object="cache"/>"
		VSTRONG_PWD_RULE="<mba:out name="VSTRONG_PWD_RULE" object="cache"/>"
		MIN_LENGTH_OF_PASSWORD="<mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/>"
		/>
<!-- <Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="BEN_LBL_accDetleftBold">Rich Client</Label>

						
	

					</Panel>
					<Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label">Enter New MPIN</Label>

						<Input id="LginNewPwd" name="LginNewPwd" type="text" size="25" styleclass="textbox_small"   />
					</Panel>


	<Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label">Confirm New MPIN</Label>

						<Input id="REMARKS" name="REMARKS" type="text" size="25" styleclass="textbox_small" />
						
					</Panel>

					
						<Panel id="from" layout="horizontal"  styleclass="SelfEnrollPanel_third" >

						<Label styleclass="BEN_LBL_accDetleftBold" >This space will have a Disclaimer message about the Login password</Label>

						
						
					</Panel>-->
					<Panel id="from"  layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="BEN_LBL_accDetleftBold"><mba:message key="Online.pwd.login"/></Label>

						
					</Panel>


	<Panel id="from"  layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label"><mba:message key="PWD.pwdnew.login"/></Label>

						<Input id="LginNewPwd" name="LginNewPwd" type="password" size="25" styleclass="textbox_small" />
						
						
						<Label id="PWDIndicatorLabel_loginPwd" styleclass="pwdindicator_label_self" >
							<mba:message key="PWD.indicator"/>
						</Label>
						
					    
					    <Label id="PWDIndicator_loginPwd"  styleclass="pwdindicator_labelStyle" >
							
						</Label>
					    
							<Panel id="from" width="30%">
						 <PwdCustomIndicatorLoginPwd id="PwdCustomIndicator_loginPwd" value="1"/>  
					
				</Panel>
					</Panel>

<Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label"><mba:message key="PWD.confirm.loginpwd"/></Label>

						<Input id="ConfirmLginPwd" name="ConfirmLginPwd" type="password" size="25" styleclass="textbox_small"  />
						
					</Panel>





<Panel id="from" styleclass="SelfEnrollPanel_third" layout="horizontal">

						<Label styleclass="BEN_LBL_accDetleftBold"><mba:message key="PWD.transaction"/></Label>

						
						
					</Panel>




	<Panel id="from" layout="horizontal"  styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label"><mba:message key="PWD.newtrans.PWDmsg"/></Label>

						<Input id="TxnNewPwd" name="TxnNewPwd" type="password" size="25" styleclass="textbox_small"  />
						 <Label id="PWDIndicatorLabel_Txnpwd" styleclass="pwdindicator_label_self"  marginleft="1%">
						<mba:message key="PWD.strength"/>
						</Label>
						
						 <Label id="PWDIndicator_Txnpwd"  styleclass="selfEnroll_labelStyle" >
							
						</Label>
						<Panel id="from"  width="30%" vlaign="middle">
						 <PwdCustomIndicatorTxnpwd id="PwdCustomIndicator_loginPwd" value="1"/>    
					
				</Panel>	 
					</Panel>
					
					
					
					
<Panel id="from"  layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label"><mba:message key="PWD.confirm.newtrans.PWD"/></Label>

						<Input id="ConfrmTxnNewPwd" name="ConfrmTxnNewPwd" type="password" size="25" styleclass="textbox_small"/>
						
					</Panel>
					
				

					<Panel id="buttons" styleclass="SelfEnrollPanel_third"
						sepspacing="0" layout="horizontal" >
						<mba:choose>
						<mba:when test="${BUILDTYPE eq 'PWD'}">
          					<Button id="Cancel" name="Cancel" type="button"  anchor="AndroidTab_LoginRqPassword"  bgimagesrc="secondary_action_grey.png"
								styleclass="Button_rightGrey_TransferMain">
								<mba:message key="Selfenroll.Cancel.Button"/>
							</Button>
							<Button id="ContinueRq" name="ContinueRq" type="submit" value="ContinueRq" 
								bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
								<mba:message key="Selfenroll.Continue.Button"/>
							</Button>
						</mba:when>
						<mba:otherwise>
							<Button id="Cancel" name="Cancel" type="button"  anchor="AndroidTab_LoginRq" bgimagesrc="secondary_action_grey.png"
								styleclass="Button_rightGrey_TransferMain">
								<mba:message key="Selfenroll.Cancel.Button"/>
							</Button>
							<Button id="__MPIN__" name="__MPIN__" type="submit" value="__MPIN__" 
								bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
								<mba:message key="Selfenroll.Continue.Button"/>
							</Button>
						</mba:otherwise>
					</mba:choose>		
						
					</Panel>				
						<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_RegisterSetPassword" hidden="1" />
					<Input type="text" name="CLICKED" id="CLICKED" value="LOGIN" hidden="1" />
						
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
					
				</Panel>
		

		</Panel>
		</Panel>	

	
</Viewcontainer>