<%@ include file="CommonInclude.jsp" %>
<ExistingEBUser>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>			
			<List>
				<CancelRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</CancelRq>

				<message>
					<Type>Display</Type>
					<Content>Welcome to Finacle Mobile Banking</Content>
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

	<Header>
		<Type>Display</Type>
		<Content>Please enter your existing E-Banking Username and Password to enroll for Mobile Banking channels</Content>
		<Style>Bodytext</Style>
	</Header>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<CorpId>
		<Type>Text</Type>
		<Title>Username</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</CorpId>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<PassWord>
		<Type>Password</Type>
		<Title>Password</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</PassWord>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<BtnRegister>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Register</Value>
		<Style>selectButton</Style>
	</BtnRegister>

	<USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>

	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ExistingEBUser</Content>
	</helpPage>
	
	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>HomePage.xml</Content>		
	</CancelPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</ExistingEBUser>
