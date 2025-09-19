<%@ include file="AB_IncludeImports.jsp"%>
<AB_HelpPage>
	
		<mba:set var="title"><fmt:message key='HomePage.Help'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="Y" />
		</jsp:include>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionsubMenuHeader</Style>
	</SampleDivStart>	
	<Label>
		<Type>Display</Type>
		<Content><fmt:message key="HomePage.Help"/></Content>
	</Label>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	</Line1>  
		<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>breadCrumb viewStyleBreadCrumb</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>breadCrumbTableDiv viewStyleBreadCrumbTableDiv</Style>
	</SampleDivStart>
	<HeaderPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Label>
					<Type>Display</Type>
					<Content><fmt:message key="Help.SubHeader"/></Content>
				</Label>
			</List>
		</ComboList>
	</HeaderPanel>
		
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<%@ include file="AB_Error.jsp"%>
	<%@ include file="AB_HelpMenu.jsp"%>
	
<mba:mbparam/>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</AB_HelpPage>