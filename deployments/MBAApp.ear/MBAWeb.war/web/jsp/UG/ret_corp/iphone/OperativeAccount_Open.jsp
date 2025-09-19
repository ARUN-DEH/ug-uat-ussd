<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<OperativeAccount_Open>
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader>
    
    <LogOut>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Right</Alignment>
        <Title>Logout</Title>
        <ImgSrc>logout_plain.png</ImgSrc>
        <Target Action="Logout">iPhone_LoginTabRq.xml</Target>
        <Style>10.2.1_LogoutButtonStyle</Style>
    </LogOut>
    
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
        <Content>Open Operative Account</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/> 
    <mba:favorite/>
    
   
    
    <Link_Credit_Card_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="15" Width="300" height="390"/>
        <Rec1>
            <Frame X="10" Y="15" Width="300" Height="390"
            Style=""/>
            <Column1>

                <Card_No_Display>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="20" Width="200" Height="60"/>
                </Card_No_Display>
                
                <PROCESS_DATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <Rqd>True</Rqd>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="150" Y="35" Width="150" Height="30"/>
                </PROCESS_DATE>
                
               
                
                <Mail_Address_Display>
                    <Type>Display</Type>
                    <Content>Minimum Opening Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="70" Width="150" Height="60"/>
                </Mail_Address_Display>
                
                <USERENTEREDAMOUNT>
                    <Type>Number</Type>
                    <Title></Title>
                     <Rqd>True</Rqd>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="85" Width="150" Height="30"/>
                    <Size>10</Size>
                    <PlaceHolder>0.00</PlaceHolder>
                </USERENTEREDAMOUNT>
                
               
                
                <AccountOpeningDate_Display>
                    <Type>Display</Type>
                    <Content>Currency</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="120" Width="200" Height="60"/>
                </AccountOpeningDate_Display>
                
                <USERCHOSENCURRENCY>
                    <Type>Options</Type>
                    <Title></Title>                  
                    <Options>
					
					<mba:forEach items="${ValueObject5}" var="currency">
						<Option>
						<Content><mba:out value="${currency.description}" /></Content>
						<Value><mba:out value="${currency.description}" />|<mba:out value="${currency.code}"/></Value>
						</Option>
					</mba:forEach>
					
					</Options>
					
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="150" Y="90" Width="150" Height="40"/>
                </USERCHOSENCURRENCY>
                
                
                <mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>  
               <INITOR_ID>
                    <Type>Custom</Type>
                      <Content>Select Account</Content>
                    <!--  <DataTypeName>185</DataTypeName>-->
                      <DataTypeName>185|SingleDisplay</DataTypeName>
                    <Data>
                      <!--  <Content>${ACCIDX}</Content>-->
                       <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
            			<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>
            			<Value><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Value>
            			</mba:forEach>
                        
                    </Data>
                    
                </INITOR_ID>
                
                 <BalanceDisplay2>
					<Type>Display</Type>
					<Content>Account Balance :</Content>
					<Style>BalanceDisplayStyle</Style>
					<Frame X="15" Y="202" Width="100" Height="30" />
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
<Frame X="110" Y="202" Width="200" Height="30" />
</SingleDisplay>
                
                
                <Branch_Display>
                    <Type>Display</Type>
                    <Content>Operative Branch</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="220" Width="200" Height="60"/>
                </Branch_Display>
                
                <OPERATIVEBRANCH>
                    <Type>Options</Type>
                    <Title></Title>                   
                    <Options>
                        		<mba:forEach items="${ValueObject7}" var="branch">				
								<Option>				
								<Content><mba:out value="${branch.branchName}" /></Content>
								<Value><mba:out value="${branch.branchName}" />|<mba:out value="${branch.branchId}"/></Value>
								</Option>
								</mba:forEach>
                        
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="150" Y="190" Width="150" Height="40"/>
                </OPERATIVEBRANCH>
                
              
                
                <Renew_Display>
                    <Type>Display</Type>
                    <Content>Personal Details</Content>
                    <Style>FB_LocSrchGenViewTabBoldDisplay</Style>
                    <Frame X="15" Y="260" Width="200" Height="60"/>
                </Renew_Display>
                
                <TransferProceed_Display>
                    <Type>Display</Type>
                    <Content>Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="300" Width="200" Height="60"/>
                </TransferProceed_Display>
                
                <USERNAME>
                    <Type>Text</Type>
                    <Title></Title>
                    <Size>15</Size>
                    <Value><mba:out object="cache" name="USER_NAME"/></Value>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="315" Width="150" Height="30"/>
                </USERNAME>        
                
                
               <Address_Display>
                    <Type>Display</Type>
                    <Content>Address</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="350" Width="200" Height="60"/>
                    
                </Address_Display>               
                
                
              
               </Column1>
                </Rec1>
                </Link_Credit_Card_GenericView>
                
                
                <ADDRESS>
                    <Type>TextArea</Type>
                    <Title></Title>
                    <Style>TextArea_RMMails_Operative</Style>
                    <Frame X="150" Y="365" Width="10" Height="5"/> 
                    <Size>150</Size>
                    <TRows>5</TRows>
					<TCols>30</TCols>	
                </ADDRESS>
                
               
                <Link_Credit_Card_GenericView1 border="0">
        <Type>Table</Type>
        <Style></Style>
                <Mode View="GenericView" X="5" Y="465" Width="300" height="200"/>
       			 <Canvas1>
            <Frame X="10" Y="465" Width="300" Height="200"
            Style=""/>
            <Column1>
                
                
                <City_Display>
                    <Type>Display</Type>
                    <Content>City</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="0" Width="150" Height="60"/>
                </City_Display>
                
                <CITY>                                       
                     <Type>Text</Type>
                    <Title></Title>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="15" Width="150" Height="30"/>
                    <Size>20</Size>
                </CITY>
                
               
               
                
                <Postal_Display>
                    <Type>Display</Type>
                    <Content>Postal Code</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="50" Width="200" Height="60"/>
                </Postal_Display>
                
                <PINCODE>
                    <Type>Text</Type>
                    <Title></Title>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="65" Width="150" Height="30"/>
                    <Size>10</Size>
                </PINCODE>
                
               
                
               
                
                <Country_Display>
                    <Type>Display</Type>
                    <Content>Country</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>                    
                    <Frame X="15" Y="100" Width="200" Height="60"/>
                </Country_Display>
                
                <COUNTRY>
                    <Type>Text</Type>                    
                    <Rqd>True</Rqd>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="115" Width="150" Height="30"/>
                    <Size>20</Size>
                </COUNTRY>
                
               
                
                     
                <Confirm>
                
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>
                    <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="130" Y="170" Width="60" Height="30"/>
                </Confirm>
             
            </Column1>
        </Canvas1>
        
        
    </Link_Credit_Card_GenericView1>
	
	
	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	

</OperativeAccount_Open>