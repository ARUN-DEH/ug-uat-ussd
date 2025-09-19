<%@ include file="CommonInclude.jsp" %>
{
"channelList":
[ 
<mba:forEach var="channel" items="${resultMap}"  varStatus="counter"> 	
	{
			"channelName":"<mba:out value="${channel.key}"/>",
			"message":"<mba:out value="${channel.value}"/>"
	}${counter.last ? '' : ','}
</mba:forEach>
],

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}