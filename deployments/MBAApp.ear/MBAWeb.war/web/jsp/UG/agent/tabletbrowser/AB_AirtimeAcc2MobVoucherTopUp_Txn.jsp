<%@ include file="AB_IncludeImports.jsp"%>
<AB_AirtimeAcc2MobVoucherTopUp_Txn>	
		<mba:set var="title"><fmt:message key='HomePage.Airtime.Top.Up'/></mba:set>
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
		<Content><fmt:message key="Airtime.Acc2MobVoucher"/></Content>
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
		<jsp:param name="title" value="bc_airTime"/>
	</jsp:include>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar</Style>
	</SampleDivStart>	
	<%@ include file="AB_Error.jsp"%>
	
	<FromAccountPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<FromAccountLabel>
					<Type>Display</Type>
					<Content><fmt:message key="Airtime.FromAccount"/></Content>
				</FromAccountLabel>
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
	</FromAccountPanel>
	
	<MNOPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<MNOLabel>
					<Type>Display</Type>
					<Content><fmt:message key="Airtime.MNO"/></Content>
				</MNOLabel>
				<MNO>
					<Type>Options</Type>
					<Rqd>False</Rqd>
					<Options>
						<Option>
							<Content><fmt:message key="Select.Select"/></Content>
							<Value>-1</Value>
							<Selected>1</Selected>
						</Option>
						<mba:set var="walletName"><mbaParams:value key="MNO"/></mba:set>
						<mba:forEach items="${ValueObject7}" var="wname">
                			<Option>
                				<mba:if test="${walletName eq wname.name}">
                					<Selected>1</Selected>
                				</mba:if>
								<Content><mba:out value="${wname.name}"/></Content>
								<Value><mba:out value="${wname.name}"/></Value>
							</Option>
                		 </mba:forEach>	
					</Options>	
				</MNO>
			</List>
		</ComboList>
	</MNOPanel>
	
	<MobileNoPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<MobileNoLabel>
					<Type>Display</Type>
					<Content><fmt:message key="Airtime.MobileNo"/></Content>
				</MobileNoLabel>
				<Country_code>
					<Type>Display</Type>
					<Content><mba:out value="${COUNTRY_CODE}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Country_code>		
				<BeneficiaryMobileNo>
					<Type>Text</Type>
					<Size>10</Size>
					<InputFieldStyle>currencyStyle</InputFieldStyle>
					<Value><mbaParams:value key="BeneficiaryMobileNo"/></Value>
				</BeneficiaryMobileNo>
			</List>
		</ComboList>
	</MobileNoPanel>

	<AmountPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<AmountLabel>
					<Type>Display</Type>
					<Content><fmt:message key="Airtime.AirtimeValue"/></Content>
				</AmountLabel>
				<Amount_lbl1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Amount_lbl1>
					<Amount>
					<Type>Options</Type>
					<Rqd>False</Rqd>
					<Options>
						<Option>
							<Content><fmt:message key="Select.Select"/></Content>
							<Value>-1</Value>
							<Selected>1</Selected>
						</Option>
						<mba:set var="amount"><mbaParams:value key="Amount"/></mba:set>
						<mba:forEach items="${ValueObject10}" var="amounts">
                			<Option>
                				<mba:if test="${amount eq amounts.name}">
                					<Selected>1</Selected>
                				</mba:if>
								<Content><mba:out value="${amounts.name}"/></Content>
								<Value><mba:out value="${amounts.name}"/></Value>
							</Option>
                		 </mba:forEach>	
					</Options>	
					<InputFieldStyle>currencyStyle</InputFieldStyle>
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
					<BtnValue><fmt:message key="Button.Back"/></BtnValue>
					<ValidationEnabled>False</ValidationEnabled> 
					<Style>continueButton</Style>
				</Back>
				<Continue>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<BtnValue><fmt:message key="Button.Continue"/></BtnValue>
					<Style>continueButton</Style>
				</Continue>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<BtnValue><fmt:message key="Button.Cancel"/></BtnValue>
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
</AB_AirtimeAcc2MobVoucherTopUp_Txn>