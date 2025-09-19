<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_SetPassword.jsp" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
              <Panel id="AcOpDet_PNL_Header" styleclass="Title_PNL_header" sepspacing="0" >                       
                    <Image  imagesrc="fb_titlebar.png" umeenabled="false" styleclass="Title_IMG_titleBack" />
                         <Image imagesrc="logo.png" umeenabled="false" styleclass="Title_IMG_Logo" />         
              </Panel>


		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
                        <!-- Quick Links -->
                     <%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>

				<!-- Right Panel bottom -->
						
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>





 <PWD_STRENGTH_INDICATOR id="PWD_STRENGTH_INDICATOR" 
	PWD_FIELDS="<mba:out name="PWD_FIELDS" object="cache"/>" />" 
	
	
		<PWD_STRENGTH_RULES_CUSTOM id="PWD_STRENGTH_RULES_CUSTOM"
			WEAK_PWD_RULE="<mba:out name="WEAK_PWD_RULE" object="cache"/>" 
		FAIR_PWD_RULE="<mba:out name="FAIR_PWD_RULE" object="cache"/>" 
		STRONG_PWD_RULE="<mba:out name="STRONG_PWD_RULE" object="cache"/>"
		VSTRONG_PWD_RULE="<mba:out name="VSTRONG_PWD_RULE" object="cache"/>"
		MIN_LENGTH_OF_PASSWORD="<mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/>"/> 
						


			

	<Panel id="from" styleclass="Transfers_Panel_Components" >

						<Label styleclass="ACop_LBL_accDetleft" fontstyle="Bold"><mba:message key="Selfenroll.SMS.msg"/></Label>

						


					</Panel>
					<Panel id="from"  layout="horizontal" styleclass="Transfers_Panel_Components" >


						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.newSMS.pwd"/></Label>

						<Input id="LginNewPwd" name="LginNewPwd" type="password" size="25" marginleft="9%" styleclass="textbox_small" />
						
						
						 <Label id="ss" styleclass="pwdindicator_label_self" bgcolor="#D0FF00" marginleft="1%">
							<mba:message key="PWD.strength"/>
						</Label>
						
						 <Label id="ww"  styleclass="selfEnroll_labelStyle" >
							
						</Label>
						
						<Panel id="from" width="30%" bgcolor="#FF221E">
						 <PwdCustomIndicatorLoginPwd id="PwdCustomIndicator_loginPwd" value="1"/>    
						</Panel>
		
					</Panel>


	<Panel id="from" styleclass="Transfers_Panel_Components" >

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.confirmSMS.pwd"/></Label>

						<Input id="ConfrmLginNewPwd" name="ConfrmLginNewPwd" type="password" size="25" styleclass="textbox_small" />
						
					</Panel>

					
						
					<Panel id="from" styleclass="Transfers_Panel_Components" >

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.status"/>USSD</Label>

						
					</Panel>


	<Panel id="from" layout="horizontal"  styleclass="Transfers_Panel_Components" >

						<Label styleclass="Selfenroll.newUSSD"></Label>

						<Input id="USSDPwd" name="USSDPwd" type="password" size="25" styleclass="textbox_small" marginleft="9%" />
						 <Label id="PWDIndicatorLabel_loginPwd" styleclass="pwdindicator_label_self" bgcolor="#D0FF00" marginleft="1%">
							<mba:message key="Selfenroll.pin.strength"/>
						</Label>
						
						 <Label id="PWDIndicator_loginPwd"  styleclass="selfEnroll_labelStyle" >
							
						</Label>
						<Panel id="from" width="30%" bgcolor="#FF221E">
						 <PwdCustomIndicatorLoginPwd id="PwdCustomIndicator_loginPwd" value="1"/>    
					
				</Panel>	 
					</Panel>

<Panel id="from" styleclass="Transfers_Panel_Components" >

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="SelfEnroll.confirmUSSD"/></Label>

						<Input id="cnfrmnewUSSD" name="cnfrmnewUSSD" type="password" size="25" styleclass="textbox_small" />
						
					</Panel>


				

					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<mba:choose>

<mba:when test="${BUILD_TYPE eq 'Pwd'}">

				
						<Button id="SelfEnroll_OtherChannels_Cancel" name="SelfEnroll_OtherChannels_Cancel" type="button"   anchor="AndroidTab_LoginRqPassword" value="SelfEnroll_OtherChannels_Cancel" bgimagesrc="secondary_action_grey.png"
							anchor="Initiate_RDC_Transfer_Confirm7" 
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="Selfenroll.Cancel.Button"/>
						</Button>
						</mba:when>
						<mba:otherwise>
						<Button id="SelfEnroll_OtherChannels_Cancel" name="SelfEnroll_OtherChannels_Cancel" type="button" anchor="AndroidTab_LoginRq" value="SelfEnroll_OtherChannels_Cancel" bgimagesrc="secondary_action_grey.png"
							anchor="Initiate_RDC_Transfer_Confirm7" 
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="Selfenroll.Cancel.Button"/>
						</Button>
					</mba:otherwise>
						<Button id="SelfEnroll_OtherChannels_Submit" name="SelfEnroll_OtherChannels_Submit" type="submit" value="SelfEnroll_OtherChannels_Submit" 
							bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="Selfenroll.Continue.Button"/>
						</Button>
							
							</mba:choose>
					</Panel>		
				</Panel>
		
</Panel>
</Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
			
			</Panel>


</Viewcontainer>
