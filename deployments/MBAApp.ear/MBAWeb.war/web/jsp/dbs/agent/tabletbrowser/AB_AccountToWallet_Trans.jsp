<%@ include file="AB_IncludeImports.jsp"%>
<AB_AccountToWallet_Trans>	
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
		<Content><fmt:message key="WM.A2W"/></Content>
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

		<FromAccount1>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<FromAccountLable>
						<Type>Display</Type>
						<Content><fmt:message key="Wallet.FromAccount"/></Content>
					</FromAccountLable>
					<FromAccountDisplay>
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject2.accountNo}"/></Content>
					</FromAccountDisplay>
				</List>
			</ComboList>
		</FromAccount1>
		
		<MyRemarks>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<MyRemarksLable>
						<Type>Display</Type>
						<Content><fmt:message key="Wallet.MyRemarks"/></Content>
					</MyRemarksLable>
					<MyRemarks>
						<Type>Text</Type>
						<Size>160</Size>
						<Value><mbaParams:value key="MyRemarks"/></Value>
					</MyRemarks>
				</List>
			</ComboList>
		</MyRemarks>
		
		<ToWallet1>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<ToWalletDisplay>
						<Type>Display</Type>
						<Content><fmt:message key="Wallet.ToWallet"/></Content>
					</ToWalletDisplay>
					<ToWallet>
						<Type>Options</Type>
						<Options>
							<Option>
								<Content><fmt:message key="Select.Select"/></Content>
								<Value>-1</Value>
							</Option>
							<mba:set var="towallet"><mbaParams:value key="ToWallet"/></mba:set>
							<mba:forEach items="${ValueObject1}" var="wallet">
	                		<Option>
								<Content><mba:out value="${wallet.walletName}"/></Content>
								<Value><mba:out value="${wallet.walletId}"/></Value>
								<mba:if test="${wallet.walletId eq towallet}">
									<Selected>1</Selected>
								</mba:if>
							</Option>
	                		</mba:forEach>	
						</Options>	
					</ToWallet>
				</List>
			</ComboList>
		</ToWallet1>
		
		<WalletRemarks>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<WalletRemarksLable>
						<Type>Display</Type>
						<Content><fmt:message key="Wallet.WalletRemarks"/></Content>
					</WalletRemarksLable>
					<WalletRemarks>
						<Type>Text</Type>
						<Size>160</Size>
						<Value><mbaParams:value key="WalletRemarks"/></Value>
					</WalletRemarks>
				</List>
			</ComboList>
		</WalletRemarks>
		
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
						<Value><mbaParams:value key="AmountToTransfer"/></Value>
						<InputFieldStyle>currencyStyle</InputFieldStyle>
					</AmountToTransfer>
				</List>
			</ComboList>
		</AmountToTransfer>
		<FromAccount>
			<Type>HiddenDisplay</Type>
			<Content><mba:out value="${ValueObject2.accountNo}"/></Content>
		</FromAccount>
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
</AB_AccountToWallet_Trans>