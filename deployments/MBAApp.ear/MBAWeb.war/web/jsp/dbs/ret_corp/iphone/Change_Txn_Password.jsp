<%@ include file="CommonInclude.jsp" %>
<Change_Txn_Password>
    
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
        <Content>Set New Transaction password</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    <ForcePasswordHeaderDisplay>
        <Type>Display</Type>
        <Content>Please set new Transaction Password</Content>
        <Style>FMB_10.2.1_ForcePwdChangeDisplay</Style>
    </ForcePasswordHeaderDisplay>
    
    
    <ActivationSecurityQuestionGenericViewBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Activation_SecurityQuestionsGenericBGImage</Style>
    </ActivationSecurityQuestionGenericViewBGImage>
    
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment>
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
    
    
    
    <OldPwdDisplay>
        <Type>Display</Type>
        <Content>Enter Old Password</Content>
        <Style>FMB_10.2.1_ActivationNewMPINDisplay</Style>
    </OldPwdDisplay>
    
    
    
    <TxnOldPwd>
        <Type>Password</Type>
        <Title></Title>
		<Style>FMB_10.2.1_Activation_ForcePwdChangeField</Style>
        <Placeholder></Placeholder>
    </TxnOldPwd>
    
    <Activation_NewMPINDisplay>
        <Type>Display</Type>
        <Content>Enter New Password</Content>
        <Style>FMB_10.2.1_ActivationConfirmMPINDisplay</Style>
    </Activation_NewMPINDisplay>
    
    <TxnNewPwd>
        <Type>Password</Type>
        <Title></Title>
        <Style>FMB_10.2.1_Activation_ForcePwdChangeField</Style>
        <Placeholder></Placeholder>
    </TxnNewPwd>
    
    <Activation_NewMPINDisplay>
        <Type>Display</Type>
        <Content>Confirm New Password</Content>
        <Style>FMB_10.2.1_ActivationConfirmMPINDisplay</Style>
    </Activation_NewMPINDisplay>
    
    <TxnNewCnfPwd>
        <Type>Password</Type>
        <Title></Title>
        <Style>FMB_10.2.1_Activation_ForcePwdChangeField</Style>
        <Placeholder></Placeholder>
    </TxnNewCnfPwd>
    
    <CancelRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>
        <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButton</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
        <Target Action="Back"></Target>
    </CancelRq>
    
    <ChangePwd>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Update</Value>
        <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </ChangePwd>
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
    
</Change_Txn_Password>
