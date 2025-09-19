<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
<mba:set var="ShowSuccess" value="${SHOW_SUCCESS_PAGE}"/>
            <mba:choose>
			<mba:when test="${ShowSuccess=='N'}">
             <iPhone_RegisterOtherChannelsSetPassword>
			</mba:when>
			<mba:otherwise>
             <iPhone_RegisterOtherChannelsSuccess>
			</mba:otherwise>
			</mba:choose>

<NavigationHeader>
		<Type>Navigation</Type>
		<Title></Title>
		<ImgSrc>Finacle_Logo.png</ImgSrc>
		<Style></Style>
	</NavigationHeader>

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
		<Content>Register for Other Channels</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

	
	<mba:Help isforpassword="true"/>
	<mba:favorite/>


	<!-- <LoginDisplay>
		<Type>Display</Type>
		<Content>Login</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</LoginDisplay> -->
<mba:set var="NewChannels" value="${NEW_REG_FLAVORS}"/>	
<mba:set var="ShowSuccess" value="${SHOW_SUCCESS_PAGE}"/>	
<mba:if test="${ShowSuccess=='N'}">		
<mba:if test="${NewChannels.contains('S')}">
	
     <smspassword>
     <Type>Password</Type>
     <Title>Enter New SMS Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </smspassword>
     
    <PWD_STRENGTH_INDICATOR>
                   			       <Type>Custom</Type>
                   			       <DataTypeName>PWD_STRENGTH_INDICATOR</DataTypeName>
                   			       <Data>
                   			             <Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
                   			       </Data>
	</PWD_STRENGTH_INDICATOR>  
	
	 
	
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
		
     <smspassword_confirm>
     <Type>Password</Type>
     <Title>Confirm New SMS Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </smspassword_confirm>
     
     	
</mba:if>
<mba:if test="${NewChannels.contains('U')}">
	
	<ussdpin>
     <Type>Password</Type>
     <Title>Enter New USSD Pin</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </ussdpin>
     
     
     <ussdpin_confirm>
     <Type>Password</Type>
     <Title>Confirm New USSD Pin</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </ussdpin_confirm>
</mba:if>
  	
      <mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>     
                    <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>                                     
                    <Target Action="New">iPhone_MorePageUserPwd</Target>
                </CancelButton>    
       </mba:when>
        <mba:otherwise>
                    <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_MorePage</Target>
                </CancelButton> 
    	</mba:otherwise>  
    </mba:choose>   
    	  
     
     <SelfEnroll_OtherChannels_Submit>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Value>Submit</Value>
     <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
  	<ImgSrc>go_normal.png</ImgSrc>
     <Target Action="Submit"></Target>
     </SelfEnroll_OtherChannels_Submit> 
   		
</mba:if>
<mba:if test="${ShowSuccess=='Y'}">	
   <mba:set var="NewDeRegisteredChannels" value="${NEW_DEREG_FLAVORS}"/>
      
       <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="35" Width="300" height="90"/>
        <Canvas>
            <Frame X="10" Y="45" Width="300" Height="90" Style=""/>
            <Column1>     

       <SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
       <Frame X="0" Y="0" Width="300" Height="90"/>        
     </SuccessPage_SuccessMessagebackgroundDisplay>                        
           
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
    
    <mba:forEach var="channal" items="${resultMap}"  varStatus="counter">
    <SuccessDisplay>
        <Type>Display</Type>
			<Content><mba:out value="${channal.key}"/>: <mba:out value="${channal.value}"/></Content>
        <Style>FMB_10.6.x_SuccessHeader</Style>
    </SuccessDisplay>
  </mba:forEach>   
  
                 <OKButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>                 
                    <Style>FMB_10.6.x_SuccessPageOKButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <mba:choose>
                    <mba:when test="${buildtype eq 'Pwd'}">
					    <mba:choose>
                        <mba:when test="${NewDeRegisteredChannels.contains('G')}"> 
                        <Target Action="New">IPhone_LogOut&amp;__LOGOUT__=__LOGOUT__&amp;USER_TYPE=1&amp;IPhoneLPage=iPhone_LoginTabRqUserPwd.xml</Target>                        
                        </mba:when>
						<mba:otherwise>
                       <Target Action="New">iPhone_MorePageUserPwd</Target>
                    </mba:otherwise>
                    </mba:choose>
                    </mba:when>
                    <mba:otherwise>
					    <mba:choose>
                        <mba:when test="${NewDeRegisteredChannels.contains('G')}"> 
                        <Target Action="New">IPhone_LogOut&amp;__LOGOUT__=__LOGOUT__&amp;USER_TYPE=1&amp;IPhoneLPage=iPhone_LoginTabRq.xml</Target>                        
                       </mba:when>
						<mba:otherwise>
                       <Target Action="New">iPhone_MorePage</Target>
                        </mba:otherwise>
                        </mba:choose>
                          
                    </mba:otherwise>
                    </mba:choose>
                </OKButton>
</mba:if>
    
  
	

     
 
<mba:mbparam/>	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

            <mba:choose>
			<mba:when test="${ShowSuccess=='N'}">
             </iPhone_RegisterOtherChannelsSetPassword>
			</mba:when>
			<mba:otherwise>
             </iPhone_RegisterOtherChannelsSuccess>
			</mba:otherwise>
			</mba:choose>
           