<%@ include file="CommonInclude.jsp" %>

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<iPhone_AdhocPayments_InitiateTransaction>


   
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
        <Content>Adhoc Bill Payment</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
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
    
    <mba:set var="framesize" value="${(ValueObject8 + 5) * 40}"></mba:set>
    
    <SearchTransactionsFormGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="9" Y="40" Width="300" Height="${framesize+190}"/>
        <Rec1>
            <Frame X="9" Y="40" Width="300" Height="${framesize+190}" Style=""/>
            <Column1>
                
                
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="${framesize+50}" />
                </FirstHeaderImage>
                
				<mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>
				
				<INITOR_ID>
               	<Type>Custom</Type> 
             <Content>Select Account</Content>
                    <DataTypeName>47|SingleDisplay</DataTypeName>
              	<Data>
					
	          		<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
						<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>
						<Value><mba:out value="${position.index}"/></Value>
					</mba:forEach>
				</Data>
				</INITOR_ID>
            
            <BalanceDisplay>
				<Type>Display</Type>
				<Content>Account Balance : </Content>
				<Style>FMB_10.2.1_NormalDisplayStyle</Style>
				<Frame X="5" Y="37" Width="100" Height="30" />
			</BalanceDisplay>

			<SingleDisplay>
				<Type>Display</Type>
					<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="RowCount">
						<mba:if test="${ACCIDX eq RowCount.index}">
							<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
						</mba:if>
						<mba:if test="${ACCIDX eq null}">
							<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
						</mba:if>
					</mba:forEach>
				<Style>FMB_10.2.1_NormalDisplayStyle</Style>
				<Frame X="110" Y="35" Width="200" Height="30" />
			</SingleDisplay>
				
				
                 <ToBillerDisplay>
                    <Type>Display</Type>
                    <Content>To</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="45" Width="100" Height="40" />
                </ToBillerDisplay>
                
                <ToBillerName>
                    <Type>Display</Type>
                    <Content><mba:out name="ADHOC_BILLER" object="cache"/></Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="102" Y="45" Width="100" Height="40"/>
                </ToBillerName>
       
               <mba:set var="ycord" value="${70}"></mba:set>
               <mba:forEach items="${ValueObject3}" var="billerFields" varStatus="rowCounter">  
               
          <%--       <TRAN_CP_ENTITY_ID>
                    <Type>Custom</Type> 
                   <Content>To</Content>
                    <Data> 
                        <mba:forEach items="${ValueObject3}" var="billerFields" varStatus="rowCounter">
            				<Content><mba:out name="ADHOC_BILLER" object="cache"/></Content>
           				 	<Value><mba:out value="${position.index}"/></Value>
           				 </mba:forEach>                   
                    </Data>
                </TRAN_CP_ENTITY_ID> --%>
               
                
                
                <AmountDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billerFields.key}"/></Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="${ycord}" Width="100" Height="30" />  
                    <mba:set var="ycord" value="${ycord+35}"></mba:set>                
                    
                </AmountDisplay> 
                
                </mba:forEach>  
                
                
               <mba:set var="yaddcord" value="${70}"></mba:set>
                <mba:forEach items="${ValueObject3}" var="billerFields" varStatus="rowCounter">
                                
               <ConsumerCode${rowCounter.index}>
               		<Type>Text</Type>
               		<!--
                      <Type><mba:out value="${billerFields.value.tagType}"/></Type> 
                    -->
                    <Title></Title>
                    <Size><mba:out value="${billerFields.value.tagSize}"/></Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="${yaddcord}" Width="150" Height="27" />
                     <mba:set var="yaddcord" value="${yaddcord+35}"></mba:set>  
                    
                </ConsumerCode${rowCounter.index}>
                              
                </mba:forEach>
                
                <FrequencyDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="${ycord}" Width="100" Height="30" />
                </FrequencyDisplay>
                
                
                <ENTRY_AMT>
                    <Type>Number</Type>
                    <Title></Title>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="${yaddcord}" Width="150" Height="30" />
                </ENTRY_AMT>
                
                <CurrencyDisplay>
                    <Type>Display</Type>
                    <Content>${ValueObject4}</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="260" Y="${ycord}" Width="100" Height="30" />
                    
                </CurrencyDisplay>
                              
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="${ycord+35}" Width="100" Height="30" />
                    
                </DateDisplay>
                
                <TXN_DATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <DefDay></DefDay>
                    <DefMonth></DefMonth>
                    <DefYear></DefYear>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="${yaddcord+35}" Width="100" Height="30" />
                     <ValidationEnabled>False</ValidationEnabled>
                </TXN_DATE>
                
                
                
                <CurrecnyDisplay>
                    <Type>Display</Type>
                    <Content>Network Type</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="${ycord+70}" Width="100" Height="30" />
                </CurrecnyDisplay>
                
                
                <NetworkId>
                    <Type>Options</Type>
                    <Title></Title>
                    <Options>
	                    <mba:forEach items="${ValueObject5}" var="cocd" >
							<Option>
								<Content><mba:out value="${cocd.description}"/></Content>
			                    <Value><mba:out value="${cocd.code}"/></Value>
							</Option>
						</mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="${yaddcord+35}" Width="120" Height="35" />                    
                </NetworkId> 
               
                
                <RemarkDisplay>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="${ycord+105}" Width="100" Height="30" />
                </RemarkDisplay>
                
                
                <REMARKS>
                    <Type>Text</Type>
                    <Title></Title>
                   <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Size>25</Size>
                  <Frame X="102" Y="${yaddcord+110}" Width="175" Height="30" />
                </REMARKS>
                              
                <ConfirmTransactionRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="${yaddcord+150}" Width="70" Height="30" />
                </ConfirmTransactionRq>		
                
                <CancelTransactionRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back"></Target>
                     <Frame X="75" Y="${yaddcord+150}" Width="70" Height="30" />
                </CancelTransactionRq>
       
                 <CounterValue>
                    <Type>Display</Type>
                    <Content>${ValueObject8}</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="1" Y="1" Width="1" Height="1" />
                </CounterValue>
                
            </Column1>
            
            
        </Rec1>
    </SearchTransactionsFormGenericView>
    
<%--     <FROM_ACC>
    
        <Type>Custom</Type> 
        <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
		<DataTypeName>Select Account</DataTypeName> 
		<Data> 
			<AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
			<AvailableBalance>${position.index}</AvailableBalance>
            <!--<AvailableBalance><mba:out value="${accounts.accountNumber}"/>|<mba:out value="${accounts.accountType}"/>|<mba:out value="${accounts.bankCode}"/>|<mba:out value="${accounts.branchCode}"/>|<mba:out value="${accounts.currencyCode}"/>|<mba:out value="${accounts.accountNickName}"/></AvailableBalance>
        --></Data> 
        </mba:forEach>
   
    </FROM_ACC> --%>
    
    
     		
			    
    
    
    <UserType>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="USER_TYPE" object="cache" scope="session"/></Content>
		</UserType>
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
        
</iPhone_AdhocPayments_InitiateTransaction>