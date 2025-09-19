<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ include file="CommonInclude.jsp" %>
{
	"customerName": "<mba:out value="${USERNAME}"/>",
	"lastLogin": "<mba:out value="${LastLogin}"/>",
	"masterUserID":"<mba:out name="MASTER_USER_ID" object="cache" scope="session" />",
	"doesRelationExistsFalse":"true",
	"doesRelationExists": "false",
	"lastUnSuccLoginChannel": "<mba:out value="${LastUnSuccLoginChannel}"/>",
	"lastSuccLoginChannel": "<mba:out value="${LastSuccLoginChannel}"/>",
	"lastUnSuccLoginTime": "<mba:out value="${LastUnSuccLoginTime}"/>",
	"isPrimaryAccSet":"<mba:out value="${PRIM_ACC_SET_FLAG}"/>",
	"primaryAccnt":"<mba:out value="${PRIMARY_ACCOUNTID}"/>",
	"UserAppPrefrences":{
	"Formatting":{
	"currency":{"code":"${HomeCurrencyCode}","Symbol":""},
	"date":{"Format":"<mba:out value="${USER_DATE_FORMAT}" scope="session"/>","Separator":"${DateSeparator}","TimeZone":"UTC","ServerDate":"${SERVER_BUSINESS_DATE}","Type":"SS"},
	"language":{"code":"<mba:out value="${LANGUAGECODE}"/>_<mba:out value="${LANGUAGECOUNTRYCODE}"/>","displayText":"","isRTL":""},
	"otherAppParameters":{"unreadMailCount" :"<mba:out value="${INBOX_LIST_UNREAD_COUNT}" scope="session"/>",
						  "segment":"<mba:out value="${SEGMENT_NAME}" scope="session"/>"}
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
						"totalBalance": "<mba:out value="${OprAccounts.accountBalance}"/>",
						"availableBalance": "<mba:out value="${OprAccounts.availableBalance}"/>",
						"newBalance": "<mba:out value="${OprAccounts.balance}"/>",
						"currency": "<mba:out value="${OprAccounts.currencyCode}"/>",
						"accountIndex": "<mba:out value="${oprPosition.index}"/>",
						"productCategory": "<mba:out value="${OprAccounts.productCategoryDescription}"/>"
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
						"totalBalance": "<mba:out value="${OprAccounts.accountBalance}"/>",
						"availableBalance": "<mba:out value="${OprAccounts.availableBalance}"/>",
						"newBalance": "<mba:out value="${OprAccounts.balance}"/>",
						"currency": "<mba:out value="${OprAccounts.currencyCode}"/>",
						"accountIndex": "<mba:out value="${oprPosition.index}"/>",
						"productCategory": "<mba:out value="${OprAccounts.productCategoryDescription}"/>"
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
						"totalBalance": "<mba:out value="${DepAccounts.accountBalance}"/>",
						"availableBalance": "<mba:out value="${DepAccounts.availableBalance}"/>",
						"newBalance": "<mba:out value="${DepAccounts.balance}"/>",
						"ledgerBalance": "<mba:out value="${DepAccounts.ledgerBalance}"/>",
						"maturityAmount": "<mba:out value="${DepAccounts.maturityAmount}"/>",
						"currency": "<mba:out value="${DepAccounts.currencyCode}"/>",
						"accountIndex": "<mba:out value="${depPosition.index}"/>",
						"accountStartDate": "<mba:out value="${DepAccounts.accountStartDate}"/>",
						"productCategory": "<mba:out value="${DepAccounts.productCategoryDescription}"/>"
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
						"totalBalance": "<mba:out value="${DepAccounts.accountBalance}"/>",
						"availableBalance": "<mba:out value="${DepAccounts.availableBalance}"/>",
						"newBalance": "<mba:out value="${DepAccounts.balance}"/>",
						"ledgerBalance": "<mba:out value="${DepAccounts.ledgerBalance}"/>",
						"maturityAmount": "<mba:out value="${DepAccounts.maturityAmount}"/>",
						"currency": "<mba:out value="${DepAccounts.currencyCode}"/>",
						"accountIndex": "<mba:out value="${depPosition.index}"/>",
						"accountStartDate": "<mba:out value="${DepAccounts.accountStartDate}"/>",
						"productCategory": "<mba:out value="${DepAccounts.productCategoryDescription}"/>"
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
						"totalBalance": "<mba:out value="${LoanAccounts.accountBalance}"/>",
						"availableBalance": "<mba:out value="${LoanAccounts.availableBalance}"/>",
						"newBalance": "<mba:out value="${LoanAccounts.balance}"/>",
						"disbursedAmount": "<mba:out value="${LoanAccounts.disbursedAmount}"/>",
						"currency": "<mba:out value="${LoanAccounts.currencyCode}"/>",
						"accountIndex": "<mba:out value="${loaPosition.index}"/>",
						"productCategory": "<mba:out value="${LoanAccounts.productCategoryDescription}"/>"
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
						"totalBalance": "<mba:out value="${LoanAccounts.accountBalance}"/>",
						"availableBalance": "<mba:out value="${LoanAccounts.availableBalance}"/>",
						"newBalance": "<mba:out value="${LoanAccounts.balance}"/>",
						"disbursedAmount": "<mba:out value="${LoanAccounts.disbursedAmount}"/>",
						"currency": "<mba:out value="${LoanAccounts.currencyCode}"/>",
						"accountIndex": "<mba:out value="${loaPosition.index}"/>",
						"productCategory": "<mba:out value="${LoanAccounts.productCategoryDescription}"/>"
					},
					</mba:otherwise>
					</mba:choose>
					</mba:forEach>
				</mba:otherwise>				
				</mba:choose>
				
	],
"ccList": [	
            	<mba:choose>
				<mba:when test="${empty(ValueObject4)}">
				</mba:when>
				<mba:otherwise>				
				   <mba:forEach items="${ValueObject4}" var="ccSummary" varStatus="ccPosition">
					  {
					 	"creditCardNo":"<mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/>",
						"currency":"<mba:out value="${ccSummary.currency}"/>",
						"amountDue":"<mba:out value="${ccSummary.amountDue}"/>",
						"minAmtDue":"<mba:out value="${ccSummary.minAmountDue}"/>",
						"dueDate":"<mba:out value="${ccSummary.dueDate}"/>",
			            "accountNickName":"<mba:out value="${ccSummary.cardHolder}"/>",
			            "availableCashLimit":"<mba:out value="${ccSummary.availableCashLimit}"/>",
			            "rewardPoints": "<mba:out value="${ccSummary.redeemedPoints}"/>",
			            "earnedPoint": "<mba:out value="${ccSummary.earnedPoint}"/>",
			            "redeemedPoints":"<mba:out value="${ccSummary.redeemedPoints}"/>",
                        "corpName": "<mba:out value="${ccSummary.accountNickName}"/>",
                        "cardtypeIndicator": "<mba:out value="${ccSummary.cardType}"/>",
                        "totalOutstandingAmount": "<mba:out value="${ccSummary.totalCreditLimit}"/>",
                        "creditCardDetails": "<mba:out value="${ccSummary.cardTypeDesc}"/>",                        
                        "previousBalances": "<mba:out value="${ccSummary.lastBilledAmount}"/>",
                        "statusCode": 200,
                        "lastBilledAmount": "<mba:out value="${ccSummary.lastBilledAmount}"/>",
                        "availableCreditLimit": "<mba:out value="${ccSummary.availableCreditLimit}"/>",
                        "totalCreditLimit": "<mba:out value="${ccSummary.totalCreditLimit}"/>",
                        "isSuccessful": true,
                        "cardIssuer": "<mba:out value="${ccSummary.cardNetwork}"/>",
                        "currencyCode": "<mba:out value="${ccSummary.currency}"/>", 
                        "rewardPointsClosingBalance": "<mba:out value="${ccSummary.closingBal}"/>", 
                        "creditCardNumber": "<mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/>",
                        "purchases": "",
                        "serviceCharges": "",
                        "paymentCredit": "",
                        "status": "<mba:out value="${ccSummary.cardStatus}"/>",                        
                        "billingDate": "",
                        "cardType": "<mba:out value="${ccSummary.cardTypeDesc}"/>",
                        "totalCashLimit": "<mba:out value="${ccSummary.totalCashLimit}"/>",
                        "latePaymentCharges": "",
                        "accountName": "<mba:out value="${ccSummary.cardHolder}"/>",                        
                        "cashAdvance": "",
                        "statusReason": "OK",
						"index":"${ccPosition.index}"
					     }${ccPosition.last?'':',' }
					</mba:forEach>
				</mba:otherwise>				
				</mba:choose>
		],
		"InMccList": [		
		
						<mba:choose>
						<mba:when test="${empty(ValueObject5)}">
						</mba:when>
						<mba:otherwise>
							<mba:forEach items="${ValueObject5}" var="InMccSummary" varStatus="InMccPosition">			
							<mba:choose>
							<mba:when test='${InMccPosition.last}'>
							{			
								"InMPrepaidCardNo":"<mba:out value="${InMccSummary.cardNo}" entity="PREPAIDCARDNO"/>",
								"currency":"<mba:out value="${InMccSummary.currency}"/>",
								"amountDue":"<mba:out value="${InMccSummary.amountDue}"/>",
								"dueDate":"<mba:out value="${InMccSummary.asOfDate}"/>",
								"accountNickName":"<mba:out value="${InMccSummary.accountNickName}"/>",
								"availableCashLimit":"<mba:out value="${InMccSummary.availableCashLimit}"/>",
								"index":"${InMccPosition.index}"
							}
							</mba:when>
							<mba:otherwise>
							{			
								"InMPrepaidCardNo":"<mba:out value="${InMccSummary.cardNo}" entity="PREPAIDCARDNO"/>",
								"currency":"<mba:out value="${InMccSummary.currency}"/>",
								"amountDue":"<mba:out value="${InMccSummary.amountDue}"/>",
								"dueDate":"<mba:out value="${InMccSummary.asOfDate}"/>",
								"accountNickName":"<mba:out value="${InMccSummary.accountNickName}"/>",
								 "availableCashLimit":"<mba:out value="${InMccSummary.availableCashLimit}"/>",
								"index":"${InMccPosition.index}"
							},
							</mba:otherwise>
							</mba:choose>
							</mba:forEach>
						</mba:otherwise>				
						</mba:choose>
				],
		"MasterList": [
			<mba:choose>
				<mba:otherwise>
					<mba:forEach items="${MASTERLIST}" var="fav"  varStatus="FavPosition">					
					<mba:choose>					
					<mba:when test='${FavPosition.last}'>
					{			
						"MenuId": "<mba:out value="${fav.code}" />",
						"MenuDesc":"<mba:out value="${fav.description}"/>"
					}
					</mba:when>
					<mba:otherwise>
					{			
						"MenuId": "<mba:out value="${fav.code}" />",
						"MenuDesc":"<mba:out value="${fav.description}"/>"
						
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
			
		"MenuOptionList":[
		<mba:forEach items="${UserMenuItems}" var="menuitems" varStatus="menuItemPosition">
			<mba:choose>
				<mba:when test='${menuItemPosition.last}'>
					"${menuitems.key}"
				</mba:when>
				<mba:otherwise>
					"${menuitems.key}",
				</mba:otherwise>
			</mba:choose>
		</mba:forEach>
		],
	

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",
	"mbParam":"<mba:mbparam/>"
}