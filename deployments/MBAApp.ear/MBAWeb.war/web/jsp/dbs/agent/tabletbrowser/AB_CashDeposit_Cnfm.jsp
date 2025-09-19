<%@ include file="AB_IncludeImports.jsp"%>
<AB_CashDeposit_Cnfm>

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
	
	<jsp:include page="AB_Cash_BreadCrumb_Step2.jsp">
		<jsp:param name="title" value="bc_cashDep"/>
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
	
	<Beneficiary_Acc>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Beneficiary_Acc_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="CashDepositTxn.BeneficiaryAccountNumber"/></Content>
				</Beneficiary_Acc_lbl>
				<Beneficiary_Acc_txt>
					<Type>Display</Type>
					<Content><mbaParams:value key="UniqueIdentifier"/></Content>
				</Beneficiary_Acc_txt>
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
				<Beneficiary_Ref_txt>
					<Type>Display</Type>
					<Content><mbaParams:value key="BeneficiaryReference"/></Content>
				</Beneficiary_Ref_txt>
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
				<Beneficiary_Mob_txt>
					<Type>Display</Type>
					<Content><mba:out value="${COUNTRY_CODE}"/><mbaParams:value key="BeneficiaryMobileNo"/></Content>
				</Beneficiary_Mob_txt>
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
					<Type>Display</Type>
					<Content><mbaParams:value key="Amount"/></Content>
					<Style>currencyStyleShort</Style>
				</Amount>
			</List>
		</ComboList>
	</AmountPanel>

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
				<Depositor_Name_txt>
					<Type>Display</Type>
					<Content><mbaParams:value key="DepositorName"/></Content>
				</Depositor_Name_txt>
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
				<Depositor_Mob_txt>
					<Type>Display</Type>
					<Content><mba:out value="${COUNTRY_CODE}"/><mbaParams:value key="DepositorMobileNo"/></Content>
				</Depositor_Mob_txt>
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
		<Style>doubleColumnDelMechDiv</Style>
	</SampleDivStart>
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
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Back"/></Value>
					<ValidationEnabled>False</ValidationEnabled> 
					<Style>continueButton</Style>
				</Back>
				<Continue>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Confirm"/></Value>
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

</AB_CashDeposit_Cnfm>