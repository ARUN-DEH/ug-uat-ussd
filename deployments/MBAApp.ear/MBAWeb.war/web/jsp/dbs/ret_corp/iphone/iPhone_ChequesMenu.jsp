<%@ include file="CommonInclude.jsp" %>
<iPhone_ChequesMenu>
    
     <Request1_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </Request1_NavigationHeader> 
    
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
        <Content>Cheques</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
	
	 <BtnChequeInquiry>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_MobiTokenButton</Style>
        <ImgSrc>grey.png</ImgSrc>
        <Target Action="Submit">iPhone_Cheque_SearchCriteria</Target>
    </BtnChequeInquiry>
    
    <DisplayList>
        <Type>Display</Type>
        <Content>Status Inquiry</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </DisplayList>
     
     <BtnStopCheque>
       <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_DematAccountButton</Style>
        <ImgSrc>grey.png</ImgSrc>
        <Target Action="Submit">iPhone_Stop_Cheques</Target>
    </BtnStopCheque>
    
    <DisplayList>
        <Type>Display</Type>
        <Content>Stop Cheque</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </DisplayList>
    
    <BtnChequeBookReq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_DematAccountButton</Style>
        <ImgSrc>grey.png</ImgSrc>
        <Target Action="Submit">iPhone_NewChequeRequest&amp;menuId=CHBKRQ</Target>
    </BtnChequeBookReq>
    
    <DisplayList>
        <Type>Display</Type>
        <Content>Cheque Book Request</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </DisplayList>
     
     <BtnViewChequeImage>
       <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_DematAccountButton</Style>
        <ImgSrc>grey.png</ImgSrc>
        <Target Action="Submit">ChequeImageInquiry</Target>
    </BtnViewChequeImage>
    
    <DisplayList>
        <Type>Display</Type>
        <Content>View Cheque Image</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </DisplayList>

 	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
</iPhone_ChequesMenu>