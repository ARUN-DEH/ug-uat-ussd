<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<iPhone_Stop_Cheques>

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
<mba:mbparam />



	<DashBoard_MainHeader>
		<Type>Image</Type>
		<ImgSrc>tobbar_bg.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
	</DashBoard_MainHeader>

	<DashBoard_MainHeaderDisplay>
		<Type>Display</Type>
		<Content>Stop Cheque</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>
<mba:Help/>

	<!--<DashBoard_HelpButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_twoTwo</Style>
		<ImgSrc>faq_btn.png</ImgSrc>
		<Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
	</DashBoard_HelpButton>-->

	<DashBoard_SearchButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
		<ImgSrc>More_icon.png</ImgSrc>
		<Target Action="Submit"></Target>
	</DashBoard_SearchButton>

	<AccountTransferSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="35" />    
        <TargetFrame X="0" Y="45" Width="320" Height="320" />       
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
            
            <Segment>
            
                <Title>Single</Title>                                                                               
                <Selected>1</Selected>
               
             <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="4" Y="10" Width="312" Height="320"/>
            <Rec1>
           <Frame X="4" Y="0" Width="312" Height="300" Style="FMB_10.2."/>
            <Column1>
            
            
            <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="" Y="30" Width="312" Height="190" />
                </FirstHeaderImage>
              <TransactionList_AccountNumber>
					<Type>Display</Type>
					<Content>Cheque No</Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_SearchListDisplayTwo</Style>
					<Frame X="10" Y="92" Width="100" Height="35" />
				</TransactionList_AccountNumber>

				<CHEQUE_NUMBER>
					<Type>Number</Type>
					<Title></Title>
					<Value></Value>					
					<Size>16</Size>
					<Rqd>True</Rqd>
					<Placeholder></Placeholder>
					<Style>FMB_10.2.1_ChequesInquiry</Style>
					<Frame X="110" Y="95" Width="185" Height="30" />
				</CHEQUE_NUMBER>

				<CircleDisplay>
					<Type>Display</Type>
					<Content>Reason</Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_SearchListDisplayTwo
					</Style>
					<Frame X="10" Y="140" Width="100" Height="40" />
				</CircleDisplay>

				<REASON_CODE>
					<Type>Options</Type>
					<Title></Title>
					<Options>
                       <mba:forEach items="${ValueObject2}" var="cocd" >
                            <Option>
                                <Content><mba:out value="${cocd.description}"/></Content>
                                <Value><mba:out value="${cocd.code}"/></Value>
                            </Option>
                        </mba:forEach>      
                    </Options>
					<Style>FMB_10.2.1_SearchTransactionsOptionStyle</Style>
					<Placeholder></Placeholder>
					<Frame X="110" Y="100" Width="185" Height="37" />
				</REASON_CODE>


				<StopCheque>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Stop</Value>
					<Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
					<ImgSrc>chq_go.png</ImgSrc>
					<Target Action="Submit"></Target>
					<Frame X="140" Y="185" Width="55" Height="30" />
				</StopCheque>

				</Column1>
          	</Rec1>
   	 </SearchTransactionsFormGenericView>
   	 <SELECT_ID>
		<Type>Custom</Type>
		<DataTypeName>Select Account</DataTypeName>
		<Data>
			<mba:forEach items="${cm.cache['VO_FILTERED_ACCT_LIST']}" var="accounts" varStatus="position">
            <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
            <Value><mba:out value="${position.index}"/></Value>
            </mba:forEach>	
		</Data>
	</SELECT_ID>
	
	<ChequeTypeSelection>
		<Type>HiddenDisplay</Type>
		<Content>Single</Content>
	</ChequeTypeSelection>
	
	</Segment>
            
     <Segment>
            <Title>Series</Title>                                                                               
            <Selected>0</Selected>
                
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="4" Y="10" Width="312" Height="300"/>
            <Rec1>
           <Frame X="4" Y="10" Width="312" Height="300" Style="FMB_10.2."/>
            <Column1>
            
            
            <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="" Y="30" Width="312" Height="220" />
                </FirstHeaderImage>
              <TransactionList_AccountNumber>
					<Type>Display</Type>
					<Content>From</Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_SearchListDisplayTwo</Style>
					<Frame X="10" Y="72" Width="100" Height="35" />
				</TransactionList_AccountNumber>

				<ChequeNoFrom>
					<Type>Number</Type>
					<Title></Title>
					<Value></Value>					
					<Size>16</Size>
					<Placeholder></Placeholder>
					<Rqd>True</Rqd>
					<Style>FMB_10.2.1_ChequesInquiry</Style>
					<Frame X="110" Y="75" Width="185" Height="30" />
				</ChequeNoFrom>
				
				<TransactionList_AccountNumber>
					<Type>Display</Type>
					<Content>To</Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_SearchListDisplayTwo</Style>
					<Frame X="10" Y="118" Width="100" Height="35" />
				</TransactionList_AccountNumber>
				
				<ChequeNoTo>
					<Type>Number</Type>
					<Title></Title>
					<Value></Value>					
					<Size>16</Size>
					<Placeholder></Placeholder>
					<Rqd>True</Rqd>
					<Style>FMB_10.2.1_ChequesInquiry</Style>
					<Frame X="110" Y="120" Width="185" Height="30" />
				</ChequeNoTo>

				<CircleDisplay>
					<Type>Display</Type>
					<Content>Reason</Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_SearchListDisplayTwo
					</Style>
					<Frame X="10" Y="160" Width="100" Height="40" />
				</CircleDisplay>

				<REASON_CODE>
					<Type>Options</Type>
					<Title></Title>
					<Options>
                         <mba:forEach items="${ValueObject2}" var="cocd" >
                            <Option>
                                <Content><mba:out value="${cocd.description}"/></Content>
                                <Value><mba:out value="${cocd.code}"/></Value>
                            </Option>
                        </mba:forEach> 
                    </Options>
					<Style>FMB_10.2.1_SearchTransactionsOptionStyle</Style>
					<Placeholder></Placeholder>
					<Frame X="110" Y="120" Width="185" Height="37" />
				</REASON_CODE>


				<StopCheque>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Stop</Value>
					<Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
					<ImgSrc>chq_go.png</ImgSrc>
					<Target Action="Submit"></Target>
					<Frame X="140" Y="205" Width="55" Height="30" />
				</StopCheque>

				</Column1>
          	</Rec1>
   	 </SearchTransactionsFormGenericView>
   	 <SELECT_ID>
		<Type>Custom</Type>
		<DataTypeName>Select Account</DataTypeName>
		<Data>
			<mba:forEach items="${cm.cache['VO_FILTERED_ACCT_LIST']}" var="accounts" varStatus="position">
            <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
            <Value><mba:out value="${position.index}"/></Value>
            </mba:forEach>
		</Data>
	</SELECT_ID>
	
	<ChequeTypeSelection>
		<Type>HiddenDisplay</Type>
		<Content>Series</Content>
	</ChequeTypeSelection>
	
    </Segment>
  </Segments>
</AccountTransferSegment> 


    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_Stop_Cheques>


