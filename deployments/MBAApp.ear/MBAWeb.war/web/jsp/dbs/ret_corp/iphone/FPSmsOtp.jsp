<%@ include file="CommonInclude.jsp" %>
<FPSmsOtp>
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
     <Content>Forgot Transaction Password</Content>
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
        <Content>If you already received an OTP, please enter the OTP and Continue. Else, Please Generate OTP.</Content>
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
            <mba:choose>
				<mba:when test="${USER_TYPE eq '1'}">
            		<Target Action="Back">iPhone_LoginRq</Target>
           	 	</mba:when>
            	<mba:otherwise>
            		<Target Action="Back">iPhone_CorpLoginRq</Target>
            	</mba:otherwise>
            </mba:choose>
        </Cancel>
    <GenerateOTP>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Generate OTP</Value>
        <Style>FMB_10.2.1_ChangeCreditLimit_CancelButtonOTP</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
        <Target Action="New">FPGenerateOtp</Target>
    </GenerateOTP>
    
    
        <Submit_SMSOTP>
            <Type>Button</Type>
            <DisplayType>Image</DisplayType>
            <Value>Continue</Value>
            <Style>FMB_10.2.1_ChangeCreditLimit_CancelButtonOTP2</Style>
            <ImgSrc>cancel_normal.png</ImgSrc>
            <Target Action="Submit"></Target>
    </Submit_SMSOTP>


	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
	
</FPSmsOtp>