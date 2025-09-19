<%@ include file="CommonInclude.jsp" %>
<ATMState>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>			
			<List>
				<__BACK__>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
					
			</List>
			<List>
			<message>
		<Type>Display</Type>
		<Content>Search <mba:out name="SearchFor" object="cache" /> by Location</Content>
		<Style>headerText</Style>
	</message>	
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


	<CountryCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
		  <message3>
               <Type>Display</Type>
               <Content>Country : </Content>
               <Style>BodyText</Style>
             </message3>
			</List>
			<List>
			<mba:choose>
			 <mba:when test="${empty(Country)}">
              <Step1>
	               <Type>Display</Type>
	               <Content><mba:out name="DEFAULT_COUNTRY" object="cache" /></Content>
	               <Style>BodyText</Style>
              </Step1> 
           </mba:when> 
           </List>
            <mba:otherwise>
			<List>
        <message3>
               <Type>Display</Type>
               <Content><mba:out name="Country" object="cache"/></Content>
               <Style>BodyText</Style>
             </message3>
			</List>
			<List>
			 <ModifyCountry>
		  <Type>Button</Type>
		  <DisplayType>Submit</DisplayType>
		  <Value>Modify Country</Value>
		  <BtnValue>Modify</BtnValue>
		 <Style>selectButton</Style>
		  <ValidationEnabled>False</ValidationEnabled>
        </ModifyCountry>
        </List>
			</mba:otherwise>
			</mba:choose>
			
				
		</ComboList>	
	</CountryCombo>
	
	
	
	<LineBreak>
		<Type>LineBreak</Type>
	    </LineBreak>
	
	
	<StateButtonCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<State>
					<Type>Options</Type>
					<Title>Select State</Title>
					<Rqd>True</Rqd>
					<Options>
						
						
						<mba:forEach items="${ValueObject10}" var="StateList" varStatus="position">
							<Option>
								<Content><mba:out value="${StateList.MState}"/></Content>
								<Value><mba:out value="${StateList.MState}"/></Value>
								<Selected>0</Selected>
							</Option>
							</mba:forEach>
						
					</Options>
				</State>
			</List>
			<List>
       <locateAtmBranch>
		  <Type>Button</Type>
		  <DisplayType>Submit</DisplayType>
		  <Value>Submit</Value>
		  <BtnValue>Submit</BtnValue>
		  <Style>selectButton</Style>
		  <ValidationEnabled>False</ValidationEnabled>
       </locateAtmBranch>

			</List>
		</ComboList>
		
	</StateButtonCombo>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ATMState</Content>
	</helpPage>
	
  
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
</ATMState>