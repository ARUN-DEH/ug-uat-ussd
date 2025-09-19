<%@ include file="CommonInclude.jsp" %>
<iPhone_RegisteredBeneficiaryDetails>
    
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
        <Content>Manage Beneficiary</Content>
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
        	 <Mode View="GenericView" X="5" Y="40" Width="300" height="220"/>
        </mba:if>
        <mba:if test="${USERTYPE eq '1'}">
        	 <Mode View="GenericView" X="5" Y="40" Width="300" height="180"/>
        </mba:if>
       
        <Canvas>
        	<mba:if test="${USERTYPE eq '2'}">
            	 <Frame X="10" Y="40" Width="300" Height="220" Style=""/>
            </mba:if>
            <mba:if test="${USERTYPE eq '1'}">
            	 <Frame X="10" Y="40" Width="300" Height="180" Style=""/>
            </mba:if>
            
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <mba:if test="${USERTYPE eq '2'}">
		                <Frame X="0" Y="0" Width="300" Height="210" />
	                </mba:if>
	                <mba:if test="${USERTYPE eq '1'}">
	                   	<Frame X="0" Y="0" Width="300" Height="170" />
	                </mba:if>
                    
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>

              <SuccessPage_ReferenceDisplay>
                  <Type>Display</Type>
                  <Content>Beneficiary Name</Content>
                  <Style>10.2.1_TransactionList_HeaderLabel</Style>
                  <Frame X="15" Y="5" Width="150" Height="20"/>
              </SuccessPage_ReferenceDisplay>
                
                <SuccessPage_ReferenceValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${benfDetail.benfName}" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="5" Width="150" Height="20"/>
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
                    <Frame X="15" Y="35" Width="150" Height="20"/>
                </SuccessPage_AccountDisplay>

                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${benfDetail.benfNickName}" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="35" Width="150" Height="20"/>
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
                    <Content>Bank name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="65" Width="150" Height="20"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ChequeValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${benfDetail.bnfBankName}" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="65" Width="150" Height="20"/>
                </SuccessPage_ChequeValueDisplay>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="90" Width="320" Height="2" />
    			</seperator> 

<!-- Added By Nisha for CR34 [Ticket ID: 656195] [Routing Number Text Box] Starts --> <!-- 1024 recon -->
    			<SuccessPage_ReasonDisplay>
			                    <Type>Display</Type>
			                    <Content>Routing No</Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="15" Y="95" Width="150" Height="20"/>
			                </SuccessPage_ReasonDisplay>
			                
			                <SuccessPage_ReasonValueDisplay>
			                    <Type>Display</Type>
			                    <Content><mba:out name="BANK_IDEN" object="cache"/></Content>
			                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
			                    <Frame X="150" Y="95" Width="150" Height="20"/>
			                </SuccessPage_ReasonValueDisplay>
			                
			                <seperator>
			       				 <Type>Image</Type>
			       				 <ImgSrc>seperator.png</ImgSrc>
			       				 <AltText></AltText>
			       				 <Style></Style>
			        			<Frame X="0" Y="120" Width="320" Height="2" />
    			</seperator> 
    				<!-- Added By Nisha for CR34 [Ticket ID: 656195] [Routing Number Text Box] Ends -->
    			<mba:set var="ycord" value="${95}"></mba:set>
    			<mba:set var="seperatorcord" value="${120}"></mba:set>
                            
                <mba:if test="${USERTYPE eq '2'}">
                
                 <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Access Type</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="${ycord+30}" Width="150" Height="20"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="ACCESS_TYPE" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="${ycord+30}" Width="150" Height="20"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="${seperatorcord+30}" Width="320" Height="2" />
    			</seperator>
    			
    			<mba:set var="ycord" value="${ycord+30}"></mba:set>
    			<mba:set var="seperatorcord" value="${seperatorcord+30}"></mba:set>
    				
                </mba:if>
                
                                              

                <EditBenfRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Edit</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                    <ImgSrc>make.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="30" Y="${seperatorcord+10}" Width="115" Height="30" />
                </EditBenfRq>
                
                <DelBenfRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Delete</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                    <ImgSrc>make.png</ImgSrc>
                    <!-- <Target Action="Back">iPhone_TransactionMenu</Target> -->
                    <Target Action="Submit"></Target>
                    <Frame X="155" Y="${seperatorcord+10}" Width="115" Height="30" />
                </DelBenfRq>

          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
   
        <SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam />                            
              
</iPhone_RegisteredBeneficiaryDetails>