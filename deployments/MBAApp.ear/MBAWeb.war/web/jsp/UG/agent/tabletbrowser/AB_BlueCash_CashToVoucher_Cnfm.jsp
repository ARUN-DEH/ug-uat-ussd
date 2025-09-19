<%@ include file="AB_IncludeImports.jsp"%>
<AB_BlueCash_CashToVoucher_Cnfm>	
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
	<jsp:include page="AB_Cash_BreadCrumb_Step2.jsp">
		<jsp:param name="title" value="bc_vouchers"/>
	</jsp:include>
	<%@ include file="AB_Error.jsp"%>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnMainDiv</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnCnfScreenDiv</Style>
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
					<Type>Display</Type>
					<Content><mbaParams:value key="IssuerName"/></Content>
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
				
				<mba:set var="IdentificationType"><mbaParams:value key="IdentificationType"/></mba:set>
				<mba:forEach items="${ValueObject8}" var="loandt">
                <mba:if test="${loandt.name eq IdentificationType}">		
				<IdentificationType>
					<Type>Display</Type>	
					<Content><mba:out value="${loandt.description}"/></Content>
				</IdentificationType>
				</mba:if>
				</mba:forEach>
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
					<Type>Display</Type>	
					<Content><mbaParams:value key="IssuerId"/></Content>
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
				<IssuerMobileNo>
					<Type>Display</Type>	
					<Content><mba:out value="${COUNTRY_CODE}"/><mbaParams:value key="CUST_MSISDN"/></Content>
					<Style>currencyStyleShort</Style>							
				</IssuerMobileNo>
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
		<Style>doubleColumnCnfScreenDiv</Style>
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
				</BeneficiaryMobileNo_lbl>
				<BeneficiaryMobileNo>
					<Type>Display</Type>	
					<Content><mba:out value="${COUNTRY_CODE}"/><mbaParams:value key="BeneficiaryMobileNo"/></Content>
					<Style>currencyStyleShort</Style>							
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
					<Content><fmt:message key="BlueCash.VoucherAmt"/></Content>
				</Amount_lbl>
				<Amount_lbl1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Amount_lbl1>
				<Amount>
					<Type>Display</Type>	
					<Content><mbaParams:value key="Amount"/></Content>
					<Style>currencyStyleShort</Style>								
				</Amount>
			</List>
		</ComboList>
	</Amount_div>
	
	<VoucherAmount_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<VoucherAmount_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.Voucher.Charges"/></Content>
				</VoucherAmount_lbl>
				<Amount_lbl1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Amount_lbl1>
				<VoucherAmount>
					<Type>Display</Type>	
					<Content><mba:out value="${ValueObject2.charges}"/></Content>
					<Style>currencyStyleShort</Style>								
				</VoucherAmount>
			</List>
		</ComboList>
	</VoucherAmount_div>	
	
	<VoucherTransferCharges_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<VoucherTransferCharges_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.Voucher.TransferCharges"/></Content>
				</VoucherTransferCharges_lbl>
				<Amount_lbl1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Amount_lbl1>
				<mba:set var="amt"><mbaParams:value key="Amount"/></mba:set>
				<mba:set var="charges"><mba:out value="${ValueObject2.charges}"/></mba:set>
				<VoucherTransferCharges>
					<Type>Display</Type>	
					<Content><mba:out value="${amt+charges}"/></Content>
					<Style>currencyStyleShort</Style>								
				</VoucherTransferCharges>
			</List>
		</ComboList>
	</VoucherTransferCharges_div>	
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
		<Style>doubleColumnDelMechDiv</Style>
	</SampleDivStart>
	<%@ include file="AB_DeliveryMechanism2.jsp"%>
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
	
</AB_BlueCash_CashToVoucher_Cnfm>