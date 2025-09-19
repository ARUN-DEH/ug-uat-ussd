<%@ include file="AB_IncludeImports.jsp"%>
<AB_LoanLead_Cnfm>	
	<mba:set var="title"><fmt:message key='HomePage.Initiate.Loan.Lead'/></mba:set>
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
		<Content><fmt:message key="HomePage.Initiate.Loan.Lead"/></Content>
	</Label>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<jsp:include page="AB_Cash_BreadCrumb_Step2.jsp">
		<jsp:param name="title" value="bc_loanLead"/>
	</jsp:include>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar</Style>
	</SampleDivStart>	
	<%@ include file="AB_Error.jsp"%>
	<FirstName_div>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<FirstName_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="Loan.Lead.First.Name"/></Content>
					</FirstName_lbl>
					<FirstName>
						<Type>Display</Type>
						<Content><mbaParams:value key="FirstName"/></Content>
					</FirstName>
				</List>
			</ComboList>
		</FirstName_div>
		<LastName_div>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<LastName_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="Loan.Lead.Last.Name"/></Content>
					</LastName_lbl>
					<LastName>
						<Type>Display</Type>
						<Content><mbaParams:value key="LastName"/></Content>
					</LastName>
				</List>
			</ComboList>
		</LastName_div>
		<MobileNo_div>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<MobileNo_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="Loan.Lead.Mobile.Number"/></Content>
					</MobileNo_lbl>
					<MobileNumber>
						<Type>Display</Type>
						<Content><mba:out value="${COUNTRY_CODE}"/><mbaParams:value key="MobileNumber"/></Content>
					</MobileNumber>
				</List>
			</ComboList>
		</MobileNo_div>
		<IdentificationType_Div>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<IdentificationType_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="LoanLead.IdentificationType"/></Content>
					</IdentificationType_lbl>
					<IdentificationType_Value>
						<Type>Display</Type>	
						<Content><mbaParams:value key="IdentificationType"/></Content>
					</IdentificationType_Value>
				</List>
			</ComboList>
		</IdentificationType_Div>
		
		<IdentificationNo_div>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<IdentificationNo_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="LoanLead.IdentificationNumber"/></Content>
					</IdentificationNo_lbl>
					<IdentificationNo_Value>
						<Type>Display</Type>	
						<Content><mbaParams:value key="IdentificationNo"/></Content>
					</IdentificationNo_Value>
				</List>
			</ComboList>
		</IdentificationNo_div>
		<AccountType_Div>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<AccountType_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="LoanLead.AccountType"/></Content>
					</AccountType_lbl>
					<AccountType_Value>
						<Type>Display</Type>	
						<Content><mbaParams:value key="AccountType"/></Content>
					</AccountType_Value>
				</List>
			</ComboList>
		</AccountType_Div>
	<%@ include file="AB_DeliveryMechanism.jsp"%> 
		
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
						<Value><fmt:message key="Button.Back"/></Value>
						<DisplayType>Submit</DisplayType>
						<ValidationEnabled>False</ValidationEnabled> 
						<Style>continueButton</Style>
					</Back>
					<Continue>
						<Type>Button</Type>
						<Value><fmt:message key="Button.Continue"/></Value>
						<DisplayType>Submit</DisplayType>
						<Style>continueButton</Style>
					</Continue>
					 <Cancel>
						<Type>Button</Type>
						<Value><fmt:message key="Button.Cancel"/></Value>
						<DisplayType>Submit</DisplayType>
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

</AB_LoanLead_Cnfm>

