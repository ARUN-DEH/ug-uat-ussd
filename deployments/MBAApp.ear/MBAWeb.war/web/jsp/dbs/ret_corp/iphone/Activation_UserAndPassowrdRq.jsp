<%@ include file="CommonInclude.jsp" %>

<Activation_UserAndPassowrdRq>

     <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Refresh">iPhone_LoginTabRq.xml</Target>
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
        <Content>Activation</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help />
    
    <ActivationSecurityQuestionGenericViewBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Activation_SecurityQuestionsGenericBGImage</Style>
    </ActivationSecurityQuestionGenericViewBGImage>

        <ActivationUsernameDisplay>
                    <Type>Display</Type>
                    <Content>Username:</Content>
                    <Style>FMB_10.2.1_Activation_UsernameTextLabel</Style>
                </ActivationUsernameDisplay>
   
    <CorpId>
        <Type>Text</Type>
        <Title></Title>
        <Rqd>True</Rqd>
        <Style>FMB_10.2.1_Activation_UsernameText</Style>
        <Placeholder></Placeholder>
    </CorpId> 
    

        <Activation_CancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>                      
        
        <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButton</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
        <Target Action="Back"></Target>
    </Activation_CancelButton>
         
    <__AUTHENTICATE__>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>                      
        <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </__AUTHENTICATE__>
    
    <USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>
	<Language>
		<Type>HiddenDisplay</Type>
		<Content>en</Content>
	</Language>
	
	<AUTHENTICATION_REQUEST>
		<Type>HiddenDisplay</Type>
		<Content>True</Content>
	</AUTHENTICATION_REQUEST>

</Activation_UserAndPassowrdRq>