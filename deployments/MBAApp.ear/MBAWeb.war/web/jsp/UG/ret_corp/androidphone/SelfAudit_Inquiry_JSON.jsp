<%@ include file="CommonInclude.jsp" %>
{
	"channelList":[						
		            <mba:forEach items="${CHANNELS_COCD}" var="channelId" varStatus="position">
				    <mba:choose>					
				    <mba:when test='${position.last}'>
			            {
				            "channelIdDescription":"<mba:out value="${channelId.description}" />",
			                "channelIdCode":"<mba:out value="${channelId.code}"/>"
			            }
					</mba:when>
					 <mba:when test='${position.first}'>
			            {
				            "channelIdDescription":"ALL",
			                "channelIdCode":" "
			            },
					</mba:when>
				    <mba:otherwise>
	                    {
				            "channelIdDescription":"<mba:out value="${channelId.description}" />",
			                "channelIdCode":"<mba:out value="${channelId.code}"/>"
			            },
					</mba:otherwise>
				    </mba:choose>	
	                </mba:forEach>
					],
				
				
 "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
 "mbParam":"<mba:mbparam/>"
}