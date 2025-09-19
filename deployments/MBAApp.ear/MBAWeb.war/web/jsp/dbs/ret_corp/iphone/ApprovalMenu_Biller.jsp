<%@ include file="CommonInclude.jsp" %>
<ApprovalMenu>
    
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
    
    <AccountTransferSegment>
        <Type>SegmentControl</Type>
        <SegmentFrame X="10" Y="35" Width="300" Height="35" />
        <TargetFrame X="0" Y="75" Width="320" Height="285" />
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
            
            <Segment>
            	<Selected>0</Selected>
				<Title>Transaction(<mba:out name="approvalsCountT" object="cache" scope="session"/>)</Title>
             	<Target Action="New">ApprovalMenu</Target>   
            </Segment>
            
            <Segment>
             
                <Title>Registered Biller(<mba:out name="approvalsCountR" object="cache" scope="session"/>)</Title>
                <Selected>1</Selected>
                
                
                 <SuccessPageForm_GenericView border="0">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="2" Y="25" Width="400" height="30"/>
                    <Canvas>
                        <Frame X="5" Y="25" Width="390" Height="60"
                        Style=""/>
                        <Column1>
                            
                            <GenericViewBackgroundImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText>Secure Lock</AltText>
                                <Frame X="0" Y="0" Width="310" Height="40" />
                                <Style>LockImageStyle</Style>
                            </GenericViewBackgroundImage>
                            
                            
                            
                            <Branch_Code1>
                                <Type>Display</Type>
                                <Content>Biller ID</Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayOne</Style>
                                <Frame X="15" Y="5" Width="100" Height="27"/>
                            </Branch_Code1>
                            <Branch_Name1>
                                <Type>Display</Type>
                                <Content>Biller Name</Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayOne</Style>
                                <Frame X="106" Y="5" Width="100" Height="27"/>
                            </Branch_Name1>
                            
                            <City_Name1>
                                <Type>Display</Type>
                                <Content>Biller Nickname</Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayOne</Style>
                                <Frame X="205" Y="5" Width="100" Height="27"/>
                            </City_Name1>
                        </Column1>
                    </Canvas>
                </SuccessPageForm_GenericView>
                
                <TransactionList_MainTable border="0.1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericViewInTable" X="6" Y="63" Width="310" Height="150"/>
                    
                   <mba:forEach items="${REGBILLTXNS}" var="txn" varStatus="position">
                    <mba:if test="${txn.approvalStatus eq 'PMA'}">
                    <Rec1>
                        <Frame X="0" Y="0" Width="312" Height="38" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="RegisteredBillerDetails&amp;txnIndex=<mba:out value="${position.index}"/>"/>
                        <Column1>
                            
                            <Branch_Code>
                                <Type>Display</Type>
                                <Content><mba:out value="${txn.subscriptionId}"/></Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayTwo</Style>
                                <Frame X="15" Y="5" Width="100" Height="27"/>
                            </Branch_Code>
                            
                            <Branch_Name>
                                <Type>Display</Type>
                                <Content><mba:out value="${txn.billerName}"/></Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayTwo</Style>
                                <Frame X="105" Y="5" Width="100" Height="27"/>
                            </Branch_Name>
                            
                            <City_Name>
                                <Type>Display</Type>
                                <Content><mba:out value="${txn.billerNickname}"/></Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayTwo</Style>
                                <Frame X="205" Y="5" Width="100" Height="27"/>
                            </City_Name>
                            
                            
                            <ArrowImage>
                                <Type>Image</Type>
                                <ImgSrc>arrow.png</ImgSrc>
                                <AltText></AltText>
                                <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                                <Frame X="290" Y="12" Width="7" Height="10"/>
                            </ArrowImage> 
                        </Column1>
                    </Rec1>
                    </mba:if>
                   </mba:forEach>
                    
                </TransactionList_MainTable>
               
                
            </Segment>
            
            <Segment>
                <Title>Beneficiary(<mba:out name="approvalsCountC" object="cache" scope="session"/>)</Title>
                <Selected>0</Selected>           
                <Target Action="New">CptyApproval</Target>          
             </Segment>
            
        </Segments>
        
    </AccountTransferSegment> 
    
  <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
	
</ApprovalMenu>