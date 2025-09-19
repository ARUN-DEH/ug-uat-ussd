<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="deviceIDX" name="deviceIDX" />

<mba:set var="exDev" value="${devices[deviceIDX]}" />

<mba:cget var="OPSTATUS" name="OPSTATUS" />

<c:choose>
	<c:when test="${OPSTATUS == 'SUCCESS'}">
		<mba:set var="alert" value="Device ${exDev[1]} successfully updated." />
	</c:when>
	<c:otherwise>
		<mba:set var="alert" value="Device ${exDev[1]} update failed." />
	</c:otherwise>
</c:choose>

<EditDevice_Success>
    
    <SuccessPage_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </SuccessPage_NavigationHeader>  
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Edit User</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    
    <SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_SuccessPage_Message_ButtonStyle</Style>
     </SuccessPage_SuccessMessagebackgroundDisplay>

    <SuccessDisplay>
        <Type>Display</Type>
        <Content><mba:out value="${alert}" /></Content>
        <Style>10.2.1_SuccessPage_HeaderLabel_withouttick</Style>    
    </SuccessDisplay>
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="90" Width="300" height="200"/>
        <Canvas>
            <Frame X="10" Y="90" Width="300" Height="200" 
                  Style=""/>
            <Column1>
                
               
                <Confirm>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="New">ManageDevices&amp;menuId=MACTD</Target>
                    <Frame X="120" Y="10" Width="60" Height="30" />
                </Confirm>

          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
  
   <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   <mba:mbparam/>
   
</EditDevice_Success>