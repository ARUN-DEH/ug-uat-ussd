<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<FixedDeposit_Renewal>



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
        <Content>Renew Fixed Deposit</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    <mba:favorite/>
    
   <mba:Help/>  
       
     <!-- <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >  -->
    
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
					<Mode View="GenericView" X="9" Y="0" Width="300" Height="340" />
					<Rec1>
						<Frame X="5" Y="40" Width="330" Height="380" Style="" />
						<Column1>
            
            
            <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="-10" Y="0" Width="320" Height="360" />
                </FirstHeaderImage>
           <%-- <FromAccountDisplay>
                    <Type>Display</Type>
                    <Content>Deposit A/c:</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="0" Width="100" Height="40" />
                </FromAccountDisplay>
                
                
                <Deposit_Account>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                    <Option>
                              <Content>Select</Content>
                                
                            </Option>
                        
                        <mba:forEach items="${ValueObject2}" var="accounts" >
                            <Option>
                                <Content><mba:out value="${accounts.accountNumber}"/></Content>
                                <Value><mba:out value="${accounts.accountNumber}"/></Value>
                               
                            </Option>
                        </mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="-35" Width="150" Height="40" />                    
                </Deposit_Account>  
                --%>
		  <RenewalDisplay>
                    <Type>Display</Type>
                    <Content>Renewal instructions</Content>
                    <Style>FB_LocSrchGenViewTabBoldDisplay</Style>
                    <Frame X="5" Y="43" Width="240" Height="40" />
                </RenewalDisplay>
                
                <RenewalDisplay>
		                    <Type>Display</Type>
		                    <Content>Type</Content>
		                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
		                    <Frame X="11" Y="80" Width="100" Height="40" />
		 </RenewalDisplay>
                
                <RENEWAL>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                    <!-- <Option>
                              <Content>Select</Content>
                                
                            </Option> -->
                        
                        <mba:forEach items="${ValueObject4}" var="Renewal" >
                            <Option>
                                <Content><mba:out value="${Renewal.description}"/></Content>
                                <Value><mba:out value="${Renewal.code}"/></Value>
                               
                            </Option>
                        </mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="93" Y="40" Width="200" Height="40" />                    
                </RENEWAL> 
                <!--  <RedeemAccountDisplay>
                    <Type>Display</Type>
                    <Content>Redeem Account No.</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="11" Y="120" Width="70" Height="40" />
                </RedeemAccountDisplay>-->
                
                
                <!--  <Redeem_Account>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                    <Option>
                              <Content>Select</Content>
                                
                            </Option>
                        
                        <mba:forEach items="${ValueObject1}" var="accounts" >
                            <Option>
                                <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
                                <Value><mba:out value="${accounts.accountNumber}"/></Value>
                               
                            </Option>
                        </mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="93" Y="80" Width="200" Height="40" />                    
                </Redeem_Account>  -->
                 <mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>  
              <INITOR_ID>
                    <Type>Custom</Type>
                    <Content>Redeem Account No.</Content>
                    <!--  <DataTypeName>160</DataTypeName>-->
                    <DataTypeName>160|SingleDisplay</DataTypeName>
                    <Data> 
                     <!--  <Content>${ACCIDX}</Content>-->
		            <mba:forEach items="${ValueObject1}" var="accounts">
		              <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>
		              <Value><mba:out value="${accounts.accountNumber}"/></Value>
		             </mba:forEach>
		                            
                    </Data>
                   
                </INITOR_ID>
                
                
                 <BalanceDisplay2>
					<Type>Display</Type>
					<Content>Account Balance :</Content>
					<Style>BalanceDisplayStyle</Style>
					<Frame X="15" Y="140" Width="100" Height="30" />
				</BalanceDisplay2>

				<SingleDisplay>
