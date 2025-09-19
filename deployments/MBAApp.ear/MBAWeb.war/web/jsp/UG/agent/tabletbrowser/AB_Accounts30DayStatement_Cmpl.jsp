<%@ include file="AB_IncludeImports.jsp"%>
<AB_Accounts30DayStatement_Cmpl>
<mba:set var="title"><fmt:message key='HomePage.Accounts'/></mba:set>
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
		<Content><fmt:message key="Accounts.30DayStatement"/></Content>
	</Label>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>	
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<jsp:include page="AB_Accounts30DayStatement_BreadCrumb_Step4.jsp">
		<jsp:param name="title" value="bc_accounts"/>
	</jsp:include>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>tableBar</Style>
	</SampleDivStart>
	<StatementTable  border="0" cellspacing="0" cellpadding="8">
		<Type>Table</Type>
		<StatementHeader>
			<Type>THeader</Type>
			<Column1>
				<acc1>
					<Type>Display</Type>
					<Content><fmt:message key="Statement.Date"/></Content>
					<Style>tableHeader</Style>
				</acc1>
			</Column1>
			<Column2>
				<acc2>
					<Type>Display</Type>
					<Content><fmt:message key="Statement.TxnAmount"/></Content>
					<Style>tableHeader</Style>
				</acc2>
			</Column2>
			<Column3>
				<acc3>
					<Type>Display</Type>
					<Content><fmt:message key="Statement.TxnDesc"/></Content>
					<Style>tableHeader</Style>
				</acc3>
			</Column3>
			<Column4>
				<acc4>
					<Type>Display</Type>
					<Content><fmt:message key="Statement.TxnType"/></Content>
					<Style>tableHeader</Style>
				</acc4>
			</Column4>
			<Column5>
				<acc5>
					<Type>Display</Type>
					<Content><fmt:message key="Statement.Balance"/></Content>
					<Style>tableHeader</Style>
				</acc5>
			</Column5>
		</StatementHeader>
		
		
		<mba:forEach items="${ValueObject2}" var="stmt" varStatus="status">
			<txns>
				<mba:if test="${status.count%2 ==0 }">
				<Style>tableRows</Style>
				</mba:if>
				<Column1>
					<userId>
						<Type>Display</Type>
						<Content><mba:out value="${stmt.txnDate}"/></Content>
						<Style>tableRow</Style>
					</userId>
				</Column1>
				<Column2>
					<acc2>
						<Type>Display</Type>
						<Content><mba:out value="${stmt.txnAmt}"/><mba:out value="${stmt.currencyCode}"/></Content>
						<Style>tableRow</Style>
					</acc2>
				</Column2>
				<Column3>
					<acc3>
						<Type>Display</Type>
						<Content><mba:out value="${stmt.txnDesc}"/></Content>
						<Style>tableRow</Style>
					</acc3>
				</Column3>
				<Column4>
					<acc4>
						<Type>Display</Type>
						<Content><mba:out value="${stmt.txnType}"/></Content>
						<mba:if test="${stmt.txnType eq 'Debit' }">
						<Style>errorMessageStyle</Style>
						</mba:if>
					</acc4>
				</Column4>
					<Column5>
					<acc5>
						<Type>Display</Type>
						<Content><mba:out value="${stmt.balance}"/></Content>
						<Style>tableRow</Style>
					</acc5>
				</Column5>
			</txns>
		</mba:forEach>
	</StatementTable>
	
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
				<Ok>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.OK"/></Value>
					<Style>continueButton</Style>
				</Ok>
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
	</Line1>
	
	
	<mba:mbparam/>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_Accounts30DayStatement_Cmpl>