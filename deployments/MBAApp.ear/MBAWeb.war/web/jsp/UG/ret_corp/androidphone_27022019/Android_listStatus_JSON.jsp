<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>


{
"chequeList":[
<mba:forEach items="${ValueObject3}" var="chequeLeaf" varStatus="loop">
			<mba:choose>
			<mba:when test='${loop.last}'>
	{
							"chequeNumber":"<mba:out value="${chequeLeaf.chequeNumber}"/>",
							
							"chequeStatus":"<mba:out value="${chequeLeaf.status}"/>",
					<mba:fpmtc property="CHQ_STATUS_IMG" fileName="mBanking.properties"/> 
					    
					<mba:choose>
						<mba:when test="${chequeLeaf.statusCode eq  CHQ_STATUS_IMG }">
							"chequeImageStatus":"true"
						</mba:when>
						<mba:otherwise>
							"chequeImageStatus":"false"
						</mba:otherwise>
					</mba:choose>
	}
			</mba:when>
			<mba:otherwise>
	{
							"chequeNumber":"<mba:out value="${chequeLeaf.chequeNumber}"/>",
							
							"chequeStatus":"<mba:out value="${chequeLeaf.status}"/>",
					<mba:fpmtc property="CHQ_STATUS_IMG" fileName="mBanking.properties"/> 
					    
					<mba:choose>
						<mba:when test="${chequeLeaf.statusCode eq  CHQ_STATUS_IMG }">
							"chequeImageStatus":"true"
						</mba:when>
						<mba:otherwise>
							"chequeImageStatus":"false"
						</mba:otherwise>
					</mba:choose>
	},				
			</mba:otherwise>
			</mba:choose>	
	</mba:forEach>
		],


	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
	
}