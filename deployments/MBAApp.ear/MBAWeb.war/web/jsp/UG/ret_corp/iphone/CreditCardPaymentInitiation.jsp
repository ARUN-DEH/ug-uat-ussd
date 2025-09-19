<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<CreditCardPaymentInitiation>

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
        <Content>Account Transfer</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:favorite/>
     <mba:Help/>
                                    
      <AccountTransferSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="35" />    
        <TargetFrame X="0" Y="75" Width="320" Height="285" />       
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
            <Segment>
                <Title>Single Transfer</Title>                                                                               
                <Selected>1</Selected>
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="285"/>
            		<Rec1>
            		<Frame X="9" Y="0" Width="300" Height="285" Style=""/>
            		<Column1>
            
            <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="285" />
                </FirstHeaderImage>
                <mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>
                <INITOR_ID>
                    <Type>Custom</Type> 
                     <Content>Select Account</Content>
                    <DataTypeName>0|SingleDisplay</DataTypeName>
                    <Data> 
                 
                    <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
			            <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>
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
<mba:if test="${ACCIDX eq RowCount.index}">
<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
</mba:if>
<mba:if test="${ACCIDX eq null}">
<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
</mba:if>
</mba:forEach>
<Style>BalanceDisplayStyle</Style>
<Frame X="110" Y="30" Width="200" Height="30" />
</SingleDisplay>
                <mba:choose>
					<mba:when test="${empty(ValueObject5)}">
                <TRAN_CP_ENTITY_ID>
                    <Type>Custom</Type> 
                    <DataTypeName>Select Account</DataTypeName> 
                    <Data> 
                        <mba:forEach items="${ValueObject4}" var="creditCard" varStatus="position">
            				<Content><mba:out value="${creditCard.cardNo}" entity="CREDITCARDNO" /></Content>
            				<Value>${position.index}</Value>
            			</mba:forEach>                  
                    </Data>
                </TRAN_CP_ENTITY_ID>
                </mba:when>
					
					<mba:otherwise>
				<AmountDisplay>
                    <Type>Display</Type>
                    <Content>To</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="40" Width="100" Height="40" />
                </AmountDisplay>
                <AmountDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${ValueObject5.cardNo}" entity="CREDITCARDNO" /></Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="90" Y="40" Width="100" Height="40" />
                </AmountDisplay>
                </mba:otherwise>
				</mba:choose>
                
                             
                 <AmountDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="90" Width="100" Height="40" />
                </AmountDisplay>
                
                <ENTRY_AMT>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value>${ValueObject5.totalAmountDue}</Value>
                    <Size></Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder>0.00</Placeholder>
                    <Frame X="90" Y="93" Width="150" Height="30" />
                </ENTRY_AMT> 
                
                
                <CurrecnyDisplay>
                    <Type>Display</Type>
                    <Content>Currency</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="130" Width="100" Height="30" />
                </CurrecnyDisplay>
                
                
                <TXN_CRN>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                        <mba:forEach items="${CRN}" var="cocd" >
                            <Option>
                                <Content><mba:out value="${cocd.description}"/></Content>
                                <Value><mba:out value="${cocd.code}"/></Value>
                                <Selected><mba:if test="${cocd.code == PRPM_DATA['HOME_CUR_CODE']}">1</mba:if></Selected>
                            </Option>
                        </mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="92" Width="100" Height="35" />                    
                </TXN_CRN> 
                
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="165" Width="100" Height="30" />

                </DateDisplay>
                
                <TXN_DATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <DefDay> </DefDay>
                    <DefMonth> </DefMonth>
                    <DefYear></DefYear>                    
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="167" Width="100" Height="27" />
                </TXN_DATE> 
                
                 <RemarkDisplay>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="195" Width="100" Height="40" />
                </RemarkDisplay>
                
                <REMARKS>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value></Value>
                    <Size>25</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="202" Width="175" Height="30" />
                </REMARKS>
                
                <UserType>
					<Type>HiddenDisplay</Type>
					<Content><mba:out name="USER_TYPE" object="cache" scope="session"/></Content>
				</UserType>
				
				
				<mba:choose>
					<mba:when test="${not empty(CREDIT_ACCOUNT)}">
						<TRAN_CP_ENTITY_ID>
							<Type>HiddenDisplay</Type>
							<Content>${CREDIT_ACCOUNT}</Content>
						</TRAN_CP_ENTITY_ID>
					</mba:when>
				</mba:choose>
                
                <BtnSngContinueIphone>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="245" Width="70" Height="30" />
                </BtnSngContinueIphone>
               
                <BtnCancel>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                   	<Target Action="Back"></Target>
                    <Frame X="75" Y="245" Width="70" Height="30" />
                </BtnCancel>
            
            </Column1>
            
        </Rec1>
          
    </SearchTransactionsFormGenericView>
  
            </Segment>
            
            <Segment>
                <Title>Recurring Transfer</Title>                                                                               
                <Selected>0</Selected>
                
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="485"/>
            <Rec1>
            <Frame X="9" Y="0" Width="300" Height="520" Style=""/>
            <Column1>
            
            <FirstHeaderImage>
            	<Type>Image</Type>
                <ImgSrc>bg1.png</ImgSrc>
                <AltText></AltText>
                <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                <Frame X="0" Y="0" Width="300" Height="520" />
            </FirstHeaderImage>
                <mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>
                <INITOR_ID>
                    <Type>Custom</Type> 
               <Content>Select Account</Content>
                    <DataTypeName>0|RecurringDisplay</DataTypeName>
                    <Data> 
                       <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
				            <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>
				            <Value><mba:out value="${position.index}"/></Value>
			            </mba:forEach>
                    </Data>
                </INITOR_ID>
                <BalanceDisplay1>
