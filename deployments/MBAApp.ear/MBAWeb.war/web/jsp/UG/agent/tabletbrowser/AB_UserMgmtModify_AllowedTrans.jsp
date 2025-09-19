<%@ include file="AB_IncludeImports.jsp"%>
<AB_UserMgmtModify_AllowedTrans>	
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
		<Content><fmt:message key="User.Management.Modify"/></Content>
	</Label>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<%@ include file="AB_UserMgmt_BreadCrumb_Step2.jsp"%>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar allowedTxnsTxnBar</Style>
	</SampleDivStart>
	<%@ include file="AB_Error.jsp"%>
		
	<UserMgmtModify_Heading>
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
		</UserMgmtModify_Heading>
		
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
	
		<mba:forEach items="${ValueObject4}" var="allocatedTxns">
			<AllowedTransaction>
				<Type>StructuredCombo</Type>
				<ComboList>
					<List>
						<AllowedTransactions> 
							<Type word-wrap="True">CheckBox</Type> 
							<DisplayStyle>C</DisplayStyle>
							<DisplayType>FilteredList</DisplayType> 
							<Options>
								<Option>
									<Content><mba:out value="${allocatedTxns.description}"/></Content>
									<Value><mba:out value="${allocatedTxns.optionId}"/></Value>
									<mba:choose>
										<mba:set var="AllowedTransactions"><mbaParams:value key="AllowedTransactions"/></mba:set>
										<mba:when test="${not empty AllowedTransactions}">
											<mba:set var="selected"><mbaParams:value key="AllowedTransactions"/></mba:set>
											<mba:forEach items="${selected}" var="selectedTxns">
												<mba:if test="${selectedTxns eq allocatedTxns.optionId}">
													<Checked>1</Checked>
												</mba:if>
											</mba:forEach>
										</mba:when>
										<mba:otherwise>
											<mba:forEach items="${ValueObject2.allocatedTxnsVOList}"  var="selectedTxns">
												<mba:if test="${selectedTxns.optionId eq allocatedTxns.optionId}">
													<Checked>1</Checked>
												</mba:if>
											</mba:forEach>
										</mba:otherwise>
									</mba:choose>	
										
								</Option>
							</Options>
						</AllowedTransactions>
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
				<Back>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Back"/></Value>
					<ValidationEnabled>False</ValidationEnabled> 
					<Style>continueButton</Style>
				</Back>
				<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Continue>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value><fmt:message key="Button.Continue"/></Value>
							<Style>continueButton</Style>
						</Continue>
					</mba:when>
					<mba:otherwise>
						<DeviceDisabled>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value><fmt:message key="Button.Continue"/></Value>
							<Style>continueButton</Style>
						</DeviceDisabled>
					</mba:otherwise>
				</mba:choose>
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
</AB_UserMgmtModify_AllowedTrans>