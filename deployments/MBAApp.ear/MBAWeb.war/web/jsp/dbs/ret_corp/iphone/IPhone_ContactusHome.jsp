<%@ include file="CommonInclude.jsp"%>
<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set>     
<IPhone_ContactUS>
<mba:displayErrorMessage/>           
            
    <Request1_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </Request1_NavigationHeader>   
    
      <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
     <mba:choose>
     <mba:when test="${loginstatus eq 'Y'}">
     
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
        <Target Action="Back"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
  </mba:when>
     </mba:choose>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Contact Us</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
       <mba:choose>
     <mba:when test="${loginstatus eq '' or loginstatus eq null}">  
     <HelpButton>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
     <ImgSrc>faq_btn.png</ImgSrc>
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=IPhone_ContactusHome&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>
    </mba:when>
     <mba:when test="${loginstatus eq 'Y'}">   
      </mba:when>
    <mba:Help/>
    </mba:choose>
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>                 
   
    

      
    
       
    <TwinLabelRedBGGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="10" Y="115" Width="300" Height="150"/>
                    <Canvas>
                        <Frame X="10" Y="70" Width="300" Height="150" Style=""/>
                        <Column1>
                            
                            <ActivationSecurityQuestionGenericViewBGImage>
                                <Type>Image</Type>
                                <ImgSrc>box_314x81.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="0" Width="300" Height="105" />
                            </ActivationSecurityQuestionGenericViewBGImage>
                        
                            <DRPDWN_REGION>
                                <Type>Options</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Options>                                    
                                    <mba:forEach items="${ValueObject2}" var="regionvo" >
										<Option>
											<Content>${regionvo.displayName }</Content>
											<Value>${regionvo.value }</Value>
											<mba:if test="${regionvo.value eq param.DRPDWN_REGION }">												
											<Selected>1</Selected> 
											</mba:if>
											
										</Option>
					</mba:forEach>
                                </Options>
                                <Style>10.2.1_ContactUs_SelectOption</Style>
                                <Placeholder>Select By Region</Placeholder>
                                <Frame X="10" Y="-25" Width="180" Height="35" />
                            </DRPDWN_REGION>
                            
                            <ByRegion>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Go</Value>                      
                                <Style>10.2.1_ContactUs_GoButton</Style>
                                <ImgSrc>goNormal.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                 <Frame X="210" Y="12" Width="50" Height="30" />
                            </ByRegion> 
                            
                            
                            <DRPDWN_STATE>
                                <Type>Options</Type>
                                <Title></Title>                                
                                <Options>
                                    <mba:forEach items="${ValueObject3}" var="statevo" >
										<Option>
											<Content>${statevo.displayName }</Content>
											<Value>${statevo.value }</Value>
											<mba:if test="${statevo.value eq param.DRPDWN_STATE}">
											<Selected>1</Selected>
											</mba:if>
										</Option>
									</mba:forEach>
                                </Options>
                                <Style>10.2.1_ContactUs_SelectOption</Style>
                                <Placeholder>Select By State:</Placeholder>
                                <Frame X="10" Y="25" Width="180" Height="35" />
                            </DRPDWN_STATE>
                            
                            <ByState>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Go</Value>                      
                                <Style>10.2.1_ContactUs_GoButton</Style>
                                <ImgSrc>goNormal.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                <Frame X="210" Y="62" Width="50" Height="30" />
                            </ByState> 
                            
                                                                                 
                                                        
                        </Column1>
                    </Canvas>
                </TwinLabelRedBGGenericView>

                            <ContactUs_GoButton>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Go</Value>                      
                                <Style>10.2.1_ContactUs_GoButton</Style>
                                <ImgSrc>goNormal.png</ImgSrc>
                                <Target Action="New">FMB_ContactUsByState</Target>

                            </ContactUs_GoButton> 
   <mba:choose>
     <mba:when test="${loginstatus eq '' or loginstatus eq null}">
   <USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>
	<AUTHENTICATION_REQUEST>
		<Type>HiddenDisplay</Type>
		<Content>True</Content>
	</AUTHENTICATION_REQUEST>	
	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>HomePage.xml</Content>
	</CancelPage>
	 </mba:when>
	 </mba:choose>
	<serviceType>
	<Type>HiddenDisplay</Type>
	<Content>Dynamic</Content>
	</serviceType> 
         
 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</IPhone_ContactUS>