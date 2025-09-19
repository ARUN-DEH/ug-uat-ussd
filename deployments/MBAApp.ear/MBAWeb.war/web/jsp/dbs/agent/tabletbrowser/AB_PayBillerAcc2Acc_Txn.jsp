<%@ include file="AB_IncludeImports.jsp"%>
<AB_PayBillerAcc2Acc_Txn>	
	<mba:set var="title"><fmt:message key='HomePage.Pay.Biller'/></mba:set>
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
		<Content><fmt:message key="PayBiller.Acc2Acc"/></Content>
	</Label>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<jsp:include page="AB_Account_BreadCrumb_Step2.jsp">
		<jsp:param name="title" value="bc_payBiller"/>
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
					<Content><fmt:message key="PayBiller.FromAccount"/></Content>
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
	
	<Billers_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Billers_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="PayBiller.ListOfBillers"/></Content>
				</Billers_lbl>
				<Billers>
					<Type>Options</Type>
					<Rqd>False</Rqd>
					<Options>
						<Option>
							<Content><fmt:message key="Select.Select"/></Content>
							<Value>-1</Value>
							<Selected>1</Selected>
						</Option>
						<mba:set var="billers"><mbaParams:value key="Billers"/></mba:set>
						<mba:forEach items="${ValueObject6}" var="ids">
							<Option>
								<mba:if test="${billers eq ids.billerId}">
                					<Selected>1</Selected>
                				</mba:if>
								<Content><mba:out value="${ids.billerName}"/></Content>
								<Value><mba:out value="${ids.billerId}"/></Value>
							</Option> 
						</mba:forEach> 
					</Options>	
				</Billers>
			</List>
		</ComboList>
	</Billers_div>
	
	<BillerRef_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<BillerRef_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="PayBiller.BillerReference"/></Content>
				</BillerRef_lbl>
				<BID>
					<Type>Text</Type>
					<Size>25</Size>
					<Value><mbaParams:value key="BID"/></Value>
				</BID>
			</List>
		</ComboList>
	</BillerRef_div>
	
	
			
	<Amount_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Amount_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="PayBiller.BillAmount"/></Content>
				</Amount_lbl>
					<Amount_lbl1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Amount_lbl1>
				<Amount>
					<Type>Text</Type>
					<Size>17</Size>
					<Value><mbaParams:value key="Amount"/></Value>
					<InputFieldStyle>currencyStyle</InputFieldStyle>
				</Amount>
			</List>
		</ComboList>
	</Amount_div>
	<AmountCC>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
	</AmountCC>		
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
	
</AB_PayBillerAcc2Acc_Txn>