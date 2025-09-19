<%@ include file="CommonInclude.jsp" %>
<iPhone_AccountStatement_Success>
    
    <SuccessPage_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </SuccessPage_NavigationHeader> 
    
    <mba:mbparam/>
    
   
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
        <Content>Account Statement</Content>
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
        <Content><mba:out name="SuccessMsg" object="cache"/></Content>
        <Style>10.2.1_SuccessPage_HeaderLabel1</Style>
       
    </SuccessDisplay>
    
                <mba:menuAccess menuid="RSREQ,CSREQ">
		                <AnotherRequest>
		                    <Type>Button</Type>
		                    <DisplayType>Image</DisplayType>
		                    <Value>Make Another Statement</Value>
		                    <Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
		                    <ImgSrc>make.png</ImgSrc>
		                    <Target Action="New">iPhone_AccountStatement_main&amp;menuId=ACCSTM</Target>
		                </AnotherRequest>
                </mba:menuAccess>
                                                                                      
        
                <SuccessPage_StopButton>
		                    <Type>Button</Type>
		                    <DisplayType>Image</DisplayType>
		                    <Value>OK</Value>
		                    <Style>10.2.1_SuccessPage_OK_ButtonStyle2</Style>
		                    <ImgSrc>cancel_normal.png</ImgSrc>
		                    <Target Action="Back">iPhone_ServiceRqs</Target>
                </SuccessPage_StopButton>

  			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		
 
</iPhone_AccountStatement_Success>