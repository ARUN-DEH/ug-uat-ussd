<%@ include file="CommonInclude.jsp" %>
<iPhone_ViewSingleTransferList>
    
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
    
    
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>View Transfer Details</Content>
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
    
    
    <TransactionList_Description>
        <Type>Image</Type>
        <ImgSrc>recent_trans.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Accounts_SeachTransaction_HeaderTwo</Style>
    </TransactionList_Description>
    
    <TransactionList_RefernceId>
        <Type>Display</Type>
        <Content>Reference Id</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black</Style>
    </TransactionList_RefernceId>
    <TransactionList_Date>
        <Type>Display</Type>
        <Content>Date</Content>
        <Style>FMB_10.2.1_CheckPage_checkNumberTwo</Style>
    </TransactionList_Date>
    
    <TransactionList_Description>
        <Type>Display</Type>
        <Content>Amount</Content>
        <Style>FMB_10.2.1_Amount_ViewTransfer</Style>
    </TransactionList_Description>
    
    <TransactionList_CrDr>
        <Type>Display</Type>
        <Content>Status</Content>
        <Style>FMB_10.2.1_Status_ViewTransfer</Style>
    </TransactionList_CrDr>
         
    
    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="56" Width="312" Height="240"/>
        
        <mba:forEach items="${ValueObject3}" var="transferList" varStatus="position">
        
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="24" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_ViewSingleTransferDetails&amp;position=${position.index}"/>
            <Column1>
                
                <ReferenceId>
                	<Type>Display</Type>
                    <Content><mba:out value="${transferList.referenceId}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="10" Y="-1" Width="50" Height="27"/>
                </ReferenceId>
                <NEXT_ON>
                    <Type>Display</Type>
                    <Content><mba:out value="${transferList.transactionDate}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="90" Y="-1" Width="60" Height="27"/>
                </NEXT_ON>
                
                <AMOUNT>
                    <Type>Display</Type>
                    <Content><mba:out value="${transferList.totalAmount}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="170" Y="-1" Width="75" Height="27"/>
                </AMOUNT>
                
                <STATUS>
                    <Type>Display</Type>
                    <Content><mba:out value="${transferList.transactionStatusDescription}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="240" Y="-1" Width="60" Height="27"/>
                </STATUS>
                           
                
            </Column1>
        </Rec1>
        </mba:forEach>
        
               
    </TransactionList_MainTable>
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>  
    
</iPhone_ViewSingleTransferList>

