<%@ include file="AB_IncludeImports.jsp"%>
<AB_LoanLead_Txn>	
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
	<jsp:include page="AB_Cash_BreadCrumb_Step1.jsp">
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
						<Type>Text</Type>
						<Size>56</Size>
						<Value><mbaParams:value key="FirstName"/></Value>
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
						<Type>Text</Type>
						<Size>56</Size>
						<Value><mbaParams:value key="LastName"/></Value>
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
					<Country_code>
						<Type>Display</Type>
						<Content><mba:out value="${COUNTRY_CODE}"/></Content>
						<Style>currencyCodeStyle</Style>
					</Country_code>	
					<CUST_MSISDN>
						<Type>Number</Type>
						<Size>10</Size>
						<InputFieldStyle>currencyStyle</InputFieldStyle>
						<Value><mbaParams:value key="MobileNumber"/></Value>
					</CUST_MSISDN>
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
					 <IdentificationType>
						<Type>Options</Type>
						<Rqd>False</Rqd>
						<Options>
							<Option>
								<Content><fmt:message key="Select.Select"/></Content>
								<Value>-1</Value>
								<Selected>1</Selected>
							</Option>
							<mba:set var="loantype"><mbaParams:value key="IdentificationType"/></mba:set>
							<mba:forEach items="${ValueObject8}" var="loandt">
	                			<Option>
	                				<mba:if test="${loantype eq loandt.name}">
	                					<Selected>1</Selected>
	                				</mba:if>
									<Content><mba:out value="${loandt.name}"/></Content>
									<Value><mba:out value="${loandt.name}"/></Value>
								</Option>
	                		 </mba:forEach>	
						</Options>	
					</IdentificationType>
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
					<IdentificationNo>
						<Type>Text</Type>
						<Size>25</Size>
						<Value><mbaParams:value key="IdentificationNo"/></Value>
					</IdentificationNo>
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
					<AccountType>
						<Type>Options</Type>
						<Rqd>False</Rqd>
						<Options>
							<Option>
								<Content><fmt:message key="Select.Select"/></Content>
								<Value>-1</Value>
								<Selected>1</Selected>
							</Option>
							<mba:set var="loantype"><mbaParams:value key="AccountType"/></mba:set>
							<mba:forEach items="${ValueObject7}" var="loandt">
	                			<Option>
	                				<mba:if test="${loantype eq loandt.name}">
	                					<Selected>1</Selected>
	                				</mba:if>
									<Content><mba:out value="${loandt.name}"/></Content>
									<Value><mba:out value="${loandt.name}"/></Value>
								</Option>
	                		 </mba:forEach>	
						</Options>	
					</AccountType>
				</List>
			</ComboList>
		</AccountType_Div>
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
			<Type>DIVStart</Type>
			<Value>Line1</Value>
		</Line1>
		<Line1>
			<Type>DIVStart</Type>
			<Value>Line1</Value>
		</Line1>
	<mba:mbparam/>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
</AB_LoanLead_Txn>