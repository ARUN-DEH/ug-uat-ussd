<%@ include file="CommonInclude.jsp" %>
<TxnReject>
    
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
    
    
    
    <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >
    
    <mba:set var="selectedRule" value="${TXNRULE}"></mba:set>
    
    <AccountTransferSegment>
        <Type>SegmentControl</Type>
        <SegmentFrame X="10" Y="35" Width="300" Height="35" />
        <TargetFrame X="0" Y="75" Width="320" Height="335" />
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
            
            <Segment>
                
                <Title>Transaction(<mba:out name="approvalsCountT" object="cache" scope="session"/>)</Title>
                <Selected>1</Selected>
                
          
                
                <SuccessPageForm_GenericView border="0">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="10" Y="05" Width="300" height="100"/>
                    <Canvas>
                        <Frame X="10" Y="05" Width="300" Height="100"
                        Style=""/>
                        <Column1>
                            
                            <GenericViewBackgroundImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText>Secure Lock</AltText>
                                <Frame X="0" Y="05" Width="300" Height="300" />
                                <Style>LockImageStyle</Style>
                            </GenericViewBackgroundImage>
                            
                            
                            <SuccessPage_AccountDisplay>
                                <Type>Display</Type>
                                <Content>Applicable Rule</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="5" Y="0" Width="200" Height="30"/>
                            </SuccessPage_AccountDisplay>
                            
                            
                            <SuccessPage_AccountValueDisplay>
                                <Type>Display</Type>
                                <Content><mba:out value="${selectedRule.ruleAuthority}"/></Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="120" Y="0" Width="175" Height="30"/>
                            </SuccessPage_AccountValueDisplay>
                            
                             <SuccessPage_AccountDisplay>
                                <Type>Display</Type>
                                <Content>Initiator/Approvers</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="5" Y="35" Width="200" Height="30"/>
                            </SuccessPage_AccountDisplay>
                            
                            
                            <SuccessPage_AccountValueDisplay1>
                                <Type>Display</Type>
                                <Content><mba:out value="${selectedRule.approvalHistory}"/></Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="120" Y="35" Width="175" Height="30"/>
                            </SuccessPage_AccountValueDisplay1>                           
                            
                                
  
                        </Column1>
                    </Canvas>
                    
                </SuccessPageForm_GenericView>


 			<SuccessPageForm_GenericView1 border="0">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="5" Y="120" Width="300" height="120"/>
                    <Canvas>
                        <Frame X="5" Y="120" Width="300" Height="120"
                        Style=""/>
                        <Column1>
 					
 							<SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>Remarks</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="5" Width="200" Height="27"/>
                            </SuccessPage_ReasonDisplay>
                            
                            
                            <RemarksText>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd>True</Rqd>
                                <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
                                <Placeholder></Placeholder>
                                <Frame X="150" Y="5" Width="135" Height="27"/>
                            </RemarksText>
                            
                            <LineBreak1>
								<Type>LineBreak</Type>
							</LineBreak1> 
							
							 </Column1> 
						</Canvas>     
  					         
                     </SuccessPageForm_GenericView1>
                            
                            <mba:authorization/>
	
							<LineBreak1>
								<Type>LineBreak</Type>
							</LineBreak1>             
                            
                           
                            <BackButton>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Cancel</Value>
                                <Style>FMB_10.2.1_ReportLostCard_SubmitButton_Approval_Success</Style>
                                <ImgSrc>logout_plain.png</ImgSrc>
                                <Target Action="Back">iPhone_DashboardPage</Target>
                                <Frame X="100" Y="50" Width="60" Height="30"/>
                            </BackButton>
                            
                            <Reject>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Confirm</Value>
                                <Style>FMB_10.2.1_ReportLostCard_SubmitButton_Approval_Success2</Style>
                                <ImgSrc>go_normal.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                <Frame X="200" Y="50" Width="60" Height="30"/>
                            </Reject>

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
     <mba:mbparam/>
	
</TxnReject>