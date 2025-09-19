<%@ include file="CommonInclude.jsp" %>
<iPhone_FrgtPwdOtpMsg>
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
     <Content>Forgot  Password</Content>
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
     
     <mba:Help/>
     
    <LoginLabel>
        <Type>Display</Type>
        <Content>Have You Recieved the OTP?</Content>
        <Style>FMB_10.2.1_ActivationNewOTPDisplay2</Style>
    </LoginLabel>
    
    
    

       
    
    
    <Cancel>
            <Type>Button</Type>
            <DisplayType>Image</DisplayType>
            <Value>Cancel</Value>
            <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButtonOTP</Style>
            <ImgSrc>cancel_normal.png</ImgSrc>
            <Target Action="Back"></Target>
        </Cancel>
    <NoRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>No</Value>
        <Style>FMB_10.2.1_ChangeCreditLimit_CancelButtonOTP</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </NoRq>
    
    
        <YesRq>
            <Type>Button</Type>
            <DisplayType>Image</DisplayType>
            <Value>Yes</Value>
            <Style>FMB_10.2.1_ChangeCreditLimit_CancelButtonOTP2</Style>
           <ImgSrc>go_normal.png</ImgSrc>
            <Target Action="Submit"></Target>
    </YesRq>


<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>

</iPhone_FrgtPwdOtpMsg>	