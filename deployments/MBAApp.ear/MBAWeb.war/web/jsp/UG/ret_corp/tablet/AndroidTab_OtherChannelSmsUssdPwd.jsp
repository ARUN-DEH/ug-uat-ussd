<%@ include file="CommonInclude.jsp" %>
<mba:set var="ShowSuccess" value="${SHOW_SUCCESS_PAGE}"/>
<mba:cget name="NEXT_CHANNEL_PAGE" var="flag" />
<mba:set var="NewChannels" value="${NEW_REG_FLAVORS}"/>	

<Viewcontainer id="AndroidTab_OtherChannelSmsUssdPwd" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">


		<!-- Main body -->
				
					<Panel id="Payment_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

		<!-- main Heading -->
		
		<!-- Main body -->


<%-- 		<Panel id="AcOpdet_PNL_DATE" styleclass="TwoColumn_LBL_generic" layout="horizontal" sepspacing="0" >
	
										
			<Label id="AcOpdet_LBL_TO_DATE" styleclass="AcDem_LBL_HoldISINTO">
				<mba:message key="More.SelfAuditing.DateRangeToLbl"/>
			</Label>
		
		</Panel> --%>
	
		
		<PWD_STRENGTH_INDICATOR id="PWD_STRENGTH_INDICATOR" 
		PWD_FIELDS="<mba:out name="PWD_FIELDS" object="cache"/>" />
		<PWD_STRENGTH_RULES_CUSTOM id="PWD_STRENGTH_RULES_CUSTOM"
			WEAK_PWD_RULE="<mba:out name="WEAK_PWD_RULE" object="cache"/>" 
		FAIR_PWD_RULE="<mba:out name="FAIR_PWD_RULE" object="cache"/>" 
		STRONG_PWD_RULE="<mba:out name="STRONG_PWD_RULE" object="cache"/>"
		VSTRONG_PWD_RULE="<mba:out name="VSTRONG_PWD_RULE" object="cache"/>"
		MIN_LENGTH_OF_PASSWORD="<mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/>"/> 
	
				
	<mba:if test="${NewChannels.contains('S')}">
			<Panel id="from" styleclass="Transfers_Panel_Components" >
				<Label styleclass="ACop_LBL_accDetleft" fontstyle="Bold"><mba:message key="Selfenroll.SMS.msg"/></Label>
			</Panel>
			
			<Panel id="ExistingPwd" styleclass="Transfers_Panel_Components">
				   <Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.newSMS.pwd"/>
					</Label>
					<Input id="smspassword" name="smspassword" type="password" size="25" styleclass="BP_Text_right_Transfer" />
	 	 			<Label id="PWDIndicatorLabel_Txnpwd" styleclass="pwdindicator_label_self"  marginleft="1%">
						<mba:message key="PWD.strength"/>
					</Label>
					<Label id="PWDIndicator_Txnpwd"  styleclass="selfEnroll_labelStyle" >
					</Label>
				  <Panel id="from"  width="30%" vlaign="middle">
				  <PwdCustomIndicatorTxnpwd id="PwdCustomIndicator_loginPwd" value="1"/>
				  </Panel>   
			</Panel>
			<%-- <Panel id="from"  layout="horizontal" styleclass="Transfers_Panel_Components" >
				<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.newSMS.pwd"/></Label>
				<Input id="smspassword" name="smspassword" type="password" size="25" styleclass="textbox_small" />
				<Label id="ss" styleclass="pwdindicator_label_self" bgcolor="#D0FF00" marginleft="1%">
					<mba:message key="PWD.strength"/>
				</Label>
				<Label id="ww"  styleclass="selfEnroll_labelStyle" >
				</Label>
				<!-- <Panel id="from" width="30%" bgcolor="#FF221E">
				 <PwdCustomIndicatorLoginPwd id="PwdCustomIndicator_loginPwd" value="1"/>    
				</Panel> -->
			</Panel> --%>
			
			<Panel id="ConfirmPwd" styleclass="Transfers_Panel_Components">
					<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.confirmSMS.pwd"/>
					</Label>
					<Input id="smspassword_confirm" name="smspassword_confirm" type="password" size="25" styleclass="BP_Text_right_Transfer" />

			</Panel>
			
		
	</mba:if>
	
	<mba:if test="${NewChannels.contains('U')}"> 
			<Panel id="from" styleclass="Transfers_Panel_Components" >
				<Label styleclass="ACop_LBL_accDetleft" fontstyle="Bold" ><mba:message key="Selfenroll.newUSSD.msg"/></Label>
			</Panel>
			<Panel id="from" styleclass="Transfers_Panel_Components" >
							<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.newUSSD"/></Label>
							<Input id="ussdpin" name="ussdpin" type="password" size="25" styleclass="BP_Text_right_Transfer" />
							<%--  <Label id="PWDIndicatorLabel_loginPwd" styleclass="pwdindicator_label_self" bgcolor="#D0FF00" marginleft="1%">
								<mba:message key="Selfenroll.pin.strength"/>
							</Label> --%>
						<!-- 	 <Label id="PWDIndicator_loginPwd"  styleclass="selfEnroll_labelStyle" >
							</Label>
							<Panel id="from" width="30%" bgcolor="#FF221E">
							 <PwdCustomIndicatorLoginPwd id="PwdCustomIndicator_loginPwd" value="1"/>    
							</Panel> -->	 
			</Panel>
			<Panel id="from" styleclass="Transfers_Panel_Components" >
				<Label styleclass="ACop_LBL_accDetleft"><mba:message key="SelfEnroll.confirmUSSD"/></Label>
				<Input id="ussdpin_confirm" name="ussdpin_confirm" type="password" size="25" styleclass="BP_Text_right_Transfer" />
			</Panel>
	</mba:if>
	
	<!-- SMS password end-->
			
		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="Payment_IMG_Page_seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
		</Panel>

		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
			<Button id="Cancel" name="Cancel" type="button"  value="Login" anchor="AndroidTab_SelfAuditDateEnquiry" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
				<mba:message key="More.SelfEnrollment.Button.Cancel"/>
			</Button>
			<Button id="OtherChannelSmsUssdSubmit" name="OtherChannelSmsUssdSubmit" type="submit" value="Login" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
				<mba:message key="More.SelfEnrollment.Button.Submit"/>
			</Button>
		</Panel>
			
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_OtherChannelSmsUssdPwd" hidden="1" />
		</Panel>
</Viewcontainer>