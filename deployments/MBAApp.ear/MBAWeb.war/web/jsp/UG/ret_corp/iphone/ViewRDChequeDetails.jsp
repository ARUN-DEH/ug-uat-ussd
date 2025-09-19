<%@ include file="CommonInclude.jsp" %>
<ViewRDChequeDetails>
    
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
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="400"/>
            	<Rec1>
            		<Frame X="0" Y="0" Width="320" Height="400" Style=""/>
            		
            		<Column1>
            		<BtnContinue>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Deposit Check</Value>
								<Style>FMB_10.2.1_RDC_Header_Buttons</Style>
								<ImgSrc>list.png</ImgSrc>
								<Target Action="New">iPhone_Initiate_RDC_Transfer&amp;menuId=MRDC</Target>
								<Frame X="0" Y="30" Width="160" Height="35" />
							</BtnContinue>
							<BtnContinue>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>View Deposited Check</Value>
								<Style>FMB_10.2.1_RDC_Header_Buttons</Style>
								<ImgSrc>list.png</ImgSrc>
								<Frame X="160" Y="30" Width="160" Height="35" />
							</BtnContinue>
							<Line1>
								<Type>Image</Type>
								<ImgSrc>blue_selected.png</ImgSrc>
								<AltText></AltText>
								<UMEEnabled>True</UMEEnabled>
								<DisplayStyle>IMG</DisplayStyle>
								<Frame X="160" Y="62" Width="160" Height="3" />								
							</Line1>
             			<Deposit_To>
                                <Type>Display</Type>
                                <Content>View Check Images</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="20" Y="320" Width="300" Height="20"/>
                            </Deposit_To>
               				  <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>Front Face</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="20" Y="350" Width="300" Height="20"/>
                            </TransactionList_Date>
                            <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>Back Face</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="170" Y="350" Width="300" Height="20"/>
                            </TransactionList_Date>
                            
                          <Image1>
							<Type>ImageLink</Type>
							<ImgSrc>${IMG_URL};jsessionid=${SESSION_KEY}?CMS_DOC_NAME=${CHQ_FRONT_IMG}</ImgSrc>
							<URL>ChequeImage</URL>
							<AltText></AltText>
							<OnClick>ChequeImage</OnClick>
							<DisplayStyle>IMG</DisplayStyle>
							<UMEEnabled>True</UMEEnabled>
							<EnableCache>True</EnableCache>
							<ScaleFactor>.2</ScaleFactor>
							<Style>clsStyle</Style>
							<BlockStyle>clsBlockStyle</BlockStyle>
							<Frame X="20" Y="350" Width="300" Height="20"/>
						</Image1>
                          
                            <Image1>
								<Type>ImageLink</Type>
								<ImgSrc>${IMG_URL};jsessionid=${SESSION_KEY}?CMS_DOC_NAME=${CHQ_BACK_IMG}</ImgSrc>
								<URL>ChequeImage</URL>
								<AltText></AltText>
								<OnClick>ChequeImage</OnClick>
								<DisplayStyle>IMG</DisplayStyle>
								<UMEEnabled>True</UMEEnabled>
								<EnableCache>True</EnableCache>
								<ScaleFactor>.2</ScaleFactor>
								<Style>clsStyle</Style>
								<BlockStyle>clsBlockStyle</BlockStyle>
								<Frame X="170" Y="350" Width="300" Height="20"/>
							</Image1>
                   
                    
             			<TransactionList_MainTable border="2">
                    		<Type>Table</Type>
                    		<Style></Style>
                    		<Mode View="GenericViewInTable" X="0" Y="80" Width="320" Height="300"/>
                    			<Rec1>
                       			 <Frame X="0" Y="0" Width="280" Height="48" Style="" TargetURL=""/>
                       			 <Column1>
                            	
                           		 <TransactionList_Date>
                                		<Type>Display</Type>
                                		<Content>Referece No.</Content>
                               			<Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                		<Frame X="20" Y="10" Width="250" Height="20"/>
                           		 </TransactionList_Date>
                           		 <Deposit_To>
                                		<Type>Display</Type>
                               			<Content>${SELECTED_CHEQUE.transactionId}</Content>
                               			 <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                               			 <Frame X="20" Y="30" Width="250" Height="20"/>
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
                                <Frame X="20" Y="10" Width="250" Height="20"/>
                            </TransactionList_Date>
                            <Deposit_To>
                                <Type>Display</Type>
                                <Content>${SELECTED_CHEQUE.userEnteredAmount}</Content>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Frame X="20" Y="30" Width="250" Height="20"/>
                            </Deposit_To>
                       
                                  
                        </Column1>
                    </Rec1>
                    <Rec1>
                       				 <Frame X="0" Y="0" Width="280" Height="48" Style="" TargetURL=""/>
                        			<Column1>
                         			  <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>Deposited On</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="20" Y="10" Width="250" Height="20"/>
                            </TransactionList_Date>
                            <Deposit_To>
                                <Type>Display</Type>
                                <Content>${SELECTED_CHEQUE.submitDate} ${SELECTED_CHEQUE.submitTime}</Content>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Frame X="20" Y="30" Width="250" Height="20"/>
                            </Deposit_To>
                       
                                  
                        </Column1>
                    </Rec1>
                    <Rec1>
                       				 <Frame X="0" Y="0" Width="280" Height="48" Style="" TargetURL=""/>
                        			<Column1>
                         			  <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>Deposited To</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="20" Y="10" Width="250" Height="20"/>
                            </TransactionList_Date>
                            <Deposit_To>
                                <Type>Display</Type>
                                <Content>${SELECTED_CHEQUE.userAccountNumber}</Content>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Frame X="20" Y="30" Width="250" Height="20"/>
                            </Deposit_To>
                       
                                  
                        </Column1>
                    </Rec1>
                    <Rec1>
                       				 <Frame X="0" Y="0" Width="280" Height="48" Style="" TargetURL=""/>
                        			<Column1>
                         			  <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>Status</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="20" Y="10" Width="250" Height="20"/>
                            </TransactionList_Date>
                            <Deposit_To>
                                <Type>Display</Type>
                                <Content>${SELECTED_CHEQUE.transactionStatus}</Content>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Frame X="20" Y="30" Width="250" Height="20"/>
                            </Deposit_To>
                        </Column1>
                    </Rec1>

                    </TransactionList_MainTable>
          	
                
            </Column1>
            
            </Rec1>
            
            </SearchTransactionsFormGenericView>        

 	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
     
</ViewRDChequeDetails>
