<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<%@ page buffer="128kb" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<iPhone_IMPSIFSCFundsTransfer>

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
        <Content>Using IFSC and Account No</Content>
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
   
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="40" Width="300" height="250"/>
        <Canvas>
            <Frame X="10" Y="40" Width="300" Height="250"
            Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="230" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                 <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>From</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="-15" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                 <mba:set var="acct" value="${cfn:split(cm.cache['account'],'|')}"/>
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                     <Content><mba:out value="${acct[0]}" entity="ACCOUNTID"/></Content>
                    <!--Content>${fn:maskAccount(acct)}</Content-->
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="-15" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay>  
                
                <%-- <mba:set var="acct" value="${cm.cache['AcctID']}"/>
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                     <Content><mba:out value="${cm.cache['AcctID']}" entity="ACCOUNTID"/></Content>
                    <!--Content>${fn:maskAccount(acct)}</Content-->
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="-15" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay> --%>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="30" Width="320" Height="2" />
    			</seperator>
                
                
                
                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>Beneficiary IFSC</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ChequeValueDisplay>
                    <Type>Display</Type>
                    <Content>${param.IFSCCode }</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="15" Width="200" Height="60"/>
                </SuccessPage_ChequeValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="60" Width="320" Height="2" />
    			</seperator>
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Beneficiary Account No</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="45" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>                
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${param.BNF_ACCT_NUMBER}" entity="ACCOUNTID"/></Content>
                    <!-- <Content>${fn:maskAccount(param.BNF_ACCT_NUMBER)}</Content> -->
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="45" Width="285" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="90" Width="320" Height="2" />
    			</seperator>
                
               <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${fn:formatNumber(param.ENTRY_AMT) }"/> INR</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="75" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="120" Width="320" Height="2" />
    			</seperator>
                
                 <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="105" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>${fn:getCurDate(cm) }</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="105" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="150" Width="320" Height="2" />
    			</seperator>
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="135" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>${Remarks}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="135" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                               
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    

  
    

    
   
    
    <NewATMPinRequestTxnPasswordBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_AccountTransfer_TxnPasswordGenericBGImage5</Style>
    </NewATMPinRequestTxnPasswordBGImage>
    <!-- 
    <NewATMPinRequestTransactionPasswordDisplay>
        <Type>Display</Type>
        <Content>Enter Transaction Password:</Content>
        <Style>FMB_10.2.1_ReportLostCardTxnPwdDisplay</Style>
        
    </NewATMPinRequestTransactionPasswordDisplay>
    
    <NewATMPinRequestTransactionPasswordField>
        <Type>Password</Type>
        <Title></Title>
        <Rqd></Rqd>
        <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
        <Placeholder>*******</Placeholder>
    </NewATMPinRequestTransactionPasswordField>
    -->
    <mba:authorization/>
    <NewATMPinRequestCancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>
        <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
        <Target Action="Back">iPhone_TransactionMenu</Target>
    </NewATMPinRequestCancelButton>
    
    <SubmitRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>
        <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </SubmitRq>
    <account>
		<Type>HiddenDisplay</Type>
		<Content>${param.account }</Content>
	</account>
	<ENTRY_AMT>
		<Type>HiddenDisplay</Type>
		<Content>${param.ENTRY_AMT }</Content>
	</ENTRY_AMT>
	<BNF_ACCT_NUMBER>
		<Type>HiddenDisplay</Type>
		<Content>${param.BNF_ACCT_NUMBER }</Content>
	</BNF_ACCT_NUMBER>
	<IFSCCode>
		<Type>HiddenDisplay</Type>
		<Content>${param.IFSCCode }</Content>
	</IFSCCode>
	<Remarks>
		<Type>HiddenDisplay</Type>
		<Content>${param.Remarks }</Content>
	</Remarks>	
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   <mba:mbparam/>	
                

</iPhone_IMPSIFSCFundsTransfer>