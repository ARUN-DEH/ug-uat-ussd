<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ include file="CommonInclude.jsp" %>
{
			 <mba:choose>
				<mba:when test="${empty(VO_OPR_AC_LIST)}">
				</mba:when>
				<mba:otherwise>
					"savingsAccountsList": [
					<mba:set var="sbaCount" value="0" scope="page" />
					<mba:forEach items="${VO_OPR_AC_LIST}" var="sbaAccounts">	
						<mba:if test="${sbaAccounts.accountType eq 'SBA' }">	
								${sbaCount=='0'?'':',' }{	
									<mba:set var="sbaCount" value="${sbaCount + 1}" scope="page"/>
									"accountId": "<mba:out value="${sbaAccounts.accountNumber}"/>"
								}
						</mba:if>
						</mba:forEach>
						],
						
						"currentAccountsList": [
						<mba:set var="caaCount" value="0" scope="page" />
						<mba:forEach items="${VO_OPR_AC_LIST}" var="caaAccounts">
						<mba:if test="${caaAccounts.accountType eq 'CAA' }">	
								${caaCount=='0'?'':',' }{		
								<mba:set var="caaCount" value="${caaCount + 1}" scope="page"/>	
									"accountId": "<mba:out value="${caaAccounts.accountNumber}"/>"
								}
						</mba:if>
						</mba:forEach>
						],
						"overdraftAccountsList": [
						<mba:set var="odaCount" value="0" scope="page" />
						<mba:forEach items="${VO_OPR_AC_LIST}" var="odaAccounts">
						<mba:if test="${odaAccounts.accountType eq 'ODA' }">	
								${odaCount=='0'?'':',' }{
								<mba:set var="odaCount" value="${odaCount + 1}" scope="page"/>				
									"accountId": "<mba:out value="${odaAccounts.accountNumber}"/>"
								}
						</mba:if>
						</mba:forEach>
						],
						"cashCreditAccountsList": [
						<mba:set var="ccaCount" value="0" scope="page" />
						<mba:forEach items="${VO_OPR_AC_LIST}" var="ccaAccounts">
						<mba:if test="${ccaAccounts.accountType eq 'CCA' }">	
								${ccaCount=='0'?'':',' }{
								<mba:set var="ccaCount" value="${ccaCount + 1}" scope="page"/>				
									"accountId": "<mba:out value="${ccaAccounts.accountNumber}"/>"
								}
						</mba:if>
						</mba:forEach>
						],
				</mba:otherwise>
				</mba:choose> 
				
	"depositAccountsList": [
	
				<mba:choose>
				<mba:when test="${empty(VO_DEP_AC_LIST)}">
				</mba:when>
				<mba:otherwise>
					<mba:forEach items="${VO_DEP_AC_LIST}" var="DepAccounts"  varStatus="depPosition">					
					{			
						"accountId": "<mba:out value="${DepAccounts.accountNumber}"/>"
					}${depPosition.last?'':',' }
					</mba:forEach>
				</mba:otherwise>
				</mba:choose>
		],
		
	"loanAccountsList": [		
				<mba:choose>
				<mba:when test="${empty(VO_LON_AC_LIST)}">
				</mba:when>
				<mba:otherwise>
					<mba:forEach items="${VO_LON_AC_LIST}" var="LoanAccounts"  varStatus="loaPosition">					
					{			
						"accountId": "<mba:out value="${LoanAccounts.accountNumber}"/>"
					}${loaPosition.last?'':',' }
					</mba:forEach>
				</mba:otherwise>
				</mba:choose>
				
	],
	"ccList": [		
			<mba:choose>
				<mba:when test="${empty(CC_ACCOUNTS)}">
				</mba:when>
				<mba:otherwise>
					<mba:forEach items="${CC_ACCOUNTS}" var="ccSummary"  varStatus="ccPosition">					
					{			
						"accountId": "<mba:out value="${ccSummary.cardNo}"/>"
					}${ccPosition.last?'':',' }
					</mba:forEach>
				</mba:otherwise>
				</mba:choose>				
		],


	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}