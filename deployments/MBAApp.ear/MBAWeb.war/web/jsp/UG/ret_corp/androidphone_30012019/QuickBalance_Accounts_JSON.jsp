<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ include file="CommonInclude.jsp" %>
{
	"accountTypes":[		
					<mba:forEach items="${COCD_MAIN_ACCT_TYPE}" var="accountType" varStatus="position">
					    {
					         "accountTypeCode":"<mba:out value="${accountType.key}" />",
							 "accountTypeDescription":"<mba:out value="${accountType.value}" />"
					    }${position.last?'':',' }
	                </mba:forEach>		
				 					
					],
	"operativeAccountsList": [
	
			<mba:choose>
				<mba:when test="${empty(OPR_ACCOUNT_LIST)}">
				</mba:when>
				<mba:otherwise>
					<mba:forEach items="${OPR_ACCOUNT_LIST}" var="OprAccounts"  varStatus="oprPosition">					

					{			
						"accountId": "<mba:out value="${OprAccounts.accountNumber}" entity="ACCOUNTID"/>",
						"accountNickName":"<mba:out value="${OprAccounts.accountNickName}"/>",
						"accountName": "<mba:out value="${OprAccounts.accountName}"/>",
						"mainAccountTypeCode": "<mba:out value="${OprAccounts.mainAccountType}"/>",
						"mainAccountTypeDesc": "<mba:out value="${OprAccounts.mainAccountTypeDesc}"/>",
						"accountTypeCode": "<mba:out value="${OprAccounts.accountType}"/>",
						"accountTypeDesc": "<mba:out value="${OprAccounts.accountTypeDesc}"/>",
						"acctBalance": "<mba:out value="${OprAccounts.acctBalance}"/>",
						"availableBalance": "<mba:out value="${OprAccounts.availableBalance}"/>",
						"accountIndex": "<mba:out value="${oprPosition.index}"/>"
					}${oprPosition.last?'':',' }
				
					</mba:forEach>
				</mba:otherwise>
				</mba:choose>
				
			],
				
	"depositAccountsList": [
	
				<mba:choose>
				<mba:when test="${empty(DEP_ACCOUNT_LIST)}">
				</mba:when>
				<mba:otherwise>
					
					<mba:forEach items="${DEP_ACCOUNT_LIST}" var="DepAccounts"  varStatus="depPosition">					
					{			
						"accountId": "<mba:out value="${DepAccounts.accountNumber}" entity="ACCOUNTID"/>",
						"accountNickName":"<mba:out value="${DepAccounts.accountNickName}"/>",
						"accountName": "<mba:out value="${DepAccounts.accountName}"/>",
						"mainAccountTypeCode": "<mba:out value="${DepAccounts.mainAccountType}"/>",
						"mainAccountTypeDesc": "<mba:out value="${DepAccounts.mainAccountTypeDesc}"/>",
						"accountTypeCode": "<mba:out value="${DepAccounts.accountType}"/>",
						"accountTypeDesc": "<mba:out value="${DepAccounts.accountTypeDesc}"/>",
						"acctBalance": "<mba:out value="${DepAccounts.acctBalance}"/>",
						"balance": "<mba:out value="${DepAccounts.balance}"/>",
						"accountIndex": "<mba:out value="${depPosition.index}"/>"
					}${depPosition.last?'':',' }
			
					</mba:forEach>
				</mba:otherwise>
				</mba:choose>
				
		],
		
	"loanAccountsList": [		
	
				<mba:choose>
				<mba:when test="${empty(LON_ACCOUNT_LIST)}">
				</mba:when>
				<mba:otherwise>
				
					<mba:forEach items="${LON_ACCOUNT_LIST}" var="LoanAccounts"  varStatus="loanPosition">					

					{			
						"accountId": "<mba:out value="${LoanAccounts.accountNumber}" entity="ACCOUNTID"/>",
						"accountNickName":"<mba:out value="${LoanAccounts.accountNickName}"/>",
						"accountName": "<mba:out value="${LoanAccounts.accountName}"/>",
						"mainAccountTypeCode": "<mba:out value="${LoanAccounts.mainAccountType}"/>",
						"mainAccountTypeDesc": "<mba:out value="${LoanAccounts.mainAccountTypeDesc}"/>",
						"accountTypeCode": "<mba:out value="${LoanAccounts.accountType}"/>",
						"accountTypeDesc": "<mba:out value="${LoanAccounts.accountTypeDesc}"/>",
						"acctBalance": "<mba:out value="${LoanAccounts.acctBalance}"/>",
						"balance": "<mba:out value="${LoanAccounts.balance}"/>",
						"accountIndex": "<mba:out value="${loanPosition.index}"/>"
					}${loanPosition.last?'':',' }
			
					</mba:forEach>
				</mba:otherwise>				
				</mba:choose>
				
	],
"ccList": [		
				<mba:choose>
				<mba:when test="${empty(CCD_ACCOUNT_LIST)}">
				</mba:when>
				<mba:otherwise>
					<mba:forEach items="${CCD_ACCOUNT_LIST}" var="ccSummary" varStatus="ccPosition">			
					{			
						"accountId": "<mba:out value="${ccSummary.accountNumber}" entity="ACCOUNTID"/>",
						"accountNickName":"<mba:out value="${ccSummary.accountNickName}"/>",
						"accountName": "<mba:out value="${ccSummary.accountName}"/>",
						"mainAccountTypeCode": "<mba:out value="${ccSummary.mainAccountType}"/>",
						"mainAccountTypeDesc": "<mba:out value="${ccSummary.mainAccountTypeDesc}"/>",
						"accountTypeCode": "<mba:out value="${ccSummary.accountType}"/>",
						"accountTypeDesc": "<mba:out value="${ccSummary.accountTypeDesc}"/>",
						"acctBalance": "<mba:out value="${ccSummary.acctBalance}"/>",
						"totalBalance": "<mba:out value="${ccSummary.totalBalance}"/>",
						"index":"${ccPosition.index}"
					}${ccPosition.last?'':',' }
					</mba:forEach>
				</mba:otherwise>				
				</mba:choose>
				
		],	

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",
	"mbParam":"<mba:mbparam/>"
}