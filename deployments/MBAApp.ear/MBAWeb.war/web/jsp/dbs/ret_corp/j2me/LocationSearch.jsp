<%@ include file="CommonInclude.jsp" %>

<LocationSearch>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>			
			<List>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
					<OnClick>J2ME_LocatorMenu</OnClick>					
				</Cancel>
						<message>
		<Type>Display</Type>
		<Content><mba:out name="SearchFor" object="cache" /> Search By Location</Content>
		<Style>headerText</Style>
		</message>	
			</List>
		</ComboList>
	</Combo1>	
	 
	<ZipCode>		
			<Type>HyperlinkDisplay</Type>
			<Content>Search By Zip Code</Content>
			<mba:url>ZipCode</mba:url>
			<Style>TabStyle</Style>		
	</ZipCode>
	
	<J2ME_Region>		
			<Type>HyperlinkDisplay</Type>
			<Content>Search By Region</Content>
			<mba:url>J2ME_Region</mba:url>
			<Style>TabStyle</Style>
	</J2ME_Region>
	
	<SearchFor>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="SearchFor" object="cache" /></Content>
	</SearchFor>
	
<mba:mbparam/>

	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>LocationSearch</Content>
	</helpPage>
	
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>


</LocationSearch>
