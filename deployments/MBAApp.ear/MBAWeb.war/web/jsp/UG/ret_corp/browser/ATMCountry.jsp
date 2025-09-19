<%@ include file="CommonInclude.jsp" %>
<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set>
<ATMCountry>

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

	
	
	<StateButtonCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Country>
					<Type>Options</Type>
					<Title>Select Country</Title>
					<Rqd>True</Rqd>
					<Options>
						
						
						<mba:forEach items="${ValueObject10}" var="CountryList" varStatus="position">
							<Option>
								<Content><mba:out value="${CountryList.MCountry}"/></Content>
								<Value><mba:out value="${CountryList.MCountry}"/></Value>
								<Selected>0</Selected>
							</Option>
							</mba:forEach>
						
					</Options>
				</Country>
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
		<LineBreak>
		<Type>LineBreak</Type>
	    </LineBreak>
	</StateButtonCombo>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ATMCountry</Content>
	</helpPage>
	    	
    
  
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
</ATMCountry>