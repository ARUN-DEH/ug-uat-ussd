<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>



<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>

"accountsList":[
						<mba:forEach items="${VO_ONLINE_SAVERS}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"index":"<mba:out value="${position.index}"/>",
							"accountBalance": "<mba:out value="${accounts.accountBalance}"/>"
			}
			</mba:when>
				<mba:otherwise>
				{
				       	    "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"index":"<mba:out value="${position.index}"/>",
							"accountBalance": "<mba:out value="${accounts.accountBalance}"/>"
				},
						</mba:otherwise>
						</mba:choose>
						</mba:forEach>
				],
			
					

	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}
