<%@ include file="CommonInclude.jsp" %>
<RegisterSuccess>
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

	<mba:forEach var="channel" items="${resultMap}"  varStatus="counter"> 	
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

	<mba:set var="NewDeRegisteredChannels" value="${NEW_DEREG_FLAVORS}"/>
		<mba:choose>
		<mba:when test="${NewDeRegisteredChannels.contains('G')}">
			<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
			<CancelRq>
				<Type>Button</Type>
				<DisplayType>Button</DisplayType>
				<Value>OK</Value>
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
		</mba:when>
		<mba:otherwise>
			<BtnMainMenu>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>OK</Value>
				<Style>selectButton</Style>
			</BtnMainMenu>
		</mba:otherwise>
	</mba:choose>

	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>RegisterSuccess</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</RegisterSuccess>
