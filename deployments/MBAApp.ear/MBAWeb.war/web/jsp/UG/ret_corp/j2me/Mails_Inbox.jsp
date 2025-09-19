<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Inbox>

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
			<mba:favorite/>
			<mba:Help/> 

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
	<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>Mails_Inbox</Content>
	     </helpPage>
	     
	<Combo4>
		<Type>Combo</Type>
		<ComboList>

			<List>
				<MiniStmt>
					<Type>Display</Type>
					<Content>Inbox <mba:if test="${cm.cache['INBOX_LIST_UNREAD_COUNT'] ne '0'}"> (<mba:out object="cache" name="INBOX_LIST_UNREAD_COUNT"/>)</mba:if></Content>
					<Style>userNameStyle</Style>
				</MiniStmt>
			</List>
			<List>
				<MAIL_COMPOSE>
					<Type>Button</Type>
					<Value>Compose</Value>
					<BtnValue>Compose</BtnValue>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnCompose</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</MAIL_COMPOSE>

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
	
	<mba:choose>
		<mba:when test="${cm.cache['NO_MAILS'] eq 'Y'}">
			<List>
				<MessageDisplay>
					<Type>CenterDisplay</Type>
					<Content><mba:out name="NO_MAILS_MSG" object="cache"/></Content>
					<Style>FBretDisp1_new</Style>
				</MessageDisplay>
			</List>
		</mba:when>
		<mba:otherwise>

		<MailDisplayTable>
			<Type>Table</Type>
			<Style>AccountsDisplayTableStyle</Style>
			<BNF_TD_HEAD>
				<Type>THeader</Type>
				<Column1>
					<Style>counterPartyColumn1</Style>
					<cb>
						<Type>Display</Type>
						<Content>Select</Content>
					</cb>
					<Content></Content>
					<!--<SELECT_ALL>
								<Type>CheckBox</Type>
								<Options>
									<Option>
										<Content></Content>
										<Value></Value>
										<Checked>1</Checked>
									</Option>
								</Options>
					</SELECT_ALL>
				--></Column1>
				<Column2>
					<Style>counterPartyColumn2</Style>
					<FROM>
						<Type>Display</Type>
						<Content>From</Content>
	
					</FROM>
				</Column2>
				<Column3>
					<Style>counterPartyColumn2</Style>
					<SUBJECT>
						<Type>Display</Type>
						<Content>Subject</Content>
	
					</SUBJECT>
				</Column3>
				<Column4>
					<Style>counterPartyColumn2</Style>
					<MAIL_DATE>
						<Type>Display</Type>
						<Content>Date</Content>
				</MAIL_DATE>
				</Column4>
			</BNF_TD_HEAD>
				
		<mba:forEach items="${cm.cache['INBOX_LIST']}" var="mail" varStatus="position">
		<mba:set var="unread" value="U"></mba:set>	
			<MAIL_LIST>
					<Column1>
						<Style>counterPartyColumn1</Style>
						<MBOX_ID>
					
								<Type>CheckBox</Type>
								<DisplayStyle>C</DisplayStyle>
							<Options>
								<Option>
								<Value>${mail.mboxID}</Value>
								<Checked></Checked>
							</Option>
							</Options>
						</MBOX_ID>
					</Column1>
							
					<Column2>
						
						
						<FROM_ID>
							<Type>Display</Type>
							<Content><mba:out value="${mail.fromID}"/></Content>
							<mba:choose>
								<mba:when test="${mail.mailStatus eq unread}">
									<Style>mails_BoldText</Style>
								</mba:when>
							    <mba:otherwise>
									<Style>counterPartyColumn2_bold</Style>
								</mba:otherwise>
						</mba:choose>
						</FROM_ID>
					</Column2>
				
					<Column3>
						
						<MAIL_SUBJECT>
							<Type>HyperlinkDisplay</Type>
							<Content>${mail.mailSubject}</Content>
							<mba:choose>
								<mba:when test="${mail.mailStatus eq unread}">
									<Style>mails_BoldText</Style>
								</mba:when>
							    <mba:otherwise>
									<Style>counterPartyColumn2_bold</Style>
								</mba:otherwise>
								</mba:choose>
							<mba:url>Mails_Inbox_Detail&amp;MBOX_ID=${mail.mboxID}</mba:url>
						</MAIL_SUBJECT>
					</Column3>
					
					<Column4>
						<MAIL_DATE>
							<Type>Display</Type>
							<Content>${mail.mailDate}</Content>
							<mba:choose>
								<mba:when test="${mail.mailStatus eq unread}">
									<Style>mails_BoldText</Style>
								</mba:when>
							    <mba:otherwise>
									<Style>counterPartyColumn2_bold</Style>
								</mba:otherwise>
								</mba:choose>
						</MAIL_DATE>
					</Column4>
			
			</MAIL_LIST>
		</mba:forEach>
		</MailDisplayTable>	
			
			
		<linebreak>
			<Type>LineBreak</Type>
		</linebreak>
		
		
		<MAIL_DELETE>
			<Type>Button</Type>
			<DisplayType>Submit</DisplayType>
			<Value>Delete</Value>
			<BtnValue>Delete</BtnValue>
		    <Style>SelectButton</Style>
		</MAIL_DELETE>
	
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
	


</Mails_Inbox>
