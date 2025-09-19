<%@ include file="CommonInclude.jsp" %>
<c:set var="already_eb_flow"  value="${requestScope['UI_CACHE_MANAGER'].cache['ALREADY_EB_FLOW']}" />		   
<mba:choose>
<mba:when test="${already_eb_flow eq 'YES'}">
<iPhone_ChannelsSuccess>
	
	<SuccessPage_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </SuccessPage_NavigationHeader>  
    
   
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
        <Content>Register for Mobile Banking Channels</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
<SuccessPageForm_GenericView border="0">
    <Type>Table</Type>
      <Style></Style>
      <Mode View="GenericView" X="5" Y="35" Width="300" height="400"/>
       <Canvas>
       <Frame X="10" Y="45" Width="300" Height="400" Style=""/>
       <Column1>  
   
    <SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
       <Frame X="0" Y="0" Width="300" Height="60"/>        
     </SuccessPage_SuccessMessagebackgroundDisplay>


    <SuccessDisplay>
        <Type>Display</Type>
        <Content>User is registered and MPIN is set successfully. Please click on Ok to login.</Content>
        <Style>10.2.1_SuccessPage_HeaderLabel</Style>
        <Frame X="17" Y="0" Width="290" Height="60"/>              
    </SuccessDisplay>             

                <SelfEnrollOtherChannelsSuccessOk>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Frame X="120" Y="75" Width="60" Height="30"/>                            
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRq.xml</Target>
                </SelfEnrollOtherChannelsSuccessOk> 

            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</iPhone_ChannelsSuccess>
</mba:when>



<mba:otherwise>
<iPhone_RegisterOnlineChannelSelection>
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
        <Content>Channel Selection</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
     <HelpButton>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
     <ImgSrc>faq_btn.png</ImgSrc>
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=iPhone_RegisterOnlineChannelSelection&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>
       
     <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton > 
    
       <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="0" Y="35" Width="320" height="350"/>
        <Canvas>
            <Frame X="0" Y="45" Width="320" Height="350" Style=""/>
            <Column1>                      
               <WelcomeNote>
					<Type>Display</Type>
        			<Content>Welcome! Your User ID is <mba:out name="USER_ID" object="cache"/></Content>
        		 	<Frame X="10" Y="3" Width="300" Height="15" Style=""/>
        			<Style>FMB_10.2.1_NormalDisplayStyle</Style>
				</WelcomeNote>
				
                <Display>
                    <Type>Display</Type>
                    <Content><mba:out value="${CONFIRM_MPIN_MESSAGE}" /></Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="15" Y="16" Width="300" Height="15" />
                </Display>
                                            
                <Display>
                    <Type>Display</Type>
                    <Content>Please select the Channels you want to register</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="15" Y="30" Width="280" Height="35" />
                    
                </Display>                       
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    
                
   <MiniStatement_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="110" Width="312" Height="170"/>
        
	 <mba:forEach items="${CHANNAL_ARRAY}" var="channal" varStatus="counter"> 

        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="30" Style="${counter.index % 2 == 0 ? 'FMB_10.2.1_Accounts_TransactionList_TableRowLightGray' : 'FMB_10.2.1_Accounts_TransactionList_TableRowDarkGray'}" TargetURL=""/>
      
    <Column1>
                <RichClient>
                    <Type>Display</Type>
                    <Content><mba:out value="${channal.getChannal_Name()}" /></Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="40" Y="-1" Width="150" Height="35" />
                </RichClient>
           
                                                              
                <Channal_List_CheckBox>
                    <Type>CheckBox</Type>
                    <Title></Title>
                    <DisplayStyle>OBO</DisplayStyle>
                    <Options>                    
                        <Option>
                             <Value><mba:out value="${channal.getChannal_code()}" /></Value>
	       					 <Checked><mba:out value="${channal.getChannal_Selection_Status()}" /></Checked>
                        </Option>
                    </Options>
                    <Frame X="-15" Y="-1" Width="60" Height="30" />
                    <Style>CheckBoxStyle_SingleTransferStepTwo</Style>
                </Channal_List_CheckBox>
             
                            

                
                </Column1>                
          </Rec1>
 </mba:forEach>           
             
 </MiniStatement_MainTable>
 
   
     <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="0" Y="280" Width="320" height="50"/>
        <Canvas>
            <Frame X="0" Y="280" Width="240" Height="50" Style=""/>
            <Column1>         
            
            
                 <SkipButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Skip</Value>                      
                    <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="75" Y="0" Width="70" Height="30" />
                </SkipButton>
                
                  <ContinueButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="0" Width="70" Height="30" />
                </ContinueButton>  
               
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>           
     
    
 <mba:mbparam/>
	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_RegisterOnlineChannelSelection>
</mba:otherwise>
</mba:choose>           