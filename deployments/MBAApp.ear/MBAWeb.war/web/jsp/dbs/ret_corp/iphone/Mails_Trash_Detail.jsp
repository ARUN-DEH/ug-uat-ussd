<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Trash_Detail>

		<NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    <LogoutButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Right</Alignment> 
        <Title>Logout</Title>
        <ImgSrc>logout_plain.png</ImgSrc>
        <Target Action="Logout">FutureBank_LoginTabPage</Target>
        <Style>10.2.1_LogoutButtonStyle</Style>
    </LogoutButton>
    
    <mba:mbparam/>
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Trash</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
   
   <mba:Help/> 
   
   <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    
    <DashBoard_SearchButton1>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>10.2.5_HeaderImage_One</Style>
        <ImgSrc>Delete_Mail.png</ImgSrc>
        <Target Action="New">Mails_Trash_DeleteMail</Target>
    </DashBoard_SearchButton1>
    
  
	<mba:set var="mailDetail" value="${cm.cache['MAIL_DETAIL']}"/>
	
	 <Combo3>
		<Type>Combo</Type>
		<Style></Style>
		<ComboList>
			<List>
				<FromDisplay>
					<Type>Display</Type>
					<Content>From</Content>
					<Style>displayStyle_title</Style>
				</FromDisplay>
			</List>
			<List>
				<FROM_ID>
					<Type>Display</Type>
					<Content>${mailDetail.fromIDDisplayView}</Content>
					<Style>displayStyle_content</Style>
				</FROM_ID>
			</List>
		</ComboList>
	</Combo3>
	
	<Combo3>
		<Type>Combo</Type>
		<Style></Style>
		<ComboList>
			<List>
				<ToDisplay>
					<Type>Display</Type>
					<Content>To</Content>
					<Style>displayStyle_SubjectDate</Style>
				</ToDisplay>
			</List>
			<List>
				<FROM_ID>
					<Type>Display</Type>
					<Content>${mailDetail.toIDDisplayView}</Content>
					<Style>displayStyle_content</Style>
				</FROM_ID>
			</List>
		</ComboList>
	</Combo3>
	
	
	<Combo3>
		<Type>Combo</Type>
		<Style></Style>
		<ComboList>
			<List>
				<SubjectDisplay>
					<Type>Display</Type>
					<Content>Subject</Content>
					<Style>displayStyle_SubjectDate</Style>
				</SubjectDisplay>
			</List>
			<List>
				<MAIL_SUBJECT>
					<Type>Display</Type>
					<Content>${mailDetail.mail.mailSubject}</Content>
					<Style>displayStyle_content</Style>
				</MAIL_SUBJECT>
			</List>
			
		</ComboList>
	</Combo3>
	
	<Combo3>
		<Type>Combo</Type>
		<Style></Style>
		<ComboList>
			<List>
				<DateDisplay>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>displayStyle_SubjectDate</Style>
				</DateDisplay>
			</List>
			<List>
				<MAIL_DATE>
					<Type>Display</Type>
					<Content>${mailDetail.mail.mailDate}</Content>
					<Style>displayStyle_content</Style>
				</MAIL_DATE>
			</List>
			
		</ComboList>
	</Combo3>
             
			   	
	<MessageDisplay>
                 <Type>Display</Type>
                 <Content>Message</Content>
                 <Style>displayStyle_SubjectDate</Style>
             </MessageDisplay>

	<MAIL_BODY>
		<Type>TextArea</Type>
                    <Value>${mailDetail.mailBody}</Value>
                    <Style>TextArea_RMMails</Style>
	</MAIL_BODY>

	<BackToTrash>
                 <Type>Button</Type>
                 <DisplayType>Image</DisplayType>
                 <Value>Go to Trash</Value>                      
                 <Style>Mails_GotoButton_Center</Style>
                 <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                 <Target Action="Submit"></Target>
	</BackToTrash>
	
	<MBOX_ID>
		<Type>HiddenDisplay</Type>
		<Content>${mailDetail.mail.mboxID}</Content>
	</MBOX_ID>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
</Mails_Trash_Detail>
