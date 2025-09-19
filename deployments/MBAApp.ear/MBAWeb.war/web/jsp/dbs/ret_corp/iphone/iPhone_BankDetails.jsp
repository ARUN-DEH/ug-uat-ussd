<%@ include file="CommonInclude.jsp" %>
<iPhone_BankDetails>
    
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
        <Content>Add Beneficiary</Content>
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
    
    			<BeneficiaryDetailsdisplay>
                    <Type>Display</Type>
                    <Content>Beneficiary Bank Details</Content>
                    <Style>FMB_10.2.1_TransferDisplayLarge</Style>
                </BeneficiaryDetailsdisplay>  
                      
                <SuccessPageForm_GenericView border="0">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="5" Y="5" Width="300" height="500"/>
                    <Canvas>
                    <!-- Fix for ticket 666791- Increased Y co ordinate to 55 -->
                    <!-- Fix for ticket 678712- recon of 666791 to 10.2.5 was not done.  --> 
                        <Frame X="10" Y="55" Width="300" Height="540" 
                        Style=""/>
                        <Column1>
                            
                            <GenericViewBackgroundImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText>Secure Lock</AltText>
                                <!-- Fix for ticket 666791- Decreased height to 390 to fit inside iPhone5 screen size -->
                                <!-- Fix for ticket 678712- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="0" Y="0" Width="300" Height="390" />
                                <Style>LockImageStyle</Style>
                            </GenericViewBackgroundImage>
                            
                            
                            <ChannelDisplay>
                                <Type>Display</Type>
                                <Content>Bank</Content>
                                <Style>FMB_10.2.1_TransferDisplayLarge</Style>
                                <Frame X="10" Y="5" Width="100" Height="30" />
                            </ChannelDisplay>
                            
                            
                            <BankName>
                                <Type>Options</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Options>
								 <mba:forEach items="${ValueObject10}" var="bank" varStatus = "bankIndex">
										<Option>
											<Content><mba:out value="${bank}" /></Content>
											<Value><mba:out value="${bank}"/></Value> <%-- 1024 recon --%>
                                   <%-- <mba:forEach items="${ValueObject4}" var="bank" varStatus = "bankIndex">
										<Option>
											<Content><mba:out value="${bank.institutionNames}" /></Content>
											<Value><mba:out value="${bankIndex.index}"/></Value> --%>
										</Option>
									</mba:forEach>
                                </Options>
                                <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                                <Placeholder></Placeholder>
                                <Frame X="120" Y="-30" Width="150" Height="33" />
                            </BankName>

                            <%-- Added By Nisha for CR34 [Ticket ID: 656195] [Routing Number Text Box] Starts --%> <%-- 1024 recon --%>
                            <SuccessPage_ReasonDisplay>
			                                    <Type>Display</Type>
			                                    <Content>Routing Number</Content>
			                                    <Style>FMB_10.2.1_TransferDisplayLarge</Style>
			                                    <Frame X="10" Y="40" Width="300" Height="30"/>
			                                </SuccessPage_ReasonDisplay>
			                                                           
			                                <Routing_Num>
			    		     					<Type>Text</Type>
			    		     					<Title></Title>
			    		     					<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
			    		     					<Placeholder></Placeholder>
			    		     					<Size>32</Size>
			    		     					<Rqd>True</Rqd>
			    		     					<Frame X="120" Y="40" Width="150" Height="27" />
                			</Routing_Num>
                  <%-- Added By Nisha for CR34 [Ticket ID: 656195] [Routing Number Text Box] Ends --%>                                    
                            
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content></Content>
                                <Style>10.2.1_TransactionList_HeaderLabelTwo</Style>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="0" Y="75" Width="300" Height="30"/>
                            </SuccessPage_ReasonDisplay>
                            
                            
                            
                            
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>Confirmation Details Via</Content>
                                <Style>10.2.1_TransferDisplayLarge</Style>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="15" Y="60" Width="200" Height="60"/>
                            </SuccessPage_ReasonDisplay>
                            
                            
                            
                            
                            <BankDisplay>
                                <Type>Display</Type>
                                <Content>Channel</Content>
                                <Style>FMB_10.2.1_TransferDisplayLarge</Style>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="30" Y="105" Width="100" Height="30" />
                            </BankDisplay>
                            
                            
                            <ChannelDisplay>
                                <Type>Display</Type>
                                <Content>Address</Content>
                                <Style>FMB_10.2.1_TransferDisplayLarge</Style>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="120" Y="105" Width="100" Height="30" />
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
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									</Option>
                                </Options>
                                <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                                <Placeholder></Placeholder>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="20" Y="100" Width="80" Height="33" />                   
                            </NOTIFICATION_CHANNEL1>                            
                            
                            <NOTIFICATION_ADDRESS1>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="120" Y="135" Width="170" Height="27" />
                            </NOTIFICATION_ADDRESS1>
                            
                            
                            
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
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									</Option>
                                </Options>
                                <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                                <Placeholder></Placeholder>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="20" Y="135" Width="80" Height="33" />                    
                            </NOTIFICATION_CHANNEL2>                         
                                                        
                            <NOTIFICATION_ADDRESS2>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="120" Y="170" Width="170" Height="27" />
                            </NOTIFICATION_ADDRESS2>  
                            
                            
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
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									</Option>
                                </Options>
                                <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                                <Placeholder></Placeholder>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="20" Y="170" Width="80" Height="33" />                    
                            </NOTIFICATION_CHANNEL3>                         
                                                        
                            <NOTIFICATION_ADDRESS3>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="120" Y="205" Width="170" Height="27" />
                            </NOTIFICATION_ADDRESS3> 
                          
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
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									</Option>
                                </Options>
                                <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                                <Placeholder></Placeholder>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                 <Frame X="20" Y="205" Width="80" Height="33" />                     
                            </NOTIFICATION_CHANNEL4>                         
                                                        
                            <NOTIFICATION_ADDRESS4>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                               <Frame X="120" Y="240" Width="170" Height="27" />
                            </NOTIFICATION_ADDRESS4>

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
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									</Option>
                                </Options>
                                <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                                <Placeholder></Placeholder>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                   <Frame X="20" Y="240" Width="80" Height="33" />                     
                            </NOTIFICATION_CHANNEL5>                         
                                                        
                            <NOTIFICATION_ADDRESS5>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="120" Y="275" Width="170" Height="27" />
                            </NOTIFICATION_ADDRESS5>
                            
                            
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
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									</Option>
                                </Options>
                                <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                                <Placeholder></Placeholder>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                  <Frame X="20" Y="275" Width="80" Height="33" />                       
                            </NOTIFICATION_CHANNEL6>                         
                                                        
                            <NOTIFICATION_ADDRESS6>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder></Placeholder>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="120" Y="310" Width="170" Height="27" />
                            </NOTIFICATION_ADDRESS6>
                            
                            
                            <ContinueRq>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Continue</Value>
                                <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="155" Y="350" Width="80" Height="30" />
                            </ContinueRq>
                            
                            <CancelRq>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Cancel</Value>
                                <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                                <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Back">iPhone_TransactionMenu</Target>
                                <!-- Fix for ticket 678713- recon of 666791 to 10.2.5 was not done.  -->
                                <Frame X="65" Y="350" Width="80" Height="30" />
                            </CancelRq>
                            
                        </Column1>
                    </Canvas>
                </SuccessPageForm_GenericView>
                
                <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
    			<mba:mbparam/>               
             
</iPhone_BankDetails>