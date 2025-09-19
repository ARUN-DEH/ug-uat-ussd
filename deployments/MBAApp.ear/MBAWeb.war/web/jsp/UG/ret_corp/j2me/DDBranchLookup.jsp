<%@ include file="CommonInclude.jsp" %>
<DDBranchLookup>
	<%@ include file="CommonHeader.jsp" %>
	
	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<__BACK__>
					<Type>Button</Type>
					<BtnValue>Back</BtnValue>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Branch Look Up</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue>Logout</BtnValue>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
			 <mba:Help/> 
			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue>Home</BtnValue>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>

		</ComboList>
	</Combo1>
	<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>DDBranchLookup</Content>
	     </helpPage>

      
    <Line>
		<Type>LineBreak</Type>
	</Line>

	<BRANCH>
			<Type>Text</Type>
			<Title>Branch Name</Title>
			<Size><mba:out name="BRANCH_SIZE" object="cache" /></Size>
			<Value><mba:out name="BRANCH" object="cache" /></Value>
			<Style>BodyText</Style>
	</BRANCH>
	
	<line3>
		<Type>LineBreak</Type>
	</line3>
	
	<CITY_NAME>
			<Type>Text</Type>
			<Title>City Name</Title>
			<Size><mba:out name="CITY_SIZE" object="cache" /></Size>
			<Style>BodyText</Style>
	</CITY_NAME>
	
	<line2>
			<Type>LineBreak</Type>
	</line2>
	
	<search>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Search</BtnValue>
		<Value>Search</Value>
		<Style>SelectButton</Style>
	</search>

	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
<mba:mbparam/>
</DDBranchLookup>