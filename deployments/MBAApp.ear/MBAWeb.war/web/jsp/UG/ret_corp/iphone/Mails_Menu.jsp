<%@include file="CommonInclude.jsp" %>
<Mails_Menu>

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
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Mails</Content>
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
 	 
   <InboxImageLink>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>Mails_Inbox&amp;menuId=MINBOX</URL>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLink</Style>
    </InboxImageLink>
    
    <InboxImageLinkDisplay>
        <Type>Display</Type>
        <Content>Inbox</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </InboxImageLinkDisplay>
    

    <ComposeImageLink>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>Mails_Compose&amp;menuId=MCOMP</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </ComposeImageLink>
    
    <ComposeImageLinkDisplay>
        <Type>Display</Type>
        <Content>Compose</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </ComposeImageLinkDisplay>

    <SentImageLink>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>Mails_Sent&amp;menuId=MSENT</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </SentImageLink>
    
    <SentImageLinkDisplay>
        <Type>Display</Type>
        <Content>Sent</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </SentImageLinkDisplay>
    
     <TrashImageLink>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>Mails_Trash&amp;menuId=MTRASH</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </TrashImageLink>
    
    <TrashImageLinkDisplay>
        <Type>Display</Type>
        <Content>Trash</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </TrashImageLinkDisplay>
    
    <BroadcastImageLink>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>Mails_Broadcast&amp;menuId=MBROM</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </BroadcastImageLink>
    
    <BroadcastImageLinkDisplay>
        <Type>Display</Type>
        <Content>Broadcast Message</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </BroadcastImageLinkDisplay>
    
   <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   <mba:mbparam/> 

</Mails_Menu>