<%@ include file="CommonInclude.jsp" %>
<%
                System.out.println("Test and print the session ID" );
			System.out.println("Test and print the session ID" +(String)cm.get("SESSION_KEY"));
			System.out.println("Test and print the session ID" +(String)cm.get("acctDisplay"));
			System.out.println("Test and print the session ID" +(String)cm.get("statementfrequency"));
			System.out.println("Test and print the session ID" +(String)cm.get("dispatchmode"));
			
 //               ICacheManager cm = ((com.infosys.mba.framework.controller.StackManager)session.getAttribute("MBA_STACK")).peek().getCacheManager();
%>
<AccStmtRs>
<Header>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WelcomeNote>
					<Type>Display</Type>
					<Content>Welcome</Content>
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
				<CurrentProfileDisp><%=cm.getSessionData("USER_ALIAS")%> </CurrentProfileDisp>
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
				<__BACK__>
					<Type>Button</Type>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Account Statement Request</Content>
					<Style>BodyText</Style>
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
				<HOMETAG>
					<Type>Button</Type>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>					
				</HOMETAG>
			</List>

		</ComboList>
	</Combo1>

	<Line>
		<Type>LineBreak</Type>
	</Line>

<%=(String)cm.get("acctDisplay")%>

	
	<Line1>
		<Type>LineBreak</Type>
	</Line1>

	<Stmntfreq>
		<Type>Options</Type>
		<Title>Statement Frequency</Title>
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
		<Options>
			<Option>
				<Content>Select</Content>
				<Value>-1</Value>
			</Option>
			<%=(String)cm.get("statementfrequency")%>
		</Options>
	</Stmntfreq>
	<Line2>
		<Type>LineBreak</Type>
	</Line2>
	
		<NextDate>
		<Type>Text</Type>
		<Title>Value Date(dd/mm/yyyy)</Title>		
		<Size>12</Size>
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
	</NextDate>
	<Line3>
		<Type>LineBreak</Type>
	</Line3>
	
<Dispatchmode>
		<Type>Options</Type>
		<Title>Dispatch Mode</Title>
		<Rqd>False</Rqd>
		<Style>BodyText</Style>
		<Options>
			<Option>
				<Content>Select</Content>
				<Value>-1</Value>
			</Option>
			<%=(String)cm.get("dispatchmode")%>
		</Options>
	</Dispatchmode>
	<Line4>
		<Type>LineBreak</Type>
	</Line4>
	
	<Email>
		<Type>Text</Type>
		<Title>Email</Title>
		<Size>25</Size>
		<Rqd>False</Rqd>
		<Style>BodyText</Style>
	</Email>

	<Line5>
		<Type>LineBreak</Type>
	</Line5>
	<REQUESTID>
		<Type>HiddenDisplay</Type>
		<Content>ACCSTMT</Content>
	</REQUESTID>
	<SubmitOfflineRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Proceed</Value>
		<Style>SelectButton</Style>
	</SubmitOfflineRq>

	<HiddenHead>
		<Type>HiddenDisplay</Type>
		<Content>Account Statement Request</Content>
	</HiddenHead>
	
	<SessKey><%=(String)cm.get("SESSION_KEY")%></SessKey>
<mba:mbparam/>

</AccStmtRs>
