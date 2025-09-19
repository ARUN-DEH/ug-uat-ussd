<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<LoanAccount_Open>	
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
        <Content>Open Loan Account</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
      <mba:favorite/>
       <mba:Help/>
         
    <Link_Credit_Card_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="05" Width="300" height="700"/>
        <Canvas>
            <Frame X="10" Y="5" Width="300" Height="750"
            Style=""/>
            <Column1>

                <Card_No_Display>
                    <Type>Display</Type>
                    <Content>Loan Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="20" Width="150" Height="60"/>
                </Card_No_Display>
                
                <USERENTEREDAMOUNT>
                    <Type>Number</Type>
                    <Rqd>True</Rqd>                  
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>                    
                    <Frame X="150" Y="35" Width="150" Height="30"/>
                     <Size>10</Size>
                    <PlaceHolder>0.00</PlaceHolder>
                </USERENTEREDAMOUNT>
                
               
                
                <Mail_Address_Display>
                    <Type>Display</Type>
                    <Content>Currency</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="70" Width="150" Height="60"/>
                </Mail_Address_Display>
                
                <USERCHOSENCURRENCY>
                    <Type>Options</Type>
                    <Title></Title>                    
                    <Options>
                        <mba:forEach items="${ValueObject5}" var="currency">
						<Option>
						<Content><mba:out value="${currency.description}" /></Content>
						<Value><mba:out value="${currency.description}" />|<mba:out value="${currency.code}"/></Value>
						</Option>
					</mba:forEach>
                        
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="150" Y="40" Width="150" Height="40"/>
                </USERCHOSENCURRENCY>
                
                
                <IdentificationNumber_Display>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="115" Width="150" Height="60"/>
                </IdentificationNumber_Display>
                
                <LOAN_START_DATE>
                    <Type>Date</Type>                   
                    <Rqd>Y</Rqd>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>                  
                    <Frame X="150" Y="135" Width="150" Height="30"/>
                </LOAN_START_DATE>
                
                
            <Disbursement_Display>
                <Type>Display</Type>
                <Content>Disbursement Mode</Content>
                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                <Frame X="15" Y="175" Width="100" Height="60"/>
            </Disbursement_Display>
            
            
            <DISBURSEMENT_MODE>
                <Type>RadioButton</Type>
                <DisplayStyle>C</DisplayStyle>
                <Options>
                    <Option>
                        <Content>Account</Content>
                        <Value>Credit to Account</Value>
                        <Checked>1</Checked>
                    </Option>
                    
                    <Option>
                        <Content>Cheque</Content>
                        <Value>By Cheque</Value>
                        <Checked>0</Checked>
                    </Option>
                    
                    
                </Options>
                <Style>RadioButtonStyle</Style>
                <Frame X="98" Y="155" Width="210" Height="80"/>
            </DISBURSEMENT_MODE>
                           
                <!--  <USERCHOSENACCID_LOAN>
                    <Type>Custom</Type>
                    <DataTypeName>Select Account</DataTypeName>
                    <Data>
                        
                        <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
            			<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
            			<Value><mba:out value="${accounts.accountNumber}"/></Value>
            			</mba:forEach>
                        
                    </Data>
                    <Frame X="150" Y="185" Width="150" Height="30"/>
                </USERCHOSENACCID_LOAN>-->
                
                <mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>  
              <INITOR_ID>
                    <Type>Custom</Type>
                    <Content>Select Account</Content>
                   <!--  <DataTypeName></DataTypeName>--> 
                      <DataTypeName>185|SingleDisplay</DataTypeName>
                    <Data> 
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
					<Frame X="15" Y="210" Width="100" Height="30" />
				</BalanceDisplay2>

				<SingleDisplay>
