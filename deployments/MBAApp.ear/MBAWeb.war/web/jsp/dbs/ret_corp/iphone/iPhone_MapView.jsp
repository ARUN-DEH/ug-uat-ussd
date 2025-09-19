<%@ include file="CommonInclude.jsp" %>
<iPhone_MapView>
    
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
    
    
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Location Search</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
     <PointOfInterests>
        <Type>MapView</Type>
        <Service>POI</Service>
        <mba:set var="selectedATMBranch" value="${ValueObject6}"></mba:set>
         <myPoint>
                <Type>pLatlong</Type>
                <Content><mba:out value="${selectedATMBranch.MLatitude}"/>,<mba:out value="${selectedATMBranch.MLongitude}"/></Content>
                <Description><mba:out value="${selectedATMBranch.MArea}"/>,<mba:out value="${selectedATMBranch.MCity}"/>,<mba:out value="${selectedATMBranch.MState}"/></Description>
                <Url></Url>
                <ShowPin>True</ShowPin>
        </myPoint>  
      </PointOfInterests>        

</iPhone_MapView>