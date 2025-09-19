<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ page buffer="128kb" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<iPhone_IMPSTransferInitiate>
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
        <Content>IMPS Transfer</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    <mba:favorite/>
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton> 
    
     <mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>
     
    <AccountTransferSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="35" />    
        <TargetFrame X="0" Y="75" Width="320" Height="420" />       
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
            
            <Segment>
                <Title>IFSC and Account</Title>                                                                               
                <Selected>1</Selected>
                
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="350"/>
                    <Rec1>
                        <Frame X="9" Y="10" Width="300" Height="350" Style=""/>
                        <Column1>
                            
		                        <FirstHeaderImage>
		                            <Type>Image</Type>
		                            <ImgSrc>bg1.png</ImgSrc>
		                            <AltText></AltText>
		                            <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
		                            <Frame X="0" Y="0" Width="300" Height="350" />
		                        </FirstHeaderImage>
                            
				 				<IFSC_ACCOUNT>
				                    <Type>Custom</Type> 
				                    <Content>Select Account</Content>
				                    <DataTypeName>20|IFSCDisplay</DataTypeName>
				                    <Data>
				                 	 <mba:forEach items="${cm.cache['RegisteredAccountsForIMPS']}" var="accounts" varStatus="position">
				           		 		<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>
				           				 <%-- <Value>${accounts.accountNumber}</Value> --%>
				           				  <Value><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>|
				           				  ${cm.cache['BANK_ID']}|<mba:out value="${accounts.branchId}"/>|<mba:out value="${accounts.currencyCode}"/></Value>
				            		</mba:forEach>
				                    </Data>
				                </IFSC_ACCOUNT>
				                
				                 <BalanceDisplay>
									<Type>Display</Type>
									<Content>Account Balance :</Content>
									<Style>BalanceDisplayStyle</Style>
									<Frame X="5" Y="30" Width="100" Height="30" />
								 </BalanceDisplay>
				
								<IFSCDisplay>
									<Type>Display</Type>
									<mba:forEach items="${cm.cache['RegisteredAccountsForIMPS']}" var="AccDetails" varStatus="RowCount">
										<mba:if test="${ACCIDX eq RowCount.index}">
											<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
										</mba:if>
										<mba:if test="${ACCIDX eq null}">
											<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
										</mba:if>
									</mba:forEach>
									<Style>BalanceDisplayStyle</Style>
									<Frame X="125" Y="30" Width="200" Height="30" />
								</IFSCDisplay>
                            
                            <BeneficiaryIFSCDisplay>
                                <Type>Display</Type>
                                <Content>Beneficiary IFSC</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="58" Width="100" Height="40" />
                            </BeneficiaryIFSCDisplay>
                            
                            <IFSCCode>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="125" Y="58" Width="150" Height="30" />
                            </IFSCCode> 
                            
                            
                            <BeneficiaryAccountDisplay>
                                <Type>Display</Type>
                                <Content>Beneficiary Account</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="90" Width="150" Height="40" />
                            </BeneficiaryAccountDisplay>
                            
                            <BNF_ACCT_NUMBER>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="125" Y="95" Width="150" Height="30" />
                            </BNF_ACCT_NUMBER> 
                            
                            <AmountDisplay>
                                <Type>Display</Type>
                                <Content>Amount</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="120" Width="100" Height="40" />
                            </AmountDisplay>
                            
                            <ENTRY_AMT>
                                <Type>Number</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder>0.00</Placeholder>
                                <Frame X="125" Y="128" Width="120" Height="30" />
                            </ENTRY_AMT> 
                            
                            <DateDisplay>
                                <Type>Display</Type>
                                <Content>Date</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="160" Width="100" Height="30" />
                            </DateDisplay>
                            
                             <FromDateDropDisplay>
                                <Type>Display</Type>
                                <Content>${fn:getCurDate(cm) }</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                  <Frame X="125" Y="160" Width="100" Height="27" />
                            </FromDateDropDisplay>
                            
                            <RemarkDisplay>
                                <Type>Display</Type>
                                <Content>Remarks</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="180" Width="100" Height="40" />
                            </RemarkDisplay>
                            
                            <Remarks>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Size>25</Size>
                                <Frame X="125" Y="180" Width="150" Height="30" />
                            </Remarks> 
                            
                             <ADD_IMPSBENEFICIARY>
                    <Type>CheckBox</Type>
                    <Title></Title>
                    <DisplayStyle>continous</DisplayStyle>
                    <Options>
                        <Option>
                            <Content></Content>
                            <Value>Y</Value>
                            <Checked>1</Checked>
                        </Option>
                        
                    </Options>
                    <Frame X="-24" Y="225" Width="60" Height="60" />
                    <Style>CheckBoxStyle_SingleTransferStepTwo</Style>
                </ADD_IMPSBENEFICIARY>
             
                <AddBeneficiaryList>
                    <Type>Display</Type>
                    <Content>Add to Beneficiary list</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="35" Y="225" Width="150" Height="40" />
                </AddBeneficiaryList>
                
                
                  <NICK_NAMEDisplay>
                                <Type>Display</Type>
                                <Content>Nick Name</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="10" Y="255" Width="100" Height="40" />
                            </NICK_NAMEDisplay>
                  <NICK_NAME>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="125" Y="265" Width="150" Height="30" />
                            </NICK_NAME>
                            <continue>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Continue</Value>                      
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                <Frame X="150" Y="310" Width="70" Height="30" />
                            </continue>
                            
                            
                            
                            <CancelButton>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Cancel</Value>                      
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>cancel_normal.png</ImgSrc>
                                <Target Action="Back"></Target>
                                
                                <Frame X="75" Y="310" Width="70" Height="30" />
                            </CancelButton>
                        </Column1>
                        
                        
                    </Rec1>
                </SearchTransactionsFormGenericView>
                
