<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${VOUCHER_COUNT ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 	
<AB_BlueCash_VoucherToAccount_Txn>
		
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
		<Content><fmt:message key="Voucher.VoucherToAccount"/></Content>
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
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar</Style>
	</SampleDivStart>	
	<%@ include file="AB_Error.jsp"%>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>voucherHeader</Style>
	</SampleDivStart>
	<BeneficiaryTitle>
		<Type>StructuredCombo</Type>
		<List>
			<BillerList_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="BlueCash.BeneficiaryDetails"/></Content>
			</BillerList_lbl>				
		</List>
	</BeneficiaryTitle>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<BeneficiaryIDType>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<BeneficiaryID_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="BlueCash.BeneficiaryIdType"/></Content>
			</BeneficiaryID_lbl>
			<BIDType>
				<Type>Options</Type>
				
				<Options>
					<Option>
						<Content><fmt:message key="Select.Select"/></Content>
						<Value>-1</Value>
						<Selected>1</Selected>
					</Option>
					<mba:set var="uidtype"><mbaParams:value key="BIDType"/></mba:set>
					<mba:forEach items="${ValueObject8}" var="ids">
						<Option>
							<mba:if test="${uidtype eq ids.name}">
               					<Selected>1</Selected>
               				</mba:if>
							<Content><mba:out value="${ids.description}"/></Content>
							<Value><mba:out value="${ids.name}"/></Value>
						</Option> 
					</mba:forEach> 
				</Options>
			</BIDType>
		</List>
		</ComboList>
	</BeneficiaryIDType>
	
	<UniqueIdentifierType>
	<Type>HiddenDisplay</Type>
	<Content>ACNO</Content>
	</UniqueIdentifierType>
	
	<AmountCC>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
	</AmountCC>	
	<BeneficiaryID>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<BeneficiaryID_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="BlueCash.BeneficiaryID"/></Content>
			</BeneficiaryID_lbl>
			<BeneficiaryID>
				<Type>Text</Type>	
				<Value><mbaParams:value key="BeneficiaryID"/></Value>
				<Size>15</Size>
			</BeneficiaryID>
		</List>
		</ComboList>
	</BeneficiaryID>
	
	<BeneficiaryAcc>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<BeneficiaryAcc_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="CashDepositTxn.BeneficiaryAccountNumber"/></Content>
			</BeneficiaryAcc_lbl>
			<UniqueIdentifier>
				<Type>Text</Type>
				<Size>16</Size>	
				<Value><mbaParams:value key="UniqueIdentifier"/></Value>
			</UniqueIdentifier>
		</List>
		</ComboList>
	</BeneficiaryAcc>

	<BeneficiaryMob>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<BeneficiaryMob_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="BlueCash.BeneficiaryMobile"/></Content>
			</BeneficiaryMob_lbl>
			<Country_code>
				<Type>Display</Type>
				<Content><mba:out value="${COUNTRY_CODE}"/></Content>
				<Style>currencyCodeStyle</Style>
			</Country_code>	
			<BeneficiaryMobileNo>
				<Type>Text</Type>	
				<Size>10</Size>
				<Value><mbaParams:value key="BeneficiaryMobileNo"/></Value>
				<InputFieldStyle>currencyStyle</InputFieldStyle>					
			</BeneficiaryMobileNo>
		</List>
		</ComboList>
	</BeneficiaryMob>
	
	<VoucherCode>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<VoucherCode_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="BlueCash.VoucherCode"/></Content>
			</VoucherCode_lbl>
			<VoucherCode>
				<Type>Number</Type>
				<Size>15</Size>		
				<Value><mbaParams:value key="VoucherCode"/></Value>			
			</VoucherCode>
		</List>
		</ComboList>
	</VoucherCode>
	
	<mba:set var="selected"><mbaParams:value key="CheckBox2"/></mba:set>	
	<IDProofCheck>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>	
			<IDProof> 
				<Type word-wrap="True">CheckBox</Type> 
				<DisplayStyle>C</DisplayStyle>
				<DisplayType>FilteredList</DisplayType> 
				<InputFieldStyle>StyleClass</InputFieldStyle>
				<MandatoryFieldStyle>clsMandatory</MandatoryFieldStyle> <Cell1Width>30</Cell1Width>
				<Cell2Width>100</Cell2Width> 
				<Options>
					<Option>
						<Content><fmt:message key="BlueCash.IDProof"/></Content>
						<mba:if test="${selected eq '1'}">
							<Checked>1</Checked>
						</mba:if>
						<Value>1</Value>
					</Option>
				</Options>
			</IDProof>
		</List>	
		</ComboList>			
	</IDProofCheck>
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
	
</AB_BlueCash_VoucherToAccount_Txn>
</mba:otherwise>
</mba:choose>
