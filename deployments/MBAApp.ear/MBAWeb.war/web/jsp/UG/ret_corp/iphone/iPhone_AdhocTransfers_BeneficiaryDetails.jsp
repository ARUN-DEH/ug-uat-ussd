<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<iPhone_AdhocTransfers_BeneficiaryDetails>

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
        <Content>Adhoc Transfer</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    <mba:favorite/>
    <mba:Help/>
    
    <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >-->
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
<!-- 
    <Stepimage>
        <Type>Image</Type>
        <ImgSrc>Step1.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_TransferStepOneImage</Style>
    </Stepimage>
-->

    <BeneficiaryDetailsdisplay>
        <Type>Display</Type>
        <Content>Beneficiary Details</Content>
        <Style>FMB_10.2.1_TransferDisplayLarge</Style>
    </BeneficiaryDetailsdisplay>
    
    
    <SearchTransactionsFormGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="10" Y="80" Width="300" Height="210"/>
        <Rec1>
            <Frame X="10" Y="80" Width="300" Height="210" Style=""/>
            <Column1>
                
                
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="210" />
                </FirstHeaderImage>
                
                <mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>
                
                <INITOR_ID>
                    <Type>Custom</Type> 
                      <Content>Select Account</Content>
                    <DataTypeName>85|SingleDisplay</DataTypeName>
                    <Data> 
                    <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
						<Title><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Title> 
			        	<Value><mba:out value="${position.index}"/></Value>
			         </mba:forEach>
			        </Data>
                </INITOR_ID>
                <BalanceDisplay>
<Type>Display</Type>
<Content>Account Balance :</Content>
<Style>BalanceDisplayStyle</Style>
<Frame X="5" Y="30" Width="100" Height="30" />
</BalanceDisplay>

<SingleDisplay>
<Type>Display</Type>
<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="RowCount">
<mba:if test="${ACCIDX eq RowCount.index + 1}">
<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
</mba:if>
<mba:if test="${ACCIDX eq null}">
<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
</mba:if>
</mba:forEach>
<Style>BalanceDisplayStyle</Style>
<Frame X="110" Y="30" Width="200" Height="30" />
</SingleDisplay>
                
                <BeneficiaryDisplay>
                    <Type>Display</Type>
                    <Content>To</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="45" Width="100" Height="40" />
                </BeneficiaryDisplay>
                
                <Beneficiary>
                    <Type>Text</Type>
                    <Title></Title>
                    <Size></Size>
                    <Value></Value>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="50" Width="180" Height="27" />
                </Beneficiary> 
                
                
                
                <AmountDisplay>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="80" Width="100" Height="40" />
                </AmountDisplay>
                
                <AccNumber>
                    <Type>Text</Type>
                    <Title></Title>
                    <Size></Size>
                    <Value></Value>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="85" Width="180" Height="27" />
                </AccNumber> 
                
                
                <CurrecnyDisplay>
                    <Type>Display</Type>
                    <Content>Network Type</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="120" Width="100" Height="30" />
                </CurrecnyDisplay>
                
                 <NetworkId>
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
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <ValidationEnabled>False</ValidationEnabled>
                    <Frame X="102" Y="80" Width="120" Height="35" />                    
                </NetworkId> 
                               
                
                <AdhocTransfersBeneficiaryBankDetailsRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="160" Width="70" Height="27" />
                </AdhocTransfersBeneficiaryBankDetailsRq>
                
                
                
                <CancelRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back">iPhone_TransactionMenu</Target>
                     <Frame X="75" Y="160" Width="70" Height="27" />
                </CancelRq>
                
                
                
            </Column1>
            
            
        </Rec1>
    </SearchTransactionsFormGenericView>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		
</iPhone_AdhocTransfers_BeneficiaryDetails>
