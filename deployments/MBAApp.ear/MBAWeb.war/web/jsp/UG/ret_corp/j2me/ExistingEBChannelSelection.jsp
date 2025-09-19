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
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
		</ComboList>
	</Combo1>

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
						            <mba:when test="${channel.getChannal_code() eq 'G'}">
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
		<Content>ExistingEBChannelSelection</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</ExistingEBChannelSelection>
