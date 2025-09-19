<%@ include file="AB_IncludeImports.jsp"%>
<AB_InterBankTransfer_Txn>	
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
	<jsp:include page="AB_Account_BreadCrumb_Step2.jsp">
		<jsp:param name="title" value="bc_transfers"/>
	</jsp:include>
	<%@ include file="AB_Error.jsp"%>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>interBankFromAccount</Style>
	</SampleDivStart>
	<SelectAccount>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Account_Type_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.FromAccount"/></Content>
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
                				<mba:if test="${account eq accounts.value.acctNumber}">
	                					<Selected>1</Selected>
	                				</mba:if>
								<Content><mba:out value="${accounts.value.maskedAcctNumber}"/></Content>
								<Value><mba:out value="${accounts.value.acctNumber}"/></Value>
							</Option>
						 </mba:forEach>	
					</Options>	
				</FromAccount>
			</List>
		</ComboList>
	</SelectAccount>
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
		<Style>interBankdoubleColumnMainDiv</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnDiv interBankDoubleColumnDiv</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar</Style>
	</SampleDivStart>
	
	
	<SelectBank>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Bank_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.Bank"/></Content>
				</Bank_lbl>
				<Bank>
					<Type>Options</Type>
					<Rqd>False</Rqd>
					<Options>
						<Option>
							<Content><fmt:message key="Select.Select"/></Content>
							<Value>-1</Value>
							<Selected>1</Selected>
						</Option>
						<mba:set var="bank"><mbaParams:value key="Bank"/></mba:set>
						<mba:forEach items="${ValueObject10}" var="banks">
	              			<Option>
	              				<mba:if test="${bank eq banks.name}">
                					<Selected>1</Selected>
                				</mba:if>
								<Content><mba:out value="${banks.description}"/></Content>
								<Value><mba:out value="${banks.name}"/></Value>
							</Option>
                		 </mba:forEach>	
					</Options>	
				</Bank>
				
			</List>
		</ComboList>
	</SelectBank>
	<FetchBranches_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Bank_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.ShowBranches.Desc"/></Content>
				</Bank_lbl>
				<ListBranches>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Transfer.ShowBranches"/></Value>
					<Style>continueButton</Style>
				</ListBranches>
			</List>
		</ComboList>
	</FetchBranches_div>	
	<ToAccountNo_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<ToAccountNo_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.ToAccount"/></Content>
				</ToAccountNo_lbl>
				<ToAccount>
					<Type>Text</Type>
					<Size>16</Size>
					<Value><mbaParams:value key="ToAccount"/></Value>
				</ToAccount>
			</List>
		</ComboList>
	</ToAccountNo_div>
	<BenName_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<BenificiaryName_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.BenificiaryName"/></Content>
				</BenificiaryName_lbl>
				<BenificiaryName>
					<Type>Text</Type>
					<Size>16</Size>
					<Value><mbaParams:value key="BenificiaryName"/></Value>
				</BenificiaryName>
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
				<TransferAmount>
					<Type>Text</Type>
					<Size>17</Size>
					<Value><mbaParams:value key="TransferAmount"/></Value>
					<InputFieldStyle>currencyStyleShort</InputFieldStyle>
				</TransferAmount>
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
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnDiv interBankDoubleColumnDiv</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar</Style>
	</SampleDivStart>
	
	<SelectBankBranch>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<BankBranch_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.BankBranch"/></Content>
				</BankBranch_lbl>
				<BankBr>
					<Type>Options</Type>
					<Rqd>False</Rqd>
					<Options>
						<Option>
							<Content><fmt:message key="Select.Select"/></Content>
							<Value>-1</Value>
							<Selected>1</Selected>
						</Option>
						<mba:set var="bank"><mbaParams:value key="BankBr"/></mba:set>
						<mba:forEach items="${ValueObject7}" var="bankBrs">
                			<Option>
                				<mba:if test="${bank eq bankBrs.name}">
                					<Selected>1</Selected>
                				</mba:if>
								<Content><mba:out value="${bankBrs.description}"/></Content>
								<Value><mba:out value="${bankBrs.name}"/></Value>
							</Option>
                		 </mba:forEach>	
					</Options>	
				</BankBr>
			</List>
		</ComboList>
	</SelectBankBranch>
	
	<Reference_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Reference_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.Reference"/></Content>
				</Reference_lbl>
				<Reference>
					<Type>Text</Type>
					<Size>25</Size>
					<Value><mbaParams:value key="Reference"/></Value>
				</Reference>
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
				<DepositorReference>
					<Type>Text</Type>
					<Size>50</Size>
					<Value><mbaParams:value key="DepositorReference"/></Value>
				</DepositorReference>
			</List>
		</ComboList>
	</DepositorReference_div>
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

</AB_InterBankTransfer_Txn>