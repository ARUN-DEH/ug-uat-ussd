<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<AB_PayBillerAcc2Acc_Cnfm>	
	<mba:set var="title"><fmt:message key='HomePage.Pay.Biller'/></mba:set>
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
		<Content><fmt:message key="PayBiller.Acc2Acc"/></Content>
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
		<jsp:param name="title" value="bc_payBiller"/>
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
					<Content><fmt:message key="PayBiller.FromAccount"/></Content>
				</FromAccount_lbl>
				<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
				<FromAccount_Value>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/></Content>
				</FromAccount_Value>
			</List>
		</ComboList>
	</FromAccount_div>
		
	<Billers_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<MNO_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="PayBiller.Selected.Biller"/></Content>
				</MNO_lbl>
				<mba:set var="Billers"><mbaParams:value key="Billers"/></mba:set>
				<mba:forEach items="${ValueObject6}" var="ids">
				<mba:if test="${ids.billerId eq Billers}">
				<MNO_Value>
					<Type>Display</Type>	
					<Content><mba:out value="${ids.billerName}"/></Content>
				</MNO_Value>
				</mba:if>
				</mba:forEach>
			</List>
		</ComboList>
	</Billers_div>
	
	<BillerRef_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<MobileNo_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="PayBiller.BillerReference"/></Content>
				</MobileNo_lbl>
				<MobileNo_Value>
					<Type>Display</Type>	
					<Content><mbaParams:value key="BID"/></Content>
				</MobileNo_Value>
			</List>
		</ComboList>
	</BillerRef_div>
	
	
	
	<Amount_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<AirtimeAmount_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="PayBiller.BillAmount"/></Content>
				</AirtimeAmount_lbl>
					<Amount_lbl1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Amount_lbl1>
				<AirtimeAmount_Value>
					<Type>Display</Type>	
					<Content><mbaParams:value key="Amount"/></Content>
					<Style>currencyStyle</Style>												
				</AirtimeAmount_Value>
			</List>
		</ComboList>
	</Amount_div>
	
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
</AB_PayBillerAcc2Acc_Cnfm>
</mba:otherwise>
</mba:choose>
