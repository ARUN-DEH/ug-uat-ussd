<%@include file="CommonInclude.jsp" %>
<Mails_Menu>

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
	<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>Mails_Menu</Content>
	     </helpPage>
	
	<line7>
		<Type>LineBreak</Type>
	</line7>
	
	<Mails_Inbox>
		<Type>HyperlinkDisplay</Type>
		<Content>Inbox</Content>
		<Style>MainMenuStyle</Style>
		<mba:url>Mails_Inbox&amp;menuId=MINBOX</mba:url>
	</Mails_Inbox>
	
	<Mails_Compose>
		<Type>HyperlinkDisplay</Type>
		<Content>Compose</Content>
		<Style>MainMenuStyle</Style>
		<mba:url>Mails_Compose&amp;FOLDER_ID=&amp;MAIL_SEND=&amp;menuId=MCOMP</mba:url>
	</Mails_Compose>
	
	<Mails_Sent>
		<Type>HyperlinkDisplay</Type>
		<Content>Sent</Content>
		<Style>MainMenuStyle</Style>
		<mba:url>Mails_Sent&amp;menuId=MSENT</mba:url>
	</Mails_Sent>
	
	<Mails_Trash>
		<Type>HyperlinkDisplay</Type>
		<Content>Trash</Content>
		<Style>MainMenuStyle</Style>
		<mba:url>Mails_Trash&amp;menuId=MTRASH</mba:url>
	</Mails_Trash>
	
	<Mails_Broadcast>
		<Type>HyperlinkDisplay</Type>
		<Content>Broadcast Message</Content>
		<Style>MainMenuStyle</Style>
		<mba:url>Mails_Broadcast&amp;menuId=MBROM</mba:url>
	</Mails_Broadcast>
	
	<FOLDER_ID>
		<Type>HiddenDisplay</Type>
		<Content></Content>
	</FOLDER_ID>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
</Mails_Menu>