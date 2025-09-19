<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 

<AB_SelfFundTransfer_Cnfm>	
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
		<Content><fmt:message key="Transfer.SelfFundTransfer"/></Content>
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
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar</Style>
	</SampleDivStart>	
	<%@ include file="AB_Error.jsp"%>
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
					<Content><mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/></Content>
				</FromAccount_Value>
			</List>
		</ComboList>
	</FromAccount_div>
		
	<ToAccount_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<ToAccount_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.ToAccount"/></Content>
				</ToAccount_lbl>
				<mba:set var="ToAccount"><mbaParams:value key="ToAccount"/></mba:set>
				<ToAccount_Value>
					<Type>Display</Type>	
					<Content><mba:out value="${sessionScope.AccountsVO[ToAccount].maskedAcctNumber}"/></Content>
				</ToAccount_Value>
			</List>
		</ComboList>
	</ToAccount_div>

	<TransferAmount_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<TransferAmount_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Transfer.TransferAmount"/></Content>
				</TransferAmount_lbl>
				<Amount_lbl1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Amount_lbl1>
				<TransferAmount_Value>
					<Type>Display</Type>	
					<Content><mbaParams:value key="TransferAmount"/></Content>
					<Style>currencyStyle</Style>								
				</TransferAmount_Value>
			</List>
		</ComboList>
	</TransferAmount_div>
		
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
</AB_SelfFundTransfer_Cnfm>
</mba:otherwise>
</mba:choose>
