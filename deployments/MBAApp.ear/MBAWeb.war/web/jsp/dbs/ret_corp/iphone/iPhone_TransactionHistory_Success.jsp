<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<iPhone_TransactionHistory_Success>
    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
         
     
      <__Back__>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </__Back__>
     
    
    <__Logout__>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Right</Alignment> 
        <Title>Logout</Title>
        <ImgSrc>logout_plain.png</ImgSrc>
        <Target Action="Logout">FutureBank_LoginTabPage</Target>
        <Style>10.2.1_LogoutButtonStyle</Style>
    </__Logout__>
      
       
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
    <mba:set var="index" value="${ACCOUNT_IDX}"/>
	
    
                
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
                            
                            <mba:set var="index" value="${ACCOUNT_IDX}"/>
                            
								<mba:if test= "${ACCOUNT_IDX ne '0'}">
								<ImageLink1LeftMini>
									<Type>ImageLink</Type>
									<ImgSrc>white_left.png</ImgSrc>
									<URL>iPhone_TransactionHistory_Success&amp;MAIN_ACCOUNT_TYPE=<mba:out name="MAIN_ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_TYPE=<mba:out name="ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_IDX=${index-1}</URL>
									<Style>ArrowStyleLeft</Style>
									 <Frame X="5" Y="20" Width="15" Height="15" />
								</ImageLink1LeftMini>
								</mba:if>
								
								<mba:if test= "${ACCOUNT_IDX ne ACCOUNTS_LENGTH}">
								<ImageLink1LeftMini>
									<Type>ImageLink</Type>
									<ImgSrc>white_right.png</ImgSrc>
									<URL>iPhone_TransactionHistory_Success&amp;MAIN_ACCOUNT_TYPE=<mba:out name="MAIN_ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_TYPE=<mba:out name="ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_IDX=${index+1}</URL>
									<Style>ArrowStyleLeft</Style>
									 <Frame X="300" Y="20" Width="15" Height="15" />
								</ImageLink1LeftMini>
								</mba:if>
                            
                            <MiniStatement_AccountNumber>
                                <Type>Display</Type>
                                <Content>Account No.</Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_WhiteDisplay</Style>
                                <Frame X="15" Y="5" Width="100" Height="30" />
                            </MiniStatement_AccountNumber>
                            
                            <MiniStatement_AccountNumber>
                                <Type>Display</Type>
                                <Content><mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID"/></Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_WhiteDisplay</Style>
                                <Frame X="100" Y="5" Width="150" Height="30" />
                            </MiniStatement_AccountNumber>
                            
                            <MiniStatement_AvailableBalance>
                                <Type>Display</Type>
                                <Content>Available Balance</Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_WhiteDisplay</Style>
                                <Frame X="45" Y="23" Width="100" Height="30" />
                            </MiniStatement_AvailableBalance>
                            
                            <MiniStatement_AvailableBalance>
                                <Type>Display</Type>
                                <Content><mba:out name="AMOUNT" object="cache"/></Content>
                                <Style>${ACCOUNT_BALANCE_TYPE == 'Positive' ? 'FMB_10.2.1_Accounts_TransactionList_GreenDisplay' : 'FMB_10.2.1_Accounts_TransactionList_RedDisplay'}</Style>
                                <Frame X="195" Y="23" Width="150" Height="30" />
                            </MiniStatement_AvailableBalance>
                                                                                                                                     
                        </Column1>
                    </Canvas>
                </MiniStatement_GenericView>
                
     
    <mba:choose>
		<mba:when test="${cm.cache['NO_TRANSACTIONS_FOUND'] eq 'Y'}">
			<SuccessPage_SuccessMessagebackgroundDisplay>
		        <Type>Image</Type>
		        <ImgSrc>topstrip.png</ImgSrc>
		        <AltText></AltText>
		        <Style>10.2.1_SuccessPage_Message_ButtonStyle_Large</Style>
	     	</SuccessPage_SuccessMessagebackgroundDisplay>
	
		    <MessageDisplay>
		        <Type>Display</Type>
		        <Content><mba:out name="NO_TRANSACTIONS_MSG" object="cache"/></Content>
		        <Style>10.2.1_SuccessPage_HeaderLabel11</Style>
		   </MessageDisplay>
	   </mba:when>
	<mba:otherwise>
    
    
               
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
        <Mode View="GenericViewInTable" X="4" Y="117" Width="312" Height="220"/>
        <mba:forEach items="${ValueObject1}" var="TransHistoryArray" varStatus="loop">
        <Rec1>
<!-- MBK_009.8 Trandetails enhancement IPhone Start -->
            <Frame X="0" Y="0" Width="312" Height="24" Style="${loop.index % 2 == 0 ? 'FMB_10.2.1_Accounts_TransactionList_TableRowLightGray' : 'FMB_10.2.1_Accounts_TransactionList_TableRowDarkGray'}" TargetURL="iPhone_TransactionHistory_Detail&amp;SELECT_ID=<mba:out value="${loop.index}"/>"/>
<!-- MBK_009.8  Trandetails enhancement IPhone End -->
            <Column1>
                                            
                <TransactionList_Date>
                    <Type>Display</Type>
                    <Content><mba:out value="${TransHistoryArray.txnDate}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="10" Y="-1" Width="60" Height="27"/>
                </TransactionList_Date>
                
                <TransactionList_Description>
                    <Type>Display</Type>
                    <Content><mba:out value="${TransHistoryArray.transRemarks}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="75" Y="-1" Width="95" Height="27"/>
                </TransactionList_Description>
                
                <TransactionList_CrDr>
                    <Type>Display</Type>
                    <Content><mba:out value="${TransHistoryArray.amtType}"/></Content>
                    <Style>${TransHistoryArray.amtType == 'DR' ? 'DrText' : 'CrText'}</Style>
                    <Frame X="95" Y="-1" Width="100" Height="27"/>
                </TransactionList_CrDr>
                
                <TransactionList_Amount>
                    <Type>Display</Type>
                    <Content><mba:out value="${TransHistoryArray.amount}"/></Content>
                    <Style>${TransHistoryArray.amtType == 'DR' ? 'DrText' : 'CrText'}</Style>
                    <Frame X="200" Y="-1" Width="100" Height="27"/>
                </TransactionList_Amount>
                
            </Column1>
        </Rec1>
        </mba:forEach>
    </TransactionList_MainTable>
    
    </mba:otherwise>
	</mba:choose>
   <!--   <iPhone_OKButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>OK</Value>
        <Style>FMB_OKButton</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Back">iPhone_AccountHome</Target>
        <Frame X="110" Y="100" Width="45" Height="27" />
    </iPhone_OKButton>-->
    
     <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey> 
    <mba:mbparam/>
</iPhone_TransactionHistory_Success>
