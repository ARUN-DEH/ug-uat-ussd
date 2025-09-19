<%@ include file="CommonInclude.jsp" %>
<mba:choose>
<mba:when test="${not empty(SECONDARY_AUTH_MODE)}">
<SecondaryAuthentication>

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
		<Content>Secondary Authentication</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

 	<mba:Help/>
       
    
    <mba:secondaryauthentication/>
  
   <SuccessPageForm_GenericView3 border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="40" Y="0" Width="280" Height="30"/>
        <Canvas>
            <Frame X="70" Y="150" Width="280" Height="30" Style=""/>
            <Column1>
			 	<ForceLogoutRq>
			        <Type>Button</Type>
			        <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
			        <Style>Transaction_Confirmation_Button_Cancel</Style>
			        <DisplayType>Image</DisplayType>
			        <Value>Cancel</Value>                      
			        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
			        <Target Action="Logout"></Target>
			    </ForceLogoutRq>
				<SecondaryAuthPasswordIphoneRq>
			        <Type>Button</Type>
			        <Frame X="90" Y="0" Width="60" Height="30" Style=""/>
			        <Style>Transaction_Confirmation_Button_Submit</Style>
			        <DisplayType>Image</DisplayType>
			        <Value>Submit</Value>                      
			        <ImgSrc>go_normal.png</ImgSrc>
			        <Target Action="Submit"></Target>
			    </SecondaryAuthPasswordIphoneRq>
			</Column1>
		</Canvas>
	</SuccessPageForm_GenericView3>
	
   
   
   
   <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   
   
	
	<mba:mbparam/>
	</SecondaryAuthentication>
  </mba:when>
 
<mba:when test="${SEC_QUE_FLAG eq 'Q'}">
<SetSecurityQuestions>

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
		<Content>Set Security Questions</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

 	<mba:Help/>
    <mba:favorite/>
         
    
	 <mba:set var="framesize" value="${(LOOP_COUNT + 5) * 40}"></mba:set>
	 <SearchTransactionsFormGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="9" Y="100" Width="300" Height="${framesize+200}"/>
        <Rec1>
            <Frame X="9" Y="60" Width="300" Height="${framesize+200}" Style=""/>
            <Column1>
                
                
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc></ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="${framesize+200}" />
                </FirstHeaderImage>
               
                
              	    <mba:set var="ycordcheck" value="${0}"></mba:set>
              	    <mba:set var="ycordque" value="${0}"></mba:set>
	   				<mba:set var="yaddcordans" value="${23}"></mba:set>
	   				<mba:set var="yaddcordtext" value="${43}"></mba:set>
              		<mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
					<SECURITY_QUESTION${rowCounter.index+1}>
					<Type>CheckBox</Type>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Title></Title>
					<Options>
						<Option>
							<Content></Content>
							<Value><mba:out value="${questions.questionId}"/></Value>
						</Option>
					</Options>
					<Frame X="-20" Y="${ycordcheck}" Width="80" Height="33" />  
                    <mba:set var="ycordcheck" value="${ycordcheck+70}"></mba:set>     
					</SECURITY_QUESTION${rowCounter.index+1}>
					
					<Question${rowCounter.index+1}>
						<Type>Display</Type>
						<Content><mba:out value="${questions.questionDescription}"/></Content>
						<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					 <Frame X="50" Y="${ycordque}" Width="250" Height="33" />  
					 <mba:set var="ycordque" value="${ycordque+70}"></mba:set>     
					</Question${rowCounter.index+1}>
					
					<Answer>
						<Type>Display</Type>
						<Content>Answer</Content>
						<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					    <Frame X="50" Y="${yaddcordans}" Width="250" Height="20" />  
					     <mba:set var="yaddcordans" value="${yaddcordans+70}"></mba:set>     
					</Answer>
		
				
	
					<SECURITY_ANSWER${rowCounter.index+1}>
					<Title></Title>
					<Type>Text</Type>
					<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
					<Value></Value>
					<Size>80</Size>
					<Frame X="50" Y="${yaddcordtext}" Width="200" Height="22" />
                     <mba:set var="yaddcordtext" value="${yaddcordtext+70}"></mba:set>     
					</SECURITY_ANSWER${rowCounter.index+1}>
					
					
	</mba:forEach>
                 
                <ConfirmRq>
     			<Type>Button</Type>
     			 <DisplayType>Image</DisplayType>
    			 <Value>Submit</Value>
    			 <Style>Transaction_Confirmation_Button_Submit</Style>
  				  <ImgSrc>go_normal.png</ImgSrc>
   				  <Target Action="Submit"></Target>
   				  <Frame X="160" Y="${yaddcordtext-10}" Width="70" Height="27" />
    			 </ConfirmRq> 
                
                <ForceLogoutRq>
			        <Type>Button</Type>
			        <Style>Transaction_Confirmation_Button_Cancel</Style>
			        <DisplayType>Image</DisplayType>
			        <Value>Cancel</Value>                      
			        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
			        <Target Action="Logout"></Target>
			        <Frame X="75" Y="${yaddcordtext-10}" Width="70" Height="27" />
			    </ForceLogoutRq>
            </Column1>
            
            
        </Rec1>
    </SearchTransactionsFormGenericView>
	
   
   <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</SetSecurityQuestions>
