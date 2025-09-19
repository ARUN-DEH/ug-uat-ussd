<%@ include file="AB_IncludeImports.jsp"%>
<AB_PayBillerSubMenu>
	  	<mba:set var="title"><fmt:message key='HomePage.Pay.Biller'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="Y" />
		</jsp:include>


	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsRowSubMenu</Style>
	</SampleDivStart>
	<mba:menuAccess menuid="FT-BPA">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>	
	<AccounttoAccount>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<AccounttoAccountButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_PayBillerAcc2Acc</mba:url>
					<Content><fmt:message key="PayBiller.Acc2Acc"/></Content>
					<Style>billerA2ASubMenuStyle</Style>
				</AccounttoAccountButton>
			</List>
			<List>
				<AccounttoAccountText2>
					<Type>Display</Type>
					<Content><fmt:message key="PayBiller.Acc2Acc.Sub"/></Content>
					<Style>Type1Text2</Style>
				</AccounttoAccountText2>
			</List>
		</ComboList>
	</AccounttoAccount>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="FT-BPC">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>	
	<CashtoAccount>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<CashtoAccountButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_PayBillerCash2Acc</mba:url>
					<Content><fmt:message key="PayBiller.Cash2Acc"/></Content>
					<Style>billerC2ASubMenuStyle</Style>
				</CashtoAccountButton>
			</List>
			<List>
				<CashtoAccountText2>
					<Type>Display</Type>
					<Content><fmt:message key="PayBiller.Cash2Acc.Sub"/></Content>
					<Style>Type1Text2</Style>
				</CashtoAccountText2>
			</List>
		</ComboList>
	</CashtoAccount>
		<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	</mba:menuAccess>
		
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<mba:mbparam/>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_PayBillerSubMenu>
