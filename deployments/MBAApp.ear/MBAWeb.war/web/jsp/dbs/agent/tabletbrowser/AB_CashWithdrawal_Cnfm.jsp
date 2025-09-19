<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<AB_CashWithdrawal_Cnfm>	
<mba:set var="title"><fmt:message key='HomePage.Cash.Withdrawal'/></mba:set>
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
		<Content><fmt:message key="HomePage.Cash.Withdrawal"/></Content>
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
		<jsp:param name="title" value="bc_cashWd"/>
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
				<FromAccount_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="CashWithdrawal.FromAccount"/></Content>
				</FromAccount_lbl>
				<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
				<FromAccount_Value>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/></Content>
				</FromAccount_Value>
			</List>
		</ComboList>
	</FromAccountPanel>
		
	<Withdrawal_Amount>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Withdrawal_Amount_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="CashWithdrawal.Amount"/></Content>
				</Withdrawal_Amount_lbl>
				<Amount_lbl1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Amount_lbl1>
				<Withdrawal_Amount_Value>
					<Type>Display</Type>	
					<Content><mbaParams:value key="Amount"/></Content>
					<Style>currencyStyle</Style>				
				</Withdrawal_Amount_Value>
			</List>
		</ComboList>
	</Withdrawal_Amount>
		
	<OTPPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<OTP_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="OTP"/></Content>
				</OTP_lbl>
				<OTP>
					<Size>5</Size>
					<Type>Password</Type>	
					<Value><mbaParams:value key="OTP"/></Value>
				</OTP>
			</List>
		</ComboList>
	</OTPPanel>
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
					<Value><fmt:message key="Button.Back"/></Value>
					<DisplayType>Submit</DisplayType>
					<Style>continueButton</Style>
				</Back>
				<Continue>
					<Type>Button</Type>
					<Value><fmt:message key="Button.Confirm"/></Value>
					<Style>continueButton</Style>
					<DisplayType>Submit</DisplayType>
				</Continue>
				<Cancel>
					<Type>Button</Type>
					<Value><fmt:message key="Button.Cancel"/></Value>
					<DisplayType>Submit</DisplayType>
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
</AB_CashWithdrawal_Cnfm>
</mba:otherwise>
</mba:choose>
