<%@ include file="AB_IncludeImports.jsp"%>
<AB_InterAccountTransfer_Txn>	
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
		<Content><fmt:message key="Transfer.InterAccountTransfer"/></Content>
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
			
	<To_Account_Type>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Account_Type_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.ToAccount"/></Content>
				</Account_Type_lbl>
				<ToAccount>
					<Type>Text</Type>
					<Size>16</Size>
					<Value><mbaParams:value key="ToAccount"/></Value>
				</ToAccount>
			</List>
		</ComboList>
	</To_Account_Type>
		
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
					<InputFieldStyle>currencyStyle</InputFieldStyle>
				</TransferAmount>
			</List>
		</ComboList>
	</Amount_div>
	
	<FromAccountReference_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<FromAccountReference_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.FromAccountReference"/></Content>
				</FromAccountReference_lbl>									
				<FromAccountReference>
					<Type>Text</Type>
					<Size>50</Size>
					<Value><mbaParams:value key="FromAccountReference"/></Value>
				</FromAccountReference>
			</List>
		</ComboList>
	</FromAccountReference_div>
	<ToAccountReference_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<ToAccountReference_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.ToAccountReference"/></Content>
				</ToAccountReference_lbl>									
				<ToAccountReference>
					<Type>Text</Type>
					<Size>50</Size>
					<Value><mbaParams:value key="ToAccountReference"/></Value>
				</ToAccountReference>
			</List>
		</ComboList>
	</ToAccountReference_div>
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
 	</AB_InterAccountTransfer_Txn>