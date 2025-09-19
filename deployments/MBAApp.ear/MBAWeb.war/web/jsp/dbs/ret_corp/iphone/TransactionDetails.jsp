<%@ include file="CommonInclude.jsp" %>
<TransactionDetails>
    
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
    
 <mba:set var="selectedTxn" value="${APPROVALTXNS[txnIndex]}"></mba:set>
<mba:set var="txnDet" value="${TXNDET}"></mba:set>   
    
    <AccountTransferSegment>
        <Type>SegmentControl</Type>
        <SegmentFrame X="10" Y="35" Width="300" Height="35" />
        <TargetFrame X="0" Y="75" Width="320" Height="285" />
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
            
            <Segment>
                
                <Title>Transaction(<mba:out name="approvalsCountT" object="cache" scope="session"/>)</Title>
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
                                <Content>Ref Id</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="0" Width="200" Height="60"/>
                            </SuccessPage_AccountDisplay>
                            
                            
                            <SuccessPage_AccountValueDisplay>
                                <Type>Display</Type>
                                <Content><mba:out value="${selectedTxn.refId}"/></Content>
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
                                <Content>Txn Date</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="30" Width="200" Height="60"/>
                            </SuccessPage_ChequeDisplay>
                            
                            <SuccessPage_ChequeValueDisplay>
                                <Type>Display</Type>
                                <Content><mba:out value="${selectedTxn.txnDate}"/></Content>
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
                                <Content>Amount</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="60" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            <SuccessPage_ReasonValueDisplay>
                                <Type>Display</Type>
                                <Content><mba:out value="${selectedTxn.amount}"/></Content>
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
                                <Content>No. of entries</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="90" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            <SuccessPage_ReasonValueDisplay>
                                <Type>Display</Type>
                                <Content><mba:out value="${selectedTxn.entries}"/></Content>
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
			                    <Content>Entry ID</Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="15" Y="120" Width="200" Height="60"/>
			                </SuccessPage_ReasonDisplay>
			                
			                <SuccessPage_ReasonValueDisplay>
			                    <Type>Display</Type>
			                    <Content><mba:out value="${txnDet.entryId}"/></Content>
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
			                    <Content>Initiator Account</Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="15" Y="150" Width="200" Height="60"/>
			                </SuccessPage_ReasonDisplay>
			                
			                <SuccessPage_ReasonValueDisplay>
			                    <Type>Display</Type>
			                    <Content><mba:out value="${txnDet.initorAccount}" entity="ACCOUNTID"/></Content>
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
			    			
			                <mba:choose>
							<mba:when test="${selectedTxn.transType eq 'XFR'}">
			                <SuccessPage_ReasonDisplay>
			                    <Type>Display</Type>
			                    <Content>Destination Account</Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="15" Y="180" Width="200" Height="60"/>
			                </SuccessPage_ReasonDisplay>
			                
			                <SuccessPage_ReasonValueDisplay>
			                    <Type>Display</Type>
			                    <Content><mba:out value="${txnDet.destId}" entity="ACCOUNTID"/></Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="170" Y="180" Width="200" Height="60"/>
			                </SuccessPage_ReasonValueDisplay>
			                <seperator>
			                    <Type>Image</Type>
			                    <ImgSrc>seperator.png</ImgSrc>
			                    <AltText></AltText>
			                    <Style></Style>
			        			<Frame X="0" Y="225" Width="320" Height="2" />
			    			</seperator>
			    			</mba:when>
			    			<mba:otherwise>
			    			<SuccessPage_ReasonDisplay>
			                    <Type>Display</Type>
			                    <Content>Counterparty Nickname</Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="15" Y="180" Width="200" Height="60"/>
			                </SuccessPage_ReasonDisplay>
			                
			                <SuccessPage_ReasonValueDisplay>
			                    <Type>Display</Type>
			                    <Content><mba:out value="${txnDet.destDetail}"/></Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="170" Y="180" Width="200" Height="60"/>
			                </SuccessPage_ReasonValueDisplay>
			                <seperator>
			                    <Type>Image</Type>
			                    <ImgSrc>seperator.png</ImgSrc>
			                    <AltText></AltText>
			                    <Style></Style>
			        			<Frame X="0" Y="225" Width="320" Height="2" />
			    			</seperator>
    			</mba:otherwise>
    			</mba:choose>
			                
			                <SuccessPage_ReasonDisplay>
			                    <Type>Display</Type>
			                    <Content>Marked For Stop</Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="15" Y="210" Width="200" Height="60"/>
			                </SuccessPage_ReasonDisplay>
			                
			                <SuccessPage_ReasonValueDisplay>
			                    <Type>Display</Type>
			                    <Content><mba:out value="${txnDet.markedForStopStats}"/></Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="170" Y="210" Width="200" Height="60"/>
			                </SuccessPage_ReasonValueDisplay>
			                
			                <seperator>
			                    <Type>Image</Type>
			                    <ImgSrc>seperator.png</ImgSrc>
			                    <AltText></AltText>
			                    <Style></Style>
			        			<Frame X="0" Y="255" Width="320" Height="2" />
			    			</seperator>
                            
                            <BackButton>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Reject</Value>
                                <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                                <ImgSrc>logout_plain.png</ImgSrc>
                                <Target Action="New">TxnReject</Target>
                                <Frame X="80" Y="270" Width="60" Height="30"/>
                            </BackButton>
                            
                            <ContinueDeleteRq>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Approve</Value>
                                <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                                <ImgSrc>go_normal.png</ImgSrc>
                                <Target Action="Submit">TxnApprove</Target>
                                <Frame X="160" Y="270" Width="60" Height="30"/>
                            </ContinueDeleteRq>
                            
                        </Column1>
                    </Canvas>
                </SuccessPageForm_GenericView>


                
                
            </Segment>
            
            <Segment>
                <Title>Registered Biller(<mba:out name="approvalsCountR" object="cache" scope="session"/>)</Title>
                <Selected>0</Selected>
                <Target Action="New">BillerApproval</Target>
            </Segment>
            
            <Segment>
                <Title>Beneficiary(<mba:out name="approvalsCountC" object="cache" scope="session"/>)</Title>
                <Selected>0</Selected>           
                <Target Action="New">CptyApproval</Target>          
             </Segment>
            
        </Segments>
        
    </AccountTransferSegment> 
    
  <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
	
</TransactionDetails>