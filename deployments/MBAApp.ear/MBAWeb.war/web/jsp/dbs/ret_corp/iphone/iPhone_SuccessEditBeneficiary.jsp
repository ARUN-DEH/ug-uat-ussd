<%@ include file="CommonInclude.jsp" %>
<iPhone_SuccessEditBeneficiary>
    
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
        <Content>Edit Beneficiary</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
   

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
        <Content><mba:out name="MESSAGE_DESCRIPTION" object="cache" /></Content>
        <Style>10.2.1_SuccessPage_HeaderLabel1</Style>        
    </SuccessDisplay>
   
    <mba:menuAccess menuid="RMANCP,CMANCP">	
     <AnotherBeneficiaryRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Edit Another Beneficiary</Value>
                    <Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
                    <ImgSrc>make.png</ImgSrc>
                    <Target Action="New">iPhone_RegisteredBeneficiaryList&amp;menuId=MANCP</Target>
                </AnotherBeneficiaryRq>
          </mba:menuAccess>                                                                            
        
                <SuccessPage_StopButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle2</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back">iPhone_TransactionMenu</Target>
                </SuccessPage_StopButton>
  
 <SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	
</iPhone_SuccessEditBeneficiary>