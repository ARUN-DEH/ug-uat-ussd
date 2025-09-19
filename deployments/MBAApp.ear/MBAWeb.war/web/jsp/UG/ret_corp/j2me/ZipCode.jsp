<%@ include file="CommonInclude.jsp" %>


<ZipCode>

<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>			
			<List>
				<__BACK__>
					<Type>Button</Type>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
				
			</List>
			<List>
			<message>
		<Type>Display</Type>
		<Content>Search <mba:out name="SearchFor" object="cache" /> by Zipcode</Content>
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
	<code>
		<Type>Text</Type>
		<Title>Zipcode</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</code>
	
		<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<BtnSubmit>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit</Value>
		<Style>selectButton</Style>
	</BtnSubmit>

	
	<SearchFor>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="SearchFor" object="cache" /></Content>
	</SearchFor>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ZipCode</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>
	

</ZipCode>
