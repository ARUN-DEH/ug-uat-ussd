<%@ include file="CommonInclude.jsp" %>
<ExistingEBChannelSelection>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Channel Selection</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<mba:Help/>

			<List>
				<__BACK__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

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
		  			<MyData>	
						<Type>CheckBox</Type>
						<DisplayStyle>C</DisplayStyle>
		        		<Options>
				       		<Option>
				       		    <Value>${channel.getChannal_code()}</Value>
								<mba:choose> 
						            <mba:when test="${channel.getChannal_code() eq 'T'}">
							       		<Checked>1</Checked>
									</mba:when>
									<mba:otherwise> 
							       		<Checked>${channel.getChannal_Selection_Status()}</Checked>
									</mba:otherwise> 
								</mba:choose> 
				        	</Option>
		       		   	</Options>
		       		</MyData>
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

	<BtnContinue>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Continue</Value>
		<Style>selectButton</Style>
	</BtnContinue>

	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Cancel</Value>
		<Style>selectButton</Style>
	</CancelRq>

	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>HomePage.xml</Content>		
	</CancelPage>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ExistingEBChannelSelection</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</ExistingEBChannelSelection>
