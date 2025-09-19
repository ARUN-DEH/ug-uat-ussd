<%@ include file="AB_IncludeImports.jsp"%>
<AB_UserManagementSubMenu>
	<mba:set var="title"><fmt:message key='HomePage.Wallet.Management'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="Y" />
		</jsp:include>
	
	<Line1>
	<Type>DIVStart</Type>
	<Value>Line1</Value>
	<Style>buttonsRowSubMenu</Style>
	</Line1>
	
	<mba:menuAccess menuid="WT-A2W">
	 <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart> 	
	 <AccountToWallet>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<AccountToWalletURL>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_AccountToWallet</mba:url>
					<Content><fmt:message key="WM.A2W"/></Content>
					<Style>walletMgmtA2WSubMenuStyle</Style>
				</AccountToWalletURL>
			</List>
			<List>
				<AccountToWalletLabel1>
					<Type>Display</Type>
					<Content><fmt:message key="WM.A2W.Sub"/></Content>
					<Style>Type1Text2</Style>
				</AccountToWalletLabel1>
			</List>
		</ComboList>
	</AccountToWallet>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="WT-W2W">
	 <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart> 
 	 <WalletToWallet>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WalletToWalletURL>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_WalletToWallet</mba:url>
					<Content><fmt:message key="WM.W2W"/></Content>
					<Style>walletMgmtW2WSubMenuStyle</Style>
				</WalletToWalletURL>
			</List>
			<List>
				<WalletToWalletLabel1>
					<Type>Display</Type>
					<Content><fmt:message key="WM.W2W.Sub"/></Content>
					<Style>Type1Text2</Style>
				</WalletToWalletLabel1>
			</List>
		</ComboList>
	</WalletToWallet>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	 
	<mba:menuAccess menuid="WT-W2A">
	 <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart> 
	 <WalletToAccount>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WalletToAccountURL>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_WalletToAccount</mba:url>
					<Content><fmt:message key="WM.W2A"/></Content>
					<Style>walletMgmtW2ASubMenuStyle</Style>
				</WalletToAccountURL>
			</List>
			<List>
				<WalletToAccountLabel1>
					<Type>Display</Type>
					<Content><fmt:message key="WM.W2A.Sub"/></Content>
					<Style>Type1Text2</Style>
				</WalletToAccountLabel1>
			</List>
		</ComboList>
	</WalletToAccount>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="WI-BAL">
	 <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart> 
	<WalletBalance>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WalletBalanceURL>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_WalletBalance</mba:url>
					<Content><fmt:message key="WM.WalBal"/></Content>
					<Style>walletMgmtWalBalSubMenuStyle</Style>
				</WalletBalanceURL>
			</List>
			<List>
				<WalletBalanceLabel1>
					<Type>Display</Type>
					<Content><fmt:message key="WM.WalBal.Sub"/></Content>
					<Style>Type1Text2</Style>
				</WalletBalanceLabel1>
			</List>
		</ComboList>
	</WalletBalance>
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