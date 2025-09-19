<%@ include file="CommonInclude.jsp" %>

<iPhone_TransactionHistory_Criteria>

     <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    <__Logout__>
         <Type>Button</Type>
         <DisplayType>NavigationButton</DisplayType>
         <Alignment>Right</Alignment> 
         <Title>Logout</Title>
         <ImgSrc>logout_plain.png</ImgSrc>
         <Target Action="Logout">FutureBank_LoginTabPage</Target>
         <Style>10.2.1_LogoutButtonStyle</Style>
     </__Logout__>
    
    
    <__Back__>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </__Back__>
    <mba:mbparam/> 
    <mba:favorite/>
     <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
   
     <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Search Transactions</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    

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
        <Mode View="GenericView" X="9" Y="90" Width="300" Height="300"/>
        <Rec1>
        <!-- CR31 changes - increased height of GenericView -->
            <Frame X="9" Y="90" Width="300" Height="300" Style=""/>
            <Column1>
            
            
            <FirstHeaderImage>
        <Type>Image</Type>
        <ImgSrc>bg1.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
        <!-- CR31 changes - increased height of box image -->
        <Frame X="0" Y="0" Width="300" Height="320" />
    </FirstHeaderImage>
    <!-- CR31 changes - added last n txns field- start -->
    <CurrecnyDisplay>
                    <Type>Display</Type>
                    <Content>Apply Filter</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="5" Width="100" Height="30" />
                </CurrecnyDisplay>
                
                   <ApplyFilter>
                                <Type word-wrap="True">RadioButton</Type> 
                                <Title></Title> 
                                <DisplayStyle>C</DisplayStyle>
                                <Options>
								  
								
										<Option>
											<Content>Last N Txns</Content>
											<Value>lastntxn</Value>
                                            <Checked>1</Checked> 								
										</Option>
										
										<Option>
											<Content>Date Range</Content>
											<Value>daterange</Value>
                                            <Checked>0</Checked> 								
										</Option>
									
								</Options>
								<Style>CheckBoxOne</Style>
                                <Frame X="90" Y="-20" Width="200" Height="60"/>
                 </ApplyFilter>
    
    <Display>
                        <Type>Display</Type>
                        <Content>Last N Txns.</Content>
                        <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                        <Frame X="10" Y="40" Width="100" Height="40" />
                    </Display>
                    
                    <txnSrcLatestNoOfTxns>
                        <Type>Number</Type>
                        <Title></Title>
                        <Rqd></Rqd>
                        <Size>2</Size>
                        <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                        <Placeholder></Placeholder>
                        <Frame X="90" Y="45" Width="190" Height="27" />
                        
                </txnSrcLatestNoOfTxns>
                <!-- CR31 changes - added last n txns field- end -->
            
              <DateDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="10" Y="80" Width="100" Height="30" />

                </DateDisplay>
                
                <txnSrcFromDate>
                    <Type>Date</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="90" Y="80" Width="90" Height="30" />
                    <ValidationEnabled>False</ValidationEnabled>
   		        </txnSrcFromDate> 
                
                <txnSrcToDate>
                    <Type>Date</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="190" Y="80" Width="90" Height="30" />
                    <ValidationEnabled>False</ValidationEnabled>
     </txnSrcToDate>  
                
                <AmountDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="10" Y="120" Width="100" Height="40" />
                </AmountDisplay>
                
                <txnSrcMinAmt>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder>From</Placeholder>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="90" Y="120" Width="90" Height="27" />
                    
                </txnSrcMinAmt> 
                
                <txnSrcMaxAmt>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder>To</Placeholder>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="190" Y="120" Width="90" Height="27" />
                    
                </txnSrcMaxAmt> 
                
                <ChequeNo>
                    <Type>Display</Type>
                    <Content>Cheque No</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="10" Y="155" Width="100" Height="30" />
                </ChequeNo>
                
                <txnSrchBeginChkNo>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Style>10.2.1_contactus_referAfriend_display</Style>
                    <Placeholder>From</Placeholder>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="90" Y="155" Width="90" Height="25" />
                </txnSrchBeginChkNo>
                
                <txnSrchEndChkNo>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Style>10.2.1_contactus_referAfriend_display</Style>
                    <Placeholder>To</Placeholder>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="190" Y="155" Width="90" Height="25" />
                </txnSrchEndChkNo>
                <TxnTypeDisplay>
                    <Type>Display</Type>
                    <Content>Txn type</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="10" Y="180" Width="100" Height="40" />

                </TxnTypeDisplay>
                
                 <TxnTypeDisplay>
                    <Type>Display</Type>
                    <Content>Debit</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="112" Y="180" Width="100" Height="40" />

                </TxnTypeDisplay>
                
                 <TxnTypeDisplay>
                    <Type>Display</Type>
                    <Content>Credit</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="167" Y="180" Width="100" Height="40" />

                </TxnTypeDisplay>
                
                  <TxnType>
		<Type>CheckBox</Type>
		<Title></Title>
                <DisplayStyle>continous</DisplayStyle>
		<Options>
			<Option>
				<Content></Content>
				<Value>05</Value>
                <Checked>1</Checked>
			</Option>
            
        </Options>
                    <Style></Style>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="80" Y="180" Width="40" Height="40" />
	</TxnType>
  

    <TxnType>
		<Type>CheckBox</Type>
		<Title></Title>
        <DisplayStyle>continous</DisplayStyle>
		<Options>
			<Option>
				<Content></Content>
				<Value>04</Value>
                <Checked>1</Checked>
			</Option>
            
        </Options>
                    <Style></Style>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="135" Y="180" Width="40" Height="40" />
	</TxnType>

                <FullStmtInqRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Go</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="170" Y="215" Width="45" Height="27" />
                    
                </FullStmtInqRq>
     
                <ButtonConfirm>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back">iPhone_AccountHome</Target>
                    <!-- CR31 changes - increased y co ordinate value -->
                    <Frame X="100" Y="215" Width="55" Height="27" />
                    
                </ButtonConfirm>

            
            </Column1>
            
        </Rec1>
    
    </SearchTransactionsFormGenericView>
    
    <ACCOUNT_ID>
        <Type>Custom</Type> 
		<DataTypeName><mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID"/>$|MAIN_ACCOUNT_TYPE=<mba:out value="${MAIN_ACCOUNT_TYPE}"/>&amp;ACCOUNT_TYPE=<mba:out value="${ACCOUNT_TYPE}"/>&amp;ACCOUNT_IDX=<mba:out value="${ACCOUNT_IDX}"/></DataTypeName> 
		<Data> 
			<mba:forEach items="${ValueObject1}" var="accounts"  varStatus="position">
            <Title>Operative Accounts</Title>
			<ACCOUNT_ID><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></ACCOUNT_ID>
			<Amount><mba:out value="${accounts.accountBalance}"/></Amount>
            <URL>MAIN_ACCOUNT_TYPE=<mba:out value="${accounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${accounts.accountType}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}" /></URL>
            <AccountType><mba:out value="${accounts.accountType}"/></AccountType>
			</mba:forEach>
            
            <mba:forEach items="${ValueObject2}" var="accounts"  varStatus="position">
            <Title>Deposit Accounts</Title>
            <AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
            <Amount><mba:out value="${accounts.accountBalance}"/></Amount>
            <URL>MAIN_ACCOUNT_TYPE=<mba:out value="${accounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${accounts.accountType}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}" /></URL>
            <AccountType><mba:out value="${accounts.accountType}"/></AccountType>
            </mba:forEach>
            
            <mba:forEach items="${ValueObject3}" var="accounts"  varStatus="position">
            <Title>Loan Accounts</Title>
            <AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
            <Amount><mba:out value="${accounts.accountBalance}"/></Amount>
            <URL>MAIN_ACCOUNT_TYPE=<mba:out value="${accounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${accounts.accountType}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}" /></URL>
            <AccountType><mba:out value="${accounts.accountType}"/></AccountType>
            </mba:forEach>
            
	        </Data> 
        
    </ACCOUNT_ID>
    
   
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

     
</iPhone_TransactionHistory_Criteria>
