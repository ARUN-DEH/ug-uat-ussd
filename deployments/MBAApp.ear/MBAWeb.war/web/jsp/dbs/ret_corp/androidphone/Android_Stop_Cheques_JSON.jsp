<%@ include file="CommonInclude.jsp" %>
{
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

"accountNumberList":[
			<mba:forEach items="${cm.cache['VO_FILTERED_ACCT_LIST']}" var="accounts" varStatus="position">
						{
							"accountNumber":"<mba:out value="${accounts.accountNumber}"/>",
							"index":"<mba:out value="${position.index}"/>",
							"accountNumberMasked":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>"
						}${!position.last ? ',' : ''}
			</mba:forEach>
			],

"reasonList":[						
						<mba:forEach items="${ValueObject2}" var="stopCheque" varStatus="position">
							{
								"reasonDescription":"<mba:out value="${stopCheque.description}" />",
								"reasonCode":"<mba:out value="${stopCheque.code}"/>",							
								"index":"<mba:out value="${position.index}"/>"
							}${!position.last ? ',' : ''}
							</mba:forEach>
			],
					
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"

}