<%@ include file="CommonInclude.jsp" %>
<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set> 
<LocationSearch>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>	
		
			
			
			
			<List>
			<mba:choose>
			<mba:when test="${loginstatus eq '' or loginstatus eq null}">
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</Cancel>
				</mba:when>
				<mba:when test="${loginstatus eq 'Y'}">
				<__BACK__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
				
				</mba:when>
				</mba:choose>
			</List>
			
			<List>
				<Step1>
					<Type>Display</Type>
					<Content><mba:out name="SearchFor" object="cache" /> Search By Location</Content>
					<Style>headerText</Style>
				</Step1>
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
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	
	
	
	<ZipcodeBtn>
		<Type>Button</Type>
		<DisplayType>Search By Zip Code</DisplayType>
		<Value>Search By Zip Code</Value>	
		<Style>selectButton</Style>	
	</ZipcodeBtn>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<RegionBtn>
		<Type>Button</Type>
		<DisplayType>Search By Region</DisplayType>
		<Value>Search By Region</Value>
		<Style>selectButton</Style>
	</RegionBtn>	
	
	<SearchFor>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="SearchFor" object="cache" /></Content>
	</SearchFor>
	
	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>Thin_SignOnRetRq.xml</Content>		
	</CancelPage>

<mba:mbparam/>
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>LocationSearch</Content>
	</helpPage>
	
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>


</LocationSearch>
