<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<AB_WalletToAccount_Cnfm>	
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
	<%@ include file="AB_Cash_BreadCrumb_Step2.jsp"%>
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
					<WalletBalanceDisplay>
						<Type>Display</Type>
						<Content><mbaParams:value key="WalletBalance"/></Content>
						<Style>currencyStyle</Style>
					</WalletBalanceDisplay>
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
					<ToAccountDisplay>
						<Type>Display</Type>
						<Content><mbaParams:value key="ToAccount"/></Content>
					</ToAccountDisplay>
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
					<AmountToTransferDisplay>
						<Type>Display</Type>
						<Content> <mbaParams:value key="AmountToTransfer"/> </Content>
						<Style>currencyStyle</Style>
					</AmountToTransferDisplay>
				</List>
			</ComboList>
		</AmountToTransfer>
		
		<WalletRemarks>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<WalletRemarksLable>
						<Type>Display</Type>
						<Content><fmt:message key="Wallet.MyRemarks"/></Content>
					</WalletRemarksLable>
					<WalletRemarksDisplay>
						<Type>Display</Type>
						<Content><mbaParams:value key="WalletRemarks"/></Content>
					</WalletRemarksDisplay>
				</List>
			</ComboList>
		</WalletRemarks>
		
		<OTP>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<OTPLable>
						<Type>Display</Type>
						<Content><fmt:message key="Wallet.OTP"/></Content>
					</OTPLable>
					<OTP>
<Size>5</Size>
						<Type>Password</Type>
					</OTP>
				</List>
			</ComboList>
		</OTP>
		<%@ include file="AB_DeliveryMechanism3.jsp"%> 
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
				<Back>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Back"/></Value>
					<Style>continueButton</Style>
				</Back>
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
</AB_WalletToAccount_Cnfm>
</mba:otherwise>
</mba:choose>
