<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<iPhone_ViewSelfTransfer>
    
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
    
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>View Transfer Details</Content>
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
        <TargetFrame X="0" Y="75" Width="320" Height="250" />       
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
            
            <Segment>
                <Title>Single</Title>                                                                               
                <Selected>1</Selected>
                
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="10" Y="0" Width="300" Height="190"/>
                    <Rec1>
                        <Frame X="10" Y="0" Width="300" Height="190" Style=""/>
                        <Column1>
                            
                            <FirstHeaderImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText></AltText>
                                <Frame X="0" Y="0" Width="300" Height="190" />
                                <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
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
					<Frame X="5" Y="25" Width="100" Height="30" />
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
<Frame X="110" Y="25" Width="200" Height="30" />
</SingleDisplay>


<TRAN_CP_ENTITY_ID>
                    <Type>Custom</Type> 
                   <Content>Select Account</Content>
                     <DataTypeName>40|ToSingleDisplay</DataTypeName>
                    <Data> 
                        <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
            <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>
            <Value><mba:out value="${position.index}"/></Value>
            </mba:forEach>                   
                    </Data>
                </TRAN_CP_ENTITY_ID>

                 <BalanceDisplay>
					<Type>Display</Type>
					<Content>Account Balance :</Content>
					<Style>BalanceDisplayStyle</Style>
					<Frame X="5" Y="75" Width="100" Height="30" />
				</BalanceDisplay>

				<ToSingleDisplay>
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
<Frame X="110" Y="75" Width="200" Height="30" />
</ToSingleDisplay>


                                             
                            
                            <DateDisplay>
                                <Type>Display</Type>
                                <Content>Date</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="10" Y="110" Width="100" Height="30" />
                 
                            </DateDisplay>
                            
                            <TXN_DATE_FROM>
								<Type>Date</Type>
								<Title></Title>
								<Rqd></Rqd>
								<DefDay></DefDay>
								<DefMonth></DefMonth>
								<DefYear></DefYear>
								<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
								<Placeholder></Placeholder>
								<ValidationEnabled>False</ValidationEnabled>
								<Frame X="90" Y="110" Width="90" Height="30" />
							</TXN_DATE_FROM>
                            
                            <TXN_DATE_TO>
								<Type>Date</Type>
								<Title></Title>
								<Rqd></Rqd>
								<DefDay></DefDay>
								<DefMonth></DefMonth>
								<DefYear></DefYear>
								<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
								<ValidationEnabled>False</ValidationEnabled>
								<Placeholder></Placeholder>
								<Frame X="190" Y="110" Width="90" Height="30" />
							</TXN_DATE_TO>  
                            
                            <SingleGoRq>
                                <Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Go</Value>
								<Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
								<ImgSrc>go_normal.png</ImgSrc>
								<Target Action="Submit"></Target>
								<Frame X="170" Y="150" Width="45" Height="27" />
                            </SingleGoRq>
                            
                            
                            
                            <CancelRq>
                                <Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Cancel</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>cancel_normal.png</ImgSrc>
								<Target Action="Back"></Target>
								<Frame X="100" Y="150" Width="55" Height="27" />
                            </CancelRq>
                            
                            
                                                       
                        </Column1>
                        
                        
                    </Rec1>
                </SearchTransactionsFormGenericView>
                
               <!--   <DEBIT_ACCOUNT>
                    <Type>Custom</Type> 
                    <DataTypeName>Select Account</DataTypeName> 
                    <Data> 
                        <mba:forEach items="${ValueObject1}" var="accounts" varStatus = "frmindex">
			            <AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
			            <Value><mba:out value="${frmindex.index}"/></Value>
			             </mba:forEach>
                    </Data>
                    
                </DEBIT_ACCOUNT>-->
                
                
                
              <!--   <CREDIT_ACCOUNT>
                    <Type>Custom</Type> 
                    <DataTypeName>Select Account</DataTypeName> 
                    <Data> 
                        <mba:forEach items="${ValueObject1}" var="accounts" varStatus = "toindex">
			            <AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
			            <Value><mba:out value="${toindex.index}"/></Value>
			             </mba:forEach>
                    </Data>
                    
                </CREDIT_ACCOUNT>--> 
                
                
                
                            
            </Segment>
            
            <Segment>
                <Title>Recurring</Title>                                                                               
                <Selected>0</Selected>
                
                
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="10" Y="0" Width="300" Height="190"/>
                    <Rec1>
                        <Frame X="10" Y="0" Width="300" Height="190" Style=""/>
                        <Column1>
                            
                            <FirstHeaderImage>
								<Type>Image</Type>
								<ImgSrc>bg1.png</ImgSrc>
								<AltText></AltText>
								<Frame X="0" Y="0" Width="300" Height="190" />
								<Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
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
                
                <BalanceDisplay>
					<Type>Display</Type>
					<Content>Account Balance :</Content>
					<Style>BalanceDisplayStyle</Style>
					<Frame X="5" Y="25" Width="100" Height="30" />
				</BalanceDisplay>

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
<Frame X="110" Y="25" Width="200" Height="30" />
</RecurringDisplay>


