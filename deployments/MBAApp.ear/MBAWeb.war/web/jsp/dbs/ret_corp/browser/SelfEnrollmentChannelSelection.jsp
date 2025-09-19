<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentChannelSelection>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Heading>
					<Type>Display</Type>
					<Content>Channel Selection</Content>
					<Style>headerText</Style>
				</Heading>
			</List>

			<mba:Help/>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Welcome>
		<Type>Display</Type>
		<Content>Welcome!</Content>
		<Style>headerText</Style>
	</Welcome>

	<Heading>
		<Type>Display</Type>
		<Content>Your User ID is <mba:out value="${USER_ID}"/></Content>
		<Style>headerText</Style>
	</Heading>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<ChannelHeader>
		<Type>Display</Type>
		<Content>Please select the Channels you want to Register</Content>
		<Style>Bodytext</Style>
	</ChannelHeader>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<ChannelName>
		<Type>Display</Type>
		<Content>Channel Name</Content>
		<Style>BodytextCol1</Style>
	</ChannelName>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

 	<mba:forEach items="${CHANNAL_ARRAY}" var="channel" varStatus="counter"> 
		<Combo1>
			<Type>Combo</Type>
			<Style>${counter.index % 2 == 0 ? '': 'displayAlt'}</Style>
			<ComboList>
				<List>
		  			<Channal_List_CheckBox>	
								<mba:choose> 
						            <mba:when test="${channel.getChannal_code() eq 'T'}">
						<Type>Display</Type>
						<Content></Content>
						<Style>Bodytext</Style>
								        <!-- <Checked>1</Checked>
								        <Disabled>1</Disabled> -->
									</mba:when>
									<mba:otherwise> 
						<Type>CheckBox</Type>
						<DisplayStyle>C</DisplayStyle>
		        		<Options>
				       		<Option>
				       		    <Value>${channel.getChannal_code()}</Value>
							       		<Checked>${channel.getChannal_Selection_Status()}</Checked>
				        	</Option>
		       		   	</Options>
									</mba:otherwise> 
								</mba:choose> 
		       		</Channal_List_CheckBox>
		   		</List>

			   	<List>
					<Channels>
						<Type>Display</Type>
						<Content><mba:out value="${channel.getChannal_Name()}" /></Content>
						<Style>Bodytext</Style>
				  </Channels>
		   		</List>
  		 	</ComboList>
	   	</Combo1>		
	</mba:forEach>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<BtnSkip>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Skip</Value>
		<Style>selectButton</Style>
	</BtnSkip>

	<BtnContinue>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Continue</Value>
		<Style>selectButton</Style>
	</BtnContinue>

	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>SelfEnrollmentChannelSelection</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentChannelSelection>
