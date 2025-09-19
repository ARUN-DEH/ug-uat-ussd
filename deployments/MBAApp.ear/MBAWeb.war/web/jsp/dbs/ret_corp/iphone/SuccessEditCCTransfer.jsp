<%@ include file="CommonInclude.jsp" %>
<iPhone_SuccessEditTransfer>
    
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
    
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
    
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>View Transfer Details</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    
    <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >
    
    --><DashBoard_SearchButton>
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
    
    
    <SuccessDisplay>
        <Type>Display</Type>
        <Content><mba:out name="MESSAGE_DESCRIPTION" object="cache"/></Content>
        <Style>10.2.1_BillPayment_SuccessPage_SuccessMessageDisplay</Style>
        
    </SuccessDisplay>
      
	
   <mba:menuAccess menuid="RVSTXN,CVSTXN,RVRTXN,CVRTXN">
    <TransferRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>View Transfer Details</Value>
        <Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
        <ImgSrc>make.png</ImgSrc>       		
        <Target Action="Back">ViewCreditCardTransfer</Target>        
    </TransferRq>
    </mba:menuAccess>
    
    <OkButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>OK</Value>
        <Style>10.2.1_SuccessPage_OK_ButtonStyle2</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
        <Target Action="Back">iPhone_TransactionMenu</Target>
    </OkButton>
    
    
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
    
</iPhone_SuccessEditTransfer>