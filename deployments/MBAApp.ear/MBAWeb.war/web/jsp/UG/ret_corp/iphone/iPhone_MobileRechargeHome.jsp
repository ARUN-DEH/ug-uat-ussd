<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<iPhone_MobileRecharge>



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
        <Content>Account Transfer</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
       
     <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >
    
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
                  <Mode View="GenericView" X="10" Y="50" Width="300" Height="330"/>
                  <Rec1>
               <Frame X="10" Y="50" Width="300" Height="330" Style=""/>
               <Column1>
                
                 <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="255" />
                </FirstHeaderImage> 
               
		<Mobno>
			<Type>Display</Type>
			<Content>Mobile Number</Content>
			<Style>FMB_10.2.1_NormalDisplayStyle</Style>
			<Frame X="5" Y="5" Width="100" Height="40" />
		</Mobno>

		<Mobno>
				<Type>Number</Type>
			<Rqd>True</Rqd>
			<Size></Size>
			<Value></Value>
			<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
			<Placeholder></Placeholder>
			<Frame X="135" Y="10" Width="155" Height="27" />
		</Mobno>


		<ServiceProvider>
			<Type>Display</Type>
			<Content>Service Provider</Content>
			<Style>FMB_10.2.1_NormalDisplayStyle</Style>
			<Frame X="5" Y="45" Width="100" Height="30" />
		</ServiceProvider>
                
		<ServiceProvider>
			<Type>Options</Type>
			<Title></Title>
			<Rqd>True</Rqd>
			<Options>
			<Option>
			<Content>Select</Content>
			<Value>-1</Value>
			</Option>
			<mba:out name="ServiceProviderDropDown" object="cache"/>
			</Options>
			<Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
			<Placeholder></Placeholder>
			<ValidationEnabled>False</ValidationEnabled>
			<Frame X="135" Y="5" Width="155" Height="35" />
		</ServiceProvider>

				
		<RechargeMode>
			<Type>Display</Type>
			<Content>Recharge Mode</Content>
			<Style>FMB_10.2.1_NormalDisplayStyle</Style>
			<Frame X="5" Y="80" Width="100" Height="30" />
		</RechargeMode>

		  <RechargeMode>
			<Type>Options</Type>
			<Title></Title>
			<Rqd>True</Rqd>
			<Options>
			<Option>
			<Content>Select</Content>
			<Value>-1</Value>
			</Option>
			<mba:out name="RechargeModesDropdown" object="cache"/>
			</Options>
			<Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
			<Placeholder></Placeholder>
			<ValidationEnabled>False</ValidationEnabled>
			<Frame X="135" Y="45" Width="155" Height="35" />
		</RechargeMode>   
		
		    <mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>
    
   			 <INITOR_ID>
               	<Type>Custom</Type> 
               	<Content>Select Account</Content>
               	<DataTypeName>165</DataTypeName>
              	<Data>
					<Content>${ACCIDX}</Content>
	          		<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
						<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
						<Value><mba:out value="${position.index}"/></Value>
					</mba:forEach>
				</Data>
			</INITOR_ID>   
			    
			 <BalanceDisplay2>
				<Type>Display</Type>
				<Content>Account Balance :</Content>
				  <Style>FMB_10.2.1_NormalDisplayStyle</Style> 
				 <!-- <Style>BalanceDisplayStyle</Style> -->
				  <Frame X="5" Y="135" Width="100" Height="30" />  
			</BalanceDisplay2>
			
			  <BalanceValue2>
				<Type>Display</Type>
					<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="RowCount">
						<mba:if test="${ACCIDX eq RowCount.index}">
							<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
						</mba:if>
						<mba:if test="${ACCIDX eq null}">
							<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
						</mba:if>
					</mba:forEach>
				 <!--  <Style>BalanceDisplayStyle</Style>  -->
				  <Style>FMB_10.2.1_NormalDisplayStyle</Style> 
				<Frame X="135" Y="132" Width="155" Height="35" />
			</BalanceValue2>   
			
	  		
		<ENTRY_AMT>
			<Type>Display</Type>
			<Content>Amount</Content>
			<Style>FMB_10.2.1_NormalDisplayStyle</Style>
			<Frame X="5" Y="160" Width="140" Height="40" />
		</ENTRY_AMT>


		<HomeCurr>
			<Type>Display</Type>
			<Content><mba:out name="HOME_CURRENCY" object="cache"/></Content>
			<Style>FMB_10.2.1_NormalDisplayStyle</Style>
			<Frame X="108" Y="160" Width="60" Height="40" />
		</HomeCurr>


		<ENTRY_AMT>
			<Type>Number</Type>
			<Rqd>True</Rqd>
			<Value></Value>
			<Size></Size>
			<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
			<Placeholder>0.00</Placeholder>
			<Frame X="135" Y="167" Width="150" Height="30" />
		</ENTRY_AMT>   

		<continueRecharge>
			<Type>Button</Type>
			<DisplayType>Image</DisplayType>
			<Value>Continue</Value>
			<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
			<ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
			<Target Action="Submit"></Target>
			<Frame X="115" Y="215" Width="70" Height="27" />
		</continueRecharge>

		</Column1>

            
        </Rec1>
          
    </SearchTransactionsFormGenericView>  
    
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
    
	
</iPhone_MobileRecharge>
