<%@ include file="CommonInclude.jsp" %>
<AtmArea>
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
	
		<StateCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
		  <message3>
               <Type>Display</Type>
               <Content>State : </Content>
               <Style>BodyText</Style>
             </message3>
			</List>
			<List>
        <message3>
               <Type>Display</Type>
               <Content><mba:out name="State" object="cache"/></Content>
               <Style>BodyText</Style>
             </message3>
			</List>
				<List>
			 <ModifyState>
		  <Type>Button</Type>
		  <DisplayType>Submit</DisplayType>
		  <Value>Modify State</Value>
		  <BtnValue>Modify</BtnValue>
		 <Style>selectButton</Style>
		  <ValidationEnabled>False</ValidationEnabled>
        </ModifyState>
        </List>
		</ComboList>	
	</StateCombo>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<CityCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
		  <message3>
               <Type>Display</Type>
               <Content>City : </Content>
               <Style>BodyText</Style>
             </message3>
			</List>
			<List>
        <message3>
               <Type>Display</Type>
               <Content><mba:out name="City" object="cache"/></Content>
               <Style>BodyText</Style>
             </message3>
			</List>
				<List>
			 <ModifyCity>
		  <Type>Button</Type>
		  <DisplayType>Submit</DisplayType>
		  <Value>Modify City</Value>
		  <BtnValue>Modify</BtnValue>
		  <Style>selectButton</Style>
		  <ValidationEnabled>False</ValidationEnabled>
        </ModifyCity>
        </List>
		</ComboList>	
	</CityCombo>
	
<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<AreaButtonCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Area>
					<Type>Options</Type>
					<Title>Select Area</Title>
					<Rqd>True</Rqd>
					<Options>
						
						<mba:forEach items="${ValueObject10}" var="CityList" varStatus="position">
							<Option>
								<Content><mba:out value="${CityList.MArea}"/></Content>
								<Value><mba:out value="${CityList.MArea}"/></Value>
								<Selected>0</Selected>
							</Option>
							</mba:forEach>
						
					</Options>
				
				</Area>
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
	</AreaButtonCombo>

	

	<LocationFlow>
		<Type>HiddenDisplay</Type>
		<Content>Thin_SignOnRetRq.xml</Content>		
	</LocationFlow>
	
	 <helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ATMArea</Content>
	</helpPage> 
	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
</AtmArea>