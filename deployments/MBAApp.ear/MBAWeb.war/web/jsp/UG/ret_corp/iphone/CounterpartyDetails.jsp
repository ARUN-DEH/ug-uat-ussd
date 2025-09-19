<%@ include file="CommonInclude.jsp" %>
<CounterpartyDetails>
    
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
        <Target Action="Logout">iPhone_LoginTabRq.xml</Target>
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
        <Content>Approvals</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    
    <mba:mbparam/>
    
 <mba:set var="selectedTxn" value="${REGCPTYTXNS[txnIndex]}"></mba:set>
    
    <AccountTransferSegment>
        <Type>SegmentControl</Type>
        <SegmentFrame X="10" Y="35" Width="300" Height="35" />
        <TargetFrame X="0" Y="75" Width="320" Height="285" />
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
            
            <Segment>
                <Title>Transaction(<mba:out name="approvalsCountT" object="cache" scope="session"/>)</Title>
                <Selected>0</Selected>
                <Target Action="New">ApprovalMenu</Target>
		 </Segment>
            
            <Segment>
                <Title>Registered Biller(<mba:out name="approvalsCountR" object="cache" scope="session"/>)</Title>
                <Selected>0</Selected>               
                <Target Action="New">BillerApproval</Target>
            </Segment>
            
            <Segment>
                <Title>Beneficiary(<mba:out name="approvalsCountC" object="cache" scope="session"/>)</Title>
                <Selected>1</Selected>  
                <SuccessPageForm_GenericView border="0">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="5" Y="05" Width="300" height="500"/>
                    <Canvas>
                        <Frame X="10" Y="5" Width="300" Height="550"
                        Style=""/>
                        <Column1>
                            
                            <GenericViewBackgroundImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText>Secure Lock</AltText>
                                <Frame X="0" Y="10" Width="300" Height="550" />
                                <Style>LockImageStyle</Style>
                            </GenericViewBackgroundImage>
                            
                            
                            <SuccessPage_AccountDisplay>
                                <Type>Display</Type>
                                <Content>Counterparty Id</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="0" Width="200" Height="60"/>
                            </SuccessPage_AccountDisplay>
                            
                            
                            <SuccessPage_AccountValueDisplay>
                                <Type>Display</Type>
                                <Content><mba:out value="${selectedTxn.cptyId}"/></Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="170" Y="0" Width="200" Height="60"/>
                            </SuccessPage_AccountValueDisplay>
                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="45" Width="320" Height="2" />
                            </seperator>
                            
                            <SuccessPage_ChequeDisplay>
                                <Type>Display</Type>
                                <Content>Counterparty Name</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="30" Width="200" Height="60"/>
                            </SuccessPage_ChequeDisplay>
                            
                            <SuccessPage_ChequeValueDisplay>
                                <Type>Display</Type>
                                <Content><mba:out value="${selectedTxn.cptyName}"/></Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="170" Y="30" Width="200" Height="60"/>
                            </SuccessPage_ChequeValueDisplay>
                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="75" Width="320" Height="2" />
                            </seperator>
                            
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>Counterparty Nickname</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="60" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            <SuccessPage_ReasonValueDisplay>
                                <Type>Display</Type>
                                <Content><mba:out value="${selectedTxn.cptyNickname}"/></Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="170" Y="60" Width="200" Height="60"/>
                            </SuccessPage_ReasonValueDisplay>
                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="105" Width="320" Height="2" />
                            </seperator>
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>Request Type</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="90" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            <SuccessPage_ReasonValueDisplay>
                                <Type>Display</Type>
                                <Content><mba:out value="${selectedTxn.funcCode}"/></Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="170" Y="90" Width="200" Height="60"/>
                            </SuccessPage_ReasonValueDisplay>
                
                
			                <seperator>
			                    <Type>Image</Type>
			                    <ImgSrc>seperator.png</ImgSrc>
			                    <AltText></AltText>
			                    <Style></Style>
			        			<Frame X="0" Y="135" Width="320" Height="2" />
			    			</seperator>
			                
			                <SuccessPage_ReasonDisplay>
			                    <Type>Display</Type>
			                    <Content>Requested By</Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="15" Y="120" Width="200" Height="60"/>
			                </SuccessPage_ReasonDisplay>
			                
			                <SuccessPage_ReasonValueDisplay>
			                    <Type>Display</Type>
			                    <Content><mba:out value="${selectedTxn.actionBy}"/></Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="170" Y="120" Width="200" Height="60"/>
			                </SuccessPage_ReasonValueDisplay>
			                <seperator>
			                    <Type>Image</Type>
			                    <ImgSrc>seperator.png</ImgSrc>
			                    <AltText></AltText>
			                    <Style></Style>
			        			<Frame X="0" Y="165" Width="320" Height="2" />
			    			</seperator>
			                <SuccessPage_ReasonDisplay>
			                    <Type>Display</Type>
			                    <Content>Requested Date</Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="15" Y="150" Width="200" Height="60"/>
			                </SuccessPage_ReasonDisplay>
			                
			                <SuccessPage_ReasonValueDisplay>
			                    <Type>Display</Type>
			                    <Content><mba:out value="${selectedTxn.creationTime}"/></Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="170" Y="150" Width="200" Height="60"/>
			                </SuccessPage_ReasonValueDisplay>
			                <seperator>
			                    <Type>Image</Type>
			                    <ImgSrc>seperator.png</ImgSrc>
			                    <AltText></AltText>
			                    <Style></Style>
			        			<Frame X="0" Y="195" Width="320" Height="2" />
			    			</seperator>		    			
			                                         
                            <CptyRejectRq>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Reject</Value>
                                <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                                <ImgSrc>logout_plain.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                <Frame X="80" Y="245" Width="60" Height="30"/>
                            </CptyRejectRq>
                            
                            <CptyApproveRq>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Approve</Value>
                                <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                                <ImgSrc>go_normal.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                <Frame X="160" Y="245" Width="60" Height="30"/>
                            </CptyApproveRq>
                            
                        </Column1>
                    </Canvas>
                </SuccessPageForm_GenericView>
                         
                          
             </Segment>
            
        </Segments>
        
    </AccountTransferSegment> 
    
  <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
	
</CounterpartyDetails>