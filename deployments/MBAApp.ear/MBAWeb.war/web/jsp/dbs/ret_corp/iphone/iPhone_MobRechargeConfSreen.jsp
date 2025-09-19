<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="Service"  value="${requestScope['UI_CACHE_MANAGER'].cache['ServiceProvider']}" />
<c:set var="Mode"  value="${requestScope['UI_CACHE_MANAGER'].cache['RechargeMode']}" />
<c:set var="CCircle"  value="${requestScope['UI_CACHE_MANAGER'].cache['Circle']}" />
<c:set var="Account"  value="${requestScope['UI_CACHE_MANAGER'].cache['DEBIT_ACC']}" />
<c:set var="delim" value="|" scope="request"></c:set>

<iPhone_MobRechargeConfSreen>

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
	        <Content>Recharge Mobile</Content>
	        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	    </DashBoard_MainHeaderDisplay>
	    
	    
	    <DashBoard_HelpButton>
	        <Type>Button</Type>
	        <DisplayType>Image</DisplayType>
	        <Value></Value>
	        <Style>FMB_10.2.1_LoginPage_SwitchUserButton</Style>
	        <ImgSrc>faq_btn.png</ImgSrc>
	        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
	    </DashBoard_HelpButton >
		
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
    	        <Mode View="GenericView" X="5" Y="50" Width="300" height="200"/>
    	        <Canvas>
    	            <Frame X="10" Y="50" Width="300" Height="200"
    	            Style=""/>
    	            <Column1>
    	                
    	                <GenericViewBackgroundImage>
    	                    <Type>Image</Type>
    	                    <ImgSrc>bg1.png</ImgSrc>
    	                    <AltText>Secure Lock</AltText>
    	                    <Frame X="0" Y="0" Width="300" Height="155" />
    	                    <Style>LockImageStyle</Style>
    	                </GenericViewBackgroundImage>
    
			 <Mobno>
				<Type>Display</Type>
				<Content>Mobile Number</Content>
				<Style>10.2.1_TransactionList_HeaderLabel</Style>
				<Frame X="15" Y="-15" Width="200" Height="60"/>
			 </Mobno>

			<Mobno>
				<Type>Display</Type>
				<Content><mba:out name="Mobno" object="cache" /></Content>
				<Style>10.2.1_TransactionList_HeaderLabel</Style>
				<Frame X="155" Y="-15" Width="200" Height="60"/>
			</Mobno>

			<seperator>
				<Type>Image</Type>
				<ImgSrc>seperator.png</ImgSrc>
				<AltText></AltText>
				<Style></Style>
				<Frame X="0" Y="30" Width="320" Height="2" />
			</seperator>

			<ServiceProvider>
				<Type>Display</Type>
				<Content>Service Provider</Content>
				<Style>10.2.1_TransactionList_HeaderLabel</Style>
				<Frame X="15" Y="15" Width="200" Height="60"/>
			</ServiceProvider>

			<ServiceProvider>
				<Type>Display</Type>
				<Content>${fn:split(Service,delim)[0] } </Content>   
				<Style>10.2.1_TransactionList_HeaderLabel</Style>
				<Frame X="155" Y="15" Width="200" Height="60"/>
			</ServiceProvider>
			<seperator>
				<Type>Image</Type>
				<ImgSrc>seperator.png</ImgSrc>
				<AltText></AltText>
				<Style></Style>
				<Frame X="0" Y="60" Width="320" Height="2" />
			</seperator>

   
   
			<RchMode>
				<Type>Display</Type>
				<Content>Recharge Mode</Content>
				<Style>10.2.1_TransactionList_HeaderLabel</Style>
				<Frame X="15" Y="45" Width="200" Height="60"/>
			</RchMode>

			<RchMode>
				<Type>Display</Type>
				<Content>${fn:split(Mode,delim)[0] } </Content>
				<Style>10.2.1_TransactionList_HeaderLabel</Style>
				<Frame X="155" Y="45" Width="200" Height="60"/>
			</RchMode>
			<seperator>
				<Type>Image</Type>
				<ImgSrc>seperator.png</ImgSrc>
				<AltText></AltText>
				<Style></Style>
				<Frame X="0" Y="90" Width="320" Height="2" />
			</seperator>


			

			<DebitAccount>
				<Type>Display</Type>
				<Content>Debit Account</Content>
				<Style>10.2.1_TransactionList_HeaderLabel</Style>
				<Frame X="15" Y="75" Width="200" Height="60"/>
			</DebitAccount>

			<DebitAccount>
				<Type>Display</Type>
				<Content>${fn:split(Account,delim)[0] } </Content>
				<Style>10.2.1_TransactionList_HeaderLabel</Style>
				<Frame X="155" Y="75" Width="200" Height="60"/>
			</DebitAccount>

			<seperator>
				<Type>Image</Type>
				<ImgSrc>seperator.png</ImgSrc>
				<AltText></AltText>
				<Style></Style>
				<Frame X="0" Y="120" Width="320" Height="2" />
			</seperator>

			<Amount>
				<Type>Display</Type>
				<Content>Amount</Content>
				<Style>10.2.1_TransactionList_HeaderLabel</Style>
				<Frame X="15" Y="105" Width="200" Height="60"/>
			</Amount>
			
           <HomeCurr>
				<Type>Display</Type>
				<Content><mba:out name="HOME_CURRENCY" object="cache"/></Content>
				<Style>FMB_10.2.1_NormalDisplayStyle</Style>
				<Frame X="155" Y="115" Width="60" Height="40" />
			</HomeCurr>
			
			<Amount>
				<Type>Display</Type>
				<Content><mba:out name="ENTRY_AMT" object="cache" /></Content>
				<Style>10.2.1_TransactionList_HeaderLabel</Style>
				<Frame X="187" Y="105" Width="200" Height="60"/>
			</Amount>
		
   
                          </Column1>
			 	        </Canvas>
	    </SuccessPageForm_GenericView>

   </Segment>
         </Segments>
        </TransactionConfirmationSegment>
   
   
    
       <mba:authorization/>
    
    
    <HiddenHead>
    	    		<Type>HiddenDisplay</Type>
    	    		<Content>Recharge Mobile2</Content>
    	    </HiddenHead>
    	    <MB_TXN_TYPE>
    	    		<Type>HiddenDisplay</Type>
    	    		<Content></Content>
    	    </MB_TXN_TYPE>
  
  	    
    	    <CancelRq>
    	        <Type>Button</Type>
    	        <DisplayType>Image</DisplayType>
    	        <Value>Cancel</Value>
    	        <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
            <Style>Transaction_Confirmation_Button_Cancel</Style>
    	        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
    	        <Target Action="Back">iPhone_DashboardPage</Target>
    	    </CancelRq>
    	    <SubmitRecharge>
    	        <Type>Button</Type>
    	        <DisplayType>Image</DisplayType>
    	        <Value>Submit</Value>
    	        <Frame X="90" Y="0" Width="60" Height="30" Style=""/>
	    <Style>Transaction_Confirmation_Button_Submit</Style>
    	        <ImgSrc>go_normal.png</ImgSrc>
    	        <Target Action="Submit"></Target>
    	    </SubmitRecharge>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_MobRechargeConfSreen>
