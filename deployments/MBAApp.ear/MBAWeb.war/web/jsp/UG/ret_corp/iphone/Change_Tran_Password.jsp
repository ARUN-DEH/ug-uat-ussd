<%@ include file="CommonInclude.jsp" %>
<Change_Tran_Password>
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
    
    
      <DashBoard_MainHeader>
     <Type>Image</Type>
     <ImgSrc>tobbar_bg.png</ImgSrc>
     <AltText></AltText>
     <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
     </DashBoard_MainHeader>
     
     <DashBoard_MainHeaderDisplay>
     <Type>Display</Type>
     <Content>Change Transaction Password</Content>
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
    <mba:favorite/>
    <mba:Help isforpassword="true"/> 
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment>
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
    
	
    
    
    
       
       
       <Change_Tran_OldPWD>
           <Type>Password</Type>
           <Title>Enter Old Password</Title>
           <Rqd>True</Rqd>
   	   <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
           <Placeholder></Placeholder>
       </Change_Tran_OldPWD>
       
       
       <Change_Tran_NewPWD>
           <Type>Password</Type>
           <Title>Enter New Password</Title>
           <Rqd>True</Rqd>
           <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
           <Placeholder></Placeholder>
       </Change_Tran_NewPWD>
       <PWD_STRENGTH_INDICATOR>
              			       <Type>Custom</Type>
              			       <DataTypeName>PWD_STRENGTH_INDICATOR</DataTypeName>
              			       <Data>
              			             <Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
              			       </Data>
		</PWD_STRENGTH_INDICATOR>
       <Change_Tran_ConfirmPWD>
           <Type>Password</Type>
           <Title>Confirm New Password</Title>
           <Rqd>True</Rqd>
           <Style>FMB_10.2.1_ActivationNewPWDDisplay_TranPWD</Style>
           <Placeholder></Placeholder>
    </Change_Tran_ConfirmPWD>
    
           
        <Change_Tran_Pwd>
            <Type>Button</Type>
            <DisplayType>Image</DisplayType>
            <Value>Submit</Value>
            <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton_TranPwd</Style>
            <ImgSrc>cancel_normal.png</ImgSrc>
            <Target Action="Submit"></Target>
    </Change_Tran_Pwd>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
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

		
</Change_Tran_Password>
