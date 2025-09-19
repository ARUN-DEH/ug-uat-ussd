<%@ include file="CommonInclude.jsp" %>

<mba:cget name="EXISTING_DEVICE" var="exDev" />
<mba:cget name="CLIENT_ID" var="cdeviceID" />
<mba:cget name="DEVICE_TYPE" var="dtype" />

<SetMPINRq>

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
        <Content>Activation</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    
    <ActivationSecurityQuestionGenericViewBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Activation_SecurityQuestionsGenericBGImage</Style>
    </ActivationSecurityQuestionGenericViewBGImage>
    
    <Activation_NewMPINDisplay>
        <Type>Display</Type>
        <Content>Enter New MPIN</Content>
        <Style>FMB_10.2.1_ActivationNewMPINDisplay</Style>
    </Activation_NewMPINDisplay>
    
    <Activation_NewMPINText>
        <Type>Password</Type>
        <Title></Title>
        
        <Style>FMB_10.2.1_Activation_NewMPINField</Style>
        <Placeholder></Placeholder>
    </Activation_NewMPINText> 
    <PWD_STRENGTH_INDICATOR>
                       			       <Type>Custom</Type>
                       			       <DataTypeName>PWD_STRENGTH_INDICATOR</DataTypeName>
                       			       <Data>
                       			             <Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
                       			       </Data>
		</PWD_STRENGTH_INDICATOR>
    <Activation_NewMPINDisplay>
        <Type>Display</Type>
        <Content>Confirm new MPIN</Content>
        <Style>FMB_10.2.1_ActivationConfirmMPINDisplay</Style>
    </Activation_NewMPINDisplay>
    
    <Activation_ConfirmMPIN>
        <Type>Password</Type>
        <Title></Title>
       
        <Style>FMB_10.2.1_Activation_NewMPINField</Style>
        <Placeholder></Placeholder>
    </Activation_ConfirmMPIN>
    
    <!-- sumd -->
    <!-- devicename -->
    <Activation_DeviceNameDisplay>
        <Type>Display</Type>
        <Content>Device Name</Content>
        <Style>FMB_10.2.1_ActivationConfirmMPINDisplay</Style>
    </Activation_DeviceNameDisplay>
    
    <c:choose>
		<c:when test="${exDev != null}">
			<Activation_DeviceName>
		        <Type>Text</Type>
		        <Size>15</Size>
		        <Title></Title>      
		        <Style>FMB_10.2.1_Activation_NewMPINField</Style>
		        <Placeholder></Placeholder>
		        <Value>
					<mba:out value="${exDev[1]}" />
				</Value>
	    	</Activation_DeviceName>
		</c:when>
		<c:otherwise>
			<Activation_DeviceName>
		        <Type>Text</Type>
		        <Size>15</Size>
		        <Title></Title>      
		        <Style>FMB_10.2.1_Activation_NewMPINField</Style>
		        <Placeholder></Placeholder>
		        <Value>
					<mba:out value="${dtype}" />_<mba:out value="${cdeviceID}" />
				</Value>
	    	</Activation_DeviceName>
		</c:otherwise>
	</c:choose>
	
	<!-- deviceID -->
	<Activation_DeviceIDDisplay>
        <Type>Display</Type>
        <Content>Device ID</Content>
        <Style>FMB_10.2.1_ActivationConfirmMPINDisplay</Style>
    </Activation_DeviceIDDisplay>
    
    <Activation_DeviceID>
        <Type>Display</Type>
        <Content>
        	<mba:out value="${cdeviceID}" />
        </Content>
        <Style>FMB_10.2.1_Activation_NewMPINField</Style>
    </Activation_DeviceID>
    <!-- sumd! -->

    
     <ChangeCardLimitCancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>                      
         <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButton</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
        <Target Action="New">iPhone_LoginTabRq.xml</Target>
    </ChangeCardLimitCancelButton>

<c:set var="SelfMpin"  value="${requestScope['UI_CACHE_MANAGER'].cache['SelfMpin']}" />
<mba:choose>
<mba:when test="${SelfMpin eq 'Yes'}">	

    <SelfEnrollMPIN>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>                      
       
        <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </SelfEnrollMPIN>
    		
</mba:when>
<mba:otherwise>       
    <Set_MPIN>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>                      
       
        <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </Set_MPIN>
</mba:otherwise>
</mba:choose>	
    
    <License_Data>
		<Type>Custom</Type>
		<Data>
		<Content><mba:out name="LICENSE_USERID" object="cache"/></Content>
		<Content><mba:out name="LICENSE_CLIENTID" object="cache"/></Content>
		<Content><mba:out name="LICENSE_SEED" object="cache"/></Content>
		</Data>
	</License_Data>
	 <MPINRULES_CUSTOM>
		<Type>Custom</Type>
		<Data>
		<Content><mba:out name="MIN_LENGTH_OF_MPIN" object="cache"/></Content>
		<Content><mba:out name="MAX_LENGTH_OF_MPIN" object="cache"/></Content>
		<Content><mba:out name="MPIN_SPECIAL_CHAR_MANDATORY" object="cache"/></Content>
		<Content><mba:out name="MPIN_SPECIAL_CHARSET" object="cache"/></Content>
		<Content><mba:out name="MPINDIGITMAND" object="cache"/></Content>
		<Content><mba:out name="MPIN_NUM_CHARACTERS_EXCLUDE" object="cache"/></Content>
		<Content><mba:out name="MPINALPHAMAND" object="cache"/></Content>
		<Content><mba:out name="MPIN_CHARACTERS_CASE_TYPE" object="cache"/></Content>
		<Content><mba:out name="MPIN_ALPHA_CHARACTERS_EXCLUDE" object="cache"/></Content>
		<Content><mba:out name="MPINFOURCHARMAND" object="cache"/></Content>
		<Content><mba:out name="RET_MAX_MPIN_IN_HISTORY" object="cache"/></Content>
		</Data>
	</MPINRULES_CUSTOM>
	<PWD_STRENGTH_RULES_CUSTOM>
		                                <Type>Custom</Type>
		                                                <DataTypeName>PWD_STRENGTH_RULES_CUSTOM</DataTypeName>
		                                                <Data>
		                                                                <Content><mba:out name="WEAK_PWD_RULE" object="cache"/></Content>
		                                                                <Content><mba:out name="FAIR_PWD_RULE" object="cache"/></Content>
		                                                                <Content><mba:out name="STRONG_PWD_RULE" object="cache"/></Content>
		                                                                <Content><mba:out name="VSTRONG_PWD_RULE" object="cache"/></Content>
		                                                                <Content><mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/></Content>
		                                                </Data>
	</PWD_STRENGTH_RULES_CUSTOM>
 	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	  
</SetMPINRq>

      

      


	



