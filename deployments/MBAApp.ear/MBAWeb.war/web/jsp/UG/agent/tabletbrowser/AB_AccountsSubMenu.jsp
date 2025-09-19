<%@ include file="AB_IncludeImports.jsp"%>
<AB_AccountsSubMenu>
		<mba:set var="title"><fmt:message key='HomePage.Accounts'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="Y" />
		</jsp:include>

	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsRowSubMenu</Style>
	</SampleDivStart>
	 <mba:menuAccess menuid="BALINQ">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<AccountsSubMenu1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<AccountsSubMenuButton1>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_AccountsBalanceEnquiry</mba:url>
					<Content><fmt:message key="Accounts.BalanceEnquiry"/></Content>
					<Style>balEnqSubMenuStyle</Style>
				</AccountsSubMenuButton1>
			</List>
			<List>
				<AccountsSubMenu1Text2>
					<Type>Display</Type>
					<Content><fmt:message key="Accounts.BalanceEnquiry.Sub"/></Content>
					<Style>Type1Text2</Style>
				</AccountsSubMenu1Text2>
			</List>
		</ComboList>
	</AccountsSubMenu1>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	 <mba:menuAccess menuid="MINIST">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<AccountsSubMenu2>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<AccountsSubMenuButton2>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_AccountsMiniStatement</mba:url>
					<Content><fmt:message key="Accounts.MiniStatement"/></Content>
					<Style>miniStSubMenuStyle</Style>
				</AccountsSubMenuButton2>
			</List>
			<List>
				<AccountsSubMenu2Text2>
					<Type>Display</Type>
					<Content><fmt:message key="Accounts.MiniStatement.Sub"/></Content>
					<Style>Type1Text2</Style>
				</AccountsSubMenu2Text2>
			</List>
		</ComboList>
	</AccountsSubMenu2>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
 	<mba:menuAccess menuid="30DAYST">
 	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
		<AccountsSubMenu3>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<AccountsSubMenuButton3>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_Accounts30DayStatement</mba:url>
					<Content><fmt:message key="Accounts.30DayStatement"/></Content>
					<Style>thirtyDaySubMenuStyle</Style>
				</AccountsSubMenuButton3>
			</List>
			<List>
				<AccountsSubMenu3Text2>
					<Type>Display</Type>
					<Content><fmt:message key="Accounts.30DayStatement.Sub"/></Content>
					<Style>Type1Text2</Style>
				</AccountsSubMenu3Text2>
			</List>
		</ComboList>
	</AccountsSubMenu3>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
</mba:menuAccess>

	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
<mba:mbparam/>
 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_AccountsSubMenu>