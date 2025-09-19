<%@ include file="CommonInclude.jsp" %>
<FPGenerateOtp>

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
        <Content>OTP has been sent to your mobile number registered with Bank</Content>
        <Style>FMB_10.2.1_ActivationNewOTPDisplay2</Style>
    </LoginLabel>
    
  
       
    
    
    <CancelRq>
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
        </CancelRq>
    
    
        <ProceedBtn>
            <Type>Button</Type>
            <DisplayType>Image</DisplayType>
            <Value>Proceed</Value>
            <Style>FMB_10.2.1_ChangeCreditLimit_CancelButtonOTP2</Style>
            <ImgSrc>cancel_normal.png</ImgSrc>
            <Target Action="Submit"></Target>
    </ProceedBtn>
    

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
    
</FPGenerateOtp>