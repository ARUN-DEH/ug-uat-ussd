<%@ include file="CommonInclude.jsp" %>
<iPhone_LoadDebitAccountPwd>
<NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style>PageTypeNavigation</Style>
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
        <Content>Transaction Page</Content>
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
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
	
	 <TransactionConfirmationSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="0" />    
        <TargetFrame X="0" Y="35" Width="320" Height="220" />       
        <Style>Hidden_Segment</Style>
        <Segments>
            <Segment>
            <Title></Title>                                                                               
                <Selected>1</Selected>
                
				
    <TransactionList_GenericView border="1">
         <Type>Table</Type>
		        <Style></Style>
		        <Mode View="GenericView" X="" Y="35" Width="300" Height="330"/>
		        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="330" Style=""/>
            <Column1>
          
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="" Y="0" Width="312" Height="200" />
                </FirstHeaderImage>
                <AccountNumber>
                    <Type>Display</Type>
                    <Content>Account No</Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_SearchListDisplayTwo</Style>
                    <Frame X="10" Y="5" Width="100" Height="35" />
                </AccountNumber>
                <INITOR_ID>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                       <Option>
				        <Content>Select</Content>
				        <Value>-1</Value>
			            </Option>
                        <mba:forEach items="${ValueObject1}" entity="ACCOUNTID" >
							<Option>
								<Content><mba:out value="${accounts.accountName}|${accounts.accountNumber}"/></Content>
								<Value><mba:out value="${accounts.accountNumber}|${accounts.accountType}||${accounts.accountBankCode}|${accounts.accountBranchCode}|${accounts.currencyCode}"/></Value>
							</Option>				
						</mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="130" Y="-30" Width="170" Height="35" />                    
                </INITOR_ID> 
                       </Column1>
        </Canvas>
    </TransactionList_GenericView>
	 </Segment>
	            </Segments>
	            </TransactionConfirmationSegment>
				
                <mba:authorization/>
                 <RemarkDisplay>
                    <Type>Display</Type>
                    <Content>Remarks:</Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_SearchListDisplayTwo</Style>
                    <Frame X="10" Y="90" Width="130" Height="35" />
                </RemarkDisplay>
                <REMARKS>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd></Rqd>
                    <Style></Style>
                    <Frame X="130" Y="90" Width="170" Height="30" />
                </REMARKS>

		
                <SUBMIT_TRANSACTION>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Sumbit</Value>
                   	 <Frame X="0" Y="0" Width="90" Height="30" Style=""/>
					 <Style>Transaction_Confirmation_Button_Submit</Style>
                    <ImgSrc>make.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="100" Y="140" Width="130" Height="30" />
                </SUBMIT_TRANSACTION>
	
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</iPhone_LoadDebitAccountPwd>