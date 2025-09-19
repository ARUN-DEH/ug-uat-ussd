<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<iPhone_AccountHome>
    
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
    
        
       
   <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Accounts</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    <mba:favorite/>
       
     <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >-->
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>                 
   <AccountsOverView>
        <Type>Custom</Type> 
		<DataTypeName>SeatLayout</DataTypeName> 
		<Data> 
		
		<c:set var="OppAcc"  value="${fn:length(ValueObject1)}" />
		<c:set var="DepAcc"  value="${fn:length(ValueObject2)}" />
		<c:set var="LoaAcc"  value="${fn:length(ValueObject3)}" />
		<c:set var="DemAcc"  value="${fn:length(DEMAT_ACCOUNTS)}" />
		<c:set var="CCAcc"  value="${fn:length(ValueObject4)}" />
		<Content>Operative Accounts$(
		<mba:choose>
		<mba:when test="${empty(ValueObject1)}"> 
		No operative accounts linked$- 
		</mba:when> 
		<mba:otherwise>  
			<mba:forEach items="${ValueObject1}" var="accounts"  varStatus="position">
				<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$^
				Available Balance:$^
				Account Type$^
				<mba:out value="${accounts.accountBalance}"/>$^
				<mba:out value="${accounts.subAccountTypeToDescription}"/>$-
			 	iPhone_OprBalance&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${accounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${accounts.accountType}"/>&amp;CURRENCY=<mba:out value="${accounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>
			 	<mba:if test="${position.index!=OppAcc}">,</mba:if>
			</mba:forEach>
		</mba:otherwise>
		</mba:choose>
		$)</Content>
		
		<Content>Deposit Accounts$(
		<mba:choose>
		<mba:when test="${empty(ValueObject2)}"> 
		No deposit accounts linked$- 
		</mba:when> 
		<mba:otherwise>  
			<mba:forEach items="${ValueObject2}" var="accounts"  varStatus="position">
				<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$^
				Available Balance:$^
				Account Type$^
				<mba:out value="${accounts.accountBalance}"/>$^
				<mba:out value="${accounts.subAccountTypeToDescription}"/>$-
			 	iPhone_Dep_Balance_Ministatement&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${accounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${accounts.accountType}"/>&amp;CURRENCY=<mba:out value="${accounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>
			 	<mba:if test="${position.index!=DepAcc}">,</mba:if>
			</mba:forEach>
		</mba:otherwise>
		</mba:choose>
		$)</Content>
		
		
		<Content>Loan Accounts$(
		<mba:choose>
		<mba:when test="${empty(ValueObject3)}"> 
		No Loan accounts linked$- 
		</mba:when> 
		<mba:otherwise>  
			<mba:forEach items="${ValueObject3}" var="accounts"  varStatus="position">
				<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$^
				Available Balance:$^
				Account Type$^
				<mba:out value="${accounts.accountBalance}"/>$^
				<mba:out value="${accounts.subAccountTypeToDescription}"/>$-
			 	iPhone_Lon_Balance_Ministatement&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${accounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${accounts.accountType}"/>&amp;CURRENCY=<mba:out value="${accounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>
			 	<mba:if test="${position.index!=LoaAcc}">,</mba:if>
			</mba:forEach>
		</mba:otherwise>
		</mba:choose>
		$)</Content>
		
		
		<mba:choose>
		<mba:when test="${USER_TYPE eq '1'}">
		<Content>Demat Accounts$(
		<mba:choose>
		<mba:when test="${empty(DEMAT_ACCOUNTS)}"> 
		No Demat accounts linked$- 
		</mba:when> 
		<mba:otherwise>  
			<mba:forEach items="${DEMAT_ACCOUNTS}" var="dematAccounts"  varStatus="position">
				<mba:out value="${dematAccounts.accNo}" entity="ACCOUNTID"/>$-
			 	iPhone_DematMenuRq&amp;DRPDWN_AccountNumber=<mba:out value="${position.index}"/>
			 	<mba:if test="${position.index!=DemAcc}">,</mba:if>
			</mba:forEach>
		</mba:otherwise>
		</mba:choose>
		$)</Content>
		</mba:when> 
		</mba:choose>
		
		
		<Content>Credit cards$(
		<mba:choose>
		<mba:when test="${empty(ValueObject4)}"> 
		No Credit accounts linked$- 
		</mba:when> 
		<mba:otherwise>  
			<mba:forEach items="${ValueObject4}" var="ccSummary"  varStatus="position">
				<mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/>$^
				Total Amount Due:$^
				As On Date$^
				<mba:out value="${ccSummary.amountDue}"/>$^
				<mba:out value="${ccSummary.asOfDate}"/>$-
			 	iPhone_CCDetailRq&amp;CREDIT_ACCOUNT=${position.index}
			 	<mba:if test="${position.index!=CCAcc}">,</mba:if>
			</mba:forEach>
		</mba:otherwise>
		</mba:choose>
		$)</Content>
		
		
		
		<Content>Estatements$-
			 	EStatementCriteria</Content>
       
                  
		</Data>
        </AccountsOverView>
        <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
        <mba:mbparam/>
</iPhone_AccountHome>