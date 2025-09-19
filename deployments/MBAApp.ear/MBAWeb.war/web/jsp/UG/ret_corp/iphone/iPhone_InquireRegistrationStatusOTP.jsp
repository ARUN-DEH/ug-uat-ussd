<%@ include file="CommonInclude.jsp" %>
<iPhone_InquireRegistrationStatusOTP>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILDTYPE']}" />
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
        <Content>Authorization</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <HelpButton>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
     <ImgSrc>faq_btn.png</ImgSrc>
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=iPhone_InquireRegistrationStatusOTP&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>       
	        	
     
       <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="35" Width="300" height="400"/>
        <Canvas>
            <Frame X="10" Y="45" Width="300" Height="400" Style=""/>
            
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="450"/>
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                                              
    			
    			<DisplayLabel>
                    <Type>Display</Type>
                    <Content>If you have already received OTP, please enter the OTP and Submit. Else, please 'Generate OTP' </Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="10" Y="-20" Width="285" Height="120"/>
                </DisplayLabel>
                
               
    			
    			 <DisplayLabel>
                    <Type>Display</Type>
                    <Content>SMS OTP</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="9" Y="75" Width="200" Height="30"/>
                </DisplayLabel>
                
  
                <OTP>
                    <Type>Number</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd></Rqd>
                    <Style></Style>
                    <Frame X="9" Y="103" Width="160" Height="30" />
                </OTP>
                
                   <SelfEnroll_GenerateOTP>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Generate OTP</Value>                      
                    <Style>FMB_10.2.1_LoginPage_GoButton</Style>
                    <ImgSrc>goNormal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="187" Y="103" Width="100" Height="30" />
                </SelfEnroll_GenerateOTP>
                
                
          <mba:choose>
           <mba:when test="${buildtype eq 'Pwd'}">                
                <ContinueButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="145" Width="70" Height="30" />
                </ContinueButton>
               </mba:when>
             <mba:otherwise>
                <__MPIN__>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="145" Width="70" Height="30" />
                </__MPIN__>                    
               </mba:otherwise>
             </mba:choose>
                
              		<mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRqUserPwd.xml</Target>
                    <Frame X="75" Y="145" Width="70" Height="30" />
                </CancelButton>    
       </mba:when>
        <mba:otherwise>
                    <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRq.xml</Target>
                    <Frame X="75" Y="145" Width="70" Height="30" />
                </CancelButton> 
    	</mba:otherwise>  
    	</mba:choose>   
    	  
               
             
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    	
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/> 	        

</iPhone_InquireRegistrationStatusOTP>