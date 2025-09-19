<%@ include file="CommonInclude.jsp" %>
<iPhone_ViewRecTransferDetails>
    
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
    
    
    <mba:set var="frmAct" value="${ValueObject3}"/>
    <mba:set var="transfer" value="${ValueObject4}"/>
    <mba:set var="txnStatus" value="${ValueObject5}"></mba:set>	
	<mba:set var="dummyStatus" value="CAN"></mba:set>
    
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
		<Mode View="GenericView" X="5" Y="40" Width="300" height="300" />
        <Canvas>
			<Frame X="10" Y="40" Width="300" Height="300" Style="" />
            <Column1>
                
                
				
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
					<Frame X="0" Y="0" Width="300" Height="260" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                <SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content>From</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="-15" Width="200" Height="60" />
                </SuccessPage_ReferenceDisplay>
                
                <fromAccounteditTransfer>
                    <Type>Display</Type>
                    <Content><mba:out value="${frmAct.accountNumber}" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="-15" Width="200" Height="60" />
                </fromAccounteditTransfer>  
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="30" Width="320" Height="2" />
    			</seperator> 
                
                <mba:set var="toAct" value="${ValueObject9}"/>
				<mba:set var="txnType" value="${ValueObject10}"></mba:set>	
				<mba:set var="dummyVal" value="XFR_TRANSFER"></mba:set>
				
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>To</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="15" Width="200" Height="60" />
                </SuccessPage_AccountDisplay>
                
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <mba:choose>
					<mba:when test="${txnType eq dummyVal}">
					<Content><mba:out value="${toAct.accountNumber}" entity="ACCOUNTID"/></Content>
					</mba:when>
					<mba:otherwise>
					<Content><mba:out value="${toAct.beneficiaryNickName}"/></Content>
					</mba:otherwise>
					</mba:choose>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="15" Width="200" Height="60" />
                </SuccessPage_AccountValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
					<Frame X="0" Y="60" Width="320" Height="2" />
    			</seperator> 
                
                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="45" Width="200" Height="60" />
                </SuccessPage_ChequeDisplay>
                
                <ToAccountEditTransfer>
                    <Type>Display</Type>
                    <Content><mba:out value="${transfer.totalAmount}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="45" Width="200" Height="60" />
                </ToAccountEditTransfer>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
					<Frame X="0" Y="90" Width="320" Height="2" />
    			</seperator> 
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="75" Width="200" Height="60" />
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${transfer.transactionDate}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="75" Width="200" Height="60" />
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
					<Frame X="0" Y="120" Width="320" Height="2" />
    			</seperator> 
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Frequency</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="105" Width="200" Height="60" />
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${transfer.recurringFrequency}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="105" Width="200" Height="60" />
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
					<Frame X="0" Y="150" Width="320" Height="2" />
    			</seperator> 
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Installments</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="135" Width="200" Height="60" />
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${transfer.noOfInstallments}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="135" Width="200" Height="60" />
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
					<Frame X="0" Y="180" Width="320" Height="2" />
    			</seperator> 
                             
				<mba:set var="frequency" value="Every N Days"></mba:set>	
				<mba:choose>
				<mba:when test="${transfer.recurringFrequency eq frequency}">  
				                             
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>No of Days</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="165" Width="200" Height="60" />
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${transfer.noOfDays}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="165" Width="200" Height="60" />
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
					<Frame X="0" Y="210" Width="350" Height="2" />
    			</seperator>
    			
    			 </mba:when>
    			 </mba:choose>
               
                <EditRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Edit</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <ShowAlertOnClick>TransferEditAlertPage</ShowAlertOnClick>
                    
					<Frame X="55" Y="220" Width="80" Height="30" />
                </EditRq>
                
                <StopRq>
				<Type>Button</Type>
				<DisplayType>Image</DisplayType>
				<Value>Stop</Value>
				<Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
				<ImgSrc>go_normal.png</ImgSrc>
				<Target Action="New">Stop_ScheduledRecurringTxnInstance</Target>
				<Frame X="145" Y="220" Width="80" Height="30" />
				</StopRq>
              
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
        
    
    <TransferEditAlertPage>
        <Type>Dialog</Type> 
        <Title></Title>
        <Style></Style>  
        <Message>
            <Type>Display</Type>
            <mba:choose>
			<mba:when test="${txnStatus  eq dummyStatus}">
			<Content> This transaction will be unstopped if you continue with modification.Would you like to Edit Transfer?</Content>
			</mba:when>
			<mba:otherwise>
			<Content>Would you like to Edit Transfer?</Content>
			</mba:otherwise>
			</mba:choose>
            <Style>dialogText</Style>
        </Message>
        
        <YesRq>
            <Type>Button</Type> 
            <DisplayType>DialogButton</DisplayType> 
            <Value>Yes</Value>
            <Target Action="Continue">iPhone_EditRecTransfer</Target>
        </YesRq>
        
        <NoRq>
            <Type>Button</Type> 
            <DisplayType>DialogButton</DisplayType> 
            <Value>No</Value>
            <Target Action="Dismiss"></Target>
        </NoRq>
        
    </TransferEditAlertPage>
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>  
    
    
</iPhone_ViewRecTransferDetails>