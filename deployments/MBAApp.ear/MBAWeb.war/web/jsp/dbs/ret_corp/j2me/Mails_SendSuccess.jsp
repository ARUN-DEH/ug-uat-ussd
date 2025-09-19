<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_SendSuccess>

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
					<Style></Style>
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
					<Style></Style>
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
					<Content>
						<mba:if test="${cm.cache['FOLDER_ID'] eq 'IB'}">Inbox</mba:if>
						<mba:if test="${cm.cache['FOLDER_ID'] ne 'IB'}">Compose</mba:if>
					</Content>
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
	</Line>

	<TEST>
		<MessageDisplay>
			<Type>Display</Type>
			<Content><mba:out name="SUCCESS_MSG" object="cache"/></Content>
		</MessageDisplay>
	</TEST>

	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
				<List>
					<mba:if test="${cm.cache['FOLDER_ID'] eq 'IB'}">
					<ok_inbox_button>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<Value>OK</Value>
						<Style>selectButton</Style>
						<BtnValue>OK</BtnValue>
					</ok_inbox_button>
					</mba:if>
					<mba:if test="${cm.cache['FOLDER_ID'] eq '' or cm.cache['FOLDER_ID'] eq null}">
						<ok_menu_button>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value>OK</Value>
							<Style>selectButton</Style>
							<BtnValue>OK</BtnValue>
						</ok_menu_button>
					</mba:if>
				</List>
		</ComboList>
	</Combo1>
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>

</Mails_SendSuccess>