<TRAN_CP_ENTITY_ID>
                    <Type>Custom</Type> 
                   <Content>Select Account</Content>
                     <DataTypeName>40|ToRecurringDisplay</DataTypeName>
                    <Data> 
                        <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
            <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>
            <Value><mba:out value="${position.index}"/></Value>
            </mba:forEach>                   
                    </Data>
                </TRAN_CP_ENTITY_ID>

                 <BalanceDisplay>
					<Type>Display</Type>
					<Content>Account Balance :</Content>
					<Style>BalanceDisplayStyle</Style>
					<Frame X="5" Y="75" Width="100" Height="30" />
				</BalanceDisplay>

				<ToRecurringDisplay>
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
<Frame X="110" Y="75" Width="200" Height="30" />
</ToRecurringDisplay>
							<DateDisplay>
                                <Type>Display</Type>
                                <Content>Date</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="10" Y="110" Width="100" Height="30" />
                 
                            </DateDisplay>
                            
                            <TXN_DATE_FROM>
								<Type>Date</Type>
								<Title></Title>
								<Rqd></Rqd>
								<DefDay></DefDay>
								<DefMonth></DefMonth>
								<DefYear></DefYear>
								<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
								<Placeholder></Placeholder>
								<ValidationEnabled>False</ValidationEnabled>
								<Frame X="90" Y="110" Width="90" Height="30" />
							</TXN_DATE_FROM>
                            
                            <TXN_DATE_TO>
								<Type>Date</Type>
								<Title></Title>
								<Rqd></Rqd>
								<DefDay></DefDay>
								<DefMonth></DefMonth>
								<DefYear></DefYear>
								<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
								<ValidationEnabled>False</ValidationEnabled>
								<Placeholder></Placeholder>
								<Frame X="190" Y="110" Width="90" Height="30" />
							</TXN_DATE_TO>  
                            
                            <RecGoRq>
                                <Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Go</Value>
								<Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
								<ImgSrc>go_normal.png</ImgSrc>
								<Target Action="Submit"></Target>
								<Frame X="170" Y="150" Width="45" Height="27" />
                            </RecGoRq>
                            
                            
                            
                            <CancelRq>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Cancel</Value>                      
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>cancel_normal.png</ImgSrc>
                                <Target Action="Back">iPhone_TransactionMenu</Target>
                                <Frame X="100" Y="150" Width="55" Height="27" />
                            </CancelRq>               
                                         
                            
                                                        
                         </Column1>
                        
                        
                    </Rec1>
                </SearchTransactionsFormGenericView>
                
                <!--  <DEBIT_ACCOUNT>
                    <Type>Custom</Type> 
                    <DataTypeName>Select Account</DataTypeName> 
                    <Data> 
                        <mba:forEach items="${ValueObject1}" var="accounts" varStatus = "frmindex">
			            <AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
			            <Value><mba:out value="${frmindex.index}"/></Value>
			             </mba:forEach>
                    </Data>
                    
                </DEBIT_ACCOUNT>
                
                <CREDIT_ACCOUNT>
                    <Type>Custom</Type> 
                    <DataTypeName>Select Account</DataTypeName> 
                    <Data> 
                        <mba:forEach items="${ValueObject1}" var="accounts" varStatus = "toindex">
			            <AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
			            <Value><mba:out value="${toindex.index}"/></Value>
			             </mba:forEach>
                    </Data>
                    
                </CREDIT_ACCOUNT>-->
                 
                
                            
                
                
            </Segment>
            
        </Segments>
        
    </AccountTransferSegment> 
         <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>
    
</iPhone_ViewSelfTransfer>