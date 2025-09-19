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
                
                <Title>Transaction(<mba:out name="approvalsCountT" object="cache" scope="session"/>)</Title>
                <Selected>1</Selected>
                
                
                <TransactionList_MainTable border="0.1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericViewInTable" X="5" Y="25" Width="312" Height="100"/>
                    
                    <Rec1>
                        <Frame X="0" Y="0" Width="312" Height="38" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="FTApproval"/>
                        <Column1>
                            
                            <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>Fund Transfer(<mba:out name="approvalsCountXFR" object="cache" scope="session"/>)</Content>
                                <Style>FMB_10.2.1_StopPaymentRow</Style>
                                <Frame X="15" Y="5" Width="300" Height="23"/>
                            </TransactionList_Date>
                                 
                            <ArrowImage>
                                <Type>Image</Type>
                                <ImgSrc>arrow.png</ImgSrc>
                                <AltText></AltText>
                                <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                                <Frame X="290" Y="12" Width="7" Height="10"/>
                            </ArrowImage>
                                       
                        </Column1>
                    </Rec1>
                    <Rec1>
                        <Frame X="0" Y="0" Width="312" Height="38" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="PmtApproval"/>
                        <Column1>
                            
                            <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>Payment(<mba:out name="approvalsCountPMT" object="cache" scope="session"/>)</Content>
                                <Style>FMB_10.2.1_StopPaymentRow</Style>
                                <Frame X="15" Y="5" Width="300" Height="23"/>
                            </TransactionList_Date>
                
                            <ArrowImage>
                                <Type>Image</Type>
                                <ImgSrc>arrow.png</ImgSrc>
                                <AltText></AltText>
                                <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                                <Frame X="290" Y="12" Width="7" Height="10"/>
                            </ArrowImage>
 
                        </Column1>
                    </Rec1>                  
                </TransactionList_MainTable>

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
	
</ApprovalMenu>