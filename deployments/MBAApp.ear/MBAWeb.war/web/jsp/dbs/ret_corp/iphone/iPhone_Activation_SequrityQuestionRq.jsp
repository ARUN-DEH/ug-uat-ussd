<%@ include file="CommonInclude.jsp" %>
<iPhone_Activation_SequrityQuestionRq>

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
        <Content>Welcome to Finacle Mobile Banking</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    <HelpButton>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
     <ImgSrc>faq_btn.png</ImgSrc>
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=iPhone_Activation_SequrityQuestionRq&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>
          <TableHeaderDisplay>
                    <Type>Display</Type>
                    <Content>Enter the Security questions</Content>
                    <Style>FMB_10.2.1_Activation_SecurityHeaderTwo</Style>
                    <Frame X="10" Y="4" Width="200" Height="30" />
                    
                </TableHeaderDisplay>

         
   <ActivationSecurityQuestionGenericViewBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Activation_SecurityQuestionsGenericBGImage</Style>
    </ActivationSecurityQuestionGenericViewBGImage>
    
     <!--FMB_10.2.1_ChequeBookRequestSuccessHeaderGenericView -->
   <PendingApprovalTable border="0">
        <Type>Table</Type>
        <Style></Style>
<Mode View="GenericViewInTable" X="10" Y="100" Width="300" Height="150"/>
      
      <mba:set var="userDetails" value="${ValueObject2}"></mba:set>
  	<mba:forEach items="${ValueObject1}" var="securityQuestions" varStatus="rowCounter" begin="0">
    <mba:set var="type" value="DATE"></mba:set>
        <Rec1>
            <Frame X="0" Y="3" Width="300" Height="40" Style="FB_PendingApprovalHeaderFrameStyle" TargetURL=""/>
            <Column1>
                               
               <mba:choose>
               <mba:when test="${securityQuestions.mFieldType eq type}">
               <BeneficiaryId>
                    <Type>Display</Type>
                    <Content><mba:out value="${securityQuestions.mSecurityDesc}"/></Content>
                    <Style>FMB_10.2.1_LoginPage_GenericViewInTableFontDisplay</Style>
                    <Frame X="10" Y="5" Width="100" Height="30"/>
              </BeneficiaryId>
                
                <Question${rowCounter.index}>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd>True</Rqd>
                    <Style>10.2.1_contactus_referAfriend_display</Style>
                    <Placeholder><mba:out value="${userDetails.dateFormat}"/></Placeholder>
                    <Frame X="120" Y="5" Width="170" Height="30" />
                </Question${rowCounter.index}>
               </mba:when>
               
               <mba:otherwise>
                <BeneficiaryId>
                    <Type>Display</Type>
                    <Content><mba:out value="${securityQuestions.mSecurityDesc}"/></Content>
                    <Style>FMB_10.2.1_LoginPage_GenericViewInTableFontDisplay</Style>
                    <Frame X="10" Y="5" Width="100" Height="30"/>
              	</BeneficiaryId>
               
                <Question${rowCounter.index}>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd>True</Rqd>
                    <Style>10.2.1_contactus_referAfriend_display</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="5" Width="170" Height="30" />
                </Question${rowCounter.index}>
               </mba:otherwise>
		</mba:choose>
                </Column1>
        </Rec1>                
         </mba:forEach>       
                
                
                
                                
           
        
    </PendingApprovalTable>
    
    
     <ActivationSecurityQuestionCancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>                      
        <Style>FMB_10.2.1_ChangeCreditLimit_CancelButtonTwo</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
        <Target Action="Back">iPhone_LoginTabRq.xml</Target>
        <Frame X="150" Y="165" Width="75" Height="30" />
    </ActivationSecurityQuestionCancelButton>
    
    
    <Validate_Credentials>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Continue</Value>                      
        
        <Style>FMB_10.2.1_ChangeCreditLimit_CancelButtonThree</Style>
        <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
        <Target Action="Submit"></Target>
        <Frame X="150" Y="165" Width="75" Height="30" />
    </Validate_Credentials>
    
    
   
   <SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>      
</iPhone_Activation_SequrityQuestionRq>

	



