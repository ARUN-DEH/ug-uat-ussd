<%@ include file="AB_IncludeImports.jsp"%>
<AB_TransfersSubMenu>
  	<mba:set var="title"><fmt:message key='HomePage.Transfers'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="Y" />
		</jsp:include>

	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsRowSubMenu</Style>
	</SampleDivStart>
	<mba:menuAccess menuid="FT-S">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<TRANSFERS_1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TransfersSubMenuButton1>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_SelfFundTransfer</mba:url>
					<Content><fmt:message key="Transfer.SelfFundTransfer"/></Content>
					<Style>selfTrnMenuStyle</Style>
				</TransfersSubMenuButton1>
			</List>
			<List>
				<TransfersSubMenu1Text2>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.SelfFundTransfer.Sub"/></Content>
					<Style>Type1Text2</Style>
				</TransfersSubMenu1Text2>
			</List>
		</ComboList>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	</TRANSFERS_1>
	</mba:menuAccess>
	<mba:menuAccess menuid="FT-IA">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<TRANSFERS_2>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TransfersSubMenuButton2>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_InterAccountTransfer</mba:url>
					<Content><fmt:message key="Transfer.InterAccountTransfer"/></Content>
					<Style>interAccSubMenuStyle</Style>
				</TransfersSubMenuButton2>
			</List>
			<List>
				<TransfersSubMenu2Text2>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.InterAccountTransfer.Sub"/></Content>
					<Style>Type1Text2</Style>
				</TransfersSubMenu2Text2>
			</List>
		</ComboList>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	</TRANSFERS_2>
	</mba:menuAccess>
	<mba:menuAccess menuid="FT-IB">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<TRANSFERS_3>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TransfersSubMenuButton3>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_InterBankTransfer</mba:url>
					<Content><fmt:message key="Transfer.InterBankTransfer"/></Content>
					<Style>interBankSubMenuStyle</Style>
				</TransfersSubMenuButton3>
			</List>
			<List>
				<TransfersSubMenu3Text2>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.InterBankTransfer.Sub"/></Content>
					<Style>Type1Text2</Style>
				</TransfersSubMenu3Text2>
			</List>
		</ComboList>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	</TRANSFERS_3>
	</mba:menuAccess>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	</Line1>
	<mba:mbparam/>
 	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_TransfersSubMenu>