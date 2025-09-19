<%@ include file="CommonInclude.jsp" %>
<FPSetPasswordSuccess>

 <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    <DashBoard_MainHeader>
     <Type>Image</Type>
     <ImgSrc>tobbar_bg.png</ImgSrc>
     <AltText></AltText>
     <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
     </DashBoard_MainHeader>
     
     <DashBoard_MainHeaderDisplay>
     <Type>Display</Type>
     <Content>Forgot Transaction Password</Content>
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
     
    
    <SuccessDisplay>
        <Type>Display</Type>
        <Content><mba:out name="SUCCESS_MSG" object="cache"/></Content>
        <Style>FMB_10.2.1_ActivationNewOTPDisplay2</Style>
    </SuccessDisplay>
    
    
    
    <ok_button>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>OK</Value>
        <Style>10.2.1_SuccessPage_OkButton</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
         <mba:choose>
				<mba:when test="${USER_TYPE eq '1'}">
        <Target Action="New">iPhone_LoginTabRq.xml</Target>  
           	 	</mba:when>
            	<mba:otherwise>
            		<Target Action="New">iPhone_CorpLoginTabRq.xml</Target>
            	</mba:otherwise>
            </mba:choose>
    </ok_button>
</FPSetPasswordSuccess>
