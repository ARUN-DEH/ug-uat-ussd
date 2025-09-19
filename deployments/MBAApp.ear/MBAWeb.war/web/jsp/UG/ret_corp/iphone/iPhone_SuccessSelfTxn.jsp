<%@ include file="CommonInclude.jsp" %>
<iPhone_SuccessSelfTxn>
	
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
        <Content>Account Transfer</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
   
    <SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_SuccessPage_Message_ButtonStyle</Style>
     </SuccessPage_SuccessMessagebackgroundDisplay><!--

     <SuccessPage_Image>
        <Type>Image</Type>
        <ImgSrc>tickMark.png</ImgSrc>
        <AltText>Secure Lock</AltText>
        <Style>10.2.1_SuccessPage_LockImageStyle</Style>
    </SuccessPage_Image>
    

    --><SuccessDisplay>
        <Type>Display</Type>
        <Content><mba:out name="MESSAGE_DESCRIPTION" object="cache"/></Content>
        <Style>10.2.1_SuccessPage_HeaderLabel1</Style>
       
    </SuccessDisplay>
    
                <NewTransferButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Make Another Transfer</Value>
                    <Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
                    <ImgSrc>make.png</ImgSrc>
                    <!-- Fix for ticket 637035 . Changed Action value from Back to New -->
                    <Target Action="New">iPhone_InitiateSelfFundsTransfer&amp;menuId=SLFT</Target>
                </NewTransferButton>
                                                                                      
        
                <OkButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle2</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="Back">iPhone_TransactionMenu</Target>
                </OkButton>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>


</iPhone_SuccessSelfTxn>