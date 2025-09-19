<%@ include file="CommonInclude.jsp" %>
<ExistingEBChannelConfirmation>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Channel Confirmation</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<mba:Help/>

			<List>
				<__BACK__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
		</ComboList>
	</Combo1>

	<Header>
		<Type>Display</Type>
		<Content>Please confirm the selection</Content>
		<Style>Bodytext</Style>
	</Header>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<mba:set var="NewRegisteredChannels" value="${NEW_REG_FLAVORS}"/>
	<mba:if test="${NewRegisteredChannels.size()!='0'}">	
		<Text>
			<Type>Display</Type>
			<Content>Registration:</Content>
			<Style>Bodytext</Style>
		</Text>

		<mba:forEach items="${CHANNAL_ARRAY}" var="channel"> 	
			<mba:if test="${NewRegisteredChannels.contains(channel.getChannal_code())}">
				<Channels>
					<Type>Display</Type>
					<Content><mba:out value="${channel.getChannal_Name()}" /></Content>
					<Style>Bodytext</Style>
				</Channels>
			</mba:if>
		</mba:forEach>
	</mba:if>

	<BtnContinue>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Continue</Value>
		<Style>selectButton</Style>
	</BtnContinue>

	<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Cancel</Value>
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
		<Content>ExistingEBChannelConfirmation</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</ExistingEBChannelConfirmation>
