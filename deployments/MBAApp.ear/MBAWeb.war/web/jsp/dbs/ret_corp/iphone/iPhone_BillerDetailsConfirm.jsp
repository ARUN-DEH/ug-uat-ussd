<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="billerName" value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_NAME']}"/>
<c:set var="billersIndex"  value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_INDEX']}"/>
<c:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<c:set var="selectedBiller" value="${ValueObject5[billersIndex]}" ></c:set>	
	<c:set var ="fields" value="${fn:split(payeeFormat,':t')}" />
<iPhone_AddNewBillerDetalsConfirm>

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
    
    
    <SuccessPageForm_GenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="35" Width="300" height="${fn:length(fields)*31+380}"/>
        <Canvas>
            <Frame X="10" Y="45" Width="500" Height="${fn:length(fields)*31+380}" 
            Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="${fn:length(fields)*31+380}" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                <SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content>Biller Name:</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="0" Width="200" Height="60"/>
                </SuccessPage_ReferenceDisplay>
                
                <SuccessPage_ReferenceValueDisplay>
                    <Type>Display</Type>
                    <Content>${fn:split(billerName,delim)[0]}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="143" Y="0" Width="200" Height="60"/>
                </SuccessPage_ReferenceValueDisplay>
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="40" Width="320" Height="2" />
    			</seperator>  
                
                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>Biller Type:</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="30" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ChequeValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="BillerTypeDesc" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="143" Y="30" Width="200" Height="60"/>
                </SuccessPage_ChequeValueDisplay>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="75" Width="320" Height="2" />
    			</seperator>
                
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Nick Name:</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="60" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="BILLER_NICK_NAME" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="143" Y="60" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="115" Width="320" Height="2" />
    			</seperator>  
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Subscription Start Date:</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="110" Width="100" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="SUBSCRIPTION_DATE" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="143" Y="100" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="165" Width="320" Height="2" />
    			</seperator>
                
                
    			
        		<c:set var="YDISPLAY" value="150" />				
				<c:set var="YSEP" value="200" />
				<c:if test="${fn:length(fn:trim(payeeFormat))>0}" >
		
				<c:forEach items="${fields}" var="field" varStatus="i">
	                
	                <SuccessPage_ReasonDisplay>
	                    <Type>Display</Type>
	                    <Content>${fn:trim(fn:split(field,'|')[0])} :</Content>
	                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="${YDISPLAY }" Width="200" Height="60"/>
	                </SuccessPage_ReasonDisplay>
	                <c:set value="ConsumerCode${i.index}" var="fieldName"></c:set>
	                <SuccessPage_ReasonValueDisplay>
	                    <Type>Display</Type>
	                    <Content>${param[fieldName]}</Content>
	                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                   <Frame X="143" Y="${YDISPLAY }" Width="200" Height="60"/>
	                </SuccessPage_ReasonValueDisplay>
	                 <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="${YSEP }" Width="320" Height="2" />
    				</seperator>
        		<c:set var="YDISPLAY" value="${YDISPLAY+40}" />				
				<c:set var="YSEP" value="${YSEP+40}" />
	                
	        </c:forEach> 
        </c:if>  
                 <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Auto Pay Required:</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="185" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="AutoPayRequired" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="143" Y="185" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="235" Width="320" Height="2" />
    			</seperator>
    			
    			<mba:set var="autoPay" value="Yes"></mba:set>
				<mba:set var="autoPayRq" value="${cm.cache['AutoPayRequired']}"></mba:set>
				<mba:choose>
				<mba:when test="${autoPayRq eq autoPay}">
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Auto Pay Mode:</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="220" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="AutoPayMode" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="143" Y="220" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="265" Width="320" Height="2" />
    			</seperator>
    			
    			<mba:set var="autoPayMode" value="Limit Amount"></mba:set>
				<mba:set var="autoPayM" value="${cm.cache['AutoPayMode']}"></mba:set>
				<mba:choose>
				<mba:when test="${autoPayM eq autoPayMode}">
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Limit Amount:</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="250" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="BILLER_LIMIT_AMOUNT" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="143" Y="250" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="295" Width="320" Height="2" />
    			</seperator>
                </mba:when>
                </mba:choose>
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Debit Account:</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="280" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="DebitAccount" object="cache" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="143" Y="280" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="325" Width="320" Height="2" />
    			</seperator>
                </mba:when>
                </mba:choose>
                                     
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
                
    			
    <NewATMPinRequestTxnPasswordBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_AccountTransfer_TxnPasswordGenericBGImage</Style>
    </NewATMPinRequestTxnPasswordBGImage>
    
    <mba:authorization/>
    
    
  <ButtonCancel>
        			<Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                   <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
					<ImgSrc>greyButtonRechargeMobile.png</ImgSrc>

                    <Target Action="Back">iPhone_RegBillersList</Target>
              
                </ButtonCancel>      
                
                <Submit>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit</Value>
                    <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    
                    
                   
                </Submit>     
                
                
    <BILLER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>${fn:split(billerName,delim)[2] }</Content>
	</BILLER_TYPE>
	<BILLER_ID>
		<Type>HiddenDisplay</Type>
		<Content>${fn:split(billerName,delim)[1] }</Content>
	</BILLER_ID>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
    </iPhone_AddNewBillerDetalsConfirm>