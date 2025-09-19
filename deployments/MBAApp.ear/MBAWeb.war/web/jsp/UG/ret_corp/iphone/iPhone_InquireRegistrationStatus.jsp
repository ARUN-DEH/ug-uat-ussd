<%@ include file="CommonInclude.jsp" %>
<iPhone_InquireRegistrationStatus>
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
    
    <mba:mbparam/>
    
      <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Inquire registration Status</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <HelpButton>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
     <ImgSrc>faq_btn.png</ImgSrc>
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=iPhone_InquireRegistrationStatus&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>  
     	
     
       <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="10" Y="50" Width="300" height="320"/>
        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="310" Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="10" Width="300" Height="450"/>
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                              
               
    			 <DisplayLabel>
                    <Type>Display</Type>
                    <Content>Request ID</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="9" Y="30" Width="200" Height="30"/>
                </DisplayLabel>
                
  
                <RequestId>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd></Rqd>
                    <Style></Style>
                    <Frame X="9" Y="63" Width="160" Height="30" />
                </RequestId>
                
                 <DisplayLabe2>
                    <Type>Display</Type>
                    <Content>Customer ID</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="9" Y="100" Width="200" Height="30"/>
                </DisplayLabe2>
                
  
                <CustId>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd></Rqd>
                    <Style></Style>
                    <Frame X="9" Y="133" Width="160" Height="30" />
                </CustId>
                
                <DisplayLabe3>
                    <Type>Display</Type>
                    <Content>Account ID</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="9" Y="170" Width="200" Height="30"/>
                </DisplayLabe3>
                
  
                <AccntId>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd></Rqd>
                    <Style></Style>
                    <Frame X="9" Y="203" Width="160" Height="30" />
                </AccntId>
                
                
                
                 <GoButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Go</Value>                      
                    <Style>FMB_10.2.1_LoginPage_GoButton</Style>
                    <ImgSrc>goNormal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="120" Y="265" Width="70" Height="30" />
                </GoButton>
                
   
                
  
             
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    	
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
 
	

</iPhone_InquireRegistrationStatus>
           