<%@ include file="CommonInclude.jsp" %>
<Initiate_RDC_Transfer_Confirm>
    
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
        <Title>Cancel</Title>
        <ImgSrc>back.png</ImgSrc>
        <mba:choose>
			<mba:when test="${BUILD_TYPE eq 'OTP'}">
      		 	<Target Action="New">iPhone_UserHomeTabPage</Target>
     	 	</mba:when>
      		<mba:otherwise>
      		 	<Target Action="New">iPhone_UserHomeTabPagePWD</Target>
      		</mba:otherwise>
     	</mba:choose>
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
        <Content>Deposit Cheque</Content>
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

                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="350"/>
            	<Rec1>
            		<Frame X="0" Y="0" Width="320" Height="350" Style=""/>
            		
            		<Column1>
            				<BtnDepositCheck>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Deposit Check</Value>
								<Style>FMB_10.2.1_RDC_Header_Buttons</Style>
								<ImgSrc>list.png</ImgSrc>
								<Target Action="Submit"></Target>
								<Frame X="0" Y="30" Width="160" Height="35" />
							</BtnDepositCheck>
							<BtnViewDepositCheck>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>View Deposited Check</Value>
								<Style>FMB_10.2.1_RDC_Header_Buttons</Style>
								<ImgSrc>list.png</ImgSrc>
								<Target Action="New">ViewChequeList_RDC_Transfer</Target>
								<Frame X="160" Y="30" Width="160" Height="35" />
							</BtnViewDepositCheck>
							<Line1>
								<Type>Image</Type>
								<ImgSrc>blue_selected.png</ImgSrc>
								<AltText></AltText>
								<UMEEnabled>True</UMEEnabled>
								<DisplayStyle>IMG</DisplayStyle>
								<Frame X="0" Y="62" Width="160" Height="3" />								
							</Line1>
             			<TransactionList_Date>
                                <Type>Display</Type>
                                <Content>Confirmation</Content>
                                <Style>ICICI_Display_FontSizeFifteenBold_ColorBlackShade1</Style>
                                <Frame X="20" Y="65" Width="100" Height="48"/>
                            </TransactionList_Date>

                    <BtnSubmit>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="152" Y="310" Width="70" Height="30" />
                </BtnSubmit>
                
                <BtnCancel>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>RDC_grey.png</ImgSrc>
                    <Target Action="Back"></Target>
                    <Frame X="78" Y="310" Width="70" Height="30" />
                </BtnCancel> 
				<TransactionList_MainTable border="1">
                    		<Type>Table</Type>
                    		<Style></Style>
                    		<Mode View="GenericViewInTable" X="0" Y="113" Width="320" Height="96"/>
                    			<Rec1>
                       			 <Frame X="0" Y="0" Width="280" Height="48" Style="" TargetURL=""/>
                       			 <Column1>
                            
                           		 <TransactionList_Date>
                                		<Type>Display</Type>
                                		<Content>Deposit to</Content>
                               			<Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                		<Frame X="20" Y="10" Width="100" Height="20"/>
                           		 </TransactionList_Date>
                           		 <Deposit_To>
                                		<Type>Display</Type>
                               			<Content><mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNumber}" entity="ACCOUNTID" /> - ${ValueObject1[CREDIT_ACCOUNT].accountNickName}</Content>
                               			 <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                               			 <Frame X="20" Y="30" Width="280" Height="20"/>
                            	</Deposit_To>
                        		</Column1>
                       
                                  
                    		</Rec1>
                  			  <Rec1>
                       				 <Frame X="0" Y="0" Width="280" Height="48" Style="" TargetURL=""/>
                        			<Column1>
                         			  <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>Amount</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="20" Y="10" Width="100" Height="20"/>
                            </TransactionList_Date>
                            <Deposit_To>
                                <Type>Display</Type>
								<Content>${TXN_CRN} ${ENTRY_AMT}</Content>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Frame X="20" Y="30" Width="100" Height="20"/>
                            </Deposit_To>
                       
                                  
                        </Column1>
                    </Rec1>

                    </TransactionList_MainTable>
            </Column1>
            
            </Rec1>
           </SearchTransactionsFormGenericView>

 	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
     
</Initiate_RDC_Transfer_Confirm>