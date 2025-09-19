<%@ include file="CommonInclude.jsp" %>

<Change_Tran_Password_Success>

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
					<Content>Change Transaction Password</Content>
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

	<line7>
		<Type>LineBreak</Type>
	</line7>

	<Success>
		<Type>Display</Type>
		<Content>Password changed successfully</Content>
		<Style>Bodytext</Style>
	</Success>
	
	<line7>
		<Type>LineBreak</Type>
	</line7>
	
	<Ok_button>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>OK</Value>
		<Style>selectButton</Style>	
	</Ok_button>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>

</Change_Tran_Password_Success>



