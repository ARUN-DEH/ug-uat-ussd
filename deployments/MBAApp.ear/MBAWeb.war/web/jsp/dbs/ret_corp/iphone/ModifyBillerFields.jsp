<%@ include file="CommonInclude.jsp" %>
<ModifyBillerFields>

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
        <Content>Modify Biller</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
           
    <mba:Help/>
    
   <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="40" Width="300" height="400"/>
        <Canvas>
            <Frame X="10" Y="40" Width="300" Height="380"
            Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="380" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
     			<mba:set value="${ValueObject8}" var="billers" ></mba:set>           
     
     
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Biller Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="0" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>

  
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.billerName}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                     <Frame X="143" Y="0" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay>

				<seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="45" Width="320" Height="2" />
    			</seperator>  

                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>Biller Type</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="30" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ChequeValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.billerDesc}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                     <Frame X="143" Y="30" Width="200" Height="60"/>
                </SuccessPage_ChequeValueDisplay>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="75" Width="320" Height="2" />
    			</seperator>  

                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Nick Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="60" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <NickName>
                    <Type>Text</Type>
					<Rqd>True</Rqd>
					<Value><mba:out value="${billers.billerNickName}"/></Value>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
                    <Frame X="143" Y="80" Width="135" Height="27"/>
                </NickName>

				<seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="115" Width="320" Height="2" />
    			</seperator>
    			
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Subscription Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                   <Frame X="15" Y="100" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.subscriptionDate}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="143" Y="100" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="145" Width="320" Height="2" />
    			</seperator>
                
                 	<mba:set var="status" value="SN"></mba:set>
						<mba:choose>
						<mba:when test="${billers.regBillerType eq status}">		
						
						<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Auto Pay Required</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                   <Frame X="15" Y="130" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                 <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.autoPayRequired}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="143" Y="100" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
				<AUTO_PAY_REQUIRED>
					<Type>HiddenDisplay</Type>
					<Content>N</Content>
				</AUTO_PAY_REQUIRED>
	</mba:when>
	</mba:choose>
	
	<mba:set var="billType" value="SB"></mba:set>
	<mba:set var="bilType" value="SP"></mba:set>
	<mba:choose>
	<mba:when test="${billers.regBillerType eq billType or billers.regBillerType eq bilType}">
						
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Auto Pay Required</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                   <Frame X="15" Y="130" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <AUTO_PAY_REQUIRED>
                <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                    	<mba:set var="autopay" value="${billers.autoPayRequired}"></mba:set>                    
                       <mba:forEach items="${ValueObject5}" var="cocd" >
								  <Option>
		                                 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
		                                 <mba:choose>
											<mba:when test="${cocd.description eq autopay}">
												<Selected>1</Selected>
											</mba:when>
										</mba:choose>		                                 
  								  </Option>
  							</mba:forEach>                        
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                   <Placeholder>Select</Placeholder>                   
                   <Frame X="143" Y="115" Width="135" Height="35"/>
				</AUTO_PAY_REQUIRED>
				
				<seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="190" Width="320" Height="2" />
    			</seperator>
				
				             
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Auto Pay Mode</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="175" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <AUTO_PAY_MODE>
                <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
					
                    <mba:set var="autopaymode" value="${billers.autoPayMode}"></mba:set>
                    <Option>
								<Content>Select</Content>
								<Value>-1</Value>
				    </Option>
                    <mba:forEach items="${ValueObject6}" var="cocd" >
						 <Option>
		                                 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
		                                <mba:choose>
										<mba:when test="${cocd.description eq autopaymode}">
										<Selected>1</Selected>
										</mba:when>
										</mba:choose>                                
  						 </Option>
  					 </mba:forEach>
                        
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="143" Y="160" Width="135" Height="35"/>
				</AUTO_PAY_MODE>
				
				<seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="235" Width="320" Height="2" />
    			</seperator>
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Limit Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="220" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <LimitAmount>
					<Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value><mba:out value="${billers.limitAmount}"/></Value>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
                    <Placeholder></Placeholder>
                    <Frame X="143" Y="240" Width="135" Height="27"/>
                </LimitAmount>
				
				
				<seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="280" Width="320" Height="2" />
    			</seperator>
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Debit Account</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="265" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                

				<DEBIT_ACCOUNT>
				<Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                    
                   
				    <mba:set var="debitAccount" value="${billers.debitAccount}"></mba:set>
					<Option>   
							<Content>Select</Content>   
							<Value>-1</Value>                                    
					</Option> 
				  	<mba:forEach items="${ValueObject1}" var="accounts" varStatus="frmindex">
						<Option>
								<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
			               		<Style>titleLeftDisplay_Expands</Style>
			               		<Value><mba:out value="${frmindex.index}"/></Value>
			               		<mba:choose>
								<mba:when test="${accounts.accountNumber eq debitAccount}">
								<Selected>1</Selected>
								</mba:when>
								</mba:choose>			               		
						</Option>	
				 	</mba:forEach>
                        
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="143" Y="250" Width="135" Height="35"/>
				</DEBIT_ACCOUNT> 
                    </mba:when>
                    </mba:choose>         
                
                <ContinueModify>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    
                    <Frame X="120" Y="330" Width="80" Height="30" />
                </ContinueModify>

</Column1>
        </Canvas>
    </SuccessPageForm_GenericView> 
    
    
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>


</ModifyBillerFields>