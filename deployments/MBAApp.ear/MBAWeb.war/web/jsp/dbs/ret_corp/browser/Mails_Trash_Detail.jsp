<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Trash_Detail>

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
					<BtnValue></BtnValue>
					<Value></Value>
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
					<BtnValue></BtnValue>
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
					<Content>Trash</Content>
					<Style>userNameStyle</Style>
				</MiniStmt>
			</List>
			<List>
			<MAIL_DELETE>
					<Type>Button</Type>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnDelete</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
			</MAIL_DELETE>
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
	      <Content>Mails_Trash_Detail</Content>
	     </helpPage>
	
	<mba:set var="mailDetail" value="${cm.cache['MAIL_DETAIL']}"/>
	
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
					<Content>${mailDetail.fromIDDisplayView}</Content>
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
					<Content>To</Content>
					<Style>BodytextCol1</Style>
				</Header>
			</List>
			<List>
				<TO_ID>
					<Type>Display</Type>
					<Content>${mailDetail.toIDDisplayView}</Content>
					<Style>BodytextCol2</Style>
				</TO_ID>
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
					<Type>Display</Type>
					<Content>${mailDetail.mail.mailSubject}</Content>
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
					<Content>${mailDetail.mail.mailDate}</Content>
					<Style>BodytextCol2</Style>
				</MAIL_DATE>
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
					<Content>Message</Content>
					<Style>BodytextCol1</Style>
				</Header>
			</List>
		</ComboList>
	</DispAcc>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<SampleDivStart>
            <Type>DIVStart</Type>
            <Value>mailDetailDisplay</Value>
    </SampleDivStart>
      <MAIL_BODY>
		<Type word-wrap="True">Display</Type>
		<Content>${mailDetail.mailBody}</Content>
		<Style>MailBodytextCol1</Style>
	  </MAIL_BODY>
    <SampleDivEnd>
          <Type>DIVEnd</Type>
    </SampleDivEnd>
		
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<BackToTrash>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Go to Trash</Value>
					<Style>selectButton</Style>
				</BackToTrash>
			</List>
		</ComboList>
	</Combo1>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<MBOX_ID>
		<Type>HiddenDisplay</Type>
		<Content>${mailDetail.mail.mboxID}</Content>
	</MBOX_ID>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	

</Mails_Trash_Detail>
