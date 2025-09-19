<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<AB_BlueCash_AccountToVoucher_Cnfm>	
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
		<Content><fmt:message key="Voucher.AccountToVoucher"/></Content>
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
		<jsp:param name="title" value="bc_vouchers"/>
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
					<Content><fmt:message key="BlueCash.Account"/></Content>
				</FromAccount_lbl>
				<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
				<FromAccount_Value>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/></Content>
				</FromAccount_Value>
			</List>
		</ComboList>
	</FromAccount_div>
	
	<MobileNo_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<MobileNo_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.BeneficiaryMobile"/></Content>
				</MobileNo_lbl>
				
				<MobileNo_Value>
					<Type>Display</Type>	
					<Content><mba:out value="${COUNTRY_CODE}"/><mbaParams:value key="BeneficiaryMobileNo"/></Content>
					<Style>currencyStyle</Style>						
				</MobileNo_Value>
			</List>
		</ComboList>
	</MobileNo_div>
	
	<Amount_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Amount_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.Amount"/></Content>
				</Amount_lbl>
				<Amount_lbl1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Amount_lbl1>
				<Amount>
					<Type>Display</Type>	
					<Content><mbaParams:value key="Amount"/></Content>
					<Style>currencyStyle</Style>						
				</Amount>
			</List>
		</ComboList>
	</Amount_div>
	
	
	<OTP_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<OTP_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.OTP"/></Content>
				</OTP_lbl>
				<OTP>
					<Type>Password</Type>
					<Value><mbaParams:value key="OTP"/></Value>
					<Size>5</Size>
				</OTP>
			</List>
		</ComboList>
	</OTP_div>
	
	<%@ include file="AB_DeliveryMechanism2.jsp"%> 
	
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

</AB_BlueCash_AccountToVoucher_Cnfm>
</mba:otherwise>
</mba:choose>

