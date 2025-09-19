<%@ include file="AB_IncludeImports.jsp"%>
<AB_WalletToAccount_Txn>	
		<mba:set var="title"><fmt:message key='HomePage.Wallet.Management'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="N" />
		</jsp:include>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionsubMenuHeader</Style>
	</SampleDivStart>		
	<Label>
		<Type>Display</Type>
		<Content><fmt:message key="WM.W2A"/></Content>
	</Label>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	
	<%@ include file="AB_Cash_BreadCrumb_Step1.jsp"%>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar</Style>
	</SampleDivStart>	
	<%@ include file="AB_Error.jsp"%>	
		<FromWallet>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<FromWalletLabel>
						<Type>Display</Type>
						<Content><fmt:message key="Wallet.FromWallet"/></Content>
					</FromWalletLabel>
					<FromWalletDisplay>
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject2.walletName}"/></Content>
					</FromWalletDisplay>
				</List>
			</ComboList>
		</FromWallet>
		
		<WalletBalance>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<WalletBalanceLabel>
						<Type>Display</Type>
					<Content><fmt:message key="Wallet.WalletBalance"/></Content>
					</WalletBalanceLabel>
				 <Amount_lbl1>
						<Type>Display</Type>
						<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
						<Style>currencyCodeStyle</Style>
					</Amount_lbl1> 
					<WalletBalance>
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject2.availableBalance}"/></Content>
					</WalletBalance>
				</List>
			</ComboList>
		</WalletBalance>
		
		<ToAccount>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<ToAccountLabel>
						<Type>Display</Type>
						<Content><fmt:message key="Wallet.ToAccount"/></Content>
					</ToAccountLabel>
					<ToAccount>
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject2.accountNo}"/></Content>
					</ToAccount>
				</List>
			</ComboList>
		</ToAccount>
		
		<AmountToTransfer>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<AmountToTransferLable>
						<Type>Display</Type>
						<Content><fmt:message key="Wallet.AmountTransfer"/></Content>
					</AmountToTransferLable>
						<Amount_lbl1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Amount_lbl1>
					<AmountToTransfer>
						<Type>Text</Type>
						<InputFieldStyle>currencyStyle</InputFieldStyle>
						<Value><mbaParams:value key="AmountToTransfer"/></Value>
					</AmountToTransfer>
				</List>
			</ComboList>
		</AmountToTransfer>
		
		<WalletRemarks>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<WalletRemarksLabel>
						<Type>Display</Type>
						<Content><fmt:message key="Wallet.MyRemarks"/></Content>
					</WalletRemarksLabel>
					<WalletRemarks>
						<Type>Text</Type>
						<Size>160</Size>
						<Value><mbaParams:value key="WalletRemarks"/></Value>
					</WalletRemarks>
				</List>
			</ComboList>
		</WalletRemarks>
		<WalletBalance>
		<Type>HiddenDisplay</Type>
				<Content><mba:out value="${ValueObject2.availableBalance}"/></Content>
		</WalletBalance>
		<ToAccount>
		<Type>HiddenDisplay</Type>
				<Content><mba:out value="${ValueObject2.accountNo}"/></Content>
		</ToAccount>
		<FromWallet>
				<Type>HiddenDisplay</Type>
				<Content><mba:out value="${ValueObject2.walletId}"/></Content>
		</FromWallet>
		<AmountCC>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
	</AmountCC>	
	<AgentRegMobile>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${sessionScope.loginVO.msisdn}"/></Content>
		</AgentRegMobile>	
				<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
		
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsDiv</Style>
	</SampleDivStart>
	
	<ButtonPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Continue>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Continue"/></Value>
					<Style>continueButton</Style>
				</Continue>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Cancel"/></Value>
					<Style>cancelButton</Style>
				</Cancel>
			</List>
		</ComboList>
	</ButtonPanel>
	<Line1>
			<Type>DIVEnd</Type>
			<Value>Line1</Value>
			<Style></Style>
		</Line1>
	<Line1>
			<Type>DIVEnd</Type>
			<Value>Line1</Value>
			<Style></Style>
		</Line1>
	<mba:mbparam/>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_WalletToAccount_Txn>