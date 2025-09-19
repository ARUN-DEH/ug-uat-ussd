<%@ include file="CommonInclude.jsp" %>
<iPhone_ViewMMID_Menu>
    
    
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
    <mba:mbparam/>
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Register/View MMID</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    <mba:favorite/>
    <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >-->
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    
    
    
    <ViewMMIDMenuSegment>
        <Type>SegmentControl</Type>
        <SegmentFrame X="10" Y="35" Width="300" Height="35" />
        <TargetFrame X="0" Y="75" Width="320" Height="420" />
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
            
            <Segment>
                <Title>Register</Title>
                <Selected>1</Selected>
                
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="100"/>
                    <Rec1>
                        <Frame X="9" Y="10" Width="300" Height="100" Style=""/>
                        <Column1>
                            
                            
                            <FirstHeaderImage>
                                <Type>Image</Type>
                                <ImgSrc>box_314x81.png</ImgSrc>
                                <AltText></AltText>
                                <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                                <Frame X="0" Y="0" Width="300" Height="90" />
                            </FirstHeaderImage>
                      
                            <ContinueButton>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Continue</Value>
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                
                                <Frame X="150" Y="50" Width="70" Height="30" />
                            </ContinueButton>
                      
                            
                            <CancelButton>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Cancel</Value>
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>cancel_normal.png</ImgSrc>
                                <Target Action="Back"></Target>
                                <Frame X="75" Y="50" Width="70" Height="30" />
                            </CancelButton>
                          
                        </Column1>
                 
                    </Rec1>
                </SearchTransactionsFormGenericView>
                
                 <ViewMMIDRegisterSelectAccountCustomComponent>
                 <Type>Custom</Type>
                 <DataTypeName>Select Account</DataTypeName>
                 <Data>
                
               			<mba:forEach items="${ValueObject1}" var="accountsFetched" >
               			 <Content>
                        		<Title><mba:out value="${accountsFetched.accountNumber}" entity="ACCOUNTID"/></Title>
                        		<account><mba:out value="${accountsFetched.accountNumber}"/>|<mba:out value="${accountsFetched.accountType}"/>|<mba:out value="${accountsFetched.bankCode}"/>|<mba:out value="${accountsFetched.branchCode}"/>|<mba:out value="${accountsFetched.currencyCode}"/></account>
               		
               			</Content>
               		</mba:forEach>
               			
                 </Data>
                 
                 </ViewMMIDRegisterSelectAccountCustomComponent>
                
            </Segment>
            
            <Segment>
                <Title>View</Title>
                <Selected>0</Selected>
                
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="90"/>
                    <Rec1>
                        <Frame X="9" Y="10" Width="300" Height="90" Style=""/>
                        <Column1>
                            
                            
                            <FirstHeaderImage>
                                <Type>Image</Type>
                                <ImgSrc>box_314x81.png</ImgSrc>
                                <AltText></AltText>
                                <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                                <Frame X="0" Y="0" Width="300" Height="90" />
                            </FirstHeaderImage>
                            
                            <SubmitRq>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Continue</Value>
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                
                                <Frame X="150" Y="50" Width="70" Height="30" />
                            </SubmitRq>
                           
                            
                            <DeregisterButton>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Deregister</Value>
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>cancel_normal.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                <Frame X="75" Y="50" Width="70" Height="30" />
                            </DeregisterButton>
                            
                        </Column1>
                
                        
                    </Rec1>
                </SearchTransactionsFormGenericView>
                
                <ViewMMIDViewSelectAccountCustomComponent>
                    <Type>Custom</Type>
                    <DataTypeName>Select Account</DataTypeName>
               		<Data>
               			
               			
               			<mba:forEach items="${ValueObject2}" var="registeredIMPSAccounts" >
                        	<Content>
                        	<Title><mba:out value="${registeredIMPSAccounts.acctId}" entity="ACCOUNTID"/></Title>
                        		<account><mba:out value="${registeredIMPSAccounts.acctId}"/>|<mba:out value="${registeredIMPSAccounts.acctId}"/>|<mba:out value="${registeredIMPSAccounts.bankId}"/>|<mba:out value="${registeredIMPSAccounts.branchId}"/></account>
               		</Content>
               		
               		</mba:forEach>
               			
               		</Data>
                     
                </ViewMMIDViewSelectAccountCustomComponent>
            </Segment>
            
        </Segments>
        
    </ViewMMIDMenuSegment>
    
    <!--<Deregister>
        <Type>Dialog</Type>
        <Title>Alert</Title>
        <Style></Style>
        <Message>
            <Type>Display</Type>
            <Content>Are you sure you want to deregister</Content>
            <Style></Style>
        </Message>
        
        <ButtonTag>
            <Type>Button</Type>
            <DisplayType>DialogButton</DisplayType>
            <Value>OK</Value>
            <Target Action="Submit"></Target >
        </ButtonTag>
    </Deregister>
--><SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>


</iPhone_ViewMMID_Menu>