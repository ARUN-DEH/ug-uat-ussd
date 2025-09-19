<%@ include file="AB_IncludeImports.jsp"%>
<AB_PayBillerCash2Acc_Cnfm>
		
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
		<Content><fmt:message key="PayBiller.Cash2Acc"/></Content>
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
		<jsp:param name="title" value="bc_payBiller"/>
	</jsp:include>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar</Style>
	</SampleDivStart>	
	<%@ include file="AB_Error.jsp"%>
	<BillerList>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<BillerList_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="PayBiller.ListOfBillers"/></Content>
				</BillerList_lbl>
				<mba:set var="BID"><mbaParams:value key="BID"/></mba:set>
				<mba:forEach items="${ValueObject6}" var="ids">
				<mba:if test="${ids.billerId eq BID}">
				<BID_lbl>
					<Type>Display</Type>
					<Content><mba:out value="${ids.billerName}"/></Content>			
				</BID_lbl>
				</mba:if>
				</mba:forEach>
			</List>
		</ComboList>
	</BillerList>
	
	<BillerRef>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<BillerRef_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="PayBiller.BillerReference"/></Content>
				</BillerRef_lbl>
				
				<CONID_lbl>
					<Type>Display</Type>	
					<Content><mbaParams:value key="CONID"/></Content>
				</CONID_lbl>
			</List>
		</ComboList>
	</BillerRef>
	
	<MobileNumber>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<MobileNo_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="PayBiller.MobileNo"/></Content>
				</MobileNo_lbl>
				<DepositorMobileNo>
					<Type>Display</Type>	
					<Content><mba:out value="${COUNTRY_CODE}"/><mbaParams:value key="DepositorMobileNo"/></Content>
				</DepositorMobileNo>
			</List>
		</ComboList>
	</MobileNumber>
	
	
	<BillAmt>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<BillAmt_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="PayBiller.BillAmount"/></Content>
				</BillAmt_lbl>
				<Amount_lbl1>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.loginVO.currencyCode}"/></Content>
					<Style>currencyCodeStyle</Style>
				</Amount_lbl1>
				<AMT_lbl>
					<Type>Display</Type>
					<Content><mbaParams:value key="Amount"/></Content>
					<Style>currencyStyle</Style>				
				</AMT_lbl>
			</List>
		</ComboList>
	</BillAmt>
	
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
	
	
</AB_PayBillerCash2Acc_Cnfm>