<%@ include file="CommonInclude.jsp" %>
<ExistingEBSuccess>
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

	<mba:forEach var="channel" items="${resultMap}"> 	
		<Success>
			<Type>Combo</Type>
			<Style>combo1Style_Act</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content><mba:out value="${channel.key}"/>:</Content>
						<Style>Bodytext</Style>
					</Text>
				</List>
				<List>
					<Message>
						<Type>Display</Type>
						<Content><mba:out value="${channel.value}"/></Content>
						<Style>Bodytext</Style>
					</Message>
				</List>
			</ComboList>
		</Success>
	</mba:forEach>

	<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
	<mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
			<CancelRq>
				<Type>Button</Type>
				<DisplayType>Button</DisplayType>
				<Value>Go to Login page</Value>
				<Style>selectButton</Style>
				<OnClick>SignOnRetRq_Pwd</OnClick>
			</CancelRq>
		</mba:when>
		<mba:otherwise>
			<BtnMPIN>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Set Mpin</Value>
				<Style>selectButton</Style>
			</BtnMPIN>
		</mba:otherwise>
	</mba:choose>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ExistingEBSuccess</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</ExistingEBSuccess>
