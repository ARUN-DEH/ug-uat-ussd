<%@ include file="AB_IncludeImports.jsp"%>
<AB_BlueCash_CashToVoucher_Txn>	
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
		<Content><fmt:message key="Voucher.CashToVoucher"/></Content>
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
		<jsp:param name="title" value="bc_vouchers"/>
	</jsp:include>
	<%@ include file="AB_Error.jsp"%>
		
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnMainDiv</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnDiv reg</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar</Style>
	</SampleDivStart>
	<IssuerName_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<IssuerName_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.DepositorName"/></Content>
				</IssuerName_lbl>
				<IssuerName>
					<Type>Text</Type>
					<Size>35</Size>
					<Value><mbaParams:value key="IssuerName"/></Value>
				</IssuerName>
			</List>
		</ComboList>
	</IssuerName_div>
	
	<IdentificationType_Div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<IdentificationType_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.DepositorIDType"/></Content>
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
								<Content><mba:out value="${loandt.description}"/></Content>
								<Value><mba:out value="${loandt.name}"/></Value>
							</Option>
                		 </mba:forEach>	
					</Options>	
				</IdentificationType>
			</List>
		</ComboList>
	</IdentificationType_Div>
	
	<IssuerId_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<IssuerId_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.DepositorID"/></Content>
				</IssuerId_lbl>
				<IssuerId>
					<Type>Text</Type>
					<Size>25</Size>
					<Value><mbaParams:value key="IssuerId"/></Value>
				</IssuerId>
			</List>
		</ComboList>
	</IssuerId_div>
	
	<IssuerMobileNo_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<IssuerMobileNo_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.DepositorMobile"/></Content>
				</IssuerMobileNo_lbl>
				<Country_code>
					<Type>Display</Type>
					<Content><mba:out value="${COUNTRY_CODE}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Country_code>				
				<CUST_MSISDN>
					<Type>Text</Type>
					<Size>8</Size>
					<Value><mbaParams:value key="CUST_MSISDN"/></Value>
					<InputFieldStyle>currencyStyleShort</InputFieldStyle>
				</CUST_MSISDN>
			</List>
		</ComboList>
	</IssuerMobileNo_div>
<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnDiv reg</Style>
	</SampleDivStart>
	

	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar</Style>
	</SampleDivStart>
	
	<BeneficiaryMobileNo_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<BeneficiaryMobileNo_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.BeneficiaryMobile"/></Content>
					<Style>labelText</Style>
				</BeneficiaryMobileNo_lbl>
				<Country_code>
					<Type>Display</Type>
					<Content><mba:out value="${COUNTRY_CODE}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Country_code>					
				<BeneficiaryMobileNo>
					<Type>Text</Type>
					<Size>8</Size>
					<Value><mbaParams:value key="BeneficiaryMobileNo"/></Value>
					<InputFieldStyle>currencyStyleShort</InputFieldStyle>
				</BeneficiaryMobileNo>
			</List>
		</ComboList>
	</BeneficiaryMobileNo_div>
	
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
					<InputFieldStyle>currencyStyleShort</InputFieldStyle>
				</Amount>
			</List>
		</ComboList>
	</Amount_div>
	<AmountCC>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
	</AmountCC>	
	<mba:set var="selected"><mbaParams:value key="IDProof"/></mba:set>
	<IDProofCheck>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>	
			<IDProof> 
				<Type word-wrap="True">CheckBox</Type> 
				<DisplayStyle>C</DisplayStyle>
				<DisplayType>FilteredList</DisplayType> 
				<Options>
					<Option>
						<Content><fmt:message key="BlueCash.IDProof"/></Content>
						<mba:if test="${selected eq 'YES'}">
							<Checked>1</Checked>
						</mba:if>
						<Value>YES</Value>
					</Option>
					<InputFieldStyle>vouchersCheckBoxStyle</InputFieldStyle>
				</Options>
			</IDProof>
		</List>		
		</ComboList>		
	</IDProofCheck>	
	<mba:set var="selected"><mbaParams:value key="Charges"/></mba:set>
	<ChargesCheck>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>	
			<Charges> 
				<Type word-wrap="True">CheckBox</Type> 
				<DisplayStyle>C</DisplayStyle>
				<DisplayType>FilteredList</DisplayType> 
				<Options>
					<Option>
						<Content><fmt:message key="BlueCash.Charges"/></Content>
						<mba:if test="${selected eq 'YES'}">
							<Checked>1</Checked>
						</mba:if>
						<Value>YES</Value>
					</Option>
				</Options>
				<InputFieldStyle>vouchersCheckBoxStyle</InputFieldStyle>
			</Charges>
		</List>		
		</ComboList>		
	</ChargesCheck>	
		<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>clearBoth</Style>
	</SampleDivStart>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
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
	
</AB_BlueCash_CashToVoucher_Txn>