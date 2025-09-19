<%@ include file="AB_IncludeImports.jsp"%>
<AB_HomePage>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>headerBar</Style>
	</SampleDivStart>
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Step1>
					<Type>Image</Type>
					<ImgSrc>Finacle_Logo.png</ImgSrc>
						<Style>logoStyle</Style>
				</Step1>
			</List>
			<List>
				<Step3>
					<Type>Image</Type>
					<ImgSrc>pipe.png</ImgSrc>
					<Style>pipeStyle</Style>
				</Step3>
				<Step4>
					<Type>Display</Type>
					<Content><fmt:message key="Product.Name"/></Content>
					<Style>colorStyle</Style>
				</Step4>
			</List>
			<List>
				<Step3>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_LogOut</mba:url>
					<Content></Content>
					<Style>headerLabel3</Style>
				</Step3>
			</List>
			
		</ComboList>
</Combo1>
<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	<Style></Style>
</Line1>

<SampleDivStart>
	<Type>DIVStart</Type>
	<Style>headerSubBar</Style>
</SampleDivStart>
	
<SampleDivStart>
	<Type>DIVStart</Type>
	<Style>headerBarImage</Style>
</SampleDivStart>
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Step1>
					<Type>Image</Type>
					<ImgSrc>usericon.png</ImgSrc>
				</Step1>
			</List>
		</ComboList>
	</Combo1>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>headerBarTextWelcome</Style>
	</SampleDivStart>
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content><fmt:message key="Welcome"/> <mba:out value="${sessionScope.loginVO.firstName}"/> &amp;#32 <mba:out value="${sessionScope.loginVO.lastName}"/></Content>
				</Step1>
			</List>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content><fmt:message key="Last.Logged.On"/> <mba:out value="${sessionScope.loginVO.lastLoginDate}"/></Content>
					<Style>lastLoginStyle</Style>
				</Step1>
			</List>
		</ComboList>
	</Combo1>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>headerBarText</Style>
	</SampleDivStart>
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content><fmt:message key="Available.Balance"/></Content>
				</Step1>
			</List>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.walletBalance}"/></Content>
					<Style>balanceSubHeaderStyle</Style>
				</Step1>
			</List>
		</ComboList>
	</Combo1>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>headerBarText</Style>
	</SampleDivStart>
	<Combo1>
		<Type>Combo</Type>
		<ComboList>	
			<List>
				<Step1>
					<Type>Display</Type>
					<Content><fmt:message key="Available.Limit"/></Content>
					<Style>welcomeBalanceText</Style>
				</Step1>
			</List>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.overallAvailableLimit}"/></Content>
					<Style>balanceSubHeaderStyle</Style>
				</Step1>
			</List>
		</ComboList>
	</Combo1>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>headerBarText</Style>
	</SampleDivStart>
	<Combo1>
		<Type>Combo</Type>
		<ComboList>		
			<List>
				<Step1>
					<Type>Display</Type>
					<Content><fmt:message key="As.On"/></Content>
				</Step1>
			</List>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.date}"/></Content>
					<Style>balanceSubHeaderStyle</Style>
				</Step1>
			</List>
		</ComboList>
	</Combo1>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>headerBarText</Style>
	</SampleDivStart>
	<Combo1>
		<Type>Combo</Type>
		<ComboList>		
		     <mba:set var="check"> <mba:out value="${sessionScope.loginVO.shiftStatus}"/></mba:set>
             <mba:set var="check1">Open</mba:set>
             <mba:set var="check2">Close</mba:set>
             <mba:if test= '${check eq check2 }' >
				<List>
					<Step1> 
						<Type>HyperlinkDisplay</Type>
						<mba:url>AB_OpenShiftRq</mba:url>
						<Content></Content>
						<Style>close_shift</Style>
					</Step1>
				</List>
			</mba:if>
			<mba:if test= '${check eq check1 }' >
				<List>
					<Step1>
						<Type>HyperlinkDisplay</Type>
						<mba:url>AB_CloseShiftRq</mba:url>
						<Content></Content>
						<Style>open_shift</Style>
					</Step1>
				</List>
			</mba:if>
		</ComboList>
