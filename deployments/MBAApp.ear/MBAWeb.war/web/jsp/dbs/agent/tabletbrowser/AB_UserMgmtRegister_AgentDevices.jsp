<%@ include file="AB_IncludeImports.jsp"%>
<AB_UserMgmtRegister_AgentDevices>
<mba:set var="title"><fmt:message key='HomePage.Agent.Management'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="N" />
		</jsp:include>
	<Label>
	<Type>Display</Type>
	<Content><fmt:message key="UserMgmt.Register"/></Content>
	<Style>transactionsubMenuHeader</Style>
	</Label>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Value></Value>
		<Style>headerpanel</Style>
	</SampleDivStart>
	
	<%@ include file="AB_UserMgmt_BreadCrumb_Step3.jsp"%>
	<%@ include file="AB_Error.jsp"%>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Value></Value>
		<Style>transactionBar</Style>
	</SampleDivStart>
		
		<UserMgmtRegister_Heading>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<UserMgmt_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Enabler.Type"/></Content>
						<Style>labelField</Style>
					</UserMgmt_lbl>
					<UserMgmt_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Device.ID"/></Content>
						<Style>labelField</Style>
					</UserMgmt_lbl>
				</List>
			</ComboList>
		</UserMgmtRegister_Heading>
		
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
			
		<mba:set var="selected"><mbaParams:value key="EnablerDetails"/></mba:set>		
		<mba:forEach items="${ValueObject3}" var="details">
			<EnablerDetails>
				<Type>Combo</Type>
				<ComboList>
					<List>
						<EnablerDetails> 
							<Type word-wrap="True">CheckBox</Type> 
							<DisplayStyle>C</DisplayStyle>
							<DisplayType>FilteredList</DisplayType> 
							<InputFieldStyle>StyleClass</InputFieldStyle>
							<MandatoryFieldStyle>clsMandatory</MandatoryFieldStyle> <Cell1Width>30</Cell1Width>
							<Cell2Width>100</Cell2Width> 
							<Options>
								<Option>
									<Content><mba:out value="${details.deviceType}"/><mba:out value="${details.deviceId}"/></Content>
									<Value><mba:out value="${details.deviceId}"/></Value>
									<mba:forEach items="${selected}" var="selecteddevices">
										<mba:if test="${selecteddevices eq details.deviceId}">
											<Checked>1</Checked>
										</mba:if>
									</mba:forEach>		
								</Option>
							</Options>
							<Style>labelField</Style>
							<BlockStyle>
							</BlockStyle> 
						</EnablerDetails>
					</List>
				</ComboList>
			</EnablerDetails>
		</mba:forEach>
		
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
	
			<Line1>
			<Type>DIVEnd</Type>
			<Value>Line1</Value>
			<Style></Style>
		</Line1>

		<ButtonPanel1>
			<Type>Combo</Type>
			<Style>buttonBar</Style>
			<ComboList>
				<List>
				<Back>
					<Type>Button</Type>
					<Value><fmt:message key="Button.Back"/></Value>
					<ValidationEnabled>False</ValidationEnabled> 
					<Style>AB_selectButton</Style>
				</Back>
				<Continue>
					<Type>Button</Type>
					<Value><fmt:message key="Button.Continue"/></Value>
					<Style>AB_selectButton</Style>
				</Continue>
				<Cancel>
					<Type>Button</Type>
					<Value><fmt:message key="Button.Cancel"/></Value>
					<Style>AB_cancelButton</Style>
				</Cancel>
				</List>
			</ComboList>
		</ButtonPanel1>
		
			<Line1>
			<Type>DIVEnd</Type>
			<Value>Line1</Value>
			<Style></Style>
		</Line1>
	
		
	
<mba:mbparam/>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_UserMgmtRegister_AgentDevices>