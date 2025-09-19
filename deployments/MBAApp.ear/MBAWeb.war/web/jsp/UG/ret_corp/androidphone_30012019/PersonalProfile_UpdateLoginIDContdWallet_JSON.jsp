<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{

"masterId":"<mba:out name="USER_ID" object="cache" scope="session" />",
				
			<%-- 	<mba:set var="ArrayIndex" value="${fn:split(index,',')}"/>
				
				<mba:set var="ArrayValue" value="${fn:split(value,',')}"/>				

"channelList":[
<mba:forEach items="${ArrayIndex}" var="selectedIndex" varStatus="selectedPosition">

<mba:forEach items="${valueObject7}" var="variable" varStatus="position">
	<mba:choose>
	<mba:when test='${selectedIndex eq position.index && selectedPosition.last}' >
	{
	"channelName":"<mba:out value="${variable.LINKEDCHANNEL}"/>",
	"userId":"<mba:out value="${ArrayValue[selectedPosition.index]}"/>"
	}
	</mba:when>
	
	<mba:when test='${selectedIndex eq position.index}' >
	{
	"channelName":"<mba:out value="${variable.LINKEDCHANNEL}"/>",
	"userId":"<mba:out value="${ArrayValue[selectedPosition.index]}"/>"
	},	
	</mba:when>
	</mba:choose>
</mba:forEach>
</mba:forEach>
], --%>
"channelList":[{"channelName":"<mba:out name="ChannelName" object="cache"/>","userId":"<mba:out name="value" object="cache"/>"}],

"auth":"<mba:authorization/>",

  "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}