</Combo1>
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
		

	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsRow</Style>
	</SampleDivStart>
	  <mba:menuAccess menuid="CUSTREG">
	  <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>			
	 <CUSTOMERREG>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<AB_CustomerRegistrationRq>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_CustomerRegistrationRq</mba:url>
					<Content><fmt:message key="HomePage.Customer.Registration"/></Content>
					<Style>custRegHomeStyle</Style>
				</AB_CustomerRegistrationRq>
			</List>
			<List>
				<CustomerRegText2>
					<Type>Display</Type>
					<Content><fmt:message key="HomePage.Customer.Registration.Sub"/></Content>
					<Style>Type1Text2</Style>
				</CustomerRegText2>
			</List>
		</ComboList>
	</CUSTOMERREG>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	
	
	 <mba:menuAccess menuid="BALINQ,MINIST,30DAYST">
	 <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	 <ACCOUNTS>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<AB_AccountsRq>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_AccountsRq</mba:url>
					<Content><fmt:message key="HomePage.Accounts"/> </Content>
					<Style>accountsHomeStyle</Style>
				</AB_AccountsRq>
			</List>
			<List>
				<AccountsText2>
					<Type>Display</Type>
					<Content><fmt:message key="HomePage.Accounts.Sub"/></Content>
					<Style>Type1Text2</Style>
				</AccountsText2>
			</List>
		</ComboList>
	</ACCOUNTS>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
    <mba:menuAccess menuid="CD">
     <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	 <CASHDEPOSIT>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<CashDepositButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_CashDeposit</mba:url>
					<Content><fmt:message key="HomePage.Cash.Deposit"/> </Content>
					<Style>cashDepHomeStyle</Style>
				</CashDepositButton>
			</List>
			<List>
				<CashDepositText2>
					<Type>Display</Type>
					<Content><fmt:message key="HomePage.Cash.Deposit.Sub"/> </Content>
					<Style>Type1Text2</Style>
				</CashDepositText2>
			</List>
		</ComboList>
	</CASHDEPOSIT>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="CW">
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<CASHWITHDRAWAL>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<CashWithdrawalButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_CashWithdrawal</mba:url>
					<Content><fmt:message key="HomePage.Cash.Withdrawal"/></Content>
					<Style>cashWdHomeStyle</Style>
				</CashWithdrawalButton>
			</List>
			<List>
				<CashWithdrawalText2>
					<Type>Display</Type>
					<Content> <fmt:message key="HomePage.Cash.Withdrawal.Sub"/></Content>
					<Style>Type1Text2</Style>
				</CashWithdrawalText2>
			</List>
		</ComboList>
	</CASHWITHDRAWAL>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	

	
	
	<mba:menuAccess menuid="VI-A3,VI-C3,VR-VC,VR-VA">
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<VOUCHERS>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<VouchersButton>
					<Type>HyperlinkDisplay</Type>
					<Content> <fmt:message key="HomePage.Vouchers"/></Content>
					<mba:url>AB_BlueCashRq</mba:url>
					<Style>vouchersHomeStyle</Style>
				</VouchersButton>
			</List>
			<List>
				<VouchersText2>
					<Type>Display</Type>
					<Content> <fmt:message key="HomePage.Vouchers.Sub"/></Content>
					<Style>Type1Text2</Style>
				</VouchersText2>
			</List>
		</ComboList>
	</VOUCHERS>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="FT-S,FT-IA,FT-IB">
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<TRANSFERS>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TransfersButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_TransfersRq</mba:url>
					<Content> <fmt:message key="HomePage.Transfers"/></Content>
					<Style>transfersHomeStyle</Style>
				</TransfersButton>
			</List>
			<List>
				<TransfersText2>
					<Type>Display</Type>
					<Content> <fmt:message key="HomePage.Transfers.Sub"/></Content>
					<Style>Type1Text2</Style>
				</TransfersText2>
			</List>
		</ComboList>
	</TRANSFERS>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>

	
	<mba:menuAccess menuid="FT-BPA,FT-BPC">
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<PAYBILLER>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<PayBillerButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_PayBillerRq</mba:url>
					<Content><fmt:message key="HomePage.Pay.Biller"/></Content>
					<Style>payBillerHomeStyle</Style>
				</PayBillerButton>
			</List>
			<List>
				<PayBillerText2>
					<Type>Display</Type>
					<Content><fmt:message key="HomePage.Pay.Biller.Sub"/></Content>
					<Style>Type1Text2</Style>
				</PayBillerText2>
			</List>
		</ComboList>
	</PAYBILLER>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	
	<mba:menuAccess menuid="PA-AMOB,PA-CMOB,PA-AMOBVOU,PA-CMOBVOU">
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	 <AIRTIME>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<AirtimeButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_AirtimeTopUpRq</mba:url>
					<Content><fmt:message key="HomePage.Airtime.Top.Up"/></Content>
					<Style>airtimeHomeStyle</Style>
				</AirtimeButton>
			</List>
			<List>
				<AirtimeText2>
					<Type>Display</Type>
					<Content><fmt:message key="HomePage.Airtime.Top.Up.Sub"/></Content>
					<Style>Type1Text2</Style>
				</AirtimeText2>
			</List>
		</ComboList>
	</AIRTIME>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	<Style></Style>
	</Line1>
	</mba:menuAccess>
	
	 <mba:menuAccess menuid="R-LOAN">
	 <SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonBlock</Style>
	</SampleDivStart>
	<LEADORIGIN>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<LeadOriginButton>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_LoanLeadRq</mba:url>
					<Content><fmt:message key="HomePage.Initiate.Loan.Lead"/></Content>
					<Style>loanleadHomeStyle</Style>
				</LeadOriginButton>
			</List>
			<List>
				<LeadOriginText2>
					<Type>Display</Type>
					<Content><fmt:message key="HomePage.Initiate.Loan.Lead.Sub"/></Content>
					<Style>Type1Text2</Style>
				</LeadOriginText2>
			</List>
		</ComboList>
	</LEADORIGIN>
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
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>secondaryPanel</Style>
	</SampleDivStart>
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<mba:menuAccess menuid="UM-REG,UM-View,UM-EDIT,UM-SUSP,UM-UNLOCK,UM-UNSUSP,UM-DEREG,UM-RESPIN">
			<List>
				<AgentMgmt>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_UserMgmtRq</mba:url>
					<Content><fmt:message key="HomePage.Agent.Management"/></Content>
					<Style>userMgmtHomeStyle</Style>
				</AgentMgmt>
			</List>
			</mba:menuAccess>
			<List>
				<Profile>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_MyProfileRq</mba:url>
					<Content><fmt:message key="HomePage.My.Profile"/></Content>
					<Style>myProfileHomeStyle</Style>
				</Profile>
			</List>
			
			<List>
				<Reports>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_ReportsHomePage</mba:url>
					<Content><fmt:message key="HomePage.Reports"/></Content>
					<Style>reportsHomeStyle</Style>
				</Reports>
			</List>
			<mba:menuAccess menuid="WT-A2W,WT-W2A,WT-W2W,WI-BAL">
			<List>
				<WalletMgmt>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_WalletManagement</mba:url>
					<Content><fmt:message key="HomePage.Wallet.Management"/></Content>
					<Style>walletMgmtHomeStyle</Style>
				</WalletMgmt>
			</List>
			</mba:menuAccess>
			<List>
				<Contact>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_ContactUsRq</mba:url>
					<Content><fmt:message key="HomePage.Contact.Us"/></Content>
					<Style>contactUsHomeStyle</Style>
				</Contact>
			</List>
			<List>
				<Help>
					<Type>HyperlinkDisplay</Type>
					<mba:url>AB_HelpPageRq</mba:url>
					<Content><fmt:message key="HomePage.Help"/></Content>
					<Style>helpHomeStyle</Style>
				</Help>
			</List>
		</ComboList>
		
</Combo1>
<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<mba:mbparam/>
 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_HomePage>