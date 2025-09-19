<%@ include file="CommonInclude.jsp" %>
	{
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
						"subAccountTypeDesc": "",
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
						"subAccountTypeDesc": "",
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
	"mbParam":"<mba:mbparam/>"
	}
