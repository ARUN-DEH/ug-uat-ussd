<%@ include file="AB_IncludeImports.jsp"%>
<AB_AccountsBalanceEnquiry_Txn>	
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
	
	<jsp:include page="AB_AccountBalance_BreadCrumb_Step2.jsp">
		<jsp:param name="title" value="bc_accounts"/>
	</jsp:include>
	
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar</Style>
	</SampleDivStart>
	<%@ include file="AB_Error.jsp"%>
	
	<SelectAccount>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Account_Type_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Accounts.SelectAccount"/></Content>
				</Account_Type_lbl>
				<FromAccount>
					<Type>Options</Type>
					<Rqd>False</Rqd>
					<Options>
						<Option>
							<Content><fmt:message key="Select.Select"/></Content>
							<Value>-1</Value>
							<Selected>1</Selected>
						</Option>
						<mba:set var="account"><mbaParams:value key="FromAccount"/></mba:set>
						<mba:forEach items="${sessionScope.AccountsVO}" var="accounts">
							<Option>
                				<mba:if test="${account eq accounts.value.acctIndex}">
	                					<Selected>1</Selected>
	                				</mba:if>
								<Content><mba:out value="${accounts.value.maskedAcctNumber}"/></Content>
								<Value><mba:out value="${accounts.key}"/></Value>
							</Option>
						 </mba:forEach>	
					</Options>	
				</FromAccount>
			</List>
		</ComboList>
	</SelectAccount>
		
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
					<ValidationEnabled>False</ValidationEnabled> 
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
					<ValidationEnabled>False</ValidationEnabled>
					<Style>cancelButton</Style>
				</Cancel>
			</List>
		</ComboList>
	</ButtonPanel>
	
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
		
	<mba:mbparam/>
 	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
 	
 
</AB_AccountsBalanceEnquiry_Txn>