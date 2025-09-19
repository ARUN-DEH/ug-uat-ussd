<%@ include file="AB_IncludeImports.jsp"%>
<AB_UserMgmtView_AllowedTrans>	
	<mba:set var="title"><fmt:message key='HomePage.Agent.Management'/></mba:set>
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
		<Content><fmt:message key="User.Management.View"/></Content>
	</Label>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<%@ include file="AB_MyProfileViewProfile_BreadCrumb_Step2.jsp"%>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar allowedTxnsTxnBar</Style>
	</SampleDivStart>
	<%@ include file="AB_Error.jsp"%>
		
	<UserMgmtRegister_Heading>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<UserMgmt_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Allowed.Transactions"/></Content>
						<Style>txnBarHeaderStyle</Style>
					</UserMgmt_lbl>
				</List>
			</ComboList>
		</UserMgmtRegister_Heading>
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
		<mba:forEach items="${ValueObject2.allocatedTxnsVOList}" var="allocatedTxns">
			<AllowedTransaction>
				<Type>StructuredCombo</Type>
				<ComboList>
					<List>
						<AllowedTransaction_CheckBox> 
							<Type>Display</Type>
							<Content><mba:out value="${allocatedTxns.description}"/></Content>
						</AllowedTransaction_CheckBox>
					</List>
				</ComboList>
			</AllowedTransaction>
		</mba:forEach>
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
					<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Back>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value><fmt:message key="Button.Back"/></Value>
							<ValidationEnabled>False</ValidationEnabled> 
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
					</mba:when>
					<mba:otherwise>
						<Ok>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value><fmt:message key="Button.OK"/></Value>
							<Style>continueButton</Style>
						</Ok>
					</mba:otherwise>
					</mba:choose>	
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
</AB_UserMgmtView_AllowedTrans>