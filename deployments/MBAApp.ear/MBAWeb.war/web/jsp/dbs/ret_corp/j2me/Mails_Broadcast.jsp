<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Broadcast>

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
					<BtnValue>Logout</BtnValue>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style></Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
			
			<mba:Help/> 
			<mba:favorite/>

			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue>Home</BtnValue>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style></Style>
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
			
			<List>
				<MAIL_MENU>
					<Type>Button</Type>
					<Value>Menu</Value>
					<BtnValue>Menu</BtnValue>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnMenu</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</MAIL_MENU>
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
	      <Content>Mails_Broadcast</Content>
	     </helpPage>
	
	<mba:choose>
		<mba:when test="${cm.cache['NO_MAILS'] eq 'Y'}">
			<List>
				<Display>
					<Type>CenterDisplay</Type>
					<Content><mba:out name="NO_MAILS_MSG" object="cache"/></Content>
					<Style>FBretDisp1_new</Style>
				</Display>
			</List>
		</mba:when>
		<mba:otherwise>

		<MailDisplayTable>
			<Type>Table</Type>
			<Style>AccountsDisplayTableStyle</Style>
			<BNF_TD_HEAD>
				<Type>THeader</Type>
				
				<Column1>
					<Style>counterPartyColumn2</Style>
					<SUBJECT>
						<Type>Display</Type>
						<Content>Subject</Content>
	
					</SUBJECT>
				</Column1>
				<Column2>
					<Style>counterPartyColumn2</Style>
					<DATE>
						<Type>Display</Type>
						<Content>Date</Content>
				</DATE>
				</Column2>
			</BNF_TD_HEAD>
				
		<mba:forEach items="${cm.cache['BROADCAST_LIST']}" var="mail" varStatus="position">
			
			<MAIL_LIST>
					<Column1>
						<Style>counterPartyColumn2</Style>
						<MAIL_SUBJECT>
							<Type>HyperlinkDisplay</Type>
							<Content>${mail.mailSubject}</Content>
							<mba:url>Mails_Broadcast_Detail&amp;MBOX_ID=${mail.mboxID}</mba:url>
						</MAIL_SUBJECT>
					</Column1>
					
					<Column2>
						<Style>counterPartyColumn2</Style>
						<MAIL_DATE>
							<Type>Display</Type>
							<Content>${mail.mailDate}</Content>
						</MAIL_DATE>
					</Column2>
			
			</MAIL_LIST>
		</mba:forEach>
		</MailDisplayTable>	
			
			
		<linebreak>
			<Type>LineBreak</Type>
		</linebreak>
	
	</mba:otherwise>
	</mba:choose>
	
		
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	


</Mails_Broadcast>
