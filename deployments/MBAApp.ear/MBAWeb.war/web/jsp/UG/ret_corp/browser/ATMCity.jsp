<%@ include file="CommonInclude.jsp" %>
<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set>
<AtmCity>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>			
			<List>
				<__BACK__>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value></Value>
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
			<mba:choose>
	
			<mba:when test="${loginstatus eq 'Y'}">
			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>
		
	
			</mba:when>
			</mba:choose>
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
		  <Value>Modify</Value>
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
		  <Value>Modify</Value>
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
	
	<CityButtonCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<City>
					<Type>Options</Type>
					<Title>Select City</Title>
					<Rqd>True</Rqd>
					<Options>
						
						<mba:forEach items="${ValueObject10}" var="CityList" varStatus="position">
							<Option>
								<Content><mba:out value="${CityList.MCity}"/></Content>
								<Value><mba:out value="${CityList.MCity}"/></Value>
								<Selected>0</Selected>
							</Option>
							</mba:forEach>
						
					</Options>
				
				</City>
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
	</CityButtonCombo>

     <helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ATMCity</Content>
	</helpPage> 
	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
</AtmCity>