<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ChangeTransactionPassword" layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
    
		<%@ include file="AndroidTab_Header.jsp" %>

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>            


			<!-- Submenus -->
			<mba:choose><mba:when test="${Page eq 'More'}">
			<%@ include file="AndroidTab_MoreSubMenu.jsp" %>
			</mba:when>
			<mba:otherwise>
			<%@ include file="AndroidTab_ChangePassword_SubMenu.jsp" %>
			</mba:otherwise>
			</mba:choose>

			<Panel id="Payment_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

				<Panel id="Payment_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help isforpassword="true"/>
					</Panel>

<PWD_STRENGTH_INDICATOR id="PWD_STRENGTH_INDICATOR" 
		PWD_FIELDS="<mba:out name="PWD_FIELDS" object="cache"/>" 
	/>	
					
		
		
		<PWD_STRENGTH_RULES_CUSTOM id="PWD_STRENGTH_RULES_CUSTOM" 
		WEAK_PWD_RULE="<mba:out name="WEAK_PWD_RULE" object="cache"/>" 
		FAIR_PWD_RULE="<mba:out name="FAIR_PWD_RULE" object="cache"/>" 
		STRONG_PWD_RULE="<mba:out name="STRONG_PWD_RULE" object="cache"/>"
		VSTRONG_PWD_RULE="<mba:out name="VSTRONG_PWD_RULE" object="cache"/>"
		MIN_LENGTH_OF_PASSWORD="<mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/>"
		/>
					<Panel id="ExistingPwd" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ChangePassword.ExistingPwd"/>
						</Label>

						<Input id="Change_Tran_OldPWD" name="Change_Tran_OldPWD" type="password" styleclass="BP_Text_right_Transfer" />
					</Panel>

					<Panel id="NewPwd" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ChangePassword.NewPwd"/>
						</Label>

						<Input id="Change_Tran_NewPWD" name="Change_Tran_NewPWD" type="password" styleclass="BP_Text_right_Transfer" />
					</Panel>

<mba:if test="${not empty (DEVICE_TYPE)&& DEVICE_TYPE eq 'androidtab'}">
<Panel id="label-indicator" styleclass="PWDindicator_Panel_Components" layout="horizontal" sepspacing="0">
					    
					    <Label id="PWDIndicatorLabel_Txnpwd" name="PWDIndicatorLabel_Txnpwd" styleclass="Login_label_grey_new1" >
							Password Strength:
						</Label>
						
					    
					    <Label id="PWDIndicator_Txnpwd" name="PWDIndicator_Txnpwd" styleclass="pwdindicator_labelStyle" >
							
						</Label>
					    
					</Panel>
</mba:if>
				<PwdCustomIndicatorTxnpwd id="PwdCustomIndicator_Txnpwd" value="1"/>
					<Panel id="ReenterPWD" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ChangePassword.ReEnterNewPwd"/>
						</Label>

						<Input id="Change_Tran_ConfirmPWD" name="Change_Tran_ConfirmPWD" type="password" styleclass="BP_Text_right_Transfer" />
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>

					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0"  >
						<Button id="Change_Tran_Pwd" name="Change_Tran_Pwd" type="submit" value="Change_Tran_Pwd" styleclass="Button_rightGrey_TransferMainRight" halign="center" 
  bgimagesrc="primary_action_blue.png">
							<mba:message key="ActMPIN.Button.Submit"/>
						</Button>
					</Panel>
					
					<Input type="text" name="TxnPwdChk" id="TxnPwdChk" value="TxnPwd" hidden="1" />

			</Panel>
		</Panel>
		</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</Viewcontainer>