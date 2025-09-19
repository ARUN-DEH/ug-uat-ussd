<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ExistingEBSetPassword"
	layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
	<Panel id="AcTransfer_PNL_Workflow" layout="vertical"
		vscrollable="true" styleclass="RightMainPaneL_Style">
		<Panel id="from" styleclass="Transfers_Panel_Components_Help">
			<Label halign="right" styleclass="labelHeading">
				Set Password
			</Label>

			<mba:Help />
		</Panel>
	
		<Panel id="Main" bgimagesrc="popup_bg.png" layout="vertical" halign="center" valign="middle"
			height="80%" width="80%" vscrollable="true">
			<PWD_STRENGTH_INDICATOR id="PWD_STRENGTH_INDICATOR" 
				PWD_FIELDS="<mba:out name="PWD_FIELDS" object="cache"/>" />" 

			<PWD_STRENGTH_RULES_CUSTOM id="PWD_STRENGTH_RULES_CUSTOM"
				WEAK_PWD_RULE="<mba:out name="WEAK_PWD_RULE" object="cache"/>" 
				FAIR_PWD_RULE="<mba:out name="FAIR_PWD_RULE" object="cache"/>" 
				STRONG_PWD_RULE="<mba:out name="STRONG_PWD_RULE" object="cache"/>"
				VSTRONG_PWD_RULE="<mba:out name="VSTRONG_PWD_RULE" object="cache"/>"
				MIN_LENGTH_OF_PASSWORD="<mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/>" />

			<mba:set var="NewChannels" value="${NEW_REG_FLAVORS}"/>	
			<mba:if test="${NewChannels.contains('S')}">	
				<Panel id="from" styleclass="SelfEnrollPanel_third" layout="horizontal">
					<Label styleclass="BEN_LBL_accDetleftBold">
						<mba:message key="Selfenroll.SMS.msg" />
					</Label>
				</Panel>
	
				<Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third">
					<Label styleclass="self_setpws_label">
						<mba:message key="Selfenroll.newSMS.pwd" />
					</Label>

					<Input id="smspassword" name="smspassword" type="password" size="25"
						styleclass="textbox_small" />

					<Label id="PWDIndicatorLabel_Txnpwd" styleclass="pwdindicator_label_self"
						marginleft="1%">
						<mba:message key="PWD.strength" />
					</Label>
					
					<Label id="PWDIndicator_Txnpwd" styleclass="selfEnroll_labelStyle">
					</Label>
					
					<Panel id="from" width="30%" vlaign="middle">
						<PwdCustomIndicatorTxnpwd id="PwdCustomIndicator_loginPwd"
							value="1" />
					</Panel>	 
				</Panel>
	
				<Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third">
					<Label styleclass="self_setpws_label">
						<mba:message key="Selfenroll.confirmSMS.pwd" />
					</Label>
	
					<Input id="smspassword_confirm" name="smspassword_confirm" type="password"
						size="25" styleclass="textbox_small" />
				</Panel>
			</mba:if>
		
			<mba:if test="${NewChannels.contains('U')}"> 
				<Panel id="from" styleclass="SelfEnrollPanel_third" layout="horizontal">
					<Label styleclass="BEN_LBL_accDetleftBold">
						<mba:message key="Selfenroll.newUSSD.msg" />
					</Label>
				</Panel>
	
				<Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third">
					<Label styleclass="self_setpws_label">
						<mba:message key="Selfenroll.newUSSD" />
					</Label>
	
					<Input id="ussdpin" name="ussdpin" type="password" size="25"
						styleclass="textbox_small" />
				</Panel>
	
				<Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third">
					<Label styleclass="self_setpws_label">
						<mba:message key="SelfEnroll.confirmUSSD" />
					</Label>
	
					<Input id="ussdpin_confirm" name="ussdpin_confirm" type="password"
						size="25" styleclass="textbox_small" />
				</Panel>
			</mba:if>

			<!-- Forline -->
			<Panel id="Line" sepspacing="0" styleclass="Login_line">
			    <Image id="Line" imagesrc="fb_billpay_page_seperator.png"
			        styleclass="Login_BuleSeparator" umeenabled="false" />
			</Panel>
			
			<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
			<Panel id="buttons" styleclass="Login_Panel2"
				sepspacing="0" layout="horizontal">
				<mba:choose>
					<mba:when test="${buildtype eq 'Pwd'}">
						<Button id="BtnCancel" name="BtnCancel" type="button" value="BtnCancel"
							bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain"
							 anchor="AndroidTab_LoginRqPassword">
							<mba:message key="Selfenroll.Cancel.Button" />
						</Button>
					</mba:when>
					<mba:otherwise>
						<Button id="BtnCancel" name="BtnCancel" type="button" value="BtnCancel"
							bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain"
							 anchor="AndroidTab_LoginRq">
							<mba:message key="Selfenroll.Cancel.Button" />
						</Button>
					</mba:otherwise>
				</mba:choose>
	
				<Button id="BtnContinue" name="BtnContinue" type="submit" value="BtnContinue"
					bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Selfenroll.Continue.Button" />
				</Button>
			</Panel>
		</Panel>

		<SessKey>
			<mba:out name="SESSION_KEY" object="cache" />
		</SessKey>

		<mba:mbparam />

		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"
			value="AndroidTab_ExistingEBSetPassword" hidden="1" />
		<Input type="text" name="CLICKED" id="CLICKED" value="LOGIN"
			hidden="1" />
	</Panel>

</Viewcontainer>
