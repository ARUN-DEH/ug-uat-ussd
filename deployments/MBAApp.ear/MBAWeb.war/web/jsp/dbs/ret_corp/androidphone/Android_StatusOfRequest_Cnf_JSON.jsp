<%@ include file="CommonInclude.jsp" %>
{	
			
	"requestList":[
								<mba:forEach items="${ValueObject3}" var="servicerequest" varStatus="loop" >
								{
									"requestDate":"<mba:out value="${servicerequest.requestDate}"/>",
									
									"referenceId":"<mba:out value="${servicerequest.referenceId}"/>",
									
									"requestDescription":"<mba:out value="${servicerequest.reqDesc}"/>",
									
									"requestStatus":"<mba:out value="${servicerequest.requestStatus}"/>"
								}
								<mba:if test='${!loop.last}'>
									,
								</mba:if>
								</mba:forEach>
	],
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}		