</mba:when>
<mba:when test="${FORCEPWDCHANGE eq 'TRUE'}">
<iPhone_Change_Password_UserPwd>
    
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
     <Content><mba:out name="EXPIRED" object="cache"/></Content>
     <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
     </DashBoard_MainHeaderDisplay>
    
                
        <LoginPwdChk>
		<Type>CheckBox</Type>
		<Title></Title>
		<Style>ar_FBRememberCheckBox_left</Style>
		<Options>
			<Option>
				<Content>Login Password</Content>
				<Value>Y</Value>
				 <Checked><mba:out name="LOGIN_PASS_EXPIRED" object="cache"/></Checked>
			</Option>
		</Options>
                   
	</LoginPwdChk>
     	
    
    
    <LginOldPwd>
     <Type>Password</Type>
     <Title>Enter Old Login Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </LginOldPwd>
     
     
    <LginNewPwd>
     <Type>Password</Type>
     <Title>Enter New Login Password</Title>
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
     <Title>Confirm New Login Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </LginNewCnfPwd>
     
   	
	   <TxnPwdChk>
		<Type>CheckBox</Type>
		<Title></Title>
		<Style>ar_FBRememberCheckBox_left</Style>
		<Options>
			<Option>
				<Content>Transaction Password</Content>
				<Value>Y</Value>
				<Checked><mba:out name="TXN_PASS_EXPIRED" object="cache"/></Checked>
			</Option>
		</Options>
                   
	</TxnPwdChk>
		
    
    <TxnOldPwd>
     <Type>Password</Type>
     <Title>Enter Old Transaction Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </TxnOldPwd>
     
    
	<TxnNewPwd>
     <Type>Password</Type>
     <Title>Enter New Transaction Password</Title>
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
     <Title>Confirm New Transaction Password</Title>
     <Style>FMB_10.2.1_ActivationNewPWDDisplay</Style>
     <Placeholder></Placeholder>
     </TxnNewCnfPwd>
	
		<lb>
		<Type>LineBreak</Type>
	</lb>
    
    <CancelRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>
        <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButton</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
        <Target Action="Back"></Target>
    </CancelRq>
    
    <SubmitRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Update</Value>
        <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </SubmitRq>
    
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
	
</iPhone_Change_Password_UserPwd>


</mba:when>
<mba:when test="${FORCEPWDCHANGE eq 'FALSE'}">
<iPhone_UserHomeTabPagePWD>

