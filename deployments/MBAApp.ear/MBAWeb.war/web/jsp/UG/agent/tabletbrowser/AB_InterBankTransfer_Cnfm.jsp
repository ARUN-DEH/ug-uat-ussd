<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<AB_InterBankTransfer_Cnfm>	
	<mba:set var="title"><fmt:message key='HomePage.Transfers'/></mba:set>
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
		<Content><fmt:message key="Transfer.InterBankTransfer"/></Content>
	</Label>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	</Line1>		
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
		<jsp:include page="AB_Account_BreadCrumb_Step3.jsp">
		<jsp:param name="title" value="bc_transfers"/>
	</jsp:include>
	<%@ include file="AB_Error.jsp"%>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>interBankFromAccount</Style>
	</SampleDivStart>
	
	<FromAccount_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<FromAccount_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.FromAccount"/></Content>
				</FromAccount_lbl>
				<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
				<FromAccount_Value>
					<Type>Display</Type>
					<mba:forEach items="${sessionScope.AccountsVO}" var="accounts">
							
                				<mba:if test="${FromAccount eq accounts.value.acctNumber}">
	                					<Content><mba:out value="${accounts.value.maskedAcctNumber}"/></Content>
	                				</mba:if>
							
						 </mba:forEach>	
				</FromAccount_Value>
			</List>
		</ComboList>
	</FromAccount_div>
	
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleCoulumnHeader</Style>
	</SampleDivStart>
	<Beneficiary_Details>
		<Type>Display</Type>
		<Content><fmt:message key="Transfer.BeneficiaryDetails"/></Content>
	</Beneficiary_Details>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
		
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>interBankCnfdoubleColumnMainDiv</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnDiv interBankCnfDoubleColumnDiv</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar ib</Style>
	</SampleDivStart>
		
	<Bank_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Bank_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.Bank"/></Content>
				</Bank_lbl>
				<mba:set var="bank"><mbaParams:value key="Bank"/></mba:set>
				<mba:forEach items="${ValueObject10}" var="banks">
				<mba:if test="${banks.name eq bank}">
				<Bank_Value>
					<Type>Display</Type>
					<Content><mba:out value="${banks.description}"/></Content>
				</Bank_Value>
				</mba:if>
				</mba:forEach>
			</List>
		</ComboList>
	</Bank_div>
	
	<ToAccount_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<ToAccount_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.ToAccount"/></Content>
				</ToAccount_lbl>
				<ToAccount_Value>
					<Type>Display</Type>	
					<Content><mbaParams:value key="ToAccount"/></Content>
				</ToAccount_Value>
			</List>
		</ComboList>
	</ToAccount_div>
	
	<BenName_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<BenName_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.BenificiaryName"/></Content>
				</BenName_lbl>
				<BenName>
					<Type>Display</Type>	
					<Content><mbaParams:value key="BenificiaryName"/></Content>
				</BenName>
			</List>
		</ComboList>
	</BenName_div>
	
	<Amount_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Amount_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.TransferAmount"/></Content>
				</Amount_lbl>
				<Amount_lbl1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Amount_lbl1>
				<Amount_Value>
					<Type>Display</Type>	
					<Content><mbaParams:value key="TransferAmount"/></Content>
					<InputFieldStyle>labelField</InputFieldStyle>								
				</Amount_Value>
			</List>
		</ComboList>
	</Amount_div>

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
		<Style>doubleColumnDiv interBankCnfDoubleColumnDiv</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar ib</Style>
	</SampleDivStart>
	<BankBr_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<BankBr_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.BankBranch"/></Content>
				</BankBr_lbl>
				<mba:set var="bankbr"><mbaParams:value key="BankBr"/></mba:set>
				<mba:forEach items="${ValueObject7}" var="bankBrs">
				<mba:if test="${bankBrs.name eq bankbr}">
				<BankBr_Value>
					<Type>Display</Type>
					<Content><mba:out value="${bankBrs.description}"/></Content>
				</BankBr_Value>
				</mba:if>
				</mba:forEach>
			</List>
		</ComboList>
	</BankBr_div>
	
	<Reference_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Reference_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.Reference"/></Content>
				</Reference_lbl>
				<Reference_Value>
					<Type>Display</Type>	
					<Content><mbaParams:value key="Reference"/></Content>
				</Reference_Value>
			</List>
		</ComboList>
	</Reference_div>
	
	<DepositorReference_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<DepositorReference_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.DepositorReference"/></Content>
				</DepositorReference_lbl>
				<DepositorReference_Value>
					<Type>Display</Type>	
					<Content><mbaParams:value key="DepositorReference"/></Content>
				</DepositorReference_Value>
			</List>
		</ComboList>
	</DepositorReference_div>
	<OTP_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<OTP_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="OTP"/></Content>
				</OTP_lbl>
				<OTP>
					<Type>Password</Type>	
					<Size>5</Size>
					<Value><mbaParams:value key="OTP"/></Value>
				</OTP>
			</List>
		</ComboList>
	</OTP_div>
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
		<Style>doubleColumnDelMechDiv interBankCnfDoubleColumnDelMechDiv</Style>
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
				<Confirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Confirm"/></Value>
					<Style>continueButton</Style>
				</Confirm>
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
	

</AB_InterBankTransfer_Cnfm>
</mba:otherwise>
</mba:choose>
