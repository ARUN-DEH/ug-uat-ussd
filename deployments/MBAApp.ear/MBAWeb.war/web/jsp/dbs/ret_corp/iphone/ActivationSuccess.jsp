<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devicename" name="Activation_DeviceName" />
<mba:set var="CONFIRM_MPIN_MESSAGE" value="You have been activated successfully for Device ${devicename}. Please login to access the application."/>

<ActivationSuccess>
    
    <SuccessPage_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </SuccessPage_NavigationHeader>  
    
      <!-- <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>  -->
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
    
	<mba:Help />
    
    <ActivationSuccess>
        <Type>Custom</Type> 
		<DataTypeName>AccountOne</DataTypeName> 
		<Data> 
			
            <AvailableBalance>ALPyEtZCqa3oVCRw2GxngKP1gZ3/s3B2sVzmFA+To23JtLUomhVaU7eITFNAQuqH</AvailableBalance>
        </Data> 
        
       

    </ActivationSuccess> 


    
    
    <SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_SuccessPage_Message_ButtonStyle_MPIN</Style>
    </SuccessPage_SuccessMessagebackgroundDisplay>
    <!--
    <SuccessPage_Image>
        <Type>Image</Type>
        <ImgSrc>tickMark.png</ImgSrc>
        <AltText>Secure Lock</AltText>
        
        <Style>10.2.1_SuccessPage_LockImageStyle</Style>
    </SuccessPage_Image>
    -->
    
    <SuccessDisplay>
        <Type>Display</Type>
        <Content><mba:out value="${CONFIRM_MPIN_MESSAGE}" /></Content>
        <Style>10.2.1_SuccessPage_HeaderLabel_activation_mpinsuccess</Style>
        
    </SuccessDisplay>
    
    <!--
      <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_SuccessPage_MPIN</Style>
       
    </seperator> 
    -->
    <ok_button>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Login</Value>                      
        <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButtonTwo</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <mba:choose>
		<mba:when test="${USER_TYPE eq '1'}">
            <Target Action="New">iPhone_LoginTabRq.xml</Target>
           	</mba:when>
        <mba:otherwise>
            <Target Action="New">iPhone_CorpLoginTabRq.xml</Target>
            	</mba:otherwise>
              </mba:choose>  
    </ok_button>
       
 	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>  

</ActivationSuccess>
      

      


	



