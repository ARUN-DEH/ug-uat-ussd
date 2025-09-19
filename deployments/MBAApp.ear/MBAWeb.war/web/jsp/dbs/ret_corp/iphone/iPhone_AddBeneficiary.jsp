<%@ include file="CommonInclude.jsp" %>
<iPhone_AddBeneficiary>
    
    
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
        <Target Action="Cancel">iPhone_RegisteredBeneficiaryList</Target>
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
        <Content>Add Beneficiary</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    <mba:favorite/>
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
        <TargetFrame X="0" Y="75" Width="320" Height="260" />       
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
            
            <Segment>
                <Title>Home Bank</Title>                                                                               
                <Selected>1</Selected>
                
                <BeneficiaryDetailsdisplay>
                    <Type>Display</Type>
                    <Content>Beneficiary Details</Content>
                    <Style>FMB_10.2.1_TransferDisplayLarge</Style>
                </BeneficiaryDetailsdisplay>
                
                <SuccessPageForm_GenericView border="0">
                    <Type>Table</Type>
                    <Style></Style>
                    <mba:if test="${USERTYPE eq '2'}">
                    	<Mode View="GenericView" X="5" Y="5" Width="300" height="230"/>
                    </mba:if>
                    <mba:if test="${USERTYPE eq '1'}">
                    	<Mode View="GenericView" X="5" Y="5" Width="300" height="190"/>
                    </mba:if>
                    
                    <Canvas>
	                    <mba:if test="${USERTYPE eq '2'}">
	                    	 <Frame X="10" Y="5" Width="300" Height="230" Style=""/>
	                    </mba:if>
	                    <mba:if test="${USERTYPE eq '1'}">
	                    	 <Frame X="10" Y="5" Width="300" Height="190" Style=""/>
	                    </mba:if>
                       
                        <Column1>
                            
                            <GenericViewBackgroundImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText>Secure Lock</AltText>
                                <mba:if test="${USERTYPE eq '2'}">
				                    <Frame X="0" Y="0" Width="300" Height="220" />
				                </mba:if>
				                <mba:if test="${USERTYPE eq '1'}">
				                   	<Frame X="0" Y="0" Width="300" Height="180" />
				                </mba:if>
                                
                                
                                <Style>LockImageStyle</Style>
                            </GenericViewBackgroundImage>
                            
                            <SuccessPage_ReferenceDisplay>
                                <Type>Display</Type>
                                <Content>Beneficiary Name</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="-10" Width="120" Height="60"/>
                            </SuccessPage_ReferenceDisplay>
                            
                            <BNF_NAME>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="07" Width="140" Height="27"/>
                            </BNF_NAME> 
                            
                            
                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="40" Width="320" Height="2" />
                            </seperator>   
                            
                            <SuccessPage_AccountDisplay>
                                <Type>Display</Type>
                                <Content>Nick Name</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="32" Width="200" Height="60"/>
                            </SuccessPage_AccountDisplay>
                            
                            
                            <BNF_NICK_NAME>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="50" Width="140" Height="27"/>
                            </BNF_NICK_NAME> 
                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="80" Width="320" Height="2" />
                            </seperator> 
                            
                            
                            
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>Account No</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="67" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            <BNF_ACCT_NUMBER>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="87" Width="140" Height="27"/>
                            </BNF_ACCT_NUMBER> 
                            
                            <mba:set var="ycord" value="${67}"></mba:set>
    						<mba:set var="seperatorcord" value="${80}"></mba:set>
                            
                         <mba:if test="${USERTYPE eq '2'}">
			                 <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="${seperatorcord+40}" Width="320" Height="2" />
                            </seperator>  
			    			
			    			<AccessTypeDisplay>
								<Type>Display</Type>
								<Content>Access Type</Content>
								<Style>10.2.1_TransactionList_HeaderLabel</Style>
								<Frame X="15" Y="${ycord+35}" Width="200" Height="60" />
							</AccessTypeDisplay>
							
							
			
							<BNF_ACCESS_TYPE>
								<Type>Options</Type>
								<Title></Title>
								<Rqd></Rqd>
								<Options>
									<mba:forEach items="${ACCESSTYPE}" var="cocd" >
										<Option>
											<Content><mba:out value="${cocd.description}"/></Content>
											<Value><mba:out value="${cocd.code}"/></Value>
										</Option>
									</mba:forEach>
								</Options>
								<Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
								<Placeholder>Select</Placeholder>
								<Frame X="120" Y="${ycord}" Width="140" Height="35" />
							</BNF_ACCESS_TYPE>
							
							<mba:set var="ycord" value="${ycord+35}"></mba:set>
    					</mba:if>
                            
                            <ContinueHmeRq>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Continue</Value>
                                <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                <Frame X="155" Y="${ycord+63}" Width="80" Height="30" />
                            </ContinueHmeRq>
                            
                            <CancelRq>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Cancel</Value>
                                <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                                <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Back">iPhone_TransactionMenu</Target>
                                <Frame X="65" Y="${ycord+63}" Width="80" Height="30" />
                            </CancelRq>
                            
                        </Column1>
                    </Canvas>
                </SuccessPageForm_GenericView>
                
                
                             
            </Segment>
            
            <Segment>
                <Title>Other Banks</Title>                                                                               
                <Selected>0</Selected>
                
                              
                <BeneficiaryDetailsdisplay>
                    <Type>Display</Type>
                    <Content>Beneficiary Details</Content>
                    <Style>FMB_10.2.1_TransferDisplayLarge</Style>
                </BeneficiaryDetailsdisplay>
                
                
                
                <SuccessPageForm_GenericView border="0">
                    <Type>Table</Type>
                    <Style></Style>
                    
                    <mba:if test="${USERTYPE eq '2'}">
                    	<Mode View="GenericView" X="5" Y="40" Width="300" height="440"/>
                    </mba:if>
                    <mba:if test="${USERTYPE eq '1'}">
                    	<Mode View="GenericView" X="5" Y="40" Width="300" height="400"/>
                    </mba:if>
                    
                    <Canvas>
	                    <mba:if test="${USERTYPE eq '2'}">
	                    	 <Frame X="10" Y="5" Width="300" Height="440" Style=""/>
	                    </mba:if>
	                    <mba:if test="${USERTYPE eq '1'}">
	                    	 <Frame X="10" Y="40" Width="300" Height="400" Style=""/>
	                    </mba:if>
                        
                       
                        <Column1>
                            
                            <GenericViewBackgroundImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText>Secure Lock</AltText>
                                <mba:if test="${USERTYPE eq '2'}">
	                    	 		<Frame X="0" Y="0" Width="300" Height="330" />
	                    		</mba:if>
	                    		<mba:if test="${USERTYPE eq '1'}">
	                    	 		<Frame X="0" Y="0" Width="300" Height="290" />
	                    		</mba:if>
                                
                                <Style>LockImageStyle</Style>
                            </GenericViewBackgroundImage>
                            
                            <SuccessPage_ReferenceDisplay>
                                <Type>Display</Type>
                                <Content>Beneficiary Name</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="-10" Width="120" Height="60"/>
                            </SuccessPage_ReferenceDisplay>
                            
                            <BNF_NAME>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="07" Width="140" Height="27"/>
                            </BNF_NAME>
                            
                            
                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="40" Width="320" Height="2" />
                            </seperator>
                            
                            <SuccessPage_AccountDisplay>
                                <Type>Display</Type>
                                <Content>Nick Name</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="32" Width="200" Height="60"/>
                            </SuccessPage_AccountDisplay>
                            
                            
                            <BNF_NICK_NAME>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="50" Width="140" Height="27"/>
                            </BNF_NICK_NAME>
                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="80" Width="320" Height="2" />
                            </seperator>
                            
                            
                            
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>Account No</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="67" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            <BNF_ACCT_NUMBER>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="87" Width="140" Height="27"/>
                            </BNF_ACCT_NUMBER>

                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="120" Width="320" Height="2" />
                            </seperator> 
                            
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>Account Type</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="110" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            <BNF_ACCOUNT_TYPE>
                                <Type>Options</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Options>
                                    <mba:forEach items="${ValueObject5}" var="cocd">
										<Option>
											<Content><mba:out value="${cocd.description}" /></Content>
											<Value><mba:out value="${cocd.code}" /></Value>
										</Option>
									</mba:forEach>
                                </Options>
                                <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="90" Width="140" Height="33" />
                            </BNF_ACCOUNT_TYPE>

                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="160" Width="320" Height="2" />
                            </seperator> 
                            
                            
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>Currency</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="147" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            <BNF_ACCT_CRN>
                                <Type>Options</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Options>
                                   <mba:forEach items="${ValueObject6}" var="cocd">
										<Option>
											<Content><mba:out value="${cocd.description}" /></Content>
											<Value><mba:out value="${cocd.code}" /></Value>
										</Option>
									</mba:forEach>
                                </Options>
                                <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="130" Width="80" Height="33" />                    
                            </BNF_ACCT_CRN> 
                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="200" Width="320" Height="2" />
                            </seperator> 


                            
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>Network</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="187" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            <BNF_NETWORK_TYPE>
                                <Type>Options</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                 <Options>
                                
                                <mba:forEach items="${ValueObject7}" var="cocd">
                                <mba:choose>
								<mba:when test="${cocd.code ne 'WIB'}">
                               
                                    
										<Option>
											<Content><mba:out value="${cocd.description}" /></Content>
											<Value><mba:out value="${cocd.code}" /></Value>
										</Option>
									
                                
                                </mba:when>
                                </mba:choose>
                                </mba:forEach>
                                </Options>
                                <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="170" Width="140" Height="33" />                    
                            </BNF_NETWORK_TYPE>
                            
                            <mba:set var="ycord" value="${187}"></mba:set>
    						<mba:set var="seperatorcord" value="${200}"></mba:set> 
                            
                            <mba:if test="${USERTYPE eq '2'}">
			                 <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="${seperatorcord+40}" Width="320" Height="2" />
                            </seperator>  
			    			
			    			<AccessTypeDisplay>
								<Type>Display</Type>
								<Content>Access Type</Content>
								<Style>10.2.1_TransactionList_HeaderLabel</Style>
								<Frame X="15" Y="${ycord+40}" Width="200" Height="60" />
							</AccessTypeDisplay>
							
							
			
							<BNF_ACCESS_TYPE>
								<Type>Options</Type>
								<Title></Title>
								<Rqd></Rqd>
								<Options>
									<mba:forEach items="${ACCESSTYPE}" var="cocd" >
										<Option>
											<Content><mba:out value="${cocd.description}"/></Content>
											<Value><mba:out value="${cocd.code}"/></Value>
										</Option>
									</mba:forEach>
								</Options>
								<Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
								<Placeholder>Select</Placeholder>
								<Frame X="120" Y="${ycord}" Width="140" Height="35" />
							</BNF_ACCESS_TYPE>
							
							<mba:set var="ycord" value="${ycord+40}"></mba:set>
    					</mba:if>
                            
                            
                           
                            <ContinueOthRq>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Continue</Value>
                                <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Submit"></Target>                             
                                <Frame X="155" Y="${ycord+58}" Width="80" Height="30" />
                            </ContinueOthRq>
                            
                            <CancelRq>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Cancel</Value>
                                <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                                <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Back">iPhone_TransactionMenu</Target>
                                <Frame X="65" Y="${ycord+58}" Width="80" Height="30" />
                            </CancelRq>
                           
                        </Column1>
                    </Canvas>
                </SuccessPageForm_GenericView>
                              
            </Segment>
            
            <Segment>
                <Title>IMPS</Title>                                                                               
                <Selected>0</Selected>
                
                              
                <BeneficiaryDetailsdisplay>
                    <Type>Display</Type>
                    <Content>Beneficiary Details</Content>
                    <Style>FMB_10.2.1_TransferDisplayLarge</Style>
                </BeneficiaryDetailsdisplay>
                
                
                
                <SuccessPageForm_GenericView border="0">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="5" Y="40" Width="300" height="500"/>
                    <Canvas>
                        <Frame X="10" Y="40" Width="300" Height="500" 
                        Style=""/>
                        <Column1>
                            
                            <GenericViewBackgroundImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText>Secure Lock</AltText>
                                <Frame X="0" Y="0" Width="300" Height="350" />
                                <Style>LockImageStyle</Style>
                            </GenericViewBackgroundImage>
                            
                            
                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="40" Width="320" Height="2" />
                            </seperator>
                            
                            <SuccessPage_AccountDisplay>
                                <Type>Display</Type>
                                <Content>Nick Name</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="-10" Width="200" Height="60"/>
                            </SuccessPage_AccountDisplay>
                            
                            
                            <NICK_NAME>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd>True</Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="10" Width="140" Height="27"/>
                            </NICK_NAME>
                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="80" Width="320" Height="2" />
                            </seperator>
                            
                               <SuccessPage_ReasonDisplay>
                     
								<Type>Display</Type>
									<Content>Add using MMID &amp; Mobile No.</Content>
									<Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="30" Width="200" Height="60"/>
							
                             </SuccessPage_ReasonDisplay>
                            
                        
                            
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>MMID</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="75" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            <MMID>
                                <Type>Number</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Size>7</Size>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="90" Width="140" Height="27"/>
                            </MMID>

                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="160" Width="320" Height="2" />
                            </seperator> 
                            
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>Mobile No.</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="115" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            <MOBILE_NO>
                                <Type>Number</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Size>10</Size>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="128" Width="140" Height="27"/>
                            </MOBILE_NO>

                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="200" Width="320" Height="2" />
                            </seperator> 
                            
                             <SuccessPage_ReasonDisplay>
                     
								<Type>Display</Type>
									<Content>Add using Account No. &amp; IFSC</Content>
									<Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="150" Width="200" Height="60"/>
							
                             </SuccessPage_ReasonDisplay>
                             
                             
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>Account No.</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="195" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            <CREDIT_ACCOUNT>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Size>15</Size>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="210" Width="140" Height="27" />                    
                            </CREDIT_ACCOUNT> 
                            
                            <seperator>
                                <Type>Image</Type>
                                <ImgSrc>seperator.png</ImgSrc>
                                <AltText></AltText>
                                <Style></Style>
                                <Frame X="0" Y="280" Width="320" Height="2" />
                            </seperator> 


                            
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>IFSC</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="230" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            <IFSC_CODE>
                                 <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Size>15</Size>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <Frame X="130" Y="245" Width="140" Height="27" />                     
                            </IFSC_CODE> 
                            
                           
                           <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back"></Target>
                    <Frame X="75" Y="300" Width="75" Height="30" />
                </CancelButton>
                           
                           
                            <BtnAddIMPSBenf>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Continue</Value>
                                <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Submit"></Target>                             
                                <Frame X="155" Y="300" Width="75" Height="30" />
                            </BtnAddIMPSBenf>
                            
                           
                           
                        </Column1>
                    </Canvas>
                </SuccessPageForm_GenericView>
                              
            </Segment>
        </Segments>
        
    </AccountTransferSegment> 
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
    <mba:mbparam/>    
    
</iPhone_AddBeneficiary>