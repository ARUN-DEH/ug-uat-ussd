<%@ include file="CommonInclude.jsp" %>

<iPhone_AdhocTransfers_BeneficiaryBankDetails>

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
    
    <mba:Help/>
    
    <%--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >--%>
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton> 
   
<%-- 
    <Stepimage>
        <Type>Image</Type>
        <ImgSrc>Step2.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_TransferStepOneImage</Style>
    </Stepimage>
--%>
    <BeneficiaryDetailsdisplay>
        <Type>Display</Type>
        <Content>Beneficiary Bank Details</Content>
        <Style>FMB_10.2.1_TransferDisplayLarge</Style>
    </BeneficiaryDetailsdisplay>
    
    
    <SearchTransactionsFormGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="10" Y="80" Width="300" Height="260"/>
        <Rec1>
        <!-- Fix for 678723. Increased Y co ordinate and frame height for CR34. This was missed during recon -->
            <Frame X="10" Y="60" Width="300" Height="310" Style=""/>
            <Column1>
                
                
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <!-- Fix for 678723. Increased image height for CR34. This was missed during recon -->
                    <Frame X="0" Y="0" Width="300" Height="300" />
                </FirstHeaderImage>
                
                <BankDisplay>
                    <Type>Display</Type>
                    <Content>Bank</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="13" Width="100" Height="30" />
                </BankDisplay>
                
                
                <BankName>
                    <Type>Options</Type>
                    <Title></Title>
                    <Options>
	                  <%--  <mba:forEach items="${ValueObject3}" var="bankDetails" > --%>
					  <mba:forEach items="${ValueObject10}" var="bankDetailsArray" varStatus="position" > <!-- 1024 recon -->
							<Option>
								<%--<Content><mba:out value="${bankDetails.institution_names}"/></Content>
		                        <Value><mba:out value="${bankDetails.institution_names}"/>|<mba:out value="${bankDetails.routing_nos}"/>|<mba:out value="${bankDetails.bank_ref_no}"/></Value>--%>
								<Content><mba:out value="${bankDetailsArray}"/></Content> <%-- 1024 recon --%>
		                        <Value><mba:out value="${bankDetailsArray}"/></Value> <%-- 1024 recon --%>
		                   		<Selected><mba:if test="${position.index==0}">1</mba:if></Selected><%-- 1024 recon --%>
		                    </Option>
						</mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="-25" Width="180" Height="35" />                    
                </BankName> 
                
                 <%-- Added By Nisha for CR34 [Ticket ID: 656195] [Routing Number Text Box] Starts --%>  <%-- 1024 recon --%>
                <RoutingDisplay>
		     <Type>Display</Type>
		     <Content>Routing Number</Content>
		     <Style>FMB_10.2.1_NormalDisplayStyle</Style>
		     <Frame X="10" Y="45" Width="100" Height="40" />
		 </RoutingDisplay>
		                
		 <Routing_Num>
		     <Type>Text</Type>
		     <Title></Title>
		     <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
		     <Placeholder></Placeholder>
		     <Size>32</Size>
		     <Rqd>True</Rqd>
		     <Frame X="102" Y="50" Width="150" Height="27" />
                </Routing_Num>
         
<%-- Added By Nisha for CR34 [Ticket ID: 656195] [Routing Number Text Box] Ends --%>       
                <AmountDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="10" Y="80" Width="100" Height="40" />
                </AmountDisplay>
                
                <ENTRY_AMT>
                    <Type>Number</Type>
                    <Title></Title>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="102" Y="85" Width="150" Height="27" />
                </ENTRY_AMT> 
                
                
                
                <CurrecnyDisplay>
                    <Type>Display</Type>
                    <Content>Currency</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="10" Y="115" Width="100" Height="30" />
                </CurrecnyDisplay>
                
                <TXN_CRN>
                    <Type>Options</Type>
                    <Title></Title>
                    <Options>
                    	                      
                        <mba:forEach items="${ValueObject4}" var="cocd" >
							  <Option>
							  <Content><mba:out value="${cocd.description}"/></Content>
							  <Value><mba:out value="${cocd.code}"/></Value>
							  <Selected><mba:if test="${cocd.defaultValue==true}">1</mba:if></Selected>
							  </Option>
                       </mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="102" Y="80" Width="100" Height="34" /> 
                </TXN_CRN>
                
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="10" Y="150" Width="100" Height="30" />
                    
                </DateDisplay>
                
                <TXN_DATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <DefDay></DefDay>
                    <DefMonth></DefMonth>
                    <DefYear></DefYear>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="102" Y="150" Width="100" Height="28" />
                    <ValidationEnabled>False</ValidationEnabled>
                </TXN_DATE>
        
               <RemarkDisplay>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="10" Y="180" Width="100" Height="40" />
                </RemarkDisplay>
                
                <REMARKS>
                    <Type>Text</Type>
                    <Title></Title>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Size>25</Size>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="102" Y="187" Width="180" Height="27" />
                </REMARKS> 

                
                <ADD_BENEFICIARY>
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
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="-24" Y="215" Width="60" Height="60" />
                    <Style>CheckBoxStyle_SingleTransferStepTwo</Style>
                </ADD_BENEFICIARY>
             
                <AddBeneficiaryList>
                    <Type>Display</Type>
                    <Content>Add to Beneficiary list</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="30" Y="215" Width="150" Height="40" />
                </AddBeneficiaryList>
 
               <AdhocTransfersPaymentConfirmationDetailsRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="150" Y="260" Width="70" Height="27" />
                </AdhocTransfersPaymentConfirmationDetailsRq>
               
                <CancelRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back">iPhone_TransactionMenu</Target>
                    <!-- Fix for 678723. Increased Y co ordinate for CR34. This was missed during recon -->
                    <Frame X="75" Y="260" Width="70" Height="27" />
               </CancelRq>
               
            </Column1>
            
        </Rec1>
    </SearchTransactionsFormGenericView>
 
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_AdhocTransfers_BeneficiaryBankDetails>
