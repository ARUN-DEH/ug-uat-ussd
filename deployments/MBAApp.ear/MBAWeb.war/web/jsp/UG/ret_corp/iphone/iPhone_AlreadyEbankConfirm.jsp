<%@ include file="CommonInclude.jsp" %>
<iPhone_AlreadyEbankConfirm>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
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
    
	<mba:Help/> 
	    
<mba:set var="channels" value="${INDIVIDUAL_IDS}"/>	
<mba:set var="ShowSuccess" value="${SHOW_SUCCESS_PAGE}"/>	
     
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
                    <Frame X="0" Y="0" Width="300" Height="180"/>
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                                              

<mba:choose>
<mba:when  test="${channels.containsKey('G')}">	

	    			
    			<DisplayLabel>
                    <Type>Display</Type>
		        	<Content>User is already registered to mobile banking channel. Please click below to login with your credentials</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="10" Y="-20" Width="285" Height="120"/>
                </DisplayLabel>                                   			
                
        <mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
                <SelfEnrollAlrdyEbankNoRegister>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Go to Login Page</Value>
                    <Frame X="90" Y="85" Width="115" Height="30"/>                            
                    <Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
                    <ImgSrc>make.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRqUserPwd.xml</Target>
                </SelfEnrollAlrdyEbankNoRegister>    
       </mba:when>
       <mba:otherwise> 
                <SelfEnrollAlrdyEbankNoRegister>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Go to Login Page</Value>
                    <Frame X="90" Y="85" Width="115" Height="30"/>                            
                    <Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
                    <ImgSrc>make.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRq.xml</Target>
                </SelfEnrollAlrdyEbankNoRegister> 
    	</mba:otherwise>  
    	</mba:choose>   

</mba:when>
<mba:otherwise>
   
	    			
    			<DisplayLabel>
                    <Type>Display</Type>
			        <Content>You are trying to enroll for mobile banking channel. Do you want to continue?</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="10" Y="-20" Width="285" Height="120"/>
                </DisplayLabel>   
                
                                                			                
        <mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
                <SelfEnrollAlrdyEbankNoRegister>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>NO</Value>
                    <Frame X="82" Y="85" Width="60" Height="30"/>                            
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRqUserPwd.xml</Target>
                </SelfEnrollAlrdyEbankNoRegister>    
       </mba:when>
       <mba:otherwise>
       
                <SelfEnrollAlrdyEbankNoRegister>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>NO</Value>
                    <Frame X="82" Y="85" Width="60" Height="30"/>                            
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRq.xml</Target>
                </SelfEnrollAlrdyEbankNoRegister> 
    	</mba:otherwise>  
    	</mba:choose>   
    	
    	 <SelfEnrollAlrdyEbankRegister>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>YES</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="147" Y="85" Width="60" Height="30" />
           </SelfEnrollAlrdyEbankRegister>
</mba:otherwise>
</mba:choose>             
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    	
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/> 	        

</iPhone_AlreadyEbankConfirm>