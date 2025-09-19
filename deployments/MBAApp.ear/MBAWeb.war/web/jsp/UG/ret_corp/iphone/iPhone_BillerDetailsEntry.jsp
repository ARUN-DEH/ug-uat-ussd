<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="billersIndex"  value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_INDEX']}"/>
<c:set var="billerName"  value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_NAME']}" />
<c:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>
 <c:set var="selectedBiller" value="${ValueObject5[billersIndex]}" ></c:set>	
<c:set var ="fields" value="${fn:split(payeeFormat,':t')}" />
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<iPhone_AddNewBillerDetalsEntry>
    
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
        <Content>Add Biller</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    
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
        <Mode View="GenericView" X="5" Y="40" Width="300" height="${fn:length(fields)*41+440}"/>
        <Canvas>
            <Frame X="10" Y="40" Width="300" Height="${fn:length(fields)*41+440}"
            Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="${fn:length(fields)*41+440}" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                <SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content>Biller Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="-10" Width="200" Height="60"/>
                </SuccessPage_ReferenceDisplay>
                
                <SuccessPage_ReferenceValueDisplay>
                    <Type>Display</Type>
                    <Content>${fn:split(billerName,delim)[0] }</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="143" Y="-8" Width="200" Height="60"/>
                </SuccessPage_ReferenceValueDisplay>
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="40" Width="320" Height="2" />
    			</seperator>
                
                <SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content>Biller Type</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="30" Width="200" Height="60"/>
                </SuccessPage_ReferenceDisplay>
                
                <BILLER_TYPE_DESC>
                    <Type>Display</Type>
                    <Content><mba:out name="BillerTypeDesc" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="143" Y="28" Width="200" Height="60"/>
                </BILLER_TYPE_DESC>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="75" Width="320" Height="2" />
    			</seperator>
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Nick Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="65" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                <BILLER_NICK_NAME>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd>True</Rqd>
                    <Size></Size>
                    <Value></Value>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
                    <Placeholder></Placeholder>
                    <Frame X="143" Y="83" Width="135" Height="27"/>
                </BILLER_NICK_NAME>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="115" Width="320" Height="2" />
    			</seperator>
                <SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content>Subscription Start Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="110" Width="100" Height="60"/>
                </SuccessPage_ReferenceDisplay>
                
                
               <SUBSCRIPTION_DATE>
                     <Type>Date</Type>
					<Title></Title>
					<Rqd>True</Rqd>
					<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
					<Placeholder></Placeholder>
                    <Frame X="143" Y="123" Width="90" Height="35"/>

                </SUBSCRIPTION_DATE>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="165" Width="320" Height="2" />
    			</seperator>
                              
              <c:set var="YDISPLAY" value="150" />
				<c:set var="YTEXT" value="170" />
				<c:set var="YSEP" value="205" />
				<c:if test="${fn:length(fn:trim(payeeFormat))>0}" >
				
				<c:forEach items="${fields}" var="field" varStatus="i"> 
	                
	                <SuccessPage_ReasonDisplay>
	                    <Type>Display</Type>
	                    <Content>${fn:split(field,'|')[0]}</Content>
	                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
	                    <Frame X="15" Y="${YDISPLAY }" Width="200" Height="60"/>
	                </SuccessPage_ReasonDisplay>
	                
	                
	                <ConsumerCode${i.index}>
	                    <Type>Text</Type>
	                    <Title></Title>
	                    <Rqd>True</Rqd>
	                    <Size></Size>
                        <Value></Value>
	                    <Size>${fn:split(field,'|')[2]}</Size>
	                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
	                    <Placeholder></Placeholder>
	                    <Frame X="143" Y="${YTEXT }" Width="135" Height="27"/>
	                </ConsumerCode${i.index}>
	                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="${YSEP }" Width="320" Height="2" />
    			</seperator>
	            <c:set var="YDISPLAY" value="${YDISPLAY+40}" />
				<c:set var="YTEXT" value="${YTEXT+40}" />
				<c:set var="YSEP" value="${YSEP+40}" />
	     </c:forEach>   
     </c:if>        
     
     
     <mba:set var="billerType" value="${cm.cache['BILLER_TYPE']}"></mba:set>
	<mba:choose>
	<mba:when test="${billerType eq 'SN' or billerType eq SN }">	
	
	
	<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Auto Pay Required</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="${YDISPLAY }" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
	
				<AutoPay>
                    <Type>Display</Type>
                    <Content>No</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                     <Frame X="143" Y="${YTEXT-6}" Width="135" Height="35"/>
                </AutoPay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="${YSEP }" Width="320" Height="2" />
    			</seperator>
    			
                <c:set var="YDISPLAY" value="${YDISPLAY+40}" />
				<c:set var="YTEXT" value="${YTEXT+40}" />
				<c:set var="YSEP" value="${YSEP+40}" />
	<AUTOPAY>
		<Type>HiddenDisplay</Type>
		<Content>N</Content>
	</AUTOPAY>
	</mba:when>
	</mba:choose>
	
	 
	 <c:set var="YTEXT" value="${YTEXT-40}" />
	
	
	<mba:set var="billerType" value="${cm.cache['BILLER_TYPE']}"></mba:set>
	<mba:choose>
	<mba:when test="${billerType eq 'SP' or billerType eq SP or  billerType eq 'SB' or billerType eq SB}">	
	
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Auto Pay Required</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="${YDISPLAY }" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
     			
     		   <AUTOPAY>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                       <mba:forEach items="${ValueObject6}" var="cocd" >
								  <Option>
		                                 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
  							</Option>
  							</mba:forEach>                        
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                   <Placeholder>Select</Placeholder>                   
                    <Frame X="143" Y="${YTEXT }" Width="135" Height="35"/>
                </AUTOPAY>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="${YSEP }" Width="320" Height="2"/>
    			</seperator>
    			
    			<c:set var="YDISPLAY" value="${YDISPLAY+40}" />
				<c:set var="YTEXT" value="${YTEXT+40}" />
				<c:set var="YSEP" value="${YSEP+40}" />
				
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Auto Pay Mode</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="${YDISPLAY }" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <AUTO_PAY_MODE>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                        <Option>
								<Content>Select</Content>
								<Value>-1</Value>
								<Selected>1</Selected>
			            </Option>
			         <mba:forEach items="${ValueObject7}" var="cocd" >
						 <Option>
		                                 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
  						 </Option>
  					 </mba:forEach>
                        
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="143" Y="${YTEXT }" Width="135" Height="35"/>
                </AUTO_PAY_MODE>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="${YSEP }" Width="320" Height="2"/>
    			</seperator>
                
                <c:set var="YDISPLAY" value="${YDISPLAY+40}" />
				<c:set var="YTEXT" value="${YTEXT+40}" />
				<c:set var="YSEP" value="${YSEP+40}" />
				
     			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Limit Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="${YDISPLAY }" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                
                <BILLER_LIMIT_AMOUNT>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
                    <Placeholder>Rs</Placeholder>
                    <Frame X="143" Y="${YTEXT+40 }" Width="135" Height="27"/>
                </BILLER_LIMIT_AMOUNT>
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="${YSEP }" Width="320" Height="2"/>
    			</seperator>
                
                <c:set var="YDISPLAY" value="${YDISPLAY+40}" />
				<c:set var="YTEXT" value="${YTEXT+40}" />
				<c:set var="YSEP" value="${YSEP+40}" />

                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Debit Account</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="${YDISPLAY }" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <DEBIT_ACCOUNT>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                       	<Option>
					 		<Content>Select</Content>
					 		<Value>-1</Value>
					 	</Option>
				  	<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
						<Option>
								<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
			               		<Style>titleLeftDisplay_Expands</Style>
			               		<Value><mba:out value="${accounts.accountNumber}"/>|<mba:out value="${accounts.accountType}"/>|<mba:out value="${accounts.bankCode}"/>|<mba:out value="${accounts.branchCode}"/>|<mba:out value="${accounts.currencyCode}"/>|<mba:out value="${accounts.accountNickName}"/></Value>
						</Option>	
				 	</mba:forEach>
                        
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="143" Y="${YTEXT }" Width="135" Height="35"/>
                </DEBIT_ACCOUNT>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="${YSEP }" Width="320" Height="2"/>
    			</seperator>
    			
    			<c:set var="YDISPLAY" value="${YDISPLAY+40}" />
				<c:set var="YTEXT" value="${YTEXT+40}" />
				<c:set var="YSEP" value="${YSEP+40}" />
				
                </mba:when>
                </mba:choose>
                <Continue>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    
                     <Frame X="145" Y="${YTEXT+60 }" Width="80" Height="30" />
                </Continue>
                
                <SuccessPage_StopButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back">iPhone_PaymentMenu</Target>
                   <Frame X="55" Y="${YTEXT+60 }" Width="80" Height="30" />
                </SuccessPage_StopButton>
                
                
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView> 	
	<AUTO_PAY_REQUIRED>
		<Type>HiddenDisplay</Type>
		<Content>N</Content>
	</AUTO_PAY_REQUIRED>
	<BILLER_NAME>
	<Type>HiddenDisplay</Type>
		<Content>${billerName}</Content>
	</BILLER_NAME>	 
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</iPhone_AddNewBillerDetalsEntry>