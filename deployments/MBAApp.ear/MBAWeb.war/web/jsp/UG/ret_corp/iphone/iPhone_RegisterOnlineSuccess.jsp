<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />

<iPhone_RegisterOnlineSuccess>
	
	<SuccessPage_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </SuccessPage_NavigationHeader>  
    
   
    <LogoutButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Right</Alignment> 
        <Title>Logout</Title>
        <ImgSrc>logout_plain.png</ImgSrc>
        <Target Action="Logout">FutureBank_LoginTabPage</Target>
        <Style>10.2.1_LogoutButtonStyle</Style>
    </LogoutButton>
       
    

    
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
    
       
       <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="35" Width="300" height="400"/>
        <Canvas>
            <Frame X="10" Y="45" Width="300" Height="400" Style=""/>
            <Column1>  
   
    <SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
       <Frame X="0" Y="0" Width="300" Height="60"/>        
     </SuccessPage_SuccessMessagebackgroundDisplay>


    

    <SuccessDisplay>
        <Type>Display</Type>
        <Content>Registration is Completed. Your user id is <mba:out name="USER_ID" object="cache"/></Content>
        <Style>10.2.1_SuccessPage_HeaderLabel</Style>
        <Frame X="17" Y="0" Width="290" Height="60"/>              
    </SuccessDisplay>
    
         
		<mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
                <OkButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Frame X="120" Y="75" Width="60" Height="30"/>                            
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRqUserPwd.xml</Target>
                </OkButton>    
       </mba:when>
       <mba:otherwise> 
                <OkButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Frame X="120" Y="75" Width="60" Height="30"/>                            
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRq.xml</Target>
                </OkButton> 
    	</mba:otherwise>  
    	</mba:choose>   
    	

           
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_RegisterOnlineSuccess>
