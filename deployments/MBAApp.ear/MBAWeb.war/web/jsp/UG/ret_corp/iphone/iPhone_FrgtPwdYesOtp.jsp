<%@ include file="CommonInclude.jsp" %>
<iPhone_FrgtPwdYesOtp>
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
     <Content>Forgot Password</Content>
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
        <Content>Please enter the SMS OTP sent to your registered mobile number</Content>
        <Style>FMB_10.2.1_ActivationNewOTPDisplay2</Style>
    </LoginLabel>
    
    
    
   <OldPwdDisplay>
           <Type>Display</Type>
           <Content>SMS OTP</Content>
           <Style>FMB_10.2.1_ActivationNewOTPDisplay</Style>
       </OldPwdDisplay>
       
      
       <SMSOTP>
           <Type>Number</Type>
           <Title></Title>
   		<Style>FMB_10.2.1_ActivationNewOTPDisplay</Style>
           <Placeholder></Placeholder>
       </SMSOTP>
       
    
    
    <Cancel>
            <Type>Button</Type>
            <DisplayType>Image</DisplayType>
            <Value>Cancel</Value>
            <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButtonOTP</Style>
            <ImgSrc>cancel_normal.png</ImgSrc>
            <Target Action="Back"></Target>
        </Cancel>

    
    
        <ContinueRq>
            <Type>Button</Type>
            <DisplayType>Image</DisplayType>
            <Value>Continue</Value>
            <Style>FMB_10.2.1_ChangeCreditLimit_CancelButtonOTP2</Style>
            <ImgSrc>go_normal.png</ImgSrc>
            <Target Action="Submit"></Target>
    </ContinueRq>


	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
	
</iPhone_FrgtPwdYesOtp>