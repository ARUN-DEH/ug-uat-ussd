<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Broadcast_Detail>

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
      
      <Line>
		<Type>LineBreak</Type>
	</Line>
	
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
					<Content>Broadcast Message</Content>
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
	<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>Mails_Broadcast_Detail</Content>
	     </helpPage>
	
	<mba:set var="mail" value="${cm.cache['MAIL_DETAIL']}"/>
	
	<DispAcc>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Header>
					<Type>Display</Type>
					<Content>From</Content>
					<Style>BodytextCol1</Style>
				</Header>
			</List>
			<List>
				<FROM_ID>
					<Type>Display</Type>
					<Content>${mail.fromID}</Content>
					<Style>BodytextCol2</Style>
				</FROM_ID>
			</List>
		</ComboList>
	</DispAcc>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<DispAcc>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Header>
					<Type>Display</Type>
					<Content>Subject</Content>
					<Style>BodytextCol1</Style>
				</Header>
			</List>
			<List>
				<MAIL_SUBJECT>
					<Type word-wrap="True">Display</Type>
					<Content>${mail.subject}</Content>
					<Style>BodytextCol2</Style>
				</MAIL_SUBJECT>
			</List>
		</ComboList>
	</DispAcc>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<DispAcc>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Header>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>BodytextCol1</Style>
				</Header>
			</List>
			<List>
				<MAIL_DATE>
					<Type>Display</Type>
					<Content>${mail.dateTime}</Content>
					<Style>BodytextCol2</Style>
				</MAIL_DATE>
			</List>
		</ComboList>
	</DispAcc>

	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
					<BackToBroadcast>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<Value>Go to Broadcast Message</Value>
						<Style>selectButton</Style>
						<BtnValue>Go to Broadcast Message</BtnValue>
						
					</BackToBroadcast>
				</List>
				
		</ComboList>
	</Combo1>
	
	<MBOX_ID>
		<Type>HiddenDisplay</Type>
		<Content>${mail.mboxID}</Content>
	</MBOX_ID>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	

</Mails_Broadcast_Detail>
