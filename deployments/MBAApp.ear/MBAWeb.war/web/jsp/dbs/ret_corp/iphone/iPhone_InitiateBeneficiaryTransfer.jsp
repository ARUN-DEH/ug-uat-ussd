<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<iPhone_InitiateBeneficiaryTransfer>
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
     
     <mba:mbparam/>      
    
    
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
        <Content>Account Transfer</Content>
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
    
                  
                                    
      <AccountTransferSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="35" />    
        <TargetFrame X="0" Y="75" Width="320" Height="300" />       
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
            
            <Segment>
            
                <Title>Single Transfer</Title>                                                                               
                <Selected>1</Selected>
               
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="275"/>
            <Rec1>
            <Frame X="9" Y="0" Width="300" Height="320" Style=""/>
            <Column1>
            
            
            <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="320" />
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
                
                <BENF_ID>
                    <Type>Custom</Type> 
                    <DataTypeName>Select Beneficiary</DataTypeName> 
                    <Data> 
                       <mba:forEach items="${ValueObject2}" var="beneficiary" varStatus="position">
            			<Content><mba:out value="${beneficiary.beneficiaryNickName}"/></Content>
            			<Value><mba:out value="${position.index}"/></Value>
            		   </mba:forEach>             
                   </Data>
                </BENF_ID>
                          
                             
                 <AmountDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="85" Width="100" Height="40" />
                </AmountDisplay>
                
                <ENTRY_AMT>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder>0.00</Placeholder>
                    <Frame X="90" Y="90" Width="150" Height="30" />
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
                     				<Option>
										<Content>Select</Content>
										<Value>Select</Value>
										<Selected></Selected>
									</Option>
								   <mba:forEach items="${ValueObject3}" var="cocd" >
									<Option>
		                                 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
		                                  <Selected><mba:if test="${cocd.defaultValue==true}">1</mba:if></Selected>
									</Option>
									</mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="90" Width="100" Height="35" />                    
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
                    <DefDay></DefDay>
                    <DefMonth></DefMonth>
                    <DefYear></DefYear>                    
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <ValidationEnabled>False</ValidationEnabled>
                    <Frame X="90" Y="165" Width="100" Height="27" />
                </TXN_DATE> 
                
                 <NetworkDisplay>
                    <Type>Display</Type>
                    <Content>Network</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="200" Width="100" Height="30" />
                </NetworkDisplay>
                
                
                <NetworkId>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                       <Option>
							<Content>Select</Content>
							<Value>Select</Value>
							<Selected></Selected>
						</Option>
                        <mba:forEach items="${ValueObject4}" var="cocd" varStatus="position">
							<Option>
								 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
		                           <Selected><mba:if test="${position.index==0}">1</mba:if></Selected>     
							</Option>				
						</mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="160" Width="100" Height="35" />                    
                </NetworkId> 
                
                                
                 <RemarkDisplay>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="230" Width="100" Height="40" />
                </RemarkDisplay>
                
                <REMARKS>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Size>25</Size>
                    <Frame X="90" Y="235" Width="180" Height="30" />
                </REMARKS> 
                      
                
                 <ContinueSingle>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="275" Width="70" Height="30" />
                </ContinueSingle>

                
                
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back"></Target>
                    <Frame X="75" Y="275" Width="70" Height="30" />
                </CancelButton>

               
            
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
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="550"/>
            <Rec1>
            <Frame X="9" Y="0" Width="300" Height="550" Style=""/>
            <Column1>
            
            
            <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="550" />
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
					<Frame X="5" Y="30" Width="100" Height="30" />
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
					<Frame X="110" Y="30" Width="200" Height="30" />
				</RecurringDisplay>
                
                <BENF_ID>
                    <Type>Custom</Type> 
                    <DataTypeName>Select Beneficiary</DataTypeName> 
                    <Data> 
                       <mba:forEach items="${ValueObject2}" var="beneficiary" varStatus="position">
            			<Content><mba:out value="${beneficiary.beneficiaryNickName}"/></Content>
            			<Value><mba:out value="${position.index}"/></Value>
            		   </mba:forEach>             
                   </Data>
                </BENF_ID>
                
                
                
                
                 <AmountDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="85" Width="100" Height="40" />
                </AmountDisplay>
                
                <ENTRY_AMT>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="90" Width="175" Height="30" />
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
                    <Option>
						<Content>Select</Content>
						<Value>Select</Value>
						<Selected></Selected>
					</Option>
                             <mba:forEach items="${ValueObject3}" var="cocd" >
									<Option>
		                                 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
		                                 <Selected><mba:if test="${cocd.defaultValue==true}">1</mba:if></Selected>
									</Option>
							  </mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="90" Width="100" Height="35" />                    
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
                    <DefDay></DefDay>
                    <DefMonth></DefMonth>
                    <DefYear></DefYear>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                     <ValidationEnabled>False</ValidationEnabled>
                     <Frame X="90" Y="165" Width="100" Height="27" />   
                </TXN_DATE> 
                
                 <NetworkDisplay>
                    <Type>Display</Type>
                    <Content>Network</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="195" Width="100" Height="40" />
                </NetworkDisplay>
                
                
                <NetworkId>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                    <Option>
						<Content>Select</Content>
						<Value>Select</Value>
						<Selected></Selected>
					</Option>
                        <mba:forEach items="${ValueObject4}" var="cocd" varStatus="position">
							<Option>
								 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
		                         <Selected><mba:if test="${position.index==0}">1</mba:if></Selected>
							</Option>				
						</mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="160" Width="100" Height="35" />                    
                </NetworkId> 
                
                <DurationDisplay>
                    <Type>Display</Type>
                    <Content>Frequency</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    
                    <Frame X="5" Y="230" Width="100" Height="40" />
                </DurationDisplay>
                
                
                 <REC_FREQ>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                    <Option>
						<Content>Select</Content>
						<Value>Select</Value>
						<Selected></Selected>
					</Option>
                          <mba:forEach items="${ValueObject5}" var="cocd" varStatus="position">
							<Option>
								 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
		                         <Selected><mba:if test="${position.index==0}">1</mba:if></Selected>
							</Option>				
						</mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="195" Width="100" Height="35" />                    
                </REC_FREQ> 
                
                <AmountDisplay>
                    <Type>Display</Type>
                    <Content>No. of Days</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="270" Width="100" Height="30" />
                </AmountDisplay>
                
                <REC_NDAYS>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Size>5</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyleThree</Style>
                    <Placeholder>Enter if the Frequency is Every 'N' Days</Placeholder>
                    <Frame X="90" Y="270" Width="175" Height="30" />
                </REC_NDAYS> 
        
               
               
          				<HolidayDisplay>
                                <Type>Display</Type>
                                <Content>On Holiday</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="310" Width="100" Height="30" />
                            </HolidayDisplay>
                            
                            <Holiday_Criteria>
                                <Type word-wrap="True">RadioButton</Type> 
                                <Title></Title> 
                                <DisplayStyle>OBO</DisplayStyle>
                                <Options>
                                 <mba:set  var="firstIndex" value="0"></mba:set>
                                    <mba:forEach items="${ValueObject6}" var="cocd" varStatus="position">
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
                                <Style>RadioButtonStyleGrey</Style> 
                                   <Frame X="90" Y="280" Width="210" Height="120" />
                            </Holiday_Criteria> 
                            

                
                
                <InstallmentsDisplay>
                    <Type>Display</Type>
                    <Content>Installments</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="410" Width="100" Height="30" />
                </InstallmentsDisplay>
                
                
                
                <REC_INSTLMNT>
                    <Type>Number</Type>
                    <Title></Title>
                    <Value></Value>
                    <Size>5</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="410" Width="175" Height="30" />
                </REC_INSTLMNT> 
         
                <RemarkDisplay>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="450" Width="100" Height="40" />
                </RemarkDisplay>
                
                <REMARKS>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value></Value>
                    <Size>25</Size>
                    <Rqd></Rqd>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="450" Width="175" Height="30" />
                </REMARKS> 
                
                
                <ContinueRecurring>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Confirm</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="500" Width="70" Height="30" />
                </ContinueRecurring>
                
                
                
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back"></Target>
                    <Frame X="75" Y="500" Width="70" Height="30" />
                </CancelButton>
                
            
            </Column1>
            
            
        </Rec1>
    </SearchTransactionsFormGenericView>
    
        
                
               
                
            </Segment>
            
        </Segments>
        
    </AccountTransferSegment> 
                                              
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
    
	                                                            
            
</iPhone_InitiateBeneficiaryTransfer>