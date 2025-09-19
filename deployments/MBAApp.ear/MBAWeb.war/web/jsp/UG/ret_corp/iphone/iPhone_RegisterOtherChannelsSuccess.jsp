<%@ include file="CommonInclude.jsp" %>
<mba:set var="NewDeRegisteredChannels" value="${NEW_DEREG_FLAVORS}"/>

<iPhone_RegisterOtherChannelsSuccess>
	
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
        <Content>Register for Other Channels</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
       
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
                    <c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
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
  
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_RegisterOtherChannelsSuccess>
