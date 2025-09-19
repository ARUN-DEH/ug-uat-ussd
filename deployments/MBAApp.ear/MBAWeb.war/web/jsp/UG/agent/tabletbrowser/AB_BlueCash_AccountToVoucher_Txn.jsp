<%@ include file="AB_IncludeImports.jsp"%>
<AB_BlueCash_AccountToVoucher_Txn>	
		<mba:set var="title"><fmt:message key='HomePage.Vouchers'/></mba:set>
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
		<Content><fmt:message key="Voucher.AccountToVoucher"/></Content>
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
		<jsp:param name="title" value="bc_vouchers"/>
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
					<Content><fmt:message key="BlueCash.FromAccount"/></Content>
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
	
	<MobileNo_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<MobileNo_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.BeneficiaryMobile"/></Content>
				</MobileNo_lbl>
				<Country_code>
					<Type>Display</Type>
					<Content><mba:out value="${COUNTRY_CODE}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Country_code>	
				<BeneficiaryMobileNo>
					<Type>Text</Type>
					<Size>8</Size>
					<Value><mbaParams:value key="BeneficiaryMobileNo"/></Value>
					<InputFieldStyle>currencyStyle</InputFieldStyle>
				</BeneficiaryMobileNo>
			</List>
		</ComboList>
	</MobileNo_div>
	
	<Amount_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Amount_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.Amount"/></Content>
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
	
	<mba:set var="selected"><mbaParams:value key="Charges"/></mba:set>
	<ChargesCheck>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>	
			<Charges> 
				<Type word-wrap="True">CheckBox</Type> 
				<DisplayStyle>C</DisplayStyle>
				<DisplayType>FilteredList</DisplayType> 
				<InputFieldStyle>vouchersCheckBoxStyle</InputFieldStyle>
				<Options>
					<Option>
						<Content><fmt:message key="BlueCash.Charges"/></Content>
						<mba:if test="${selected eq 'YES'}">
							<Checked>1</Checked>
						</mba:if>
						<Value>YES</Value>
					</Option>
				</Options>
			</Charges>
		</List>		
		</ComboList>		
	</ChargesCheck>	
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
</AB_BlueCash_AccountToVoucher_Txn>