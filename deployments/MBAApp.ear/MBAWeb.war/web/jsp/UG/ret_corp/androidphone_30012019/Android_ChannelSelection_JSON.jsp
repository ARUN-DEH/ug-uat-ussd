<%@include file="CommonInclude.jsp" %>
{
"channelList":
[
<mba:forEach items="${CHANNAL_ARRAY}" var="channal" varStatus="counter"> 
				{									
					"channelCode":"<mba:out value="${channal.getChannal_code()}"/>",
					"selectionStatus":"<mba:out value="${channal.getChannal_Selection_Status()}" />",
					"channelName":"<mba:out value="${channal.getChannal_Name()}" />"
				}${!counter.last ? ',' : ''}
</mba:forEach>
],						
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}