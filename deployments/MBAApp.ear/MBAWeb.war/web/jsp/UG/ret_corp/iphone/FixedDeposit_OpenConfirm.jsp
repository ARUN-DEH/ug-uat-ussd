<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<FixedDeposit_OpenConfirm>
    
     
    <SuccessPage_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </SuccessPage_NavigationHeader>  
    
   
    <LogoutButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Right</Alignment> 
        <Title>Logout</Title>
        <ImgSrc>logout_plain.png</ImgSrc>
        <Target Action="Logout">iPhone_LoginTabRq.xml</Target>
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
        <Content>Open Fixed Deposit</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
 <mba:Help/> 
    
   
    <!--Derrick
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
   Derrick-->
     
	  <TransactionConfirmationSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="0" />    
        <TargetFrame X="0" Y="35" Width="320" Height="220" />       
        <Style>Hidden_Segment</Style>
        <Segments>
            <Segment>
            <Title></Title>                                                                               
                <Selected>1</Selected>
                
    <SuccessPageForm_GenericView border="0">
       <Type>Table</Type>
		        <Style></Style>
		        <Mode View="GenericView" X="" Y="35" Width="300" Height="330"/>
		        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="330" Style=""/>
            <Column1>

                <Amount_Display>
                    <Type>Display</Type>
                    <Content>Deposit Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </Amount_Display>
                
                <AMOUNTDISPLAY>
                    <Type>Display</Type>
                    <Content><mba:out name="AMOUNT" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="163" Y="15" Width="200" Height="60"/>
                </AMOUNTDISPLAY>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="60" Width="320" Height="2" />
                </seperator>
                
                <Period_Display>
                    <Type>Display</Type>
                    <Content>Period</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="50" Width="200" Height="60"/>
                </Period_Display>
                
                <PeriodDISPLAY>
                    <Type>Display</Type>
                    <Content><mba:out name="DURATION_MONTHS" object="cache" /> Months <mba:out name="DURATION_DAYS" object="cache" /> Days </Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="163" Y="50" Width="150" Height="60"/>
                </PeriodDISPLAY>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="95" Width="320" Height="2" />
                </seperator>
                
                <Accountno_Display>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="85" Width="200" Height="60"/>
                </Accountno_Display>
                
                <Debit_AccountDISPLAY>
                    <Type>Display</Type>
                    <Content><mba:out name="Debit_Account" object="cache" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="163" Y="85" Width="150" Height="60"/>
                </Debit_AccountDISPLAY>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="130" Width="320" Height="2" />
                </seperator>
                
                
                <Date_Display>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="120" Width="200" Height="60"/>
                </Date_Display>
                
                <DATEDISPLAY>
                    <Type>Display</Type>
                    <Content><mba:out name="DATE" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="163" Y="120" Width="150" Height="60"/>
                </DATEDISPLAY>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="165" Width="320" Height="2" />
                </seperator>
                
                
                <Identification_no_Display>
                    <Type>Display</Type>
                    <Content>Identification Number</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="155" Width="200" Height="60"/>
                </Identification_no_Display>
                
                <IDNODISPLAY>
                    <Type>Display</Type>
                    <Content><mba:out name="IDNO" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="163" Y="155" Width="150" Height="60"/>
                </IDNODISPLAY>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="200" Width="320" Height="2" />
                </seperator>
                <mba:set var="branch" value="${cm.cache['Selected_Branch']}"></mba:set> 
                
                
                <Branch_Display>
                    <Type>Display</Type>
                    <Content>Branch</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="185" Width="200" Height="60"/>
                </Branch_Display>
                
                <BranchDISPLAY>
                    <Type>Display</Type>
                    <Content><mba:out value="${branch.branchName}" /></Content> 
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="163" Y="185" Width="140" Height="60"/>
                </BranchDISPLAY>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="230" Width="320" Height="2" />
                </seperator>
                
                <Tax_Display>
                    <Type>Display</Type>
                    <Content>Tax Operative</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="220" Width="200" Height="60"/>
                </Tax_Display>
                
                <TaxOperativeDisplay>
		                    <Type>Display</Type>
		                    <Content><mba:out name="TaxOperative" object="cache" /></Content>
		                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
		                    <Frame X="163" Y="220" Width="150" Height="60"/>
                </TaxOperativeDisplay>
                 <seperator>
		                    <Type>Image</Type>
		                    <ImgSrc>seperator.png</ImgSrc>
		                    <AltText></AltText>
		                    <Style></Style>
		                    <Frame X="0" Y="265" Width="320" Height="2" />
                </seperator>
                
                
                <Header_Display>
                    <Type>Display</Type>
                    <Content>Renew/Redeem Instructions</Content>
                   <!--  <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style> -->
                     <Style>FB_LocSrchGenViewTabBoldDisplay</Style>
                    
                    <Frame X="15" Y="250" Width="200" Height="60"/>
                </Header_Display>
                
            
                <Transfer_Display>
		                    <Type>Display</Type>
		                    <Content>Transfer Proceeds To</Content>
		                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
		                    <Frame X="15" Y="275" Width="200" Height="60"/>
		                </Transfer_Display>
		                
		                <TRANSFERTYPEDISPLAY>
				                    <Type>Display</Type>
				                    <Content><mba:out name="TRANSFER_TYPE" object="cache" /></Content>
				                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
				                    <Frame X="163" Y="275" Width="150" Height="60"/>
                </TRANSFERTYPEDISPLAY>
                 <seperator>
		                    <Type>Image</Type>
		                    <ImgSrc>seperator.png</ImgSrc>
		                    <AltText></AltText>
		                    <Style></Style>
		                    <Frame X="0" Y="320" Width="320" Height="2" />
                </seperator>
                <Principal_Display>
		                    <Type>Display</Type>
		                    <Content>Principal Maturity</Content>
		                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
		                    <Frame X="15" Y="310" Width="200" Height="60"/>
		                </Principal_Display>
		                
		                <PrincipalMaturityDISPLAY>
				                    <Type>Display</Type>
				                    <Content><mba:out name="PrincipalMaturity" object="cache" /></Content>
				                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
				                    <Frame X="163" Y="310" Width="150" Height="60"/>
                </PrincipalMaturityDISPLAY>
                 <seperator>
		                    <Type>Image</Type>
		                    <ImgSrc>seperator.png</ImgSrc>
		                    <AltText></AltText>
		                    <Style></Style>
		                    <Frame X="0" Y="355" Width="320" Height="2" />
                </seperator>
                 <Instruction_Display>
				                    <Type>Display</Type>
				                    <Content>Interest Instructions</Content>
				                    <Style>FB_LocSrchGenViewTabBoldDisplay</Style>
				                    <Frame X="15" Y="340" Width="200" Height="60"/>
				                </Instruction_Display>
				               
                     <Renew_Display>
				                    <Type>Display</Type>
				                    <Content><mba:out name="INSTRUCTION_TYPE" object="cache" /></Content>
				                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
				                    <Frame X="15" Y="365" Width="200" Height="60"/>
		                </Renew_Display>
				                
				                <InOutflowDISPLAY>
						                    <Type>Display</Type>
						                    <Content><mba:out name="INOUTFLOW_DISPLAY" object="cache" /></Content>
						                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
						                    <Frame X="163" Y="365" Width="150" Height="60"/>
                </InOutflowDISPLAY>
                <seperator>
								                    <Type>Image</Type>
								                    <ImgSrc>seperator.png</ImgSrc>
								                    <AltText></AltText>
								                    <Style></Style>
								                    <Frame X="0" Y="410" Width="320" Height="2" />
                </seperator> 
                
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
	
	</Segment>
	            </Segments>
	            </TransactionConfirmationSegment>
    
    <c:set var="Authorization"  value="${requestScope['UI_CACHE_MANAGER'].cache['TXN_AUTH_RQD']}" />
   <c:if test="${Authorization=='Y'}">
    
       </c:if> 
        <mba:authorization/>
	
        <c:set var="flag"  value="0" />
    <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_ONLINE']}" />
 <c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_OFFLINE']}" /> 
	
     <c:if test="${online=='Y'}">
     	 <c:if test="${offline=='Y'}">
	 <c:set var="flag"  value="1" />
    <CancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>                      
        <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
	<Style>Transaction_Confirmation_Button_Cancel</Style>
        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
        <Target Action="Back">iPhone_ServiceRqs</Target>
        
    </CancelButton> 
    </c:if>  
    </c:if>
    
	<c:if test="${online=='Y'}">
	 <c:if test="${offline=='Y'}">
	 <c:set var="flag"  value="1" />
    <SubmitOnline>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit online</Value>                      
        <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
	 <Style>Transaction_Confirmation_Button_Submit</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
        
    </SubmitOnline> 
   	
    <SubmitOFFline>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit to RM</Value>                      
        <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
	 <Style>Transaction_Confirmation_Button_Submit</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
        
    </SubmitOFFline> 
    </c:if>  
    </c:if>
    <c:if test="${flag=='0'}">
    <CancelButton>
            <Type>Button</Type>
            <DisplayType>Image</DisplayType>
            <Value>Cancel</Value>                      
            <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
	<Style>Transaction_Confirmation_Button_Cancel</Style>
            <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
            <Target Action="Back">iPhone_ServiceRqs</Target>
            
    </CancelButton>
    </c:if>
    <c:if test="${offline=='Y'}">
     <c:if test="${flag=='0'}">
      <SubmitOFFline>
             <Type>Button</Type>
             <DisplayType>Image</DisplayType>
             <Value>Submit to RM</Value>                      
             <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
	 <Style>Transaction_Confirmation_Button_Submit</Style>
             <ImgSrc>go_normal.png</ImgSrc>
             <Target Action="Submit"></Target>
             
    </SubmitOFFline> 
      </c:if>  
    </c:if>
     <c:if test="${online=='Y'}">
         <c:if test="${flag=='0'}">
          <SubmitOnline>
                 <Type>Button</Type>
                 <DisplayType>Image</DisplayType>
                 <Value>Submit online</Value>                      
                 <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
	 <Style>Transaction_Confirmation_Button_Submit</Style>
                 <ImgSrc>go_normal.png</ImgSrc>
                 <Target Action="Submit"></Target>
                 
        </SubmitOnline> 
          </c:if>  
    </c:if> 


  <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</FixedDeposit_OpenConfirm>