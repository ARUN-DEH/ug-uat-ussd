<%@ include file="CommonInclude.jsp" %>
<iPhone_EditBeneficiary>
    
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
        <Content>Edit Beneficiary</Content>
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
    
    
    
    <mba:set var="benfDetail" value="${ValueObject3}"/>	
                    
     <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <mba:if test="${USERTYPE eq '2'}">
        	 <Mode View="GenericView" X="5" Y="40" Width="300" height="740"/>
        </mba:if>
        <mba:if test="${USERTYPE eq '1'}">
        	 <Mode View="GenericView" X="5" Y="40" Width="300" height="700"/>
        </mba:if>
        
        <Canvas>
        	<mba:if test="${USERTYPE eq '2'}">
            <Frame X="10" Y="40" Width="300" Height="740" Style=""/>
            </mba:if>
            <mba:if test="${USERTYPE eq '1'}">
            	 <Frame X="10" Y="40" Width="300" Height="700" Style=""/>
            </mba:if>
            
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <mba:if test="${USERTYPE eq '2'}">
		                <Frame X="0" Y="0" Width="300" Height="490" />
	                </mba:if>
	                <mba:if test="${USERTYPE eq '1'}">
	                   	<Frame X="0" Y="0" Width="300" Height="450" />
	                </mba:if>
                    
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>

              <SuccessPage_ReferenceDisplay>
                  <Type>Display</Type>
                  <Content>Beneficiary Name</Content>
                  <Style>10.2.1_TransactionList_HeaderLabel</Style>
                  <Frame X="15" Y="5" Width="200" Height="20"/>
              </SuccessPage_ReferenceDisplay>
                
                <SuccessPage_ReferenceValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${benfDetail.benfName}" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="5" Width="200" Height="20"/>
                </SuccessPage_ReferenceValueDisplay>  
                
                 
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="30" Width="320" Height="2" />
    			</seperator>   

                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Nick Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="40" Width="200" Height="20"/>
                </SuccessPage_AccountDisplay>
                
                
                 <BNF_NICK_NAME>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Value><mba:out value="${benfDetail.benfNickName}" /></Value>
                    <Frame X="150" Y="35" Width="140" Height="30"/>
                </BNF_NICK_NAME> 
                
                 <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="70" Width="320" Height="2" />
    			</seperator> 
                
                
                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>Bank name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="20"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ChequeValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${benfDetail.bnfBankName}" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="75" Width="200" Height="20"/>
                </SuccessPage_ChequeValueDisplay>
                
                 <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="100" Width="320" Height="2" />
    			</seperator> 