<Type>Display</Type>
<Content>Account Balance :</Content>
<Style>BalanceDisplayStyle</Style>
<Frame X="5" Y="45" Width="100" Height="30" />
</BalanceDisplay1>

<RecurringDisplay>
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
<Frame X="110" Y="45" Width="200" Height="30" />
</RecurringDisplay>
               <mba:choose>
					<mba:when test="${empty(ValueObject5)}">
		                <TRAN_CP_ENTITY_ID>
		                    <Type>Custom</Type> 
		                    <DataTypeName>Select Account</DataTypeName> 
		                    <Data> 
		                    	<mba:forEach items="${ValueObject4}" var="creditCard" varStatus="position">
            						<Content><mba:out value="${creditCard.cardNo}" entity="CREDITCARDNO" /></Content>
            						<Value>${position.index}</Value>
            					</mba:forEach>                   
		                    </Data>
		                </TRAN_CP_ENTITY_ID>
		            </mba:when>
					<mba:otherwise>
						<AmountDisplay>
		                    <Type>Display</Type>
		                    <Content>To</Content>
		                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
		                    <Frame X="5" Y="40" Width="100" Height="40" />
		                </AmountDisplay>
		                <AmountDisplay>
		                    <Type>Display</Type>
		                    <Content><mba:out value="${ValueObject5.cardNo}" entity="CREDITCARDNO" /></Content>
		                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
		                    <Frame X="90" Y="40" Width="100" Height="40" />
		                </AmountDisplay>
                	</mba:otherwise>
				</mba:choose>
                
                 <AmountDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="90" Width="100" Height="40" />
                </AmountDisplay>
                
                <ENTRY_AMT>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value>${ValueObject5.totalAmountDue}</Value>
                    <Size></Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder>0.00</Placeholder>
                    <Frame X="90" Y="93" Width="150" Height="30" />
                </ENTRY_AMT> 
                
                <CurrecnyDisplay>
                    <Type>Display</Type>
                    <Content>Currency</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="130" Width="100" Height="30" />
                </CurrecnyDisplay>
                
                
                <TXN_CRN>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                        
                        <mba:forEach items="${CRN}" var="cocd" >
                            <Option>
                                <Content><mba:out value="${cocd.description}"/></Content>
                                <Value><mba:out value="${cocd.code}"/></Value>
                                <Selected><mba:if test="${cocd.code == PRPM_DATA['HOME_CUR_CODE']}">1</mba:if></Selected>
                            </Option>
                        </mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="92" Width="100" Height="35" />                    
                </TXN_CRN> 
                
               
                <DurationDisplay>
                    <Type>Display</Type>
                    <Content>Frequency</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="202" Width="100" Height="30" />
                </DurationDisplay>
                
                
                 <REC_FREQ>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                        <mba:forEach items="${DDMF}" var="cocd" >
                            <Option>
                                <Content><mba:out value="${cocd.description}"/></Content>
                                <Value><mba:out value="${cocd.code}"/></Value>
                                <Selected><mba:if test="${cocd.defaultValue==true}">1</mba:if></Selected>
                            </Option>
                        </mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="163" Width="175" Height="35" />                    
                </REC_FREQ> 
                
                <NoOfDaysDisplay>
                    <Type>Display</Type>
                    <Content>No. of Days</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="234" Width="100" Height="40" />
                </NoOfDaysDisplay>
                
                <FREQ_IN_DAYS>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value></Value>
					<Size>5</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder>Enter if the Frequency is Every 'N' Days</Placeholder>
                    <Frame X="90" Y="238" Width="180" Height="30" />
                </FREQ_IN_DAYS> 

                
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="165" Width="100" Height="30" />

                </DateDisplay>
                
                <TXN_DATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <DefDay></DefDay>
                    <DefMonth></DefMonth>
                    <DefYear></DefYear> 
                    <ValidationEnabled>False</ValidationEnabled>                   
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="167" Width="100" Height="27" />
                </TXN_DATE> 
                
                
                                 
                <InstallmentsDisplay>
                    <Type>Display</Type>
                    <Content>Installments</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="277" Width="100" Height="30" />
                </InstallmentsDisplay>
                
                <TOT_NO_INST>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value></Value>
					<Size>5</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="276" Width="100" Height="30" />
                </TOT_NO_INST> 
                
               
                
                  <HolidayCriteriaDisplay>
                    <Type>Display</Type>
                    <Content>On Holiday</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="325" Width="100" Height="30" />
                </HolidayCriteriaDisplay>
                
                <HOLIDAY_CRITERIA>
                                <Type word-wrap="True">RadioButton</Type> 
                                <Title></Title> 
                                <DisplayStyle>OBO</DisplayStyle>
                                <Options>
								    <mba:set  var="firstIndex" value="0"></mba:set>
									<mba:forEach items="${HOL}" var="cocd" varStatus="position">
										<Option>
											<Content><mba:out value="${cocd.description}"/></Content>
											<Value><mba:out value="${cocd.code}"/></Value>
											<mba:choose>
                                             	<mba:when test="${position.index eq firstIndex}">
                                             	<Checked>1</Checked>
                                             	</mba:when>
                                            </mba:choose>											
										</Option>
									</mba:forEach>
								</Options>
								<Style>CheckBoxTwo</Style>
                                <Frame X="80" Y="300" Width="220" Height="150" />
                            </HOLIDAY_CRITERIA><!-- 
                             
                            <mba:set var="ycord" value="${305}"></mba:set>
                            <mba:forEach items="${HOL}" var="cocd" >
                            <Holiday_Criteria_Display>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${cocd.description}"/></Content>
                                          <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                          <Frame X="130" Y="${ycord}" Width="150" Height="40" />
                            </Holiday_Criteria_Display>
                             <mba:set var="ycord" value="${ycord+20}"></mba:set>   
                            </mba:forEach>
                 
                 --><RemarkDisplay>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="427" Width="100" Height="40" />
                </RemarkDisplay>
                
                <REMARKS>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value></Value>
                    <Size>25</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="431" Width="175" Height="30" />
                </REMARKS>
                

				<mba:choose>
					<mba:when test="${not empty(CREDIT_ACCOUNT)}">
						<TRAN_CP_ENTITY_ID>
							<Type>HiddenDisplay</Type>
							<Content>${CREDIT_ACCOUNT}</Content>
						</TRAN_CP_ENTITY_ID>
					</mba:when>
				</mba:choose>

                 <BtnRecContinueIphone>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="470" Width="70" Height="30" />
                </BtnRecContinueIphone>
                
                <BtnCancel>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                   	<Target Action="Back"></Target>
                    <Frame X="75" Y="470" Width="70" Height="30" />
                </BtnCancel>
            
            </Column1>
            
        </Rec1>
    </SearchTransactionsFormGenericView>
                
            </Segment>
            
        </Segments>
        
    </AccountTransferSegment> 
            
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
</CreditCardPaymentInitiation>