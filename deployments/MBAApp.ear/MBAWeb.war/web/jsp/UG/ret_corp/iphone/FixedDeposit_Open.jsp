<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<FixedDeposit_Open>
    
   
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
        <Content>Open Fixed Deposit</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    <mba:favorite/>
    
   <mba:Help/>  
       
    

  <!--   <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton> -->
   
    
    <Link_Credit_Card_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="0" Width="300" height="700"/>
        <Canvas>
            <Frame X="10" Y="10" Width="300" Height="750"
            Style=""/>
            <Column1>

                <Card_No_Display>
                    <Type>Display</Type>
                    <Content>Deposit Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="20" Width="200" Height="60"/>
                </Card_No_Display>
                
                <AMOUNT>
                     <Type>Number</Type>
                    <Title></Title>
                    <PlaceHolder>0</PlaceHolder>
                    <Size>10</Size>
                    <Rqd>True</Rqd>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>                   
                    <Frame X="150" Y="35" Width="150" Height="30"/>
                </AMOUNT>
                
               
                
                <Mail_Address_Display>
                    <Type>Display</Type>
                    <Content>Period</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="70" Width="150" Height="60"/>
                </Mail_Address_Display>
                
                <depositDurationMonths>
                    <Type>Number</Type>
                    <Title></Title>
                    <PlaceHolder>Months</PlaceHolder>
                    <Size>2</Size>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="85" Width="65" Height="30"/>
                </depositDurationMonths>
                
                <depositDurationDays>
                    <Type>Number</Type>
                    <Title></Title>
                    <PlaceHolder>Days</PlaceHolder>
                    <Size>3</Size>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="230" Y="85" Width="65" Height="30"/>
                </depositDurationDays>
                
                              
                <!--  <Debit_Account>
                    <Type>Custom</Type>
                    <DataTypeName>Select Account</DataTypeName>
                    <Data> 
		            <mba:forEach items="${ValueObject1}" var="accounts">
		              <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
		              <Value><mba:out value="${accounts.accountNumber}"/></Value>
		             </mba:forEach>
		                            
                    </Data>
                    <Frame X="150" Y="185" Width="150" Height="30"/>
                </Debit_Account> -->
                 <mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>  
                <INITOR_ID>
                    <Type>Custom</Type>
                    <Content>Select Account</Content>
                    <!--  <DataTypeName>130</DataTypeName>-->
                     <DataTypeName>130|SingleDisplay</DataTypeName>
                    <Data> 
                    <!--   <Content>${ACCIDX}</Content>-->
		            <mba:forEach items="${ValueObject1}" var="accounts">
		              <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>
		              <Value><mba:out value="${accounts.accountNumber}"/></Value>
		             </mba:forEach>
		                            
                    </Data>
                   
                </INITOR_ID>
                
                 <BalanceDisplay2>
					<Type>Display</Type>
					<Content>Account Balance :</Content>
					<Style>BalanceDisplayStyle</Style>
					<Frame X="15" Y="150" Width="100" Height="30" />
				</BalanceDisplay2>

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
<Style>BalanceDisplayStyle</Style>
<Frame X="110" Y="150" Width="200" Height="30" />
</SingleDisplay>
                
                
                <%--  <TransferProceed_Display>
                    <Type>Display</Type>
                    <Content>Account no.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="115" Width="200" Height="60"/>
                </TransferProceed_Display>
                
                <Debit_Account>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                       <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
		       	<Option>
		       	  <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
		              <Value><mba:out value="${accounts.accountNumber}"/></Value>
			</Option>
                        </mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="150" Y="85" Width="150" Height="40"/>
                </Debit_Account> --%>
                
                <IdentificationNumber_Display>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="170" Width="200" Height="60"/>
                </IdentificationNumber_Display>
                
                <DATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="150" Y="185" Width="150" Height="30"/>
                </DATE>
                
                 
                
                
                <Branch_Display>
                    <Type>Display</Type>
                    <Content>Identification Number</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="220" Width="200" Height="60"/>
                </Branch_Display>
                
                <IDNO>
                    <Type>Text</Type>
                    <Title></Title>
                    <Size>10</Size>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="235" Width="150" Height="30"/>
                </IDNO>
                
              
               
                <TransferProceed_Display>
                    <Type>Display</Type>
                    <Content>Branch</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="270" Width="200" Height="60"/>
                </TransferProceed_Display>
                
                <BRANCH>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                       <mba:forEach items="${ValueObject7}" var="branch" varStatus="position">
		       	<Option>
		       	<Content><mba:out value="${branch.branchName}" /></Content>
		       	<Value><mba:out value="${position.index}"/></Value>
			</Option>
                        </mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="150" Y="240" Width="150" Height="40"/>
                </BRANCH>
                
                
               
               
                
                <Tax_Display>
                    <Type>Display</Type>
                    <Content>Tax Operative</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="320" Width="200" Height="60"/>
                </Tax_Display>
                
                <TaxOperative>
                    <Type>RadioButton</Type>
                    <Title></Title>
                    <DisplayStyle>C</DisplayStyle>
                    <Options>
                       
                        
                        <Option>
                            <Content>No</Content>
                            <Value>Yes</Value>
                            <Checked>1</Checked>
                        </Option>
                         <Option>
                            <Content>Yes</Content>
                            <Value>Yes</Value>
                            <Checked>0</Checked>
                        </Option>
                        
                    </Options>
                    <Style>RadioButtonStyle</Style>
                    <Frame X="150" Y="300" Width="150" Height="80"/>
                </TaxOperative>
                
              
                
                 
                 <Renew_Display>
                 <Type>Display</Type>
                 <Content>Renew/Redeem Instructions</Content>
                 <Style>FB_LocSrchGenViewTabBoldDisplay</Style>
                 <Frame X="15" Y="370" Width="200" Height="60"/>
                 </Renew_Display>
                                 
                
                
                
                
                
                
                <TransPro_Display>
                    <Type>Display</Type>
                    <Content>Transfer Proceeds To</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="420" Width="100" Height="60"/>
                </TransPro_Display>
                
                                
                <TRANSFERTYPE>
                    <Type>RadioButton</Type>
                    <Title></Title>
                    <DisplayStyle>C</DisplayStyle>
                    <Options>
                        <Option>
                            <Content>Account</Content>
                            <Value>MyAcc</Value>
                            <Checked>1</Checked>
                        </Option>
                        
                        <Option>
                            <Content>Cheque</Content>
                            <Value>Cheque</Value>
                            <Checked>0</Checked>
                        </Option>
                        
                        
                    </Options>
                    <Style>RadioButtonStyle</Style>
                    <Frame X="90" Y="400" Width="210" Height="80"/>
                </TRANSFERTYPE>
                
                
                <Principle_Display>
                    <Type>Display</Type>
                    <Content>Principle Maturity</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="480" Width="100" Height="60"/>
                </Principle_Display>
                
                
                <PrincipalMaturity>
                    <Type>RadioButton</Type>
                    <Title></Title>
                    <DisplayStyle>C</DisplayStyle>
                    <Options>
                        <Option>
                            <Content>Renew</Content>
                            <Value>Renew</Value>
                            <Checked>1</Checked>
                        </Option>
                        
                        <Option>
                            <Content>Redeem</Content>
                            <Value>Redeem</Value>
                            <Checked>0</Checked>
                        </Option>
                        
                     </Options>
                    <Style>RadioButtonStyle</Style>
                    <Frame X="90" Y="460" Width="210" Height="80"/>
                </PrincipalMaturity>
                
                <Interest_Display>
                    <Type>Display</Type>
                    <Content>Interest Instructions</Content>
                    <Style>FB_LocSrchGenViewTabBoldDisplay</Style>
                    <Frame X="15" Y="530" Width="200" Height="60"/>
                </Interest_Display>
                
                <InstructType>
                    <Type>RadioButton</Type>
                    <Title></Title>
                    <DisplayStyle>OBO</DisplayStyle>
                    <Options>
                        <Option>
                            <Content>Renew</Content>
                            <Value>RenInt</Value>
                            <Checked>1</Checked>
                        </Option>
                        <Option>
                            <Content>Redeem</Content>
                            <Value>RedInt</Value>
                           
                        </Option>
                    </Options>
                    <Style>RadioButtonStyle</Style>
                    <Frame X="5" Y="565" Width="150" Height="200"/>
                </InstructType> 
                
                
                
                <Inflow>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                        <mba:forEach items="${ValueObject5}" var="inflow">
			<Option>
			<Content><mba:out value="${inflow.description}" /></Content>
			<Value><mba:out value="${inflow.code}"/></Value>
			</Option>
		       </mba:forEach>
                        
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="150" Y="550" Width="150" Height="40"/>
                </Inflow>
                
               <!--  <InstructType>
                    <Type>RadioButton</Type>
                    <Title></Title>
                    <DisplayStyle>C</DisplayStyle>
                    <Options>
                        <Option>
                            <Content>Redeem</Content>
                            <Value>RedInt</Value>
                           
                        </Option>
                        
                    </Options>
                    <Style>RadioButtonStyle</Style>
                    <Frame X="5" Y="620" Width="120" Height="80"/>
                </InstructType> -->
                
                
                
                <Outflow>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                        <mba:forEach items="${ValueObject5}" var="inflow">
			<Option>
			<Content><mba:out value="${inflow.description}" /></Content>
			<Value><mba:out value="${inflow.code}"/></Value>
			</Option>
		       </mba:forEach>
                        
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="150" Y="585" Width="150" Height="40"/>
                </Outflow>
                                     
                <NextRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>
                    <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="130" Y="720" Width="60" Height="30"/>
                </NextRq>
           
            </Column1>
        </Canvas>
    </Link_Credit_Card_GenericView>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</FixedDeposit_Open>