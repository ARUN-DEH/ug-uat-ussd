<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />

<iPhone_RegisterOtherChannelsChannelSelection>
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
        <Content>Channel Selection</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
       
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
            <Frame X="0" Y="10" Width="320" Height="350" Style=""/>
            <Column1>                    
                <Display>
                    <Type>Display</Type>
                    <Content>Please select the Channels you want to register</Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black</Style>
                    <Frame X="15" Y="30" Width="280" Height="35" />
                </Display>                             
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
       
                
                
                
   <MiniStatement_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="90" Width="312" Height="170"/>
        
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
           
                                                              
                <MyData>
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
                </MyData>
             
                            

                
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
            
            
        <mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
                <SelfEnroll_Channel_Cancel>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_MorePageUserPwd</Target>
                    <Frame X="75" Y="0" Width="70" Height="30" />
                </SelfEnroll_Channel_Cancel>    
       </mba:when>
        <mba:otherwise>
                    <SelfEnroll_Channel_Cancel>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_MorePage</Target>
                    <Frame X="75" Y="0" Width="70" Height="30" />
                </SelfEnroll_Channel_Cancel> 
    	</mba:otherwise>  
    	</mba:choose>   
    	  
               
                  <SelfEnroll_Channel_Submit>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="0" Width="70" Height="30" />
                </SelfEnroll_Channel_Submit>  
               
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>      
 
	    <mba:mbparam/>
	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_RegisterOtherChannelsChannelSelection>
           