<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<DemandDraft>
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
     
          <mba:mbparam/>
    
    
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
        <Content>Request Demand Draft</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:favorite/>
    
       
     <mba:Help/> 
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>                 
   
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="35" Width="300" height="400"/>
        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="400" Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="200" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                   <DemandDraft_Data>
		     <Type>Custom</Type>
		      <Data>
	      <Content><mba:out name="Lookuppage" object="cache" /></Content>  
		   </Data>
	      </DemandDraft_Data>
	      
	        <mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>  
                <INITOR_ID>
                    <Type>Custom</Type> 
                    <Content>Select Account</Content>
                   <!--   <DataTypeName>5</DataTypeName>-->
                     <DataTypeName>35|SingleDisplay</DataTypeName>
                    <Data> 
                     <!--  <Content>${ACCIDX}</Content>-->
                        <mba:forEach items="${ValueObject1}" var="accounts" >
            		<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>
            		<Value><mba:out value="${accounts.accountNumber}"/>|<mba:out value="${accounts.currencyCode}"/></Value>
            		</mba:forEach>
                    </Data>
                    
                </INITOR_ID>

<BalanceDisplay2>
					<Type>Display</Type>
					<Content>Account Balance :</Content>
					<Style>BalanceDisplayStyle</Style>
					<Frame X="15" Y="22" Width="100" Height="30" />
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
<Frame X="110" Y="22" Width="200" Height="30" />
</SingleDisplay>


                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Beneficiary Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <!--<Frame X="15" Y="-10" Width="200" Height="60"/>-->
                    <Frame X="15" Y="25" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                <BENIF_NAME>
                    <Type>Text</Type>
                    <Value><mba:out name="BENIF_NAME" object="cache" /></Value>
			  		<Size><mba:out name="NAME_SIZE" object="cache" /></Size>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField2</Style>
                   <!-- <Frame X="170" Y="10" Width="200" Height="60"/>-->
                  <Frame X="135" Y="45" Width="150" Height="30"/>
            
                </BENIF_NAME>

  
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content>Payable at (City)</Content>
			  		<Style>10.2.1_TransactionList_HeaderLabel</Style>
                   <Frame X="15" Y="65" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay>
                
                <CITY>
                    <Type>Text</Type>
                    <Value><mba:out name="CITY" object="cache" /></Value>
                    <Size><mba:out name="CITY_SIZE" object="cache" /></Size>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField2</Style>
                     <Frame X="135" Y="80" Width="150" Height="30"/>
                    
                    
                </CITY>
                

                
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="100" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                <AMOUNT>
                    <Type>Number</Type>
                    <Value><mba:out name="AMOUNT" object="cache" /></Value>
                    <Size><mba:out name="AMOUNT_SIZE" object="cache" /></Size>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField2</Style>
                    <PlaceHolder>0.00</PlaceHolder>
                    <Frame X="135" Y="115" Width="150" Height="30"/>
                </AMOUNT>
                

                
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content>Branch</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="135" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay>
                
                
                
                <BRANCH>
                    <Type>Text</Type>
                    <Value><mba:out name="BRANCH_NAME" object="cache" /></Value>
                    <Size><mba:out name="BRANCH_SIZE" object="cache" /></Size>
			  <Style>FMB_10.2.1_ReportLostCardTxnPwdField2</Style>
                    <Frame X="135" Y="150" Width="80" Height="30"/>
                </BRANCH>
                
                
                         
                
                <lookup>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Look up</Value>
                    <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="220" Y="150" Width="65" Height="30"/>
                </lookup>

          
            
            <Confirm>
                 <Type>Button</Type>
                 <DisplayType>Image</DisplayType>
       			 <Value>Continue</Value>
       			 <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
       			 <ImgSrc>go_normal.png</ImgSrc>
       			 <Target Action="Submit"></Target>
       			 <Frame X="130" Y="210" Width="60" Height="30"/>
    		</Confirm>
            
          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>

<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	

</DemandDraft>
