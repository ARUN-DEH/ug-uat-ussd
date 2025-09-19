<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ include file="CommonInclude.jsp" %>
{
	"customerName": "<mba:out value="${USERNAME}"/>",
	"lastLogin": "<mba:out value="${LastLogin}"/>",
	
	"UserAppPrefrences":{
	"Formatting":{
	"currency":{"code":"${HomeCurrencyCode}","Symbol":""},
	"date":{"Format":"<mba:out value="${USER_DATE_FORMAT}" scope="session"/>","Separator":"${DateSeparator}","TimeZone":"UTC","Type":"SS"},
	"language":{"code":"<mba:out value="${LANGUAGECODE}"/>_<mba:out value="${LANGUAGECOUNTRYCODE}"/>","displayText":"","isRTL":""},
	"otherAppParameters":{"unreadMailCount:" :"<mba:out value="${INBOX_LIST_UNREAD_COUNT}" scope="session"/>"}
	}		
	
	},
	"operativeAccountsList": [
			<mba:choose>
				<mba:when test="${empty(ValueObject1)}">
				</mba:when>
				<mba:otherwise>
					<mba:forEach items="${ValueObject1}" var="OprAccounts"  varStatus="oprPosition">					
					<mba:choose>					
					<mba:when test='${oprPosition.last}'>
					{			
						"accountId": "<mba:out value="${OprAccounts.accountNumber}" entity="ACCOUNTID"/>",
						"accountNickName":"<mba:out value="${OprAccounts.accountNickName}"/>",
						"subAccountTypeDesc": "<mba:out value="${OprAccounts.subAccountTypeToDescription}"/>",
						"mainAccountType": "<mba:out value="${OprAccounts.mainAccountType}"/>",
						"accountType": "<mba:out value="${OprAccounts.accountType}"/>",
						"balance": "<mba:out value="${OprAccounts.accountBalance}"/>",
						"currency": "<mba:out value="${OprAccounts.currencyCode}"/>",
						"accountIndex": "<mba:out value="${oprPosition.index}"/>"
					}
					</mba:when>
					<mba:otherwise>
					{			
						"accountId": "<mba:out value="${OprAccounts.accountNumber}" entity="ACCOUNTID"/>",
						"accountNickName":"<mba:out value="${OprAccounts.accountNickName}"/>",
						"subAccountTypeDesc": "<mba:out value="${OprAccounts.subAccountTypeToDescription}"/>",
						"mainAccountType": "<mba:out value="${OprAccounts.mainAccountType}"/>",
						"accountType": "<mba:out value="${OprAccounts.accountType}"/>",
						"balance": "<mba:out value="${OprAccounts.accountBalance}"/>",
						"currency": "<mba:out value="${OprAccounts.currencyCode}"/>",
						"accountIndex": "<mba:out value="${oprPosition.index}"/>"
					},
					</mba:otherwise>
					</mba:choose>
					</mba:forEach>
				</mba:otherwise>
				</mba:choose>
			],
				
	"depositAccountsList": [
				<mba:choose>
				<mba:when test="${empty(ValueObject2)}">
				</mba:when>
				<mba:otherwise>
					
					<mba:forEach items="${ValueObject2}" var="DepAccounts"  varStatus="depPosition">					
					<mba:choose>					
					<mba:when test='${depPosition.last}'>
					{			
						"accountId": "<mba:out value="${DepAccounts.accountNumber}" entity="ACCOUNTID"/>",
						"accountNickName":"<mba:out value="${DepAccounts.accountNickName}"/>",
						"subAccountTypeDesc": "<mba:out value="${DepAccounts.subAccountTypeToDescription}"/>",
						"mainAccountType": "<mba:out value="${DepAccounts.mainAccountType}"/>",
						"accountType": "<mba:out value="${DepAccounts.accountType}"/>",
						"balance": "<mba:out value="${DepAccounts.accountBalance}"/>",
						"currency": "<mba:out value="${DepAccounts.currencyCode}"/>",
						"accountIndex": "<mba:out value="${depPosition.index}"/>"
					}
					</mba:when>
					<mba:otherwise>
					{			
						"accountId": "<mba:out value="${DepAccounts.accountNumber}" entity="ACCOUNTID"/>",
						"accountNickName":"<mba:out value="${DepAccounts.accountNickName}"/>",
						"subAccountTypeDesc": "<mba:out value="${DepAccounts.subAccountTypeToDescription}"/>",
						"mainAccountType": "<mba:out value="${DepAccounts.mainAccountType}"/>",
						"accountType": "<mba:out value="${DepAccounts.accountType}"/>",
						"balance": "<mba:out value="${DepAccounts.accountBalance}"/>",
						"currency": "<mba:out value="${DepAccounts.currencyCode}"/>",
						"accountIndex": "<mba:out value="${depPosition.index}"/>"
					},
					</mba:otherwise>
					</mba:choose>
					</mba:forEach>
				</mba:otherwise>
				</mba:choose>
		],
		
	"loanAccountsList": [		
				<mba:choose>
				<mba:when test="${empty(ValueObject3)}">
				</mba:when>
				<mba:otherwise>
				
					<mba:forEach items="${ValueObject3}" var="LoanAccounts"  varStatus="loaPosition">					
					<mba:choose>					
					<mba:when test='${loaPosition.last}'>
					{			
						"accountId": "<mba:out value="${LoanAccounts.accountNumber}" entity="ACCOUNTID"/>",
						"accountNickName":"<mba:out value="${LoanAccounts.accountNickName}"/>",
						"subAccountTypeDesc": "<mba:out value="${LoanAccounts.subAccountTypeToDescription}"/>",
						"mainAccountType": "<mba:out value="${LoanAccounts.mainAccountType}"/>",
						"accountType": "<mba:out value="${LoanAccounts.accountType}"/>",
						"balance": "<mba:out value="${LoanAccounts.accountBalance}"/>",
						"currency": "<mba:out value="${LoanAccounts.currencyCode}"/>",
						"accountIndex": "<mba:out value="${loaPosition.index}"/>"
					}
					</mba:when>
					<mba:otherwise>
					{			
						"accountId": "<mba:out value="${LoanAccounts.accountNumber}" entity="ACCOUNTID"/>",
						"accountNickName":"<mba:out value="${LoanAccounts.accountNickName}"/>",
						"subAccountTypeDesc": "<mba:out value="${LoanAccounts.subAccountTypeToDescription}"/>",
						"mainAccountType": "<mba:out value="${LoanAccounts.mainAccountType}"/>",
						"accountType": "<mba:out value="${LoanAccounts.accountType}"/>",
						"balance": "<mba:out value="${LoanAccounts.accountBalance}"/>",
						"currency": "<mba:out value="${LoanAccounts.currencyCode}"/>",
						"accountIndex": "<mba:out value="${loaPosition.index}"/>"
					},
					</mba:otherwise>
					</mba:choose>
					</mba:forEach>
				</mba:otherwise>				
				</mba:choose>
	],


			
			
			"FavoriteList": [
			<mba:choose>
				<mba:otherwise>
					<mba:forEach items="${FAVLIST}" var="favList"  varStatus="favListPosition">					
					<mba:choose>					
					<mba:when test='${favListPosition.last}'>
					{			
						"MenuId": "<mba:out value="${favList.code}" />",
						"MenuDesc":"<mba:out value="${favList.description}"/>"
					}
					</mba:when>
					<mba:otherwise>
					{			
						"MenuId": "<mba:out value="${favList.code}" />",
						"MenuDesc":"<mba:out value="${favList.description}"/>"
						
					},
					</mba:otherwise>
					</mba:choose>
					</mba:forEach>
				</mba:otherwise>
				</mba:choose>
			],
			
	
		
		"walletAccountsList": [		
				<mba:choose>
				<mba:when test="${empty(WALLET_ACCOUNTS_LIST)}">
				</mba:when>
				<mba:otherwise>
				
					<mba:forEach items="${WALLET_ACCOUNTS_LIST}" var="wallet" varStatus="walletPosition">			
					<mba:choose>					
					<mba:when test='${walletPosition.last}'>
					{			
						"accountId": "<mba:out value="${wallet.ACCTNUMBER}" entity="ACCOUNTID"/>",
						"accountNickName":"<mba:out value="${wallet.ACCTNICKNAME}"/>",
						"subAccountTypeDesc": "<mba:out value="${OprAccounts.subAccountTypeToDescription}"/>",
						"mainAccountType": "<mba:out value="${wallet.MAINACCTTYPE}"/>",
						"accountType": "<mba:out value="${wallet.ACCTTYPE}"/>",
						"balance": "<mba:out value="${wallet.AVAILABLEBALANCE}"/>",
						"currency": "<mba:out value="${wallet.ACCTCURRENCY}"/>",
						"accountIndex": "<mba:out value="${walletPosition.index}"/>"
					}
					</mba:when>
					<mba:otherwise>
					{			
						"accountId": "<mba:out value="${wallet.ACCTNUMBER}" entity="ACCOUNTID"/>",
						"accountNickName":"<mba:out value="${wallet.ACCTNICKNAME}"/>",
						"subAccountTypeDesc": "<mba:out value="${OprAccounts.subAccountTypeToDescription}"/>",
						"mainAccountType": "<mba:out value="${wallet.MAINACCTTYPE}"/>",
						"accountType": "<mba:out value="${wallet.ACCTTYPE}"/>",
						"balance": "<mba:out value="${wallet.AVAILABLEBALANCE}"/>",
						"currency": "<mba:out value="${wallet.ACCTCURRENCY}"/>",
						"accountIndex": "<mba:out value="${walletPosition.index}"/>"
					},
					</mba:otherwise>
					</mba:choose>
					</mba:forEach>
				</mba:otherwise>				
				</mba:choose>
		],
	

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"userType":"<mba:out name="USER_TYPE" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}