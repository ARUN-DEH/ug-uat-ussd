<%@ include file="CommonInclude.jsp" %>
<FPSetPassword>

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
     
    <mba:Help isforpassword="true"/>
    
     
     <TxnNewPwd>
     <Type>Password</Type>
     <Title>Enter New Password</Title>
     <Rqd>True</Rqd>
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
     <Rqd>True</Rqd>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </TxnNewCnfPwd>
     
     <CancelRq>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Value>Cancel</Value>
     <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButton</Style>
     <ImgSrc>cancel_normal.png</ImgSrc>
      <mba:choose>
				<mba:when test="${USER_TYPE eq '1'}">
            		<Target Action="Back">iPhone_LoginRq</Target>
           	 	</mba:when>
            	<mba:otherwise>
            		<Target Action="Back">iPhone_CorpLoginRq</Target>
            	</mba:otherwise>
            </mba:choose>
     </CancelRq>
     
     <ChangePwd>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Value>Submit</Value>
     <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
     <ImgSrc>cancel_normal.png</ImgSrc>
     <Target Action="Submit"></Target>
     </ChangePwd> 
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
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
   
</FPSetPassword>
