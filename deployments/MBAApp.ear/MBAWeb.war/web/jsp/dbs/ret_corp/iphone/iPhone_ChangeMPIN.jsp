<%@ include file="CommonInclude.jsp" %>
<iPhone_ChangeMPIN>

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
        <Content>Change MPIN</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
     <mba:favorite/>
    <!--<HelpButton>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
     <ImgSrc>faq_btn.png</ImgSrc>
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=iPhone_ChangeMPIN&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>-->
    <mba:Help/>
    <ActivationSecurityQuestionGenericViewBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Activation_SecurityQuestionsGenericBGImage</Style>
    </ActivationSecurityQuestionGenericViewBGImage>
    
      <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
    <mba:mbparam/> 

    
    <Activation_NewMPINDisplay>
        <Type>Display</Type>
        <Content>Enter Old MPIN</Content>
        <Style>FMB_10.2.1_ActivationNewMPINDisplay</Style>
    </Activation_NewMPINDisplay>
    
    <Activation_OldMPINText>
        <Type>Password</Type>
        <Title></Title>
        <Rqd>True</Rqd>
		<Size></Size>      
		<Style>FMB_10.2.1_Activation_NewMPINField</Style>
        <Placeholder></Placeholder>
    </Activation_OldMPINText> 
    
    <Activation_NewMPINDisplay>
        <Type>Display</Type>
        <Content>Enter new MPIN</Content>
        <Style>FMB_10.2.1_ActivationConfirmMPINDisplay</Style>
    </Activation_NewMPINDisplay>
    
    <Activation_NewMPINText>
        <Type>Password</Type>
        <Title></Title>
		<Size></Size>      
        <Rqd>True</Rqd>
        <Style>FMB_10.2.1_Activation_NewMPINField</Style>
        <Placeholder></Placeholder>
    </Activation_NewMPINText>
    <PWD_STRENGTH_INDICATOR>
                  			       <Type>Custom</Type>
                  			       <DataTypeName>PWD_STRENGTH_INDICATOR</DataTypeName>
                  			       <Data>
                  			             <Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
                  			       </Data>
		</PWD_STRENGTH_INDICATOR>
    <Activation_NewMPINDisplay>
        <Type>Display</Type>
        <Content>Confirm new MPIN</Content>
        <Style>FMB_10.2.1_ActivationConfirmMPINDisplay</Style>
    </Activation_NewMPINDisplay>
    
    <Activation_ConfirmMPINText>
        <Type>Password</Type>
        <Title></Title>
		<Size></Size>      
 		<Rqd>True</Rqd>
        <Style>FMB_10.2.1_Activation_NewMPINField</Style>
        <Placeholder></Placeholder>
    </Activation_ConfirmMPINText>
    
  <ChangeCardLimitCancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>                      
         <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButton</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
        <Target Action="Back"></Target>
    </ChangeCardLimitCancelButton>
    
    <Change_MPIN>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>                      
       
        <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
        
    </Change_MPIN>
    <MPINRULES_CUSTOM>
		<Type>Custom</Type>
		<Data>
		<Content><mba:out name="MIN_LENGTH_OF_MPIN" object="cache"/></Content>
		<Content><mba:out name="MAX_LENGTH_OF_MPIN" object="cache"/></Content>
		<Content><mba:out name="MPIN_SPECIAL_CHAR_MANDATORY" object="cache"/></Content>
		<Content><mba:out name="MPIN_SPECIAL_CHARSET" object="cache"/></Content>
		<Content><mba:out name="MPINDIGITMAND" object="cache"/></Content>
		<Content><mba:out name="MPIN_NUM_CHARACTERS_EXCLUDE" object="cache"/></Content>
		<Content><mba:out name="MPINALPHAMAND" object="cache"/></Content>
		<Content><mba:out name="MPIN_CHARACTERS_CASE_TYPE" object="cache"/></Content>
		<Content><mba:out name="MPIN_ALPHA_CHARACTERS_EXCLUDE" object="cache"/></Content>
		<Content><mba:out name="MPINFOURCHARMAND" object="cache"/></Content>
		<Content><mba:out name="RET_MAX_MPIN_IN_HISTORY" object="cache"/></Content>
		</Data>
	</MPINRULES_CUSTOM>
 
   <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<PWD_STRENGTH_RULES_CUSTOM>
	                                <Type>Custom</Type>
	                                                <DataTypeName>PWD_STRENGTH_RULES_CUSTOM</DataTypeName>
	                                                <Data>
	                                                                <Content><mba:out name="WEAK_PWD_RULE" object="cache"/></Content>
	                                                                <Content><mba:out name="FAIR_PWD_RULE" object="cache"/></Content>
	                                                                <Content><mba:out name="STRONG_PWD_RULE" object="cache"/></Content>
	                                                                <Content><mba:out name="VSTRONG_PWD_RULE" object="cache"/></Content>
	                                                                <Content><mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/></Content>
	                                                </Data>
	</PWD_STRENGTH_RULES_CUSTOM>	
</iPhone_ChangeMPIN>
