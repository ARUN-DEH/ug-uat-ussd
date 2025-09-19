<%@ include file="CommonInclude.jsp" %>
<iPhone_FPChangePWDSuccess>
<NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    <DashBoard_MainHeader>
     <Type>Image</Type>
     <ImgSrc>tobbar_bg.png</ImgSrc>
     <AltText></AltText>
     <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
     </DashBoard_MainHeader>
     
     <DashBoard_MainHeaderDisplay>
     <Type>Display</Type>
     <Content>Force Password change</Content>
     <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
     </DashBoard_MainHeaderDisplay>
     
  
     
    
     
    <LoginLabel>
        <Type>Display</Type>
        <Content>Password is set successfully</Content>
        <Style>FMB_10.2.1_ActivationNewOTPDisplay2</Style>
    </LoginLabel>
    
    <LoginButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>OK</Value>
        <Style>10.2.1_SuccessPage_OkButton</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </LoginButton>
   
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
</iPhone_FPChangePWDSuccess>
