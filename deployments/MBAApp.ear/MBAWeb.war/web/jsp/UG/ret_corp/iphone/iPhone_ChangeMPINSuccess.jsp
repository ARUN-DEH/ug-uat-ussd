<%@ include file="CommonInclude.jsp" %>
<iPhone_ChangeMPINSuccess>
    
    <SuccessPage_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </SuccessPage_NavigationHeader>  
    
    
     <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Change MPIN</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
      <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
    
    
    <ActivationSuccess>
        <Type>Custom</Type> 
		<DataTypeName>AccountOne</DataTypeName> 
		<Data> 
			
            <AvailableBalance>ALPyEtZCqa3oVCRw2GxngKP1gZ3/s3B2sVzmFA+To23JtLUomhVaU7eITFNAQuqH</AvailableBalance>
        </Data> 
        
       

    </ActivationSuccess> 


    
    
    <SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_SuccessPage_Message_ButtonStyle_MPIN</Style>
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
        <Content><mba:out name="CHANGE_MPIN_MESSAGE" object="cache"/></Content>
        <Style>10.2.1_SuccessPage_HeaderLabel</Style>
        
    </SuccessDisplay>
    
    <!--
      <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_SuccessPage_MPIN</Style>
       
    </seperator> 
    
    --><!--
        <ChangeCardLimitCancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Close</Value>                      
       
          <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButtonTwo</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
        <Target Action="Back">iPhone_MorePage</Target>
    </ChangeCardLimitCancelButton>
    
    -->
    
    <ChangeCardLimitSubmitButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>OK</Value>                      
       <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButtonTwo</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="New">iPhone_MoreTabPageUrlRqs</Target>
    </ChangeCardLimitSubmitButton>
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
    <mba:mbparam/>
</iPhone_ChangeMPINSuccess>