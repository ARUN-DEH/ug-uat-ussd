<%@ include file="AB_IncludeImports.jsp"%>
<AB_ContactUs>
		<mba:set var="title"><fmt:message key='HomePage.Contact.Us'/></mba:set>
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
		<Content><fmt:message key="HomePage.Contact.Us"/></Content>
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
					<Content><fmt:message key="HomePage.Contact.Us"/></Content>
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
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar contactUsTransactionBar</Style>
	</SampleDivStart>	
	<%@ include file="AB_Error.jsp"%>
	<mba:forEach items="${ValueObject7}" var="cntct">
	<mba:if test="${cntct.name eq 'phone'}">
		<mba:set var="phone"><mba:out value="${cntct.description}"/></mba:set>
	</mba:if>
	<mba:if test="${cntct.name eq 'email'}">
		<mba:set var="email"><mba:out value="${cntct.description}"/></mba:set>
	</mba:if>
	</mba:forEach>
		<ContactNo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<ContactNo>
						<Type>Display</Type>
						<Content><fmt:message key="Contact.Cnt.No"/></Content>
					</ContactNo>
					<NO>
						<Type>Display</Type>
						<Content><mba:out value="${phone}"/></Content>
					</NO>
				</List>
			</ComboList>
		</ContactNo>
		<EmailId>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<EmailIdLabel>
						<Type>Display</Type>
						<Content><fmt:message key="Contact.Email"/></Content>
					</EmailIdLabel>
					<EmailId>
						<Type>Display</Type>
						<Content><mba:out value="${email}"/></Content>
					</EmailId>
				</List>
			</ComboList>
		</EmailId>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
		
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsDiv</Style>
	</SampleDivStart><!--		
	<ButtonPanel1>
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
	</ButtonPanel1>
	--><Line2>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line2>
	<Line2>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
		<Style></Style>
	</Line2>
<mba:mbparam/>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>		
</AB_ContactUs>