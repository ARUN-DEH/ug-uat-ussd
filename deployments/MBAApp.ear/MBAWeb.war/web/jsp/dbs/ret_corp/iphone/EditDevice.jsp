<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="deviceIDX" name="deviceIDX" />
<mba:set var="exDev" value="${devices[deviceIDX]}" />

<EditDevice>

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
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Edit</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help />
    
    <Activation_DeviceNameDisplay>
        <Type>Display</Type>
        <Content>Device Name</Content>
        <Style>FMB_10.2.1_ActivationConfirmMPINDisplay</Style>
    </Activation_DeviceNameDisplay>
    
	<deviceName>
        <Type>Text</Type>
        <Size>15</Size>
        <Title></Title>      
        <Style>FMB_10.2.1_Activation_NewMPINField</Style>
        <Placeholder></Placeholder>
        <Value>
			<mba:out value="${exDev[1]}" />
		</Value>
   	</deviceName>
	
	<Activation_DeviceIDDisplay>
        <Type>Display</Type>
        <Content>Device ID</Content>
        <Style>FMB_10.2.1_ActivationConfirmMPINDisplay</Style>
    </Activation_DeviceIDDisplay>
    
    <Activation_DeviceID>
        <Type>Display</Type>
        <Content>
        	<mba:out value="${exDev[2]}" />
        </Content>
        <Style>FMB_10.2.1_Activation_NewMPINField</Style>
    </Activation_DeviceID>
    
    <!-- hidden data start -->
	<deviceID>
		<Type>HiddenDisplay</Type>
		<Content>
			<mba:out value="${exDev[2]}" />
		</Content>
	</deviceID>

	<deviceIDX>
		<Type>HiddenDisplay</Type>
		<Content>
			<mba:out value="${deviceIDX}" />
		</Content>
	</deviceIDX>
	<!-- hidden data end -->
	
	<SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="90" Width="300" height="200"/>
        <Canvas>
            <Frame X="10" Y="90" Width="300" Height="200" 
                  Style=""/>
            <Column1>
       
<Cancel>
             <Type>Button</Type>
             <DisplayType>Image</DisplayType>
					<Value>Cancel</Value>
					<Style>FMB_10.2.1_ChangeCreditLimit_CancelButtonTwo</Style>
        			<ImgSrc>cancel_normal.png</ImgSrc>
            <Target Action="New">ManageDevices</Target>
            <Frame X="80" Y="10" Width="60" Height="30" />
        </Cancel>
        
        <Confirm>
            <Type>Button</Type>
            <DisplayType>Image</DisplayType>
		            <Value>Ok</Value>
            <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
            <ImgSrc>logout_plain.png</ImgSrc>
            <Target Action="Submit"></Target>
            <Frame X="150" Y="10" Width="60" Height="30" />
        </Confirm>
         
        	</Column1>
        </Canvas>
	</SuccessPageForm_GenericView>
         
 		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	  	<mba:mbparam/>
	  	
</EditDevice>