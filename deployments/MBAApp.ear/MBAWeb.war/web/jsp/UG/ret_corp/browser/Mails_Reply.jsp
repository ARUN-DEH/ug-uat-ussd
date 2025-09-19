<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Reply>
	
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
					<BtnValue></BtnValue>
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
					<Content>Inbox</Content>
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
	      <Content>Mails_Reply</Content>
	     </helpPage>
	
	<mba:set var="mailDetail" value="${cm.cache['MAIL_DETAIL']}"/>
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign_New</Style>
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
					<Content>${mailDetail.toID_Display}</Content>
					<Style>BodytextCol2</Style>
				</TO_ID>
			</List>
		</ComboList>
	</Combo3>
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign_New</Style>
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
					<Content>${mailDetail.mailViewSubject}</Content>
					<Style>BodytextCol2</Style>
				</MAIL_SUBJECT>
			</List>
		</ComboList>
	</Combo3>
	
	<DispAcc>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Header>
					<Type>Display</Type>
					<Content>Message*</Content>
					<Style>BodytextCol1</Style>
				</Header>
			</List>
		</ComboList>
	</DispAcc>
	
	<MAIL_BODY>
		<Type>TextArea</Type>
		<PlaceHolder></PlaceHolder>
		<Value></Value>
		<TRows>5</TRows>
		<TCols>80</TCols>
		<Style>Padding</Style>
	</MAIL_BODY>
	
	<MAIL_BODY_HISTORY>
		<Type>TextArea</Type>
		<PlaceHolder>TextArea1</PlaceHolder>
		<Value>From : ${mailDetail.mail.fromID}&#10;Subject : ${mailDetail.mail.mailSubject}&#10;Date : ${mailDetail.mail.mailDate}&#10;&#10;${mailDetail.mailViewBodyTextArea}
		</Value>
		<TRows>5</TRows>
		<TCols>80</TCols>
		<Style>Padding</Style>
	</MAIL_BODY_HISTORY>
	
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>

			<List>
				<CANCEL_REPLY>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Cancel</Value>
					<Style>selectButton</Style>	
				</CANCEL_REPLY>
			</List>
				<List>
				<SEND_MAIL>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Send</Value>
					<Style>selectButton</Style>
				</SEND_MAIL>
	
			</List>

		</ComboList>
	</ButtonCombo>
	
	
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<FOLDER_IDS>
		<Type>HiddenDisplay</Type>
		<Content>${mailDetail.mail.folderIDS}</Content>
	</FOLDER_IDS>
	
	<TO_ID>
		<Type>HiddenDisplay</Type>
		<Content>${mailDetail.toID_View}</Content>
	</TO_ID>
	
	<SUBJECT>
		<Type>HiddenDisplay</Type>
		<Content>${mailDetail.mailViewSubject}</Content>
	</SUBJECT>
	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
	<Back>
        <Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
        <Data>
        	<BackRqd>Y</BackRqd>
        </Data>        
    </Back>	

</Mails_Reply>
