<%@ include file="AB_IncludeImports.jsp"%>
<AB_AccountsBalanceEnquiry_Cmpl>
<mba:set var="title"><fmt:message key='HomePage.Accounts'/></mba:set>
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
		<Content><fmt:message key="Accounts.BalanceEnquiry"/></Content>
	</Label>	
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<jsp:include page="AB_AccountBalance_BreadCrumb_Step4.jsp">
		<jsp:param name="title" value="bc_accounts"/>
	</jsp:include>
	
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar</Style>
	</SampleDivStart>
	<FromAccount_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>	
				<Label>
					<Type>Display</Type>
					<Content><fmt:message key="Accounts.SelectedAccount"/></Content>
				</Label>
				<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
				<Label>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/></Content>
				</Label>
			</List>
		</ComboList>
	</FromAccount_div>
	
	<BookBalance>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>		
				<Label>
					<Type>Display</Type>
					<Content><fmt:message key="Accounts.LedgerBalance"/></Content>
				</Label>
				<Label>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject1.currencyCode}"/> <mba:out value="${ValueObject1.ledgerBalance}"/></Content>
				</Label>
			</List>
		</ComboList>
	</BookBalance>
	
	<AvailableBalance>
		<Type>StructuredCombo</Type>
		<ComboList>	
			<List>	
				<Label>
					<Type>Display</Type>
					<Content><fmt:message key="Accounts.AvailableBalance"/></Content>
				</Label>
				<Label>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject1.currencyCode}"/> <mba:out value="${ValueObject1.availableBalance}"/></Content>
				</Label>
			</List>
		</ComboList>
	</AvailableBalance>
	
	<Date>
		<Type>StructuredCombo</Type>
		<ComboList>	
			<List>	
				<Label>
					<Type>Display</Type>
					<Content><fmt:message key="Accounts.Date"/></Content>
					<Style>labelText</Style>
				</Label>
				
				<Label>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject1.date}"/></Content>
					<Style>labelField</Style>
				</Label>
			</List>
		</ComboList>
	</Date>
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
				<Ok>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.OK"/></Value>
					<Style>continueButton</Style>
				</Ok>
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
</AB_AccountsBalanceEnquiry_Cmpl>
