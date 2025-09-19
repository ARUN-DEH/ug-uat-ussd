<%@ include file="AB_IncludeImports.jsp"%>
<AB_UserManagementSubMenu>
   	<mba:set var="title"><fmt:message key='HomePage.Agent.Management'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="Y" />
		</jsp:include>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>umButtonsRowSubMenu</Style>
	</SampleDivStart>
	<mba:menuAccess menuid="UM-REG">	
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>umButtonBlock</Style>
	</SampleDivStart>
	 <USERMGMT_1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<UserMgmtSubMenu1Button>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_UserManagement_Register</mba:url>
					 <Content><fmt:message key="User.Management.Register"/></Content>
					<Style>registerSubMenuStyle</Style>
				</UserMgmtSubMenu1Button>
			</List>
			<List>
				<CustomerRegText2>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Register.Sub"/></Content>
					<Style>Type1Text2</Style>
				</CustomerRegText2>
			</List>
		</ComboList>
	</USERMGMT_1>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="UM-View">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>umButtonBlock</Style>
	</SampleDivStart>
 	 <USERMGMT_2>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<UserMgmtSubMenu2Button>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_UserMgmtViewUser</mba:url>
					<Content><fmt:message key="User.Management.View"/></Content>
					<Style>viewSubMenuStyle</Style>
				</UserMgmtSubMenu2Button>
			</List>
			<List>
				<AccountsText22>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.View.Sub"/></Content>
					<Style>Type1Text2</Style>
				</AccountsText22>
			</List>
		</ComboList>
	</USERMGMT_2>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	 
	<mba:menuAccess menuid="UM-EDIT">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>umButtonBlock</Style>
	</SampleDivStart>
	 <USERMGMT_3>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<UserMgmtSubMenu3Button>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_UserManagement_Modify</mba:url>
					<Content><fmt:message key="User.Management.Modify"/></Content>
					<Style>modifySubMenuStyle</Style>
				</UserMgmtSubMenu3Button>
			</List>
			<List>
				<CashDepositText32>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Modify.Sub"/></Content>
					<Style>Type1Text2</Style>
				</CashDepositText32>
			</List>
		</ComboList>
	</USERMGMT_3>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="UM-SUSP">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>umButtonBlock</Style>
	</SampleDivStart>
	<USERMGMT_4>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<UserMgmtSubMenu4Button>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_UserManagement_Suspend</mba:url>
					<Content><fmt:message key="User.Management.Suspend"/></Content>
					<Style>suspendSubMenuStyle</Style>
				</UserMgmtSubMenu4Button>
			</List>
			<List>
				<CashDepositText42>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Suspend.Sub"/></Content>
					<Style>Type1Text2</Style>
				</CashDepositText42>
			</List>
		</ComboList>
	</USERMGMT_4>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="UM-UNLOCK">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>umButtonBlock</Style>
	</SampleDivStart>
	<USERMGMT_5>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<UserMgmtSubMenu5Button>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_UserManagement_Unlock</mba:url>
					<Content><fmt:message key="User.Management.Unlock"/></Content>
					<Style>unlockSubMenuStyle</Style>
				</UserMgmtSubMenu5Button>
			</List>
			<List>
				<CashDepositText52>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Unlock.Sub"/></Content>
					<Style>Type1Text2</Style>
				</CashDepositText52>
			</List>
		</ComboList>
	</USERMGMT_5>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="UM-UNSUSP">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>umButtonBlock</Style>
	</SampleDivStart>
	<USERMGMT_6>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<UserMgmtSubMenu6Button>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_UnSuspend</mba:url>
					<Content><fmt:message key="User.Management.Unsuspend"/></Content>
					<Style>unsuspSubMenuStyle</Style>
				</UserMgmtSubMenu6Button>
			</List>
			<List>
				<CashDepositText62>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Unsuspend.Sub"/></Content>
					<Style>Type1Text2</Style>
				</CashDepositText62>
			</List>
		</ComboList>
	</USERMGMT_6>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="UM-DEREG">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>umButtonBlock</Style>
	</SampleDivStart>
	<USERMGMT_7>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<UserMgmtSubMenu7Button>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_UserManagement_DeRegister</mba:url>
					<Content><fmt:message key="User.Management.De.Register"/></Content>
					<Style>deRegSubMenuStyle</Style>
				</UserMgmtSubMenu7Button>
			</List>
			<List>
				<CashDepositText72>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.De.Register.Sub"/></Content>
					<Style>Type1Text2</Style>
				</CashDepositText72>
			</List>
		</ComboList>
	</USERMGMT_7>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="UM-RESPIN">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>umButtonBlock</Style>
	</SampleDivStart>
	<USERMGMT_8>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<UserMgmtSubMenu8Button>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_UserManagement_ResetPin</mba:url>
					<Content><fmt:message key="User.Management.ResetPin"/></Content>
					<Style>resetPinSubMenuStyle</Style>
				</UserMgmtSubMenu8Button>
			</List>
			<List>
				<CashDepositText82>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.ResetPin.Sub"/></Content>
					<Style>Type1Text2</Style>
				</CashDepositText82>
			</List>
		</ComboList>
	</USERMGMT_8>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<Line2>
	<Type>DIVEnd</Type>
	<Value>Line2</Value>
	</Line2>
		<mba:mbparam/>
 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_UserManagementSubMenu>