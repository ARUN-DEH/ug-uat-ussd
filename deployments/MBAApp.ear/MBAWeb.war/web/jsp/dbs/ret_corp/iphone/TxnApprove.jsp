<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<TxnApprove>
    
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
                
                <mba:set var="COUNT" value="${LOOK_UP_COUNT}"></mba:set>
                <mba:if test="${COUNT eq '0'}">
                <mba:set var="COUNT" value="0.7"></mba:set>
                </mba:if>
                
                <SuccessPageForm_GenericView border="0">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="10" Y="05" Width="300" height="<mba:out value="${COUNT*130}"/>"/>
                    <Canvas>
                        <Frame X="10" Y="05" Width="300" Height="<mba:out value="${COUNT*130}"/>"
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
                                <Frame X="15" Y="0" Width="200" Height="30"/>
                            </SuccessPage_AccountDisplay>
                            
                            
                            <SuccessPage_AccountValueDisplay>
                                <Type>Display</Type>
                                <Content><mba:out value="${selectedRule.ruleAuthority}"/></Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="150" Y="0" Width="200" Height="30"/>
                            </SuccessPage_AccountValueDisplay>
                            
                             <SuccessPage_AccountDisplay>
                                <Type>Display</Type>
                                <Content>Initiator/Approvers</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="35" Width="200" Height="30"/>
                            </SuccessPage_AccountDisplay>
                            
                            
                            <SuccessPage_AccountValueDisplay1>
                                <Type>Display</Type>
                                <Content><mba:out value="${selectedRule.approvalHistory}"/></Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="150" Y="35" Width="150" Height="60"/>
                            </SuccessPage_AccountValueDisplay1>
                            
                            
                        <mba:set var="Y1" value="50"></mba:set>    
                            
                       <mba:forEach items="${ROLE_DETAILS}" var="roleDetails" varStatus="rowCounter">
			 
                    <SuccessPage_ReasonDisplay>
                        <Type>Display</Type>
                        <mba:choose>
							<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
								<Content><mba:out value="${roleDetails[0].roleDesc}" /></Content>
							</mba:when>
							 <mba:otherwise>
				 				<Content>Select User</Content>
				 			</mba:otherwise>
						</mba:choose>
                        
                        <Style>10.2.1_TransactionList_HeaderLabel</Style>                       
                        <Frame X="15" Y="<mba:out value="${Y1}"/>" Width="200" Height="100"/>
                         
                    </SuccessPage_ReasonDisplay>
                    
                   
                    <ROLE${rowCounter.index}>
                        <Type>Options</Type>
                        <Title></Title>
                        <Rqd></Rqd>
                        <Options>
                            <Option>
                                <Content>Select</Content>
                                <Value>-1</Value>
                                <Selected>1</Selected>
                            </Option>
                           <mba:forEach items="${roleDetails}" var="role" varStatus="position">
                            <Option>                          
                            <mba:choose>
								<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
									<Content><mba:out value="${role.userId}"/></Content>
								</mba:when>
								 <mba:otherwise>
				 					<Content><mba:out value="${role.userId}"/>|<mba:out value="${role.roleDesc}"/></Content>
								 </mba:otherwise>
								</mba:choose>
                            
                               <Value><mba:out value="${role.userId}"/></Value>
                            </Option>
                            </mba:forEach>                  
                        </Options>
                        <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                        <Placeholder>Select</Placeholder>
                        
                        <Frame X="150" Y="<mba:out value="${Y1}"/>" Width="135" Height="35"/>
                       <mba:set var="Y1" value="${Y1+35}"></mba:set>
                    </ROLE${rowCounter.index}>
                    </mba:forEach>
                            
  
                        </Column1>
                    </Canvas>
                    
                </SuccessPageForm_GenericView>


 			<SuccessPageForm_GenericView1 border="0">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="5" Y="200" Width="300" height="110"/>
                    <Canvas>
                        <Frame X="5" Y="<mba:out value="${COUNT*130+10}"/>" Width="300" Height="110"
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
                                <Rqd></Rqd>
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
                                <Frame X="80" Y="50" Width="60" Height="30"/>
                            </BackButton>
                            
                            <ButtonConfirm>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Confirm</Value>
                                <Style>FMB_10.2.1_ReportLostCard_SubmitButton_Approval_Success2</Style>
                                <ImgSrc>go_normal.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                <Frame X="160" Y="50" Width="60" Height="30"/>
                            </ButtonConfirm>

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
	
</TxnApprove>