<%--                 <IFSC_ACCOUNT>
                    <Type>Custom</Type> 
                    <mba:forEach items="${cm.cache['accountids']}" var="account">
                    <DataTypeName>Select Account</DataTypeName> 
                    <Data> 
                      <AccountNo><mba:out value="${account.accountNickName}" entity="ACCOUNTID"/></AccountNo>
                        <Value>${account.accountNumber}</Value>
                    </Data>  
                     </mba:forEach>
                </IFSC_ACCOUNT>  --%>
           
            </Segment>
            
            <Segment>
                <Title>MMID and Mobile</Title>                                                                               
                <Selected>0</Selected>
                
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="350"/>
                    <Rec1>
                        <Frame X="9" Y="10" Width="300" Height="350" Style=""/>
                        <Column1>
                            
                            
                            <FirstHeaderImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText></AltText>
                                <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                                <Frame X="0" Y="0" Width="300" Height="350" />
                            </FirstHeaderImage>
                            
                            	<MMID_MOBILE>
				                    <Type>Custom</Type> 
				                    <Content>Select Account</Content>
				                    <DataTypeName>20|MMIDDisplay</DataTypeName>
				                    <Data>
				                 	 <mba:forEach items="${cm.cache['RegisteredAccountsForIMPS']}" var="accounts" varStatus="position">
				           		 		<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>
				           				  <Value><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>|
				           				  ${cm.cache['BANK_ID']}|<mba:out value="${accounts.branchId}"/>|<mba:out value="${accounts.currencyCode}"/></Value>
				            		</mba:forEach>
				                    </Data>
				                </MMID_MOBILE>
				                
				                 <BalanceDisplay>
									<Type>Display</Type>
									<Content>Account Balance :</Content>
									<Style>BalanceDisplayStyle</Style>
									<Frame X="5" Y="30" Width="100" Height="30" />
								 </BalanceDisplay>
				
								<MMIDDisplay>
									<Type>Display</Type>
									<mba:forEach items="${cm.cache['RegisteredAccountsForIMPS']}" var="AccDetails" varStatus="RowCount">
										<mba:if test="${ACCIDX eq RowCount.index}">
											<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
										</mba:if>
										<mba:if test="${ACCIDX eq null}">
											<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
										</mba:if>
									</mba:forEach>
									<Style>BalanceDisplayStyle</Style>
									<Frame X="125" Y="30" Width="200" Height="30" />
								</MMIDDisplay>
                            
                            <BeneficiaryMMIDDisplay>
                                <Type>Display</Type>
                                <Content>Beneficiary MMID</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="58" Width="100" Height="40" />
                            </BeneficiaryMMIDDisplay>
                            
                            <MMID>
                                <Type>Number</Type>
                                <Title></Title>
                                <Size>7</Size>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="125" Y="58" Width="150" Height="30" />
                            </MMID> 
                            
                            
                            <BeneficiaryMobileDisplay>
                                <Type>Display</Type>
                                <Content>Beneficiary Mobile</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="90" Width="150" Height="40" />
                            </BeneficiaryMobileDisplay>
                            
                            <MobileNumber>
                                <Type>Number</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Size>10</Size>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="125" Y="95" Width="150" Height="30" />
                            </MobileNumber> 
                            
                            <AmountDisplay>
                                <Type>Display</Type>
                                <Content>Amount</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="120" Width="100" Height="40" />
                            </AmountDisplay>
                            
                            <ENTRY_AMT>
                                <Type>Number</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder>0.00</Placeholder>
                                <Frame X="125" Y="128" Width="120" Height="30" />
                            </ENTRY_AMT> 
                            
                            
                            
                            <DateDisplay>
                                <Type>Display</Type>
                                <Content>Date</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="160" Width="100" Height="30" />
                                
                            </DateDisplay>
                            
                            <FromDateDropDisplay>
                                <Type>Display</Type>
                                <Content>${fn:getCurDate(cm) }</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                  <Frame X="125" Y="160" Width="100" Height="27" />
                            </FromDateDropDisplay>
                            
                            <RemarkDisplay>
                                <Type>Display</Type>
                                <Content>Remarks</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="185" Width="100" Height="40" />
                            </RemarkDisplay>
                            
                            <Remarks>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Size>25</Size>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="125" Y="190" Width="150" Height="30" />
                            </Remarks>                             
                                 <ADD_IMPSBENEFICIARY>
                    <Type>CheckBox</Type>
                    <Title></Title>
                    <DisplayStyle>continous</DisplayStyle>
                    <Options>
                        <Option>
                            <Content></Content>
                            <Value>Y</Value>
                            <Checked>1</Checked>
                        </Option>
                        
                    </Options>
                    <Frame X="-24" Y="225" Width="60" Height="60" />
                    <Style>CheckBoxStyle_SingleTransferStepTwo</Style>
                </ADD_IMPSBENEFICIARY>
             
                <AddBeneficiaryList>
                    <Type>Display</Type>
                    <Content>Add to Beneficiary list</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="35" Y="225" Width="150" Height="40" />
                </AddBeneficiaryList>
                
                
                  <NICK_NAMEDisplay>
                                <Type>Display</Type>
                                <Content>Nick Name</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="10" Y="255" Width="100" Height="40" />
                            </NICK_NAMEDisplay>
                  <NICK_NAME>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="125" Y="265" Width="150" Height="30" />
                            </NICK_NAME>
                            <ContiueRqMMIDFT>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Continue</Value>                      
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                
                                <Frame X="150" Y="310" Width="70" Height="30" />
                            </ContiueRqMMIDFT>
                            
                            
                            
                            <CancelRqMMIDFT>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Cancel</Value>                      
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>cancel_normal.png</ImgSrc>
                                <Target Action="Back"></Target>
                                <Frame X="75" Y="310" Width="70" Height="30" />
                            </CancelRqMMIDFT>
                            
                            
                            
                        </Column1>
                        
                        
                    </Rec1>
                </SearchTransactionsFormGenericView>
                
            	 
		             	<%--  <MMID_MOBILE>
		                     <Type>Custom</Type> 
		                      <mba:forEach items="${cm.cache['accountids']}" var="account">
		                     <DataTypeName>Select Account</DataTypeName> 
		                     <Data> 
		                      
		                        <AccountNo><mba:out value="${account.accountNickName}" entity="ACCOUNTID"/></AccountNo>
		 		        <Value>${account.accountNumber}</Value>
		                      
		                       </Data> 
		                       </mba:forEach>
		                 </MMID_MOBILE> --%>
    
    
            </Segment>
            
            
            <Segment>
                <Title>Beneficiary</Title>                                                                               
                <Selected>0</Selected>
                
                <mba:choose>
			<mba:when test="${empty(ValueObject3)}">
			
                 <SearchTransactionsFormGenericView border="1">
					<Type>Table</Type>
					<Style></Style>
					<Mode View="GenericView" X="9" Y="50" Width="300" Height="320" />
					<Rec1>
						<Frame X="9" Y="50" Width="300" Height="320" Style="" />
						<Column1>


							
							<Account_Number>
                    			<Type>Display</Type>
                   				 <Content>No IMPS Beneficiaries registered</Content>
                    			<Style>10.2.1_EditBeneficiaryFontEighteen</Style>
                   			 <Frame X="30" Y="5" Width="300" Height="27"/>
                		</Account_Number>

							


						</Column1>


					</Rec1>
				</SearchTransactionsFormGenericView>
                </mba:when>

		<mba:otherwise>
                
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="275"/>
                    <Rec1>
                        <Frame X="9" Y="10" Width="300" Height="275" Style=""/>
                        <Column1>
                            <FirstHeaderImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText></AltText>
                                <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                                <Frame X="0" Y="0" Width="300" Height="250" />
                            </FirstHeaderImage>
                            
                  				<MMID_MOBILE>
				                    <Type>Custom</Type> 
				                    <Content>Select Account</Content>
				                    <DataTypeName>20|BenfDisplay</DataTypeName>
				                    <Data>
				                 	 <mba:forEach items="${cm.cache['RegisteredAccountsForIMPS']}" var="accounts" varStatus="position">
				           		 		<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>
				           				 <Value><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>|
				           				  ${cm.cache['BANK_ID']}|<mba:out value="${accounts.branchId}"/>|<mba:out value="${accounts.currencyCode}"/></Value>
				            		</mba:forEach>
				                    </Data>
				                </MMID_MOBILE>
				                
				                 <BalanceDisplay>
									<Type>Display</Type>
									<Content>Account Balance :</Content>
									<Style>BalanceDisplayStyle</Style>
									<Frame X="5" Y="30" Width="100" Height="30" />
								 </BalanceDisplay>
				
								<BenfDisplay>
									<Type>Display</Type>
									<mba:forEach items="${cm.cache['RegisteredAccountsForIMPS']}" var="AccDetails" varStatus="RowCount">
										<mba:if test="${ACCIDX eq RowCount.index}">
											<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
										</mba:if>
										<mba:if test="${ACCIDX eq null}">
											<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
										</mba:if>
									</mba:forEach>
									<Style>BalanceDisplayStyle</Style>
									<Frame X="125" Y="30" Width="200" Height="30" />
								</BenfDisplay>
								
                 <NickNameDisplay>
                    <Type>Display</Type>
                    <Content>Beneficiary</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    
                    <Frame X="5" Y="55" Width="100" Height="40" />
                </NickNameDisplay>
                
                
                 	<BENF_NICKNAME>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                          <mba:forEach items="${ValueObject3}" var="impsBenfNickName" varStatus="position">
							<Option>
								 <Content><mba:out value="${impsBenfNickName.benNickName}"/></Content>
		                                 <Value><mba:out value="${position.index}"/></Value>
							</Option>				
						</mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="58" Width="190" Height="35" />                    
                	</BENF_NICKNAME> 
                            
                            <AmountDisplay>
                                <Type>Display</Type>
                                <Content>Amount</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="100" Width="100" Height="40" />
                            </AmountDisplay>
                            
                            <ENTRY_AMT>
                                <Type>Number</Type>
                                <Title></Title>
                                <Rqd>True</Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder>0.00</Placeholder>
                                <Frame X="90" Y="105" Width="190" Height="27" />
                            </ENTRY_AMT> 
                            
                            <RemarkDisplay>
                                <Type>Display</Type>
                                <Content>Remarks</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="130" Width="100" Height="40" />
                            </RemarkDisplay>
                            
                            <Remarks>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Size>25</Size>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="90" Y="140" Width="190" Height="27" />
                            </Remarks>                             
                            
                            <BtnIMPSBenfFT>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Continue</Value>                      
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                
                                <Frame X="150" Y="205" Width="70" Height="30" />
                            </BtnIMPSBenfFT>
                            
                            
                            
                            <ContiueBenfFT>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Cancel</Value>                      
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>cancel_normal.png</ImgSrc>
                                <Target Action="Back"></Target>
                                <Frame X="75" Y="205" Width="70" Height="30" />
                            </ContiueBenfFT>
                            
                            
                            
                        </Column1>
                        
                        
                    </Rec1>
                </SearchTransactionsFormGenericView>
                
            	 
		             	 <%-- <MMID_MOBILE>
		                     <Type>Custom</Type> 
		                      <mba:forEach items="${cm.cache['accountids']}" var="account" varStatus="position">
		                     <DataTypeName>Select Account</DataTypeName> 
		                     <Data> 
		                      
		                        <AccountNo><mba:out value="${account.accountNickName}" entity="ACCOUNTID"/></AccountNo>
		 		        	    <Value>${account.accountNumber}</Value>
		                      
		                       </Data> 
		                       </mba:forEach>
		                 </MMID_MOBILE> --%>
     </mba:otherwise>
        </mba:choose>       
    
            </Segment>
            
        </Segments>
        
    </AccountTransferSegment> 
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
    
    
</iPhone_IMPSTransferInitiate>