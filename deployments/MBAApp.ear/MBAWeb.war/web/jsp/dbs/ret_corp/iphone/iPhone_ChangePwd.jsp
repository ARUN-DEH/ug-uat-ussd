<%@ include file="CommonInclude.jsp" %>
<iPhone_ChangePwd>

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
		<Content>Change Password</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

	
	<mba:Help isforpassword="true"/>
	<mba:favorite/>
	
	
	
	
    
  <CheckBox1>
        <LoginPwdChk>
		<Type>CheckBox</Type>
		<Title></Title>
		<Style>ar_FBRememberCheckBox_left</Style>
		<Options>
			<Option>
				<Content>Login Password</Content>
				<Value>Y</Value>
				<Checked></Checked>
			</Option>
		</Options>
                   
	</LoginPwdChk>
     	</CheckBox1>
    		



  <LginOldPwd>
     <Type>Password</Type>
     <Title>Enter Old Login Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </LginOldPwd>

<LginNewPwd>
     <Type>Password</Type>
     <Title>Enter New Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </LginNewPwd>
     
     <PWD_STRENGTH_INDICATOR>
                   			       <Type>Custom</Type>
                   			       <DataTypeName>PWD_STRENGTH_INDICATOR</DataTypeName>
                   			       <Data>
                   			             <Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
                   			       </Data>
		</PWD_STRENGTH_INDICATOR>
		
     <LginNewCnfPwd>
     <Type>Password</Type>
     <Title>Confirm New Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </LginNewCnfPwd>
     
	
	
	<CheckBox1>
	   <TxnPwdChk>
		<Type>CheckBox</Type>
		<Title></Title>
		<Style>ar_FBRememberCheckBox_left</Style>
		<Options>
			<Option>
				<Content>Transaction Password</Content>
				<Value>Y</Value>
				<Checked></Checked>
			</Option>
		</Options>
                   
	</TxnPwdChk>
		</CheckBox1>


		
	<TxnOldPwd>
     <Type>Password</Type>
     <Title>Enter Old Transaction Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </TxnOldPwd>
	
	<TxnNewPwd>
     <Type>Password</Type>
     <Title>Enter New Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </TxnNewPwd>
     
     <PWD_STRENGTH_INDICATOR>
                   			       <Type>Custom</Type>
                   			       <DataTypeName>PWD_STRENGTH_INDICATOR</DataTypeName>
                   			       <Data>
                   			             <Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
                   			       </Data>
		</PWD_STRENGTH_INDICATOR>
		
     <TxnNewCnfPwd>
     <Type>Password</Type>
     <Title>Confirm New Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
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
     
     <ContinueRq>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Value>Update</Value>
     <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
  	<ImgSrc>go_normal.png</ImgSrc>
     <Target Action="Submit"></Target>
     </ContinueRq> 
   		
	
 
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
</iPhone_ChangePwd>

	



