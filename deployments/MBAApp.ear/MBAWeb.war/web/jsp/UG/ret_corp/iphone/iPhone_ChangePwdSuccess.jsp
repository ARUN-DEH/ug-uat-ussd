<%@ include file="CommonInclude.jsp" %>
<iPhone_ChangePwdSuccess>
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
     <Content>Change  Password</Content>
     <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
     </DashBoard_MainHeaderDisplay>
     
   
     
    
     
    <LoginLabel>
        <Type>Display</Type>
        <Content>Password is changed successfully</Content>
        <Style>FMB_10.2.1_ActivationNewOTPDisplay2</Style>
    </LoginLabel>
    
    <ChangeCardLimitSubmitButton>
            <Type>Button</Type>
            <DisplayType>Image</DisplayType>
            <Value>OK</Value>                      
           <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButtonTwo</Style>
            <ImgSrc>go_normal.png</ImgSrc>
            <Target Action="New">iPhone_MoreTabPageUserIdPwd</Target>
    </ChangeCardLimitSubmitButton>
		
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
</iPhone_ChangePwdSuccess>