<tTabTemplates>removetTab</tTabTemplates>
    
    <Templates WP7="tTab" iPhoneThick="tTab" iPhone="tTab" HighEndAjax="tTab" BB="tTab" HighEnd="tTab" Medium="tTab" CHTML6="tTab" Rest="tTab" J2ME="tTab" WML="tTab" />
    <Menu>
        <Type>Template</Type>
        <defaultHighlight>HomePage</defaultHighlight>
               
        <row>
            
            <HomePage>
                <Content>Home</Content>
                <URL>iPhone_DashboardPageUSERPWD</URL>
                <TemplateImages
                tImages_Icon="Home.png" tImage_ScaleFactor="" tImage_Width="" tImage_Height=""
                tRss_Icon="Home.png" tRss_ScaleFactor="" tRss_Width="" tRss_Height=""
                tTile_Icon="Home.png" tTile_ScaleFactor=".3" tTile_Width="" tTile_Height=""
                tTab_On_Icon="Home.png"
                tTab_Off_Icon="Home.png" tTab_Off_ScaleFactor=".1" tTab_Off_Width="" tTab_Off_Height=""
                iNav_Icon="Home.png" iNav_ScaleFactor="" iNav_Width="" iNav_Height=""
                tBground_Icon="Home.png" tBground_ScaleFactor="" tBground_Width="" tBground_Height=""
				/>
            </HomePage>
            
			<mba:menuAccess menuid="ROACT,COACT,RDACT,CDACT,RLACT,CLACT,RCCARD,CCCARD">
            <AccountsPage>
                <Content>Accounts</Content>
                <URL>iPhone_AccountHome</URL>
                <TemplateImages
                tImages_Icon="Accounts.png" tImage_ScaleFactor="" tImage_Width="" tImage_Height=""
                tRss_Icon="Accounts.png" tRss_ScaleFactor="" tRss_Width="" tRss_Height=""
                tTile_Icon="Accounts.png" tTile_ScaleFactor=".3" tTile_Width="" tTile_Height=""
                tTab_On_Icon="Accounts.png"
                tTab_Off_Icon="Accounts.png" tTab_Off_ScaleFactor=".1" tTab_Off_Width="" tTab_Off_Height=""
                iNav_Icon="Accounts.png" iNav_ScaleFactor="" iNav_Width="" iNav_Height=""
                tBground_Icon="Accounts.png" tBground_ScaleFactor="" tBground_Width="" tBground_Height=""
				/>
            </AccountsPage>
			</mba:menuAccess>
            
			 <mba:menuAccess menuid="CINFT,RINFT">
            <TransfersPage>
                <Content>Transfers</Content>
                <URL>iPhone_TransactionMenu</URL>
                <TemplateImages
                tImages_Icon="transfers_on.png" tImage_ScaleFactor="" tImage_Width="" tImage_Height=""
                tRss_Icon="transfers_on.png" tRss_ScaleFactor="" tRss_Width="" tRss_Height=""
                tTile_Icon="transfers_on.png" tTile_ScaleFactor=".3" tTile_Width="" tTile_Height=""
                tTab_On_Icon="transfers_on.png"
                tTab_Off_Icon="transfers_on.png" tTab_Off_ScaleFactor=".1" tTab_Off_Width="" tTab_Off_Height=""
                iNav_Icon="transfers_on.png" iNav_ScaleFactor="" iNav_Width="" iNav_Height=""
                tBground_Icon="transfers_on.png" tBground_ScaleFactor="" tBground_Width="" tBground_Height=""
                
				/>
            </TransfersPage>
			</mba:menuAccess>
            
			 <mba:menuAccess menuid="RINPMT,CINPMT,RMANB,CMANB">
            <BillPayPage>
                <Content>Payments</Content>
                <URL>iPhone_PaymentMenu</URL>
                <TemplateImages
                tImages_Icon="bills_off.png" tImage_ScaleFactor="" tImage_Width="" tImage_Height=""
                tRss_Icon="bills_off.png" tRss_ScaleFactor="" tRss_Width="" tRss_Height=""
                tTile_Icon="bills_off.png" tTile_ScaleFactor=".3" tTile_Width="" tTile_Height=""
                tTab_On_Icon="bills_off.png"
                tTab_Off_Icon="bills_off.png" tTab_Off_ScaleFactor=".1" tTab_Off_Width="" tTab_Off_Height=""
                iNav_Icon="bills_off.png" iNav_ScaleFactor="" iNav_Width="" iNav_Height=""
                tBground_Icon="bills_off.png" tBground_ScaleFactor="" tBground_Width="" tBground_Height=""
                
				/>
            </BillPayPage>
			</mba:menuAccess>
           
               <!--<RequestPage>
	    	    	                    <Content>Requests</Content>
	    	    	                    <URL>iPhone_ServiceRqs</URL>
	    	    	                    <TemplateImages
	    	    	                    tImages_Icon="requests_off.png" tImage_ScaleFactor="" tImage_Width="" tImage_Height=""
	    	    	                    tRss_Icon="requests_off.png" tRss_ScaleFactor="" tRss_Width="" tRss_Height=""
	    	    	                    tTile_Icon="requests_off.png" tTile_ScaleFactor=".3" tTile_Width="" tTile_Height=""
	    	    	                    tTab_On_Icon="requests_off.png"
	    	    	                    tTab_Off_Icon="requests_off.png" tTab_Off_ScaleFactor=".1" tTab_Off_Width="" tTab_Off_Height=""
	    	    	                    iNav_Icon="requests_off.png" iNav_ScaleFactor="" iNav_Width="" iNav_Height=""
	    	    	                    tBground_Icon="requests_off.png" tBground_ScaleFactor="" tBground_Width="" tBground_Height=""
	    	    	                    
	    	    	    				/>
            </RequestPage>-->
                   
            <MorePage>
                <Content>More</Content>
                <URL>iPhone_MorePageUserPwd</URL>
                <TemplateImages
                tImages_Icon="more.png" tImage_ScaleFactor="" tImage_Width="" tImage_Height=""
                tRss_Icon="more.png" tRss_ScaleFactor="" tRss_Width="" tRss_Height=""
                tTile_Icon="more.png" tTile_ScaleFactor=".3" tTile_Width="" tTile_Height=""
                tTab_On_Icon="more.png"
                tTab_Off_Icon="more.png" tTab_Off_ScaleFactor=".1" tTab_Off_Width="" tTab_Off_Height=""
                iNav_Icon="more.png" iNav_ScaleFactor="" iNav_Width="" iNav_Height=""
                tBground_Icon="more.png" tBground_ScaleFactor="" tBground_Width="" tBground_Height=""
                
				/>
            </MorePage>
	
        </row>
        
    </Menu>
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
    <mba:mbparam/>
</iPhone_UserHomeTabPagePWD>
</mba:when>
</mba:choose>
