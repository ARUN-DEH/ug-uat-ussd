<%@ include file="CommonInclude.jsp" %>

<iPhone_AdhocTransfers_TransactionSuccess>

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
    
<!--
     <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
-->
	<mba:mbparam/>
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Adhoc Transfer</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
  
    <SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_SuccessPage_Message_ButtonStyle_Large</Style>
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
        <Content>${ValueObject7}</Content>
        <Style>10.2.1_SuccessPage_HeaderLabel11</Style>
       
    </SuccessDisplay>
   
    <MakeAnotherPaymentRq>
      <Type>Button</Type>
      <DisplayType>Image</DisplayType>
      <Value>Make Another Transfer</Value>
      <Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
      <ImgSrc>make.png</ImgSrc>
      <Target Action="New">iPhone_AdhocTransfers_BeneficiaryDetails&amp;menuId=ADPAY</Target>
    </MakeAnotherPaymentRq>
                                                                        

   <TransactionDoneRq>
      <Type>Button</Type>
      <DisplayType>Image</DisplayType>
      <Value>OK</Value>
      <Style>10.2.1_SuccessPage_OK_ButtonStyle2</Style>
      <ImgSrc>cancel_normal.png</ImgSrc>
      <Target Action="Back">iPhone_TransactionMenu</Target>
   </TransactionDoneRq>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

	
</iPhone_AdhocTransfers_TransactionSuccess>
