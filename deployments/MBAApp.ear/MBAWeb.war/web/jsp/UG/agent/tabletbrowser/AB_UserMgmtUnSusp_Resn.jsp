<%@ include file="AB_IncludeImports.jsp"%>
<AB_UserMgmtUnSusp_Resn>

	<mba:set var="title"><fmt:message key='HomePage.Agent.Management'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="N" />
		</jsp:include>
		
		<MobileNo>
				<Type>HiddenDisplay</Type>
				<Content><mba:out value="${ValueObject2.mobile}"/></Content>	
		</MobileNo>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionsubMenuHeader</Style>
	</SampleDivStart>		
	<Label>
		<Type>Display</Type>
		<Content><fmt:message key="User.Management.Unsuspend"/></Content>
	</Label>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<%@ include file="AB_UserManagement_BreadCrumb_Step2.jsp"%>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar</Style>
	</SampleDivStart>
	<%@ include file="AB_Error.jsp"%>
	
	<Reasons>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Reasons_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Reason"/></Content>
				</Reasons_lbl>
				<Reasons>
					<Type>Options</Type>
					<Options>
						<Option>
							<Content><fmt:message key="Select.Select"/></Content>
							<Value>-1</Value>
						</Option>
							<mba:set var="reason"><fmt:message key="Reasons"/></mba:set>
						<mba:forEach items="${ValueObject7}" var="reasons">
                			<Option>
								<Content><mba:out value="${reasons.reason}"/></Content>
								<Value><mba:out value="${reasons.reason}"/></Value>
									<mba:if test="${reason eq reasons.reason}">
	                					<Selected>1</Selected>
	                				</mba:if>
							</Option>
                		 </mba:forEach>	
					</Options>
				</Reasons>
			</List>
		</ComboList>
	</Reasons>
	
	<Remarks>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Remarks_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Remarks"/></Content>
					<Style>labelText</Style>
				</Remarks_lbl>
				<Remarks>
					<Type>Text</Type>
					<Style>labelField</Style>
					<Size>128</Size>
					<%-- <Value><mbaParams:value key="Remarks"/></Value> --%>
				</Remarks>
			</List>
		</ComboList>
	</Remarks>
	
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
					<Value><fmt:message key="Button.UnSuspend"/></Value>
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
	
</AB_UserMgmtUnSusp_Resn>	