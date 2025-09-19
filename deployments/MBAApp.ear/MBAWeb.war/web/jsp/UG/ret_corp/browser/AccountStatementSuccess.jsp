<%@ include file="CommonInclude.jsp" %>
<AccountStatementSuccess>
<Header>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WelcomeNote>
					<Type>Display</Type>
					<Content><mba:out name="CURRENTPROFILELABEL" object="cache" /></Content>
					<Style>userNameStyle</Style>
				</WelcomeNote>
			</List>

			<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>

			<List>
				<CurrentProfileDisp><mba:out object="cache" name="USERALIASNAME"/></CurrentProfileDisp>
			</List>
		</ComboList>
	</Header>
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
					<Content>Account Statement Request</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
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
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>					
				</__HOME__>
			</List>

		</ComboList>
	</Combo1>

	<Line>
		<Type>LineBreak</Type>
	</Line>

	<TEST>
		<Header>
			<Type>Display</Type>
			<Content><mba:out name="SuccessMsg" object="cache"/></Content>
		</Header>
	</TEST>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

     <linebreak>
		<Type>LineBreak</Type>
	</linebreak>
<SampleDivStart>
		<Type>DIVStart</Type>
		<Value>successLinkBar</Value>
	</SampleDivStart>
	<message>
		<Type>Display</Type>
		<Content>You may like to browse other related services</Content>
	</message>
	<SampleDivEnd>
		<Type>DIVEnd</Type>
	</SampleDivEnd>
	<MENU_ID id="RSREQ,CSREQ">
	<MBMenuList>
		<Type>HyperlinkDisplay</Type>
		<Content>Requests</Content>
		<Style>TabStyle</Style>
		<mba:url>newRequestsUrlRq</mba:url>		
	</MBMenuList>
	</MENU_ID>

		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>

	</AccountStatementSuccess>