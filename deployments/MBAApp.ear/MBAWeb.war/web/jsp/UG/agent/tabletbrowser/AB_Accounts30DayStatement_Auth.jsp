<%@ include file="AB_IncludeImports.jsp"%>
<AB_Accounts30DayStatement_Auth>	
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
	<jsp:include page="AB_Accounts30DayStatement_BreadCrumb_Step1.jsp">
		<jsp:param name="title" value="bc_accounts"/>
	</jsp:include>
	<%@ include file="AB_Identification.jsp"%>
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
				<Authenticate>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Authenticate"/></Value>
					<Style>continueButton</Style>
				</Authenticate>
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
</AB_Accounts30DayStatement_Auth>