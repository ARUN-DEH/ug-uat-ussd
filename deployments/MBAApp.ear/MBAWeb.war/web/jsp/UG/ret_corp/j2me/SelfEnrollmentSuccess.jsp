<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentSuccess>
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

	<SuccessMessage>
		<Type>Display</Type>
		<Content>Registration is Complete. Your user id is <mba:out name="USER_ID" object="cache"/></Content>
		<Style>Bodytext</Style>
	</SuccessMessage>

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
		<Content>SelfEnrollmentSuccess</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentSuccess>
