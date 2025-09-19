<%@ include file="CommonInclude.jsp" %>
<ViewChequeList_RDC_Transfer>
    
     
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
        <Content>Deposit Cheque</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
     <mba:Help/>
     <mba:favorite/>

    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>               
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="320" Height="350"/>
            <Rec1>
            <Frame X="0" Y="0" Width="320" Height="350" Style=""/>
            <Column1>
              <Line1>
									<Type>Image</Type>
									<ImgSrc>bg1.png</ImgSrc>
									<AltText></AltText>
									<UMEEnabled>True</UMEEnabled>
									<DisplayStyle>IMG</DisplayStyle>
									<Frame X="0" Y="0" Width="320" Height="40" />								
								</Line1>
             <TransactionList_Date>
                                <Type>Display</Type>
                                <Content><Bold>Date</Bold></Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="20" Y="10" Width="80" Height="20"/>
                            </TransactionList_Date>
                             <TransactionList_Date>
                                <Type>Display</Type>
                                <Content><Bold>Reference No</Bold></Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="75" Y="10" Width="80" Height="20"/>
                            </TransactionList_Date>
                             <TransactionList_Date>
                                <Type>Display</Type>
                                <Content><Bold>Amount($)</Bold></Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="160" Y="10" Width="80" Height="20"/>
                            </TransactionList_Date>
                            <TransactionList_Date>
                                <Type>Display</Type>
                                <Content><Bold>Status</Bold></Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="225" Y="10" Width="80" Height="20"/>
                            </TransactionList_Date>
                            
                           
                            
             <TransactionList_MainTable border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericViewInTable" X="0" Y="50" Width="320" Height="240"/>
                   <mba:forEach items="${RDC_CHEQUE_DETAILS}" var="tranCheques" varStatus="position">
                    <Rec1>
                        <Frame X="0" Y="0" Width="320" Height="40" Style="" TargetURL="RDC_Check_Details&amp;DEPOSITED_CHQ_INDEX=${position.index}"/>
                        
                        <Column1>
                            <Line1>
								<Type>Image</Type>
								<ImgSrc>arrow.png</ImgSrc>
								<AltText></AltText>
								<UMEEnabled>True</UMEEnabled>
								<DisplayStyle>IMG</DisplayStyle>
								<Frame X="300" Y="15" Width="10" Height="10" />								
							</Line1>
                           <TransactionList_Date>
                                <Type>Display</Type>
                                <Content><Bold>${tranCheques.submitDate}</Bold></Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="10" Y="10" Width="80" Height="20"/>
                            </TransactionList_Date>
                             <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>${tranCheques.transactionId}</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="85" Y="10" Width="80" Height="20"/>
                            </TransactionList_Date>
                             <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>${tranCheques.userEnteredAmount}</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="170" Y="10" Width="80" Height="20"/>
                            </TransactionList_Date>
                            <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>${tranCheques.transactionStatus}</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="225" Y="10" Width="80" Height="20"/>
                            </TransactionList_Date>
                        </Column1>
                    </Rec1>
                    </mba:forEach>
                   </TransactionList_MainTable>
            </Column1>
            </Rec1>
            </SearchTransactionsFormGenericView>      

 	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
     
</ViewChequeList_RDC_Transfer>