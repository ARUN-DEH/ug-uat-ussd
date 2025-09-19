<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<SelfAudit_InquiryDetails>
   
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
        <Content>Self Audit</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>  
    
    <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >-->
    
    <mba:Help/>
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>

       <mba:set var="framesize" value="${(SelfAuditDetailsCount * 78)+(SelfAuditDetailsDateCount * 35)}"></mba:set>
        
                <MiniStatement_GenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericViewInTable" X="0" Y="35" Width="320" Height="280"/>
                    <Canvas>
                        <Frame X="0" Y="0" Width="320" Height="${framesize+35}" Style=""/>
                        <Column1>
                        
                        <FirstHeaderImage>
			           <Type>Image</Type>
			           <ImgSrc>bg1.png</ImgSrc>
			           <AltText></AltText>
			           <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
    				   <Frame X="5" Y="5" Width="310" Height="${framesize+35}" />
					</FirstHeaderImage>
					
                         <mba:set var="ycord" value="${5}"></mba:set>
                         
                        <mba:forEach items="${SelfAuditObject1}" var="selfaudit" varStatus="position">
                        
                             <BackgroundButton>
                                <Type>Image</Type>
                                <ImgSrc>topstrip.png</ImgSrc>
                                <AltText></AltText>
                                <Style>FMB_10.2.1_Accounts_TransactionList</Style>
                                <Frame X="5" Y="${ycord+4}" Width="310" Height="25" />
                            </BackgroundButton>
                            
                           
                            
                            
                            <MiniStatement_AccountNumber>
                                <Type>Display</Type>
                                <Content><mba:out value="${selfaudit.key}"/></Content>
                                <Style>10.2.1_SuccessPage_HeaderLabel11</Style>
                                <Frame X="10" Y="${ycord}" Width="100" Height="30" />
                            </MiniStatement_AccountNumber>
                            
                            <mba:set var="ycordinternal" value="${ycord + 25}"></mba:set>
  							<mba:forEach items="${selfaudit.value}" var="selfauditrecord" varStatus="position">
                            <MiniStatement_AccountNumber>
                                <Type>Display</Type>
                                <Content><mba:out value="${selfauditrecord.actTime}"/></Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="${ycordinternal}" Width="100" Height="30" />
                            </MiniStatement_AccountNumber>
                            
	                         <seperator>
			       				 <Type>Image</Type>
			       				 <ImgSrc>seperator.png</ImgSrc>
			       				 <AltText></AltText>
			       				 <Style></Style>
			        			<Frame X="15" Y="${ycordinternal+25}" Width="290" Height="2" />
			    			</seperator>    
						  
                            
			                <SuccessPage_ReasonValueDisplay>
			                    <Type>Display</Type>
			                    <Content>Description: </Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="15" Y="${ycordinternal+20}" Width="200" Height="60"/>
			                </SuccessPage_ReasonValueDisplay>
			                     
			                
			                <SuccessPage_ReasonValueDisplay>
			                    <Type>Display</Type>
			                    <Content><mba:out value="${selfauditrecord.actDesc}"/></Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="120" Y="${ycordinternal+20}" Width="200" Height="60"/>
			                </SuccessPage_ReasonValueDisplay>
			                
			                
			                
			                  <SuccessPage_ReasonDisplay>
			                    <Type>Display</Type>
			                    <Content>Data Recorded: </Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="15" Y="${ycordinternal+40}" Width="200" Height="60"/>
			                </SuccessPage_ReasonDisplay>
			                
			                <SuccessPage_ReasonValueDisplay>
			                    <Type>Display</Type>
			                    <Content><mba:out value="${selfauditrecord.recData}"/></Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="120" Y="${ycordinternal+40}" Width="200" Height="60"/>
			                </SuccessPage_ReasonValueDisplay>
			                
			                <mba:set var="ycordinternal" value="${ycordinternal+80}"></mba:set>
			                
			                </mba:forEach>
			                
			                <mba:set var="ycord" value="${ycordinternal+ycord}"></mba:set>
			                
			                </mba:forEach>
			                
		                </Column1>
                    </Canvas>
                </MiniStatement_GenericView>
    
  			  <ok_button>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyleTwo</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <mba:choose>
						<mba:when test="${BUILD_TYPE eq 'OTP'}">
            		 	<Target Action="New">iPhone_MorePage</Target>
           	 			</mba:when>
            			<mba:otherwise>
            		 	<Target Action="New">iPhone_MorePageUserPwd</Target>
            			</mba:otherwise>
           	 		</mba:choose>
                    <Frame X="120" Y="300" Width="60" Height="30" />
                </ok_button>
               
</SelfAudit_InquiryDetails>