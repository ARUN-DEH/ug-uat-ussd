<%@ include file="CommonInclude.jsp" %>

<iPhone_FrgtPwdReset>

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
     <Content>Forgot  Password</Content>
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
     
         <mba:Help isforpassword="true"/>
         
     	<CheckBox1>
        <LginPwdChk>
		<Type>CheckBox</Type>
		<Title></Title>
		<!-- Fix for 681667- Changed style name -->
		<Style>ForgotPwdCheckbox</Style>
		<Options>
			<Option>
				<Content>Login Password</Content>
				<Value>Y</Value>
				<Checked></Checked>
			</Option>
		</Options>
                   
	</LginPwdChk>
     	</CheckBox1>
    		


	<Line1>
		<Type>LineBreak</Type>
	</Line1>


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
                   			             <Content><mba:out name="PASSWORD_STRENGTH_FIELDS" object="cache"/></Content>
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
		<!-- Fix for 681667- Changed style name -->
		<Style>ForgotPwdCheckbox</Style>
		<Options>
			<Option>
				<Content>Transaction Password</Content>
				<Value>Y</Value>
				<Checked></Checked>
			</Option>
		</Options>
                   
	</TxnPwdChk>
		</CheckBox1>

	<Line1>
		<Type>LineBreak</Type>
	</Line1>

		
	
	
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
                   			             <Content><mba:out name="PASSWORD_STRENGTH_FIELDS" object="cache"/></Content>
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
     <Target Action="New">iPhone_ForgotPasswordPwd.xml</Target>
     </CancelRq>
     
     <ContinueRq>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Value>Continue</Value>
     <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
     <ImgSrc>go_normal.png</ImgSrc>
     <Target Action="Submit"></Target>
     </ContinueRq> 
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
		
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
</iPhone_FrgtPwdReset>