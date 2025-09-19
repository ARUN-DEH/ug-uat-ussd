<%@ include file="CommonInclude.jsp"%>
<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set>   
<IPhone_ContactUS>    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader>  
     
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
    <mba:otherwise>
     <__AUTHENTICATE__>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Back"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </__AUTHENTICATE__>
     </mba:otherwise>
     </mba:choose>
     
     <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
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
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=IPhone_ContactusDetails&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>
    </mba:when>
     <mba:when test="${loginstatus eq 'Y'}">   
    <mba:Help/>
    </mba:when>
     </mba:choose>
    
                <DashBoard_SearchButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value></Value>                      
                    <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
                    <ImgSrc>More_icon.png</ImgSrc>
                    <Target Action="Submit"></Target>
                </DashBoard_SearchButton>
    
        
                <TransactionDate>
                        <Type>Display</Type>
                        <Content>Current ${cm.cache['stateorregion']}:${cm.cache['selectedstateorregion']}</Content>
                        <Style>10.2.1_ContactUsByStateDisplay</Style>
                        <Frame X="20" Y="13" Width="100" Height="20" />
                </TransactionDate>
                
                <Back>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Modify</Value>                      
                    <Style>10.2.1_ContactUsByStateModifyButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Back"></Target>
                </Back>

    
    
   <TransactionListTable border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="10" Y="90" Width="300" Height="250"/>
        <mba:set var="counter" value="1"></mba:set>
		<mba:forEach 	items="${ValueObject4}" var="resultvo" varStatus="i">
		 <mba:set var="counter" value="2"></mba:set>
        <Rec1>
            <Frame X="0" Y="0" Width="300" Height="45" Style="" TargetURL=""/>
            
            <Column1>
            
            <DashBoard_MainHeader>
                    <Type>Image</Type>
                    <ImgSrc>contact_bg.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="0" Width="300" Height="50" />
            </DashBoard_MainHeader>
                
                
                <TransactionDate>
                        <Type>Display</Type>
                        <Content>${resultvo.name }</Content>
                        <Style>10.2.1_ContactUsStateName</Style>
                        <Frame X="20" Y="13" Width="100" Height="20" />
                </TransactionDate>
                
                <ContactUs_PhoneNumber>
                        <Type>Button</Type>
                        <DisplayType>Image</DisplayType>
                        <Value>${resultvo.contactNumber }</Value>                      
                        <Style>10.2.1_ContactUsPhoneNumber</Style>
                        <ImgSrc>call_button.png</ImgSrc>
                        <Target Action="Submit"></Target>
                        <Frame X="150" Y="7" Width="134" Height="30" />
                </ContactUs_PhoneNumber>
              
               
            </Column1>
        </Rec1>
        
        
	</mba:forEach>
         
                
      
   </TransactionListTable>
      <mba:if test="${counter==1}">	
				<NoData>
                        <Type>Display</Type>
                        <Content><mba:out  value="Sorry, No results available for your search criteria" /></Content>
                        <Style>10.2.1_ContactUsByStateDisplay</Style>
                        <Frame X="20" Y="13" Width="100" Height="20" />
                </NoData>
	</mba:if>  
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
	<DRPDWN_REGION>
		<Type>HiddenDisplay</Type>		
		<Content>${param.DRPDWN_REGION}</Content>
	</DRPDWN_REGION>
	<DRPDWN_STATE>
		<Type>HiddenDisplay</Type>
		
		<Content>${param.DRPDWN_STATE}</Content>
	</DRPDWN_STATE>   
        <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</IPhone_ContactUS>


