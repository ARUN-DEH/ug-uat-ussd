<%@ include file="CommonInclude.jsp" %>
<iPhone_DashboardPageUSERPWD>
    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader>  
    
   
     <LogOut>
         <Type>Button</Type>
         <DisplayType>NavigationButton</DisplayType>
         <Value>%LOGOUT%</Value>
         <BtnValue>%LOGOUT%</BtnValue>
         <Alignment>Right</Alignment> 
         <Title>Logout</Title>
         <ImgSrc>logout_plain.png</ImgSrc>
         <Target Action="Logout">iPhone_LoginTabRq.xml</Target>
         <Style>10.2.1_LogoutButtonStyle</Style>
     </LogOut>
     
      <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
   
     <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Dashboard</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>

     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
   
   <!-- Fix for 682049. Splitting static and dynamic content for ML - start -->
    
      <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="0" Y="30" Width="320" height="25"/>
        <Canvas>
            <Frame X="0" Y="30" Width="320" Height="25" Style=""/>
            <Column1>
    <DashBoard_WelcomeHeader>
        <Type>Image</Type>
        <ImgSrc>welcome_bg.png</ImgSrc>
        <AltText></AltText>
        		<Frame X="0" Y="0" Width="320" Height="25" Style=""/>
        <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
    </DashBoard_WelcomeHeader>
    
    <WelcomeNote>
        <Type>Display</Type>
        		<Content>Welcome </Content>
        		<Frame X="5" Y="2" Width="90" Height="10" Style=""/>
        <Style>10.2.1_Dashboard_WelcomeDisplayStyleRt</Style>
    </WelcomeNote>
    
                 <WelcomeNote>
			<Type>Display</Type>
        		<Content><mba:out object="context" name="USER_PRINCIPAL"/></Content>
        		<Frame X="93" Y="2" Width="200" Height="10" Style=""/>
        		<Style>10.2.1_Dashboard_WelcomeDisplayStyleRt</Style>
		</WelcomeNote>

		<WelcomeNote>
			<Type>Display</Type>
			<Frame X="5" Y="13" Width="120" Height="10" Style=""/>
        		<Content>Last Login Time : </Content>
        		<Style>10.2.1_Dashboard_WelcomeDisplayStyleRt</Style>
		</WelcomeNote>
  
  <WelcomeNote>
        <Type>Display</Type>
        		<Content><mba:out object="cache" name="LAST_LOGIN_TIME" scope="session"/></Content>
        		<Frame X="128" Y="13" Width="192" Height="10" Style=""/>
        		<Style>10.2.1_Dashboard_WelcomeDisplayStyleRt</Style>
    </WelcomeNote>
            </Column1>
        </Canvas>
     </SuccessPageForm_GenericView>
   
  <!-- Fix for 682049. Splitting static and dynamic content for ML - end -->
   
    <Dashboard_background_image>
        <Type>Image</Type>
        <ImgSrc>9icons_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_Dashboard_backGroundimage</Style>
    </Dashboard_background_image>
     <%-- Fix for ticket 655325 Start. 10.2.5 and 10.2.5.1 recon ticket id- 682319  --%>
   
   <!-- Fix for 682049. adjusting yposition to correct the alignment -->
   <mba:menuAccessForGrid menuid="" xposition="0" yposition="0" xincrement="105" yincrement="105" numberofcolumns="3" >
     	<LineBreak1>
   		<Type>LineBreak</Type>
   	</LineBreak1> 
  </mba:menuAccessForGrid>
   
  <DashboardView border="1">
	<Type>Table</Type>
	<Style></Style>
	<Mode View="GenericView" X="10" Y="80" Width="300" Height="260"/>
	<Rec1>
	   <Frame X="0" Y="50" Width="320" Height="320" Style=""/>
	   <Column1>
	   	<mba:menuDisplay page = "Dashboard"/>
       </Column1>
      </Rec1>
   </DashboardView>
   <%-- Fix for ticket 655325 End. 10.2.5 and 10.2.5.1 recon ticket id- 682319 --%>
     <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>   
     <TimeZone>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="IS_TIMEZONE_DIFFERENT" object="cache" scope="session"/></Content> <%--Added for ME TIMEZONE  --%>
	</TimeZone>
     <mba:mbparam/> 
</iPhone_DashboardPageUSERPWD>