<Type>Display</Type>
<mba:forEach items="${ValueObject2}" var="AccDetails" varStatus="RowCount">
<mba:if test="${ACCIDX eq RowCount.index}">
<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
</mba:if>
<mba:if test="${ACCIDX eq null}">
<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
</mba:if>
</mba:forEach>
<Style>BalanceDisplayStyle</Style>
<Frame X="110" Y="210" Width="200" Height="30" />
</SingleDisplay>    
                
                
                <Interest_Display>
                    <Type>Display</Type>
                    <Content>Interest Rate</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="270" Width="150" Height="60"/>
                </Interest_Display>
                
                <INTEREST_RATE_VALUE_P>
                    <Type>Display</Type>
                    <Content><mba:out name="INTEREST_RATE_VALUE" object="cache" />%</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="270" Width="150" Height="60"/>
                </INTEREST_RATE_VALUE_P>
                
                
                
                <Purpose_Display>
                    <Type>Display</Type>
                    <Content>Purpose</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="315" Width="150" Height="60"/>
                </Purpose_Display>
                
                <PURPOSE>
                    <Type>Text</Type>
                    <Title></Title>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Size>20</Size>
                    <Frame X="150" Y="330" Width="150" Height="30"/>
                </PURPOSE>
                
                
                <Repay_Display>
                    <Type>Display</Type>
                    <Content>Repayment Options</Content>
                    <Style>FB_LocSrchGenViewTabBoldDisplay</Style>
                    <Frame X="15" Y="360" Width="200" Height="60"/>
                </Repay_Display>
                
                
                
                <Principal_Display>
                    <Type>Display</Type>
                    <Content>Principal Payment Mode</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="410" Width="100" Height="60"/>
                </Principal_Display>
                
                
                <PRINCIPAL_PAY_MODE>
                    <Type>RadioButton</Type>
                    <Title></Title>
                    <DisplayStyle>C</DisplayStyle>
                    <Options>
                        <Option>
                            <Content>Account</Content>
                            <Value>Debit to Account</Value>
                            <Checked>1</Checked>
                        </Option>
                        
                        <Option>
                            <Content>Cheque</Content>
                            <Value>By Cheque</Value>
                            <Checked>0</Checked>
                        </Option>
                        
                        
                    </Options>
                    <Style>RadioButtonStyle</Style>
                    <Frame X="98" Y="390" Width="210" Height="80"/>
                </PRINCIPAL_PAY_MODE>
                               
                <PRIN_PAY_ACC>
                <Type>Custom</Type>
                <DataTypeName>Select Account</DataTypeName>
                <Data>
                    
                     <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
            			<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
            			<Value><mba:out value="${accounts.accountNumber}"/></Value>
            			</mba:forEach>
                    
                </Data>
                <Frame X="150" Y="185" Width="150" Height="30"/>
            </PRIN_PAY_ACC>
            
            
            <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="510" Width="320" Height="2" />
                </seperator>
            
                <InterestPay_Display>
                    <Type>Display</Type>
                    <Content>Interest Payment Mode</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="520" Width="90" Height="60"/>
                </InterestPay_Display>
                
                
                <INTEREST_PAY_MODE>
                    <Type>RadioButton</Type>
                    <Title></Title>
                    <DisplayStyle>C</DisplayStyle>
                    <Options>
                        <Option>
                            <Content>Account</Content>
                            <Value>Debit to Account</Value>
                            <Checked>1</Checked>
                        </Option>
                        
                        <Option>
                            <Content>Cheque</Content>
                            <Value>By Cheque</Value>
                            <Checked>0</Checked>
                        </Option>
                        
                        
                    </Options>
                    <Style>RadioButtonStyle</Style>
                    <Frame X="98" Y="500" Width="210" Height="80"/>
                </INTEREST_PAY_MODE>

                <INT_PAY_ACC>
                    <Type>Custom</Type>
                    <DataTypeName>Select Account</DataTypeName>
                    <Data>
                        
                        <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
            			<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
            			<Value><mba:out value="${accounts.accountNumber}"/></Value>
            			</mba:forEach>
                        
                    </Data>
                    <Frame X="150" Y="185" Width="150" Height="30"/>
                </INT_PAY_ACC>
                
                <INTEREST_RATE_VALUE>
						<Type>HiddenDisplay</Type>						
						<Content><mba:out name="INTEREST_RATE_VALUE" object="cache" /></Content>											
					</INTEREST_RATE_VALUE>
					
                <Confirm>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>
                    <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="130" Y="650" Width="60" Height="30"/>
                </Confirm>
                
            </Column1>
        </Canvas>
    </Link_Credit_Card_GenericView>
		
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	


</LoanAccount_Open>