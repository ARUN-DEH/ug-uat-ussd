<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Compose>
	<JavaScriptFile>DefaultButton.js</JavaScriptFile>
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
			<mba:favorite/>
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
					<Content>Compose</Content>
					<Style>userNameStyle</Style>
				</MiniStmt>
			</List>
			
			<List>
				<MAIL_MENU>
					<Type>Button</Type>
					<Value></Value>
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
      <Content>Mails_Compose</Content>
     </helpPage>

	<DispAcc>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Header>
					<Type>Display</Type>
					<Content>To*</Content>
					<Style>BodytextCol1</Style>
				</Header>
			</List>
			<List>
				<TO_ID>
					<Type>Options</Type>
					<Style>BodytextCol2</Style>
					<Options>
						
						<mba:forEach items="${cm.cache['TO_LIST']}" var="cocd" varStatus="position">
							<Option>
								<Content><mba:out value="${cocd.description}"/></Content>
                                 <Value><mba:out value="${cocd.code}"/></Value>
                                  <Selected><mba:if test="${cm.cache['TO_ID'] eq cocd.code}">1
                                  </mba:if></Selected>
                                 
                                  
								</Option>
						</mba:forEach>
					 </Options>
					
				</TO_ID>
			</List>
		</ComboList>
	</DispAcc>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<DispAcc1>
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
					<Content><mba:out name="DATE_DISPLAY" object="cache"/></Content>
					<Style>BodytextCol2</Style>
				</MAIL_DATE>
			</List>
		</ComboList>
	</DispAcc1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<DispAcc2>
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
				<SUBJECT>
					<Type>Text</Type>
					<Style>BodyText</Style>
					
					<Rqd></Rqd>
				</SUBJECT>
			</List>
		</ComboList>
	</DispAcc2>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<DispAcc3>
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
	</DispAcc3>
	
	<DispAcc3>
		<Type>Combo</Type>
		<Style>TextAreaStyle</Style>
		<ComboList>
			<List>
				<MAIL_BODY>
					<Type>TextArea</Type>
					<PlaceHolder>TextArea1</PlaceHolder >
					<TRows>5</TRows>
					<TCols>90</TCols>
					<Value><mba:if test="${cm.cache['MAIL_BODY'] ne '' or cm.cache['MAIL_BODY'] ne null}">
						${cm.cache['MAIL_BODY']}
					</mba:if></Value>
					<Rqd>True</Rqd>
				</MAIL_BODY>
			</List>
		</ComboList>
	</DispAcc3>
	

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>


	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<mba:if test="${cm.cache['FOLDER_ID'] eq 'IB'}">
					<CANCEL_COMPOSE_INBOX_BUTTON>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<Value>Cancel</Value>
						<Style>selectButton</Style>
						<BtnValue></BtnValue>
						<ValidationEnabled>False</ValidationEnabled>
					</CANCEL_COMPOSE_INBOX_BUTTON>
					</mba:if>
					<mba:if test="${cm.cache['FOLDER_ID'] eq '' or cm.cache['FOLDER_ID'] eq null}">
						<CANCEL_COMPOSE_MENU_BUTTON>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value>Cancel</Value>
							<Style>selectButton</Style>
							<BtnValue></BtnValue>
							<ValidationEnabled>False</ValidationEnabled>
						</CANCEL_COMPOSE_MENU_BUTTON>
					</mba:if>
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
	</Combo1>
	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
</Mails_Compose>
