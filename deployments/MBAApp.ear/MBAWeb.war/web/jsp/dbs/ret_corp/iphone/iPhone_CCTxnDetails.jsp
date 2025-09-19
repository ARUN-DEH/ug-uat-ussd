<%@ include file="CommonInclude.jsp" %>
<iPhone_CCTxnDetails>
    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader>
    
    
    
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
        <Content>Transaction List</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    
    <DashBoard_BackButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>search.png</ImgSrc>
        <Target Action="Back"></Target>
    </DashBoard_BackButton >
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    
 <mba:set var="index" value="${CREDIT_ACCOUNT}"/>
 
 	<MiniStatement_GenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="0" Y="35" Width="320" Height="50"/>
                    <Canvas>
                        <Frame X="0" Y="25" Width="320" Height="50" Style=""/>
                        <Column1>
                        
                             <BackgroundButton>
                                <Type>Image</Type>
                                <ImgSrc>topstrip.png</ImgSrc>
                                <AltText></AltText>
                                <Style>FMB_10.2.1_Accounts_TransactionList</Style>
                                <Frame X="3" Y="9" Width="314" Height="40" />
                            </BackgroundButton>
                            
                                                      
								<mba:if test= "${CREDIT_ACCOUNT ne '0'}">
								<ImageLink1LeftMini>
									<Type>ImageLink</Type>
									<ImgSrc>White_left.png</ImgSrc>
									<URL>iPhone_CCSearchTxn&amp;CREDIT_ACCOUNT=${index-1}</URL>
									<Style>ArrowStyleLeft</Style>
									 <Frame X="5" Y="20" Width="15" Height="15" />
								</ImageLink1LeftMini>
								</mba:if>
								
								<mba:if test= "${CREDIT_ACCOUNT ne ACCOUNTS_LENGTH}">
								<ImageLink1LeftMini>
									<Type>ImageLink</Type>
									<ImgSrc>White_right.png</ImgSrc>
									<URL>iPhone_CCSearchTxn&amp;CREDIT_ACCOUNT=${index+1}</URL>
									<Style>ArrowStyleLeft</Style>
									 <Frame X="300" Y="20" Width="15" Height="15" />
								</ImageLink1LeftMini>
								</mba:if>
                            
                            <MiniStatement_AccountNumber>
                                <Type>Display</Type>
                                <Content>Credit Card No.</Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_WhiteDisplay</Style>
                                <Frame X="15" Y="5" Width="100" Height="30" />
                            </MiniStatement_AccountNumber>
                            
                            <MiniStatement_AccountNumber>
                                <Type>Display</Type>
                                <Content><mba:out name="CREDIT_CARD_NO" object="cache" entity="CREDITCARDNO"/></Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_WhiteDisplay</Style>
                                <Frame X="100" Y="5" Width="150" Height="30" />
                            </MiniStatement_AccountNumber>
                            
                            <MiniStatement_AvailableBalance>
                                <Type>Display</Type>
                                <Content></Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_WhiteDisplay</Style>
                                <Frame X="45" Y="23" Width="100" Height="30" />
                            </MiniStatement_AvailableBalance>
                            
                            <MiniStatement_AvailableBalance>
                                <Type>Display</Type>
                                <Content></Content>
                                <Style>${ACCOUNT_BALANCE_TYPE == 'Positive' ? 'FMB_10.2.1_Accounts_TransactionList_GreenDisplay' : 'FMB_10.2.1_Accounts_TransactionList_RedDisplay'}</Style>
                                <Frame X="195" Y="23" Width="150" Height="30" />
                            </MiniStatement_AvailableBalance>
                                                                                                                                     
                        </Column1>
                    </Canvas>
                </MiniStatement_GenericView>
    
    <TransactionList_Description>
        <Type>Image</Type>
        <ImgSrc>recent_trans.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Accounts_SeachTransaction_HeaderTwo</Style>
    </TransactionList_Description>
    
    <TransactionList_Date>
        <Type>Display</Type>
        <Content>Date</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black</Style>
    </TransactionList_Date>
    
    <TransactionList_Description>
        <Type>Display</Type>
        <Content>Description</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_DescriptionDisplay</Style>
    </TransactionList_Description>
    
    <TransactionList_CrDr>
        <Type>Display</Type>
        <Content>Type</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_CrDrDisplay</Style>
    </TransactionList_CrDr>
    
    <TransactionList_Amount>
        <Type>Display</Type>
        <Content>Amount</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_AmountDisplay</Style>
    </TransactionList_Amount>
    
    
   
    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="56" Width="312" Height="220"/>
        
        <mba:forEach items="${ValueObject6}" var="ccTxnDetails" varStatus="loop">
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="24" Style="${loop.index % 2 == 0 ? 'FMB_10.2.1_Accounts_TransactionList_TableRowLightGray' : 'FMB_10.2.1_Accounts_TransactionList_TableRowDarkGray'}" TargetURL="iPhone_CCTxnDetail_List&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${loop.index}"/>"/>
            <Column1>
                
                <TransactionList_Date>
                    <Type>Display</Type>
                    <Content><mba:out value="${ccTxnDetails.txnDate}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                     <Frame X="10" Y="-1" Width="60" Height="27"/>
                </TransactionList_Date>
                
                <TransactionList_Description>
                    <Type>Display</Type>
                    <Content><mba:out value="${ccTxnDetails.txnRemarks}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                   <Frame X="75" Y="-1" Width="90" Height="27"/>
                </TransactionList_Description>
                
                <TransactionList_CrDr>
                    <Type>Display</Type>
                    <Content><mba:out value="${ccTxnDetails.txnTypeDesc}"/></Content>
                    <Style>${ccTxnDetails.txnTypeDesc == 'DR' ? 'DrText' : 'CrText'}</Style>
                    <!-- Fix for ticket 672622- increased X co ordinate value from 180 to 210 -->
                   <Frame X="210" Y="-1" Width="100" Height="27"/>
                </TransactionList_CrDr>
                
                <TransactionList_Amount>
                    <Type>Display</Type>
                    <Content><mba:out value="${ccTxnDetails.originalAmt}"/></Content>
                    <Style>${ccTxnDetails.txnTypeDesc == 'DR' ? 'DrText' : 'CrText'}</Style>
                    <!-- Fix for ticket 672622- increased X co ordinate value from 225 to 250 -->
                     <Frame X="250" Y="-1" Width="100" Height="27"/>
                </TransactionList_Amount>
                              
                
            </Column1>
        </Rec1>
        </mba:forEach>        
        
    </TransactionList_MainTable>
    
    <iPhone_OKButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>OK</Value>
        <Style>FMB_OKButton</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Back">iPhone_AccountHome</Target>
        <Frame X="110" Y="100" Width="45" Height="27" />
    </iPhone_OKButton>
   
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey> 
    <mba:mbparam/>
</iPhone_CCTxnDetails>