<Type>Display</Type>
<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="RowCount">
<mba:if test="${ACCIDX eq RowCount.index}">
<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
</mba:if>
<mba:if test="${ACCIDX eq null}">
<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
</mba:if>
</mba:forEach>
<Style>BalanceDisplayStyle</Style>
<Frame X="110" Y="140" Width="200" Height="30" />
</SingleDisplay>
                
                <PeriodDisplay>
		                    <Type>Display</Type>
		                    <Content>Period</Content>
		                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
		                    <Frame X="11" Y="160" Width="50" Height="30" />
		                </PeriodDisplay>
		                
		                 <depositDurationMonths>
		               <Type>Number</Type>
		               <Size>2</Size>
                       <Title></Title>
                       <Rqd></Rqd>
                       <Value></Value>
                    <Size></Size>
                        <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                         <PlaceHolder>Months</PlaceHolder>
		                    
		                     <Frame X="93" Y="165" Width="70" Height="30" />
		                </depositDurationMonths>  
		               
		                 <depositDurationDays>
				                     <Type>Number</Type>
				                     <Size>3</Size>
				                     <Title></Title>
				                     <Rqd></Rqd>
				                     <Value></Value>
				                     <Size></Size>
				                     <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
				                     <PlaceHolder>Days</PlaceHolder>
				                      <Frame X="172" Y="165" Width="50" Height="30" />
                </depositDurationDays>
				 
		                          <InstructTypeDisplay>
								<Type>Display</Type>
								<Content>Interest instructions</Content>
								<Style>FB_LocSrchGenViewTabBoldDisplay</Style>
								<Frame X="5" Y="200" Width="240" Height="40" />
							</InstructTypeDisplay>
			

							<InstructType>
								<Type word-wrap="True">RadioButton</Type>
								<Title></Title>
								<DisplayStyle>OBO</DisplayStyle> 
								<Options>
								    <mba:set  var="firstIndex" value="0"></mba:set>
									
										<Option>
											<Content>Reinvest</Content>
											<Value>CalculateInflow</Value>
											<Checked>1</Checked>											
										</Option>
										<Option>
											<Content>Redeem</Content>
											<Value>CalculateOutflow</Value>
																						
										</Option>
									
								</Options>
								<Style>CheckBoxTwo</Style>
								<Frame X="5" Y="216" Width="150" Height="200" />
							</InstructType>
                            
							
								<!--  <InstructTypeDisplay>
									<Type>Display</Type>
									<Content>
										Reinvest
									</Content>
									<Style>FMB_10.2.1_NormalDisplayStyle</Style>
									<Frame X="54" Y="201" Width="150" Height="40" />
								</InstructTypeDisplay>
								<InstructTypeDisplay>
									<Type>Display</Type>
									<Content>
										Redeem
									</Content>
									<Style>FMB_10.2.1_NormalDisplayStyle</Style>
									<Frame X="54" Y="234" Width="150" Height="40" />
								</InstructTypeDisplay>  -->
						
				                
				                <Inflow>
				                    <Type>Options</Type>
				                    <Title></Title>
				                    <Rqd></Rqd>
				                    <Options>
				                    <!-- <Option>
				                              <Content>Select</Content>
				                                
				                            </Option> -->
				                        
				                        <mba:forEach items="${ValueObject5}" var="inflow" >
				                            <Option>
				                                <Content><mba:out value="${inflow.description}"/></Content>
				                                <Value><mba:out value="${inflow.code}"/></Value>
				                               
				                            </Option>
				                        </mba:forEach>
				                    </Options>
				                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
				                    <Placeholder></Placeholder>
				                    <Frame X="160" Y="200" Width="110" Height="40" />                    
                </Inflow>

               
						                
						                <Outflow>
						                    <Type>Options</Type>
						                    <Title></Title>
						                    <Rqd></Rqd>
						                    <Options>
						                  <!--   <Option>
						                              <Content>Select</Content>
						                                
						                            </Option> -->
						                        
						                        <mba:forEach items="${ValueObject6}" var="outflow" >
						                            <Option>
						                                <Content><mba:out value="${outflow.description}"/></Content>
						                                <Value><mba:out value="${outflow.code}"/></Value>
						                               
						                            </Option>
						                        </mba:forEach>
						                    </Options>
						                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
						                    <Placeholder></Placeholder>
						                    <Frame X="160" Y="235" Width="110" Height="40" />                    
		                </Outflow>
  <Deposit_Account>
                    <Type>Custom</Type> 
                    <DataTypeName>Select Account</DataTypeName> 
                    <Data> 
                        <mba:forEach items="${ValueObject2}" var="accounts" varStatus="position">
            <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
            <Value><mba:out value="${accounts.accountNumber}"/></Value>
            </mba:forEach>
                        
                    </Data>
                    
                </Deposit_Account>  
                
               <%--  <Redeem_Account>
                    <Type>Custom</Type> 
                    <DataTypeName>Select Account</DataTypeName> 
                    <Data> 
                        <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
            <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
            <Value><mba:out value="${accounts.accountNumber}"/></Value>
            </mba:forEach>
                        
                    </Data>
                    
                </Redeem_Account> --%>
               
                <Confirm>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Continue</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
								<Target Action="Submit"></Target>
								<Frame X="115" Y="323" Width="70" Height="30" />
							</Confirm>

							
							    </Column1>
								    </Rec1>
            
            
   
          
    </SearchTransactionsFormGenericView>
  

           
            
                	<RequestId>
		<Type>HiddenDisplay</Type>
		<Content>FDR</Content>
	</RequestId>
                 
            
    
                                              
                                                                             
            
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
    
	
</FixedDeposit_Renewal>