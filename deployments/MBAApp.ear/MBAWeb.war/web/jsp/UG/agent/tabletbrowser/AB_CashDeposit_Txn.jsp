<%@ include file="AB_IncludeImports.jsp"%>
<AB_CashDeposit_Txn>

	<mba:set var="title"><fmt:message key='HomePage.Cash.Deposit'/></mba:set>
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
		<Content><fmt:message key="HomePage.Cash.Deposit"/></Content>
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
		<jsp:param name="title" value="bc_cashDep"/>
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
		<Style>doubleCoulumnHeader</Style>
	</SampleDivStart>
	<Beneficiary_Details>
		<Type>Display</Type>
		<Content><fmt:message key="CashDepositTxn.BeneficiaryDetails"/></Content>
	</Beneficiary_Details>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar</Style>
	</SampleDivStart>
	
	<UniqueIdentifierType>
	<Type>HiddenDisplay</Type>
	<Content>ACNO</Content>
	</UniqueIdentifierType>
	
	<Beneficiary_Acc>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Beneficiary_Acc_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="CashDepositTxn.BeneficiaryAccountNumber"/></Content>
				</Beneficiary_Acc_lbl>
				<UniqueIdentifier>
					<Type>Text</Type>
					<Size>16</Size>
					<Value><mbaParams:value key="UniqueIdentifier"/></Value>
				</UniqueIdentifier>
			</List>
		</ComboList>
	</Beneficiary_Acc>
	
	<Beneficiary_Ref>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Beneficiary_Ref_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="CashDepositTxn.BeneficiaryReference"/></Content>
				</Beneficiary_Ref_lbl>
				<BeneficiaryReference>
					<Type>Text</Type>
					<Size>50</Size>
					<Value><mbaParams:value key="BeneficiaryReference"/></Value>
				</BeneficiaryReference>
			</List>
		</ComboList>
	</Beneficiary_Ref>
	
	<Beneficiary_Mob>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Beneficiary_Mob_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="CashDepositTxn.BeneficiaryMobileNo"/></Content>
				</Beneficiary_Mob_lbl>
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
	</Beneficiary_Mob>
	
	<AmountPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<AmountLabel>
					<Type>Display</Type>
					<Content><fmt:message key="CashDepositTxn.Amount"/></Content>
				</AmountLabel>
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
	</AmountPanel>
	<AmountCC>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
	</AmountCC>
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
		<Style>doubleCoulumnHeader</Style>
	</SampleDivStart>
	<Beneficiary_Details>
		<Type>Display</Type>
		<Content><fmt:message key="CashDepositTxn.DepositorDetails"/></Content>
	</Beneficiary_Details>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar</Style>
	</SampleDivStart>
	
	<Depositor_Name>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Depositor_Name_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="CashDepositTxn.DepositorName"/></Content>
				</Depositor_Name_lbl>
				<DepositorName>
					<Type>Text</Type>
					<Size>160</Size>
					<Value><mbaParams:value key="DepositorName"/></Value>
				</DepositorName>
			</List>
		</ComboList>
	</Depositor_Name>
	
	<Depositor_Mob>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Depositor_Mob_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="CashDepositTxn.DepositorMobileNo"/></Content>
				</Depositor_Mob_lbl>
				<Country_code>
					<Type>Display</Type>
					<Content><mba:out value="${COUNTRY_CODE}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Country_code>
				<DepositorMobileNo>
					<Type>Text</Type>
					<Size>8</Size>
					<Value><mbaParams:value key="DepositorMobileNo"/></Value>
					<InputFieldStyle>currencyStyleShort</InputFieldStyle>
				</DepositorMobileNo>
			</List>
		</ComboList>
	</Depositor_Mob>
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
						<ValidationEnabled>False</ValidationEnabled>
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

</AB_CashDeposit_Txn>