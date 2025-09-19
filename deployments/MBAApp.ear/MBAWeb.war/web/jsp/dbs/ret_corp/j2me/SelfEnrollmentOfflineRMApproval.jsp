<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentOfflineRMApproval>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>User Registration</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<mba:Help/>
		</ComboList>
	</Combo1>

	<Text>
		<Type>Display</Type>
		<!-- <Content>Your details submitted successfully</Content> -->
		<Content><mba:out value="${OFFLINE_SUCCESS}"/></Content>
		<Style>Bodytext</Style>
	</Text>

	<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Go to Login page</Value>
		<Style>selectButton</Style>
		<mba:choose>
			<mba:when test="${buildtype eq 'Pwd'}">
				<OnClick>SignOnRetRq_Pwd</OnClick>			
			</mba:when>
			<mba:otherwise>
				<OnClick>SignOnRetRq_OTP</OnClick>			
			</mba:otherwise>  
	    </mba:choose>   
 	</CancelRq>

	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>SelfEnrollmentOfflineRMApproval</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentOfflineRMApproval>
