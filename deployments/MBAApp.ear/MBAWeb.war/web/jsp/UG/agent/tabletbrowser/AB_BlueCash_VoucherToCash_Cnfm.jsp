<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${VOUCHER_PIN ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<AB_BlueCash_VoucherToCash_Cnfm>
	  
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
		<Content><fmt:message key="Voucher.VoucherToCash"/></Content>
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
		<Style>doubleCoulumnHeader</Style>
	</SampleDivStart>
	<Beneficiary_Details>
		<Type>Display</Type>
		<Content><fmt:message key="BlueCash.BeneficiaryDetails"/></Content>
	</Beneficiary_Details>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar</Style>
	</SampleDivStart>
	<BeneficiaryName>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<BeneficiaryName_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="BlueCash.BeneficiaryName"/></Content>
			</BeneficiaryName_lbl>
			<BeneficiaryName>
				<Type>Display</Type>	
				<Content><mbaParams:value key="BeneficiaryName"/></Content>
			</BeneficiaryName>
		</List>
		</ComboList>
	</BeneficiaryName>
	
	<BeneficiaryIDType>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<BeneficiaryID_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="BlueCash.BeneficiaryIdType"/></Content>
			</BeneficiaryID_lbl>
			<mba:set var="uidtype"><mbaParams:value key="BIDType"/></mba:set>
			<mba:forEach items="${ValueObject8}" var="ids">
			<mba:if test="${ids.name eq uidtype}">
			<BIDType>
				<Type>Display</Type>
				<Content><mba:out value="${ids.description}"/></Content>
			</BIDType>
			</mba:if>
			</mba:forEach>
		</List>
		</ComboList>
	</BeneficiaryIDType>
	
	<BeneficiaryID>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<BeneficiaryID_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="BlueCash.BeneficiaryID"/></Content>
			</BeneficiaryID_lbl>
			<BeneficiaryID>
				<Type>Display</Type>	
				<Content><mbaParams:value key="BeneficiaryID"/></Content>
			</BeneficiaryID>
		</List>
		</ComboList>
	</BeneficiaryID>
	
	<BeneficiaryMob>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<BeneficiaryMob_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="CashDepositTxn.BeneficiaryMobileNo"/></Content>
			</BeneficiaryMob_lbl>
			<BeneficiaryMobile>
				<Type>Display</Type>
				<Content><mba:out value="${COUNTRY_CODE}"/><mbaParams:value key="BeneficiaryMobileNo"/></Content>	
				<Style>currencyStyleShort</Style>		
			</BeneficiaryMobile>
		</List>
		</ComboList>
	</BeneficiaryMob>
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
		<Style>doubleCoulumnHeader</Style>
	</SampleDivStart>
	<Beneficiary_Details>
		<Type>Display</Type>
		<Content><fmt:message key="BlueCash.VoucherDetails"/></Content>
	</Beneficiary_Details>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar</Style>
	</SampleDivStart>
	
	<VoucherCode>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<VoucherCode_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="BlueCash.VoucherCode"/></Content>
			</VoucherCode_lbl>
			<VoucherCode>
				<Type>Display</Type>	
				<Content><mbaParams:value key="VoucherCode"/></Content>	
			</VoucherCode>
		</List>
		</ComboList>
	</VoucherCode>
	
	<VoucherAmt>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<VoucherAmt_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="BlueCash.VoucherToVASVoucher.VoucherAmt"/></Content>
			</VoucherAmt_lbl>
			<Amount_lbl1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
					<Style>currencyCodeStyle</Style>
			</Amount_lbl1>
			<VoucherAmt>
				<Type>Display</Type>
				<Content>${ValueObject1.amount}</Content>	
				<Style>currencyStyleShort</Style>			
			</VoucherAmt>
		</List>
		</ComboList>
	</VoucherAmt>
	
	<VoucherPin>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<VoucherPin_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="VoucherToAirtimeVoucherTopUp.VoucherPin"/></Content>
			</VoucherPin_lbl>
			<VoucherPin>
				<Type>Password</Type>	
				<Size>6</Size>
				<Value><mbaParams:value key="VoucherPin"/></Value>
			</VoucherPin>
		</List>
		</ComboList>
	</VoucherPin>
		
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

</AB_BlueCash_VoucherToCash_Cnfm>
</mba:otherwise>
</mba:choose>
