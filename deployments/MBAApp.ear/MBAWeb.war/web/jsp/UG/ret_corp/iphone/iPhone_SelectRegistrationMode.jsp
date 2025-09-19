<%@ include file="CommonInclude.jsp" %>
<iPhone_SelectRegistrationMode>
    
     <Request1_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </Request1_NavigationHeader> 
    

     
       
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel">iPhone_LoginSelect</Target>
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
        <Content>Select Registration Mode</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
     <HelpButton>
                <Type>Button</Type>
                <DisplayType>Image</DisplayType>
                <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
                <ImgSrc>faq_btn.png</ImgSrc>
                <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=iPhone_SelectRegistrationMode&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>
       
     <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton> -->

<mba:cget name="REGISTRATION_MODE" var="flag" />

<mba:choose>	
	    <mba:when test="${flag eq '0' }">
		<jsp:forward page="iPhone_SelfEnrollmentOfflineDetails.jsp"></jsp:forward>
		</mba:when>
		
		<mba:when test="${flag eq '1' }">
		<jsp:forward page="iPhone_SelfEnrollmentOnlineDetails.jsp"></jsp:forward>
		</mba:when>  
		<mba:when test="${flag eq '2' }">	
    
    <TwinLabelRedBGGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="0" Y="20" Width="300" Height="200"/>
        <Canvas>
            <Frame X="0" Y="20" Width="300" Height="230" Style=""/>
            <Column1>
                            
   <RegisterOnline_Link>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>        
        <URL>iPhone_SelfEnrollmentOnlineDetails&amp;__AUTHENTICATE__=True&amp;AUTHENTICATION_REQUEST=True&amp;USER_TYPE=1</URL>
        <Style></Style>
        <Frame X="20" Y="50" Width="280" Height="31" />        
    </RegisterOnline_Link>                                                                                 

    <RegisterOnline_Display>
        <Type>Display</Type>
        <Content>Register Online</Content>
        <Frame X="25" Y="50" Width="280" Height="30" />        
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </RegisterOnline_Display>

    
    <RegisterOffline_Link>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>iPhone_SelfEnrollmentOfflineDetails&amp;__AUTHENTICATE__=True&amp;AUTHENTICATION_REQUEST=True&amp;USER_TYPE=1</URL>
        <Style></Style>
         <Frame X="20" Y="80" Width="280" Height="31" />        
        
    </RegisterOffline_Link>
    
    
    <RegisterOffline_Display>
        <Type>Display</Type>
        <Content>Register Offline</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
        <Frame X="25" Y="80" Width="280" Height="30" />                
    </RegisterOffline_Display> 
    
    
    
	
   <RegisterInquiry_Link>
        <Type>ImageLink</Type>
        <URL>iPhone_InquireRegistrationStatus&amp;__AUTHENTICATE__=True&amp;AUTHENTICATION_REQUEST=True&amp;USER_TYPE=1</URL>
        <ImgSrc>grey.png</ImgSrc>
        <Frame X="20" Y="110" Width="280" Height="31" />        
        <Style></Style>
    </RegisterInquiry_Link>
    
 
    <RegisterInquiry_Display>
        <Type>Display</Type>
        <Content>Inquire Registeration Status</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
       <Frame X="25" Y="110" Width="280" Height="30" />                
    </RegisterInquiry_Display>  
    
                </Column1>
        </Canvas>
 </TwinLabelRedBGGenericView>
</mba:when>	
				
</mba:choose>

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
    
	
</iPhone_SelectRegistrationMode>