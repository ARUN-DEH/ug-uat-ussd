<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />

<iPhone_RegisterOnlineSetSmsAndUssdPwd>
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
		<Content>Change Password</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

    <HelpButton>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
     <ImgSrc>faq_btn.png</ImgSrc>
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=iPhone_RegisterOnlineSetSmsAndUssdPwd&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>
    
	<mba:favorite/>


	<!-- <LoginDisplay>
		<Type>Display</Type>
		<Content>Login</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</LoginDisplay> -->
	<mba:cget name="NEXT_CHANNEL_PAGE" var="flag" />
<!-- MBK Android Self Enrollment start -->
	<mba:choose>
		<mba:when test="${flag eq 'SMSUSSD' }">
	
     <LginNewPwd>
     <Type>Password</Type>
     <Title>Enter New SMS Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </LginNewPwd>
     
     <PWD_STRENGTH_INDICATOR>
                   			       <Type>Custom</Type>
                   			       <DataTypeName>PWD_STRENGTH_INDICATOR</DataTypeName>
                   			       <Data>
                   			             <Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
                   			       </Data>
		</PWD_STRENGTH_INDICATOR>
		
     <ConfrmLginNewPwd>
     <Type>Password</Type>
     <Title>Confirm New SMS Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </ConfrmLginNewPwd>

          
	<!-- <LoginDisplay>
		<Type>Display</Type>
		<Content>Transaction</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</LoginDisplay> -->

	<USSDPwd>
     <Type>Password</Type>
     <Title>Enter New USSD Pin</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </USSDPwd>
    
		
     <cnfrmnewUSSD>
     <Type>Password</Type>
     <Title>Confirm New USSD Pin</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </cnfrmnewUSSD>
</mba:when>
<mba:when test="${flag eq 'USSD' }">   
    
	<USSDPwd>
     <Type>Password</Type>
     <Title>Enter New USSD Pin</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </USSDPwd>
    
		
     <cnfrmnewUSSD>
     <Type>Password</Type>
     <Title>Confirm New USSD Pin</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </cnfrmnewUSSD>
     
</mba:when>
	<mba:when test="${flag eq 'SMS' }">
  <LginNewPwd>
     <Type>Password</Type>
     <Title>Enter New SMS Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </LginNewPwd>
     
     <PWD_STRENGTH_INDICATOR>
                   			       <Type>Custom</Type>
                   			       <DataTypeName>PWD_STRENGTH_INDICATOR</DataTypeName>
                   			       <Data>
                   			             <Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
                   			       </Data>
		</PWD_STRENGTH_INDICATOR>
		
     <ConfrmLginNewPwd>
     <Type>Password</Type>
     <Title>Confirm New SMS Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </ConfrmLginNewPwd>
</mba:when>
<mba:otherwise>
<jsp:forward page="iPhone_RegisterOnlineAccountSelection.jsp"></jsp:forward>
</mba:otherwise>
</mba:choose>	
    


    <mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
                <CancelRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRqUserPwd.xml</Target>
                </CancelRq>    
       </mba:when>
        <mba:otherwise>
                    <CancelRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRq.xml</Target>
                </CancelRq> 
    	</mba:otherwise>  
    	</mba:choose>
     
     <ContinueRq>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Value>Continue</Value>
     <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
  	<ImgSrc>go_normal.png</ImgSrc>
     <Target Action="Submit"></Target>
     </ContinueRq> 
   		
	
 
	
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
    
 
<mba:mbparam/>	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_RegisterOnlineSetSmsAndUssdPwd>
           