<!-- Added By Nisha for CR34 [Ticket ID: 656195] [Routing Number Text Box] Starts --> <!-- 1024 recon -->
    			<SuccessPage_ReasonDisplay>
    			    <Type>Display</Type>
			                    <Content>Routing No</Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="15" Y="105" Width="200" Height="20"/>
			                </SuccessPage_ReasonDisplay>
			                
			                <SuccessPage_ReasonValueDisplay>
			                    <Type>Display</Type>
			                    <Content><mba:out name="BANK_IDEN" object="cache"/></Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="150" Y="105" Width="200" Height="20"/>
                </SuccessPage_ReasonValueDisplay>
                
                <!-- Added By Nisha for CR34 [Ticket ID: 656195] [Routing Number Text Box] Ends -->
                
                
                <!-- Fix for ticket 678721. Statements to set ycord and seperatorcord were missing in previous chcekin -->
                 <mba:set var="ycord" value="${105}"></mba:set>
    		<mba:set var="seperatorcord" value="${100}"></mba:set>
                
                <mba:if test="${USERTYPE eq '2'}">
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="130" Width="320" Height="2" />
    			</seperator> 
    			
    			<AccessTypeDisplay>
					<Type>Display</Type>
					<Content>Access Type</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="15" Y="${ycord+30}" Width="200" Height="20" />
				</AccessTypeDisplay>

				<BNF_ACCESS_TYPE>
					<Type>Options</Type>
					<Title></Title>
					<Rqd></Rqd>
					<Options>
						<mba:set var="accesstype" value="${benfDetail.benfAccessType}"></mba:set>
						<mba:forEach items="${ACCESSTYPE}" var="cocd" >
						<Option>
							<Content><mba:out value="${cocd.description}"/></Content>
							<Value><mba:out value="${cocd.code}"/></Value>
							<mba:choose>
								<mba:when test="${cocd.code eq accesstype}">
									<Selected>1</Selected>
								</mba:when>
							</mba:choose>
						</Option>
						</mba:forEach>
					</Options>
					<Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
					<Placeholder>Select</Placeholder>
					<Frame X="150" Y="${ycord-10}" Width="140" Height="35" />
				</BNF_ACCESS_TYPE>
				 <mba:set var="ycord" value="${ycord+30}"></mba:set>
				</mba:if>
               
                
               <BackGroundDisplay>
                    <Type>Display</Type>
                    <Content></Content>
                    <Style>BackGroundDisplay</Style>
                  <Frame X="2" Y="${ycord+30}" Width="${ycord+191}" Height="30"/>
                 </BackGroundDisplay>
                 
                 <mba:set var="ycord" value="${ycord+25}"></mba:set>
                 
                 <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Confirmation Detail</Content>
                    <Style>10.2.1_TransferDisplayLarge</Style>
                  <Frame X="15" Y="${ycord+5}" Width="200" Height="20"/>
                 </SuccessPage_ReasonDisplay>
                                               
                
                 <BankDisplay>
                    <Type>Display</Type>
                    <Content>Channel</Content>
                    <Style>FMB_10.2.1_TransferDisplayLarge</Style>
               <Frame X="30" Y="${ycord+30}" Width="100" Height="30" />
                </BankDisplay>
                
                
                <ChannelDisplay>
                    <Type>Display</Type>
                    <Content>Address</Content>
                    <Style>FMB_10.2.1_TransferDisplayLarge</Style>
               <Frame X="120" Y="${ycord+30}" Width="100" Height="30" />
                </ChannelDisplay>
                
                
                 <NOTIFICATION_CHANNEL1>
                     <Type>Options</Type>
                     <Title></Title>
                     <Rqd></Rqd>
                     <Options>
                     				<Option>
									<Content>Select</Content>
									<Value>Select</Value>
									</Option>
									<Option>
									<Content>SMS</Content>
									<Value>SMS</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel1 eq 'SMS'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel1 eq 'Email'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel1 eq 'Fax'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
                     </Options>
                     <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                     <Placeholder></Placeholder>
                    <Frame X="20" Y="${ycord+20}" Width="80" Height="35" />                    
                </NOTIFICATION_CHANNEL1> 
                
                               
                <NOTIFICATION_ADDRESS1>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value><mba:out value="${benfDetail.ntfAddress1}" /></Value>	
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="${ycord+60}" Width="170" Height="27" />
                </NOTIFICATION_ADDRESS1>
                
                <mba:set var="ycord" value="${ycord+20}"></mba:set>
                
                <NOTIFICATION_CHANNEL2>
                   <Type>Options</Type>
                     <Title></Title>
                     <Rqd></Rqd>
                     <Options>
                     				<Option>
									<Content>Select</Content>
									<Value>Select</Value>
									</Option>
									<Option>
									<Content>SMS</Content>
									<Value>SMS</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel2 eq 'SMS'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel2 eq 'Email'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel2 eq 'Fax'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
                     </Options>
                     <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                     <Placeholder></Placeholder>
                    <Frame X="20" Y="${ycord+35}" Width="80" Height="35" />                    
                </NOTIFICATION_CHANNEL2> 
                

                                               
                <NOTIFICATION_ADDRESS2>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value><mba:out value="${benfDetail.ntfAddress2}" /></Value>	
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="${ycord+75}" Width="170" Height="27" />
                </NOTIFICATION_ADDRESS2>  
                
                
                <mba:set var="ycord" value="${ycord+35}"></mba:set>
                         
                
                 <NOTIFICATION_CHANNEL3>
                    <Type>Options</Type>
                     <Title></Title>
                     <Rqd></Rqd>
                     <Options>
                     				<Option>
									<Content>Select</Content>
									<Value>Select</Value>
									</Option>
									<Option>
									<Content>SMS</Content>
									<Value>SMS</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel3 eq 'SMS'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel3 eq 'Email'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel3 eq 'Fax'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
                     </Options>
                     <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                     <Placeholder></Placeholder>
                    <Frame X="20" Y="${ycord+35}" Width="80" Height="35" />                    
                </NOTIFICATION_CHANNEL3> 
                
                               
                <NOTIFICATION_ADDRESS3>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value><mba:out value="${benfDetail.ntfAddress3}" /></Value>	
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="${ycord+75}" Width="170" Height="27" />
                </NOTIFICATION_ADDRESS3> 
                
                <mba:set var="ycord" value="${ycord+35}"></mba:set>
                
                <NOTIFICATION_CHANNEL4>
                   <Type>Options</Type>
                     <Title></Title>
                     <Rqd></Rqd>
                     <Options>
                     				<Option>
									<Content>Select</Content>
									<Value>Select</Value>
									</Option>
									<Option>
									<Content>SMS</Content>
									<Value>SMS</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel4 eq 'SMS'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel4 eq 'Email'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel4 eq 'Fax'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
                     </Options>
                     <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                     <Placeholder></Placeholder>
                    <Frame X="20" Y="${ycord+35}" Width="80" Height="35" />                    
                </NOTIFICATION_CHANNEL4> 
                
                               
                <NOTIFICATION_ADDRESS4>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value><mba:out value="${benfDetail.ntfAddress4}" /></Value>	
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="${ycord+75}" Width="170" Height="27" />
                </NOTIFICATION_ADDRESS4> 
                
                <mba:set var="ycord" value="${ycord+35}"></mba:set>
                
                <NOTIFICATION_CHANNEL5>
                   <Type>Options</Type>
                     <Title></Title>
                     <Rqd></Rqd>
                     <Options>
                     				<Option>
									<Content>Select</Content>
									<Value>Select</Value>
									</Option>
									<Option>
									<Content>SMS</Content>
									<Value>SMS</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel5 eq 'SMS'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel5 eq 'Email'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel5 eq 'Fax'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
                     </Options>
                     <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                     <Placeholder></Placeholder>
                    <Frame X="20" Y="${ycord+35}" Width="80" Height="35" />                    
                </NOTIFICATION_CHANNEL5> 
                
                
                <NOTIFICATION_ADDRESS5>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value><mba:out value="${benfDetail.ntfAddress5}" /></Value>	
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="${ycord+75}" Width="170" Height="27" />
                </NOTIFICATION_ADDRESS5> 
                
                <mba:set var="ycord" value="${ycord+35}"></mba:set>
                
                <NOTIFICATION_CHANNEL6>
                    <Type>Options</Type>
                     <Title></Title>
                     <Rqd></Rqd>
                     <Options>
                     				<Option>
									<Content>Select</Content>
									<Value>Select</Value>
									</Option>
									<Option>
									<Content>SMS</Content>
									<Value>SMS</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel6 eq 'SMS'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel6 eq 'Email'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel6 eq 'Fax'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
                     </Options>
                     <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                     <Placeholder></Placeholder>
                    <Frame X="20" Y="${ycord+35}" Width="80" Height="35" />                    
                </NOTIFICATION_CHANNEL6> 
                
                
                <NOTIFICATION_ADDRESS6>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value><mba:out value="${benfDetail.ntfAddress6}" /></Value>	
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="${ycord+75}" Width="170" Height="27" />
                </NOTIFICATION_ADDRESS6> 
                                          
                 <mba:set var="ycord" value="${ycord+35}"></mba:set>               

                <ContinueRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>                   
                    <Frame X="155" Y="${ycord+80}" Width="80" Height="30" />
                </ContinueRq>
                
                <CancelRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                    <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Back">iPhone_TransactionMenu</Target>
                     <Frame X="65" Y="${ycord+80}" Width="80" Height="30" />
                </CancelRq>

          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
        
     
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
    <mba:mbparam/>  

         
</iPhone_EditBeneficiary>