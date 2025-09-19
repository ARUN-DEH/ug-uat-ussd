<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_ConfirmSend>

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
				<Step1>
					<Type>Display</Type>
					<Content>Mails</Content>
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
	
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Value>miniStmtBackGrd</Value>
	</SampleDivStart>
	
	<Combo4>
		<Type>Combo</Type>
		<ComboList>

			<List>
				<MiniStmt>
					<Type>Display</Type>
					<Content>Compose</Content>
					<Style>userNameStyle</Style>
				</MiniStmt>
			</List>
			
			</ComboList>
	</Combo4>
	<SampleDivEnd>
		<Type>DIVEnd</Type>
	</SampleDivEnd>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	<Line>
		<Type>LineBreak</Type>
	</Line><helpPage>
      <Type>HiddenDisplay</Type>
      <Content>Mails_ConfirmSend</Content>
     </helpPage>


	<TEST>
		<Header>
			<Type>Display</Type>
			<Content>Mail does not have subject. Do you want to send?</Content>
		</Header>
	</TEST>

	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
				<List>
					<Button_Yes>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<Value>Yes</Value>
						<Style>selectButton</Style>
						<BtnValue>Yes</BtnValue>
					</Button_Yes>
				</List>
				
				<List>
					<Button_No>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<Value>No</Value>
						<Style>selectButton</Style>
						<BtnValue>No</BtnValue>
					</Button_No>
				</List>
				
		</ComboList>
	</Combo1>
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>

	</Mails_ConfirmSend>