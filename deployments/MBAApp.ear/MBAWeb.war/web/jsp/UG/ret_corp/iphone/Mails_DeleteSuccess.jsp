<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_DeleteSuccess>

	<SuccessPage_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </SuccessPage_NavigationHeader>  
    
   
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
        <Content>
        	<mba:if test="${cm.cache['FOLDER_ID'] eq 'IB'}">Inbox</mba:if>
			<mba:if test="${cm.cache['FOLDER_ID'] eq 'ML'}">Sent</mba:if>
			<mba:if test="${cm.cache['FOLDER_ID'] eq 'TR'}">Trash</mba:if>
		</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
   
   <SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_SuccessPage_Message_ButtonStyle</Style>
     </SuccessPage_SuccessMessagebackgroundDisplay>

    <MessageDisplay>
        <Type>Display</Type>
        <Content><mba:out name="DELETE_MSG" object="cache"/></Content>
        <Style>10.2.1_BillPayment_SuccessPage_SuccessMessageDisplay</Style>
       
    </MessageDisplay>
    
     
    <ok_button>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>OK</Value>                      
        <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButtonTwo</Style>
        <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
        <Target Action="New">
        	<mba:if test="${cm.cache['FOLDER_ID'] eq 'IB'}">Mails_Inbox</mba:if>
			<mba:if test="${cm.cache['FOLDER_ID'] eq 'ML'}">Mails_Sent&amp;menuId=MSENT</mba:if>
			<mba:if test="${cm.cache['FOLDER_ID'] eq 'TR'}">Mails_Trash&amp;menuId=MTRASH</mba:if>
		</Target>
    </ok_button>
    

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</Mails_DeleteSuccess>
