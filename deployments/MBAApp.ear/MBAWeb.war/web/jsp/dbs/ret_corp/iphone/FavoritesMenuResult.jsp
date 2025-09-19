<%@ include file="CommonInclude.jsp" %>
<FavoritesMenuResult>
    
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
        <Content>Favorites</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    

    
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    
    <mba:choose>
    				<mba:when test="${ValueObject10 eq null}">
    				   <StatusHeader_GenericView border="1">
          <Type>Table</Type>
          <Style></Style>
          <Mode View="GenericView" X="0" Y="20" Width="320" Height="120"/>
          <Canvas>
              <Frame X="0" Y="20" Width="320" Height="120" Style=""/>
              <Column1>
                  <DashBoard_MainHeaderDisplay>
                      <Type>Display</Type>
                    <Content>No Favorites are added. Please use Favorites icon on screens to add most frequently used functions and list them here.</Content>
        <Style></Style>
                      <Frame X="8" Y="20" Width="300" Height="120" />
                  </DashBoard_MainHeaderDisplay>
              </Column1>
          </Canvas>
      </StatusHeader_GenericView> 
                            		</mba:when>
        			<mba:otherwise>
        			
    
    <mba:forEach items="${ValueObject10}" var="FavList" varStatus="position">
        <SelfAuditImageLink<mba:out value="${position.index}"/>>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <mba:choose>
        <mba:when test="${FavList.params eq null}">
        <URL><mba:out value="${FavList.iphoneURL}"/>&amp;menuId=<mba:out value="${FavList.menuId}"/></URL>
        </mba:when>
        <mba:otherwise>
        <URL><mba:out value="${FavList.iphoneURL}"/>&amp;<mba:out value="${FavList.params}"/>&amp;menuId=<mba:out value="${FavList.menuId}"/></URL>
        </mba:otherwise>
        </mba:choose>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </SelfAuditImageLink<mba:out value="${position.index}"/>>
    
    <SelfAuditImageLinkDisplay<mba:out value="${position.index}"/>>
        <Type>Display</Type>
        <Content><mba:out value="${FavList.menuName}"/></Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </SelfAuditImageLinkDisplay<mba:out value="${position.index}"/>>
    </mba:forEach>
    
    </mba:otherwise>
        		</mba:choose>
   <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   <mba:mbparam/> 
   	
</FavoritesMenuResult>