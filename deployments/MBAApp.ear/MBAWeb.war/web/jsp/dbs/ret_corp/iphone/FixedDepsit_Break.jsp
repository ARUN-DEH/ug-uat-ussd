<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<FixedDepsit_Break>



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
        <Content>Break Fixed Deposit</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    <mba:favorite/>
    
    
       <mba:Help/>
   <!--   <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton > -->
    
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
					<Mode View="GenericView" X="9" Y="0" Width="300" Height="300" />
					<Rec1>
						<Frame X="9" Y="40" Width="300" Height="350" Style="" />
						<Column1>
            
            
            <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="400" Height="280" />
                </FirstHeaderImage>
               <!--  <FromAccountDisplay>
                    <Type>Display</Type>
                    <Content>Deposit A/c:</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="0" Width="100" Height="40" />
                </FromAccountDisplay>
                 -->
                
                <%-- <Deposit_Account>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                    
                        
                        <mba:forEach items="${ValueObject2}" var="accounts" >
                            <Option>
                                <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
                                <Value><mba:out value="${accounts.accountNumber}"/></Value>
                                <Selected><mba:if test="${cocd.defaultValue==true}">1</mba:if></Selected>
                            </Option>
                        </mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="-35" Width="150" Height="40" />                    
                </Deposit_Account> 
                --%>
				 
               
				 
				

                
                             
                  <AmountDisplay>
                    <Type>Display</Type>
                    <Content>Amount to be broken</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="58" Width="100" Height="30" />
                </AmountDisplay>
                
                <AMOUNT>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd>True</Rqd>
                    <Value></Value>
                    <Size>20</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <PlaceHolder>0.00</PlaceHolder>
                     <Frame X="90" Y="58" Width="100" Height="30" />
                </AMOUNT> 
                                                
                 <DateDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                     <Frame X="5" Y="95" Width="100" Height="30" />

                </DateDisplay>
                
                <DATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <DefDay> </DefDay>
                    <DefMonth> </DefMonth>
                    <DefYear></DefYear>                    
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                   <Frame X="90" Y="101" Width="100" Height="27" />
                </DATE>  
                
							<TransferDisplay>
								<Type>Display</Type>
								<Content>Transfer</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="129" Width="100" Height="40" />
							</TransferDisplay>
							<TransferDisplay>
								<Type>Display</Type>
								<Content>proceeds to</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="148" Width="100" Height="40" />
							</TransferDisplay>

							<TRANSFERTYPE>
								<Type word-wrap="True">RadioButton</Type>
								<Title></Title>
								  <DisplayStyle>C</DisplayStyle>
								<Options>
								    <mba:set  var="firstIndex" value="0"></mba:set>
									
										<Option>
											<Content>Account</Content>
											<Value>account</Value>
											<Checked>1</Checked>											
										</Option>
										<Option>
											<Content>Cheque</Content>
											<Value>cheque</Value>
																						
										</Option>
									
								</Options>
								<Style>CheckBoxTwo</Style>
								<Frame X="83" Y="109" Width="220" Height="80" />
							</TRANSFERTYPE>

							
								<!-- <TransferDisplay>
									<Type>Display</Type>
									<Content>
										Account
									</Content>
									<Style>FMB_10.2.1_NormalDisplayStyle</Style>
									<Frame X="136" Y="114" Width="150" Height="40" />
								</TransferDisplay>
								<TransferDisplay>
									<Type>Display</Type>
									<Content>
										Cheque
									</Content>
									<Style>FMB_10.2.1_NormalDisplayStyle</Style>
									<Frame X="136" Y="145" Width="150" Height="40" />
								</TransferDisplay> -->
								<!-- <DepositAccount>
                    <Type>Display</Type>
                    <Content>Account</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="155" Width="150" Height="40" />
                </DepositAccount>
                <DepositAccount>
                    <Type>Display</Type>
                    <Content>Number:</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="170" Width="150" Height="40" />
                </DepositAccount> -->
                
                <Deposit_Account>
                    <Type>Custom</Type> 
                    <DataTypeName>Select Account</DataTypeName> 
                    <Data> 
                        <mba:forEach items="${ValueObject2}" var="accounts" >
            <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
            <Value><mba:out value="${accounts.accountNumber}"/></Value>
            </mba:forEach>
                        
                    </Data>
                    
                </Deposit_Account>
                   <!--  <DEPSITACCOUNT>
                    <Type>Custom</Type> 
                    <DataTypeName>Select Account</DataTypeName> 
                    <Data> 
                        <mba:forEach items="${ValueObject1}" var="accounts" >
            <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
            <Value><mba:out value="${accounts.accountNumber}"/></Value>
            </mba:forEach>
                        
                    </Data>
                    
                </DEPSITACCOUNT> -->
                
                <mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>  
                <INITOR_ID>
                    <Type>Custom</Type>
                    <Content>Select Account</Content>
                   <!--   <DataTypeName>225</DataTypeName>-->
                     <DataTypeName>225|SingleDisplay</DataTypeName>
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
					<Frame X="15" Y="210" Width="100" Height="30" />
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
<Frame X="110" Y="210" Width="200" Height="30" />
</SingleDisplay>
              <%--   <DEPSITACCOUNT>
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
                    <Frame X="90" Y="120" Width="150" Height="40" />                    
                </DEPSITACCOUNT> --%> 
               
                <Confirm>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Continue</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
								<Target Action="Submit"></Target>
								<Frame X="110" Y="240" Width="70" Height="30" />
							</Confirm>

							<!-- <ButtonCancel>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Cancel</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>cancel_normal.png</ImgSrc>
								<Target Action="Back"></Target>
								<Frame X="75" Y="210" Width="70" Height="30" />
							</ButtonCancel> -->
							    </Column1>
								    </Rec1>
            
            
   
          
    </SearchTransactionsFormGenericView>
  

           
            
       
                
          
               
        
                                              
                                                                             
            
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
    
	
</FixedDepsit_Break>
