<%@ include file="CommonInclude.jsp" %>
{

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>

"depositAccountsList":[	
										
					<mba:forEach items="${ValueObject2}" var="accounts" varStatus="position">
					  {
					 	      "accountId":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
					 	      "index":"<mba:out value="${position.index}"/>",
						      "accountIdValue":"<mba:out value="${accounts.accountNumber}"/>",
							  "balance": "<mba:out value="${accounts.accountBalance}"/>",
							  "accountNickName": "<mba:out value="${accounts.accountNickName}"  />"
					     }${position.last?'':',' }
					</mba:forEach> 
			    ],
					






"Account":[	
					<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
					<c:if test="${accounts.productCategory ne 'CAL17' && accounts.productCategory ne 'SBL02'}">
					<mba:choose>					
				    <mba:when test='${position.last}'>
					      {
					           "accountId":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
							   "index":"<mba:out value="${position.index}"/>",
					           <mba:choose>
							<mba:when test="${not empty PRIMARY_ACCOUNTID && accounts.accountNumber eq PRIMARY_ACCOUNTID}">
								"selected":"true",
							</mba:when>
							<mba:otherwise>
								"selected":"false",
							</mba:otherwise>
				</mba:choose>
					           "accountIdValue":"<mba:out value="${accounts.accountNumber}"/>",
					           "accountNickName": "<mba:out value="${accounts.accountNickName}"  />" 
					      }
					 </mba:when>
				    <mba:otherwise>
					      {
					           "accountId":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
							   "index":"<mba:out value="${position.index}"/>",
					           <mba:choose>
							<mba:when test="${not empty PRIMARY_ACCOUNTID && accounts.accountNumber eq PRIMARY_ACCOUNTID}">
								"selected":"true",
							</mba:when>
							<mba:otherwise>
								"selected":"false",
							</mba:otherwise>
				</mba:choose>
					           "accountIdValue":"<mba:out value="${accounts.accountNumber}"/>",
					           "accountNickName": "<mba:out value="${accounts.accountNickName}"  />" 
					      },
					</mba:otherwise>
				    </mba:choose>
				    </c:if>
					</mba:forEach>
		  ],
						
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	        "mbParam":"<mba:mbparam/>"

}