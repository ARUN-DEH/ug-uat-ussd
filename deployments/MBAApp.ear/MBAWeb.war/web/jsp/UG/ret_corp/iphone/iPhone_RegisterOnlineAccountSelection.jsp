<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />

<iPhone_RegisterOnlineAccountSelection>
<NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    

    <mba:mbparam/>
    
      <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Account Selection</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <HelpButton>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
     <ImgSrc>faq_btn.png</ImgSrc>
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=iPhone_RegisterOnlineAccountSelection&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>
       
     <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >
    
  <!--    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>    -->      
    
	 
  
       <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="0" Y="35" Width="320" height="350"/>
        <Canvas>
            <Frame X="0" Y="10" Width="320" Height="350" Style=""/>
            <Column1>
                    
                <Display>
                    <Type>Display</Type>
                    <Content>Please select the accounts you want to register</Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black</Style>
                    <Frame X="15" Y="20" Width="280" Height="35" />
                </Display>         


              <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>row1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="70" Width="320" Height="35" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                <Account_Selection_Chkbox_Header>
                    <Type>CheckBox</Type>
                    <Title></Title>
                    <DisplayStyle>OBO</DisplayStyle>
                    <Options>
                        <Option>
                           <Content></Content>
	                       <Value>all</Value>
	                       <Checked>0</Checked>
                        </Option>                         
                    </Options>
                    <Frame X="-11" Y="70" Width="60" Height="30" />
                    <Style>CheckBoxStyle_SingleTransferStepTwo</Style>
                </Account_Selection_Chkbox_Header>
                
                <RichClient>
                    <Type>Display</Type>
                    <Content>Account Number</Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black</Style>
                    <Frame X="40" Y="70" Width="100" Height="35" />
                </RichClient>
                 <RichClient>
                    <Type>Display</Type>
                    <Content>Account Type</Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black</Style>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="150" Y="70" Width="100" Height="35" />
                </RichClient>
                
                  <RichClient>
                    <Type>Display</Type>
                    <Content>Status</Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black</Style>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="260" Y="70" Width="150" Height="35" />
                </RichClient>              
             
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
     
                            <Account_CheckBoxValue>
                            <Type>Custom</Type>
                            <DataTypeName>Select Account</DataTypeName>
                            <Data>
                            <mba:forEach items="${SELF_ENROLL_ACCOUNT_LIST}" var="accounts" varStatus="position">
							<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
			               </mba:forEach>
                           </Data>
                           </Account_CheckBoxValue>
  
    <MiniStatement_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="117" Width="312" Height="140"/>
        
        <mba:forEach items="${SELF_ENROLL_ACCOUNT_LIST}" var="accounts" varStatus="position">

        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="30" Style="${position.index % 2 == 0 ? 'FMB_10.2.1_Accounts_TransactionList_TableRowLightGray' : 'FMB_10.2.1_Accounts_TransactionList_TableRowDarkGray'}" TargetURL=""/>
            <Column1>
              <SimpleDispCol>
                    <Type>Display</Type>
					<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="40" Y="-1" Width="100" Height="35" />                    
                </SimpleDispCol>
                 <SimpleDispCol1>
                    <Type>Display</Type>
					<Content><mba:out value="${accounts.accountType}" /></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="150" Y="-1" Width="100" Height="35" />
                </SimpleDispCol1>
                
                  <SimpleDispCol2>
                    <Type>Display</Type>
					<Content><mba:out value="${accounts.statusAcc}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="260" Y="-1" Width="150" Height="35" />
                </SimpleDispCol2>  
                              
                                                
                <Account_Selection_Chkbox_Row${position.index+1}>
                    <Type>CheckBox</Type>
                    <Title></Title>
                    <DisplayStyle>OBO</DisplayStyle>
                    <Options>
                        <Option>
                            <Content></Content>
                            <Value><mba:out value="${accounts.accountNumber}"/></Value>
                            <Checked>0</Checked>
                        </Option>                         
                    </Options>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="-15" Y="-1" Width="60" Height="30" />
                    <Style>CheckBoxStyle_SingleTransferStepTwo</Style>
                </Account_Selection_Chkbox_Row${position.index+1}>
                
                
              </Column1>
        </Rec1>
               </mba:forEach>           
        
     
    </MiniStatement_MainTable>
                
<SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="0" Y="280" Width="320" height="50"/>
        <Canvas>
            <Frame X="0" Y="280" Width="320" Height="50" Style=""/>
            <Column1>     
            
      <mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRqUserPwd.xml</Target>
                    <Frame X="45" Y="0" Width="70" Height="30" />
                </CancelButton>    
       </mba:when>
        <mba:otherwise>
                    <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRq.xml</Target>
                    <Frame X="45" Y="0" Width="70" Height="30" />
                </CancelButton> 
    	</mba:otherwise>  
    	</mba:choose>  
    	 
			<c:set var="SequiryQnsnMode" value="${requestScope['UI_CACHE_MANAGER'].cache['SECURITY_QUESTION_MODE']}" />
			<mba:choose>
            <mba:when test="${SequiryQnsnMode eq 'Y'}">    	
   
    		 	<SkipButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Skip</Value>                      
                    <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
					<Target Action="Submit"></Target> 
                    <Frame X="120" Y="0" Width="70" Height="30" />
                </SkipButton>
                
               <ContinueButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="195" Y="0" Width="70" Height="30" />
                </ContinueButton>
             </mba:when>
             
		    <mba:otherwise>    
		        <Accnt_Skip>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Skip</Value>                      
                    <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
					<Target Action="Submit"></Target> 
                    <Frame X="120" Y="0" Width="70" Height="30" />
                </Accnt_Skip>
                
               <Accnt_Submit>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="195" Y="0" Width="70" Height="30" />
                </Accnt_Submit>
              </mba:otherwise>
		    </mba:choose>	           
              
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>               
                
               
                
	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_RegisterOnlineAccountSelection>
           