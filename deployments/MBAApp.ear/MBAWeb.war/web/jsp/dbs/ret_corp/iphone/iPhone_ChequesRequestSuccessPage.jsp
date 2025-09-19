<%@ include file="CommonInclude.jsp" %>
<iPhone_ChequesRequestSuccessPage>
    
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
        <Content>New Cheque Book Request</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    
    <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >
    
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
<!--
     <SuccessPage_Image>
        <Type>Image</Type>
        <ImgSrc>tickMark.png</ImgSrc>
        <AltText>Secure Lock</AltText>
        
        <Style>10.2.1_SuccessPage_LockImageStyle</Style>
    </SuccessPage_Image>
    
-->
    <SuccessDisplay>
        <Type>Display</Type>
        <Content><mba:out name="SUCCESS_MESSAGE_CHK" object="cache"/></Content>
        <Style>ChequeRequestSuccessPage</Style>
       
    </SuccessDisplay>
   
    
    <NewTransferButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Make Another Request</Value>
        <Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
        <ImgSrc>make.png</ImgSrc>
        <Target Action="New">iPhone_NewChequeRequest&amp;menuId=CHBKRQ</Target>
    </NewTransferButton>
    
    
    <__HOME__>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>OK</Value>
        <Style>10.2.1_SuccessPage_OK_ButtonStyle2</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
        <Target Action="Submit">iPhone_ChequesLandingPage</Target>
    </__HOME__>
  
  <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

  
</iPhone_ChequesRequestSuccessPage>