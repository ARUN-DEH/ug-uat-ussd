<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

{

"masterId":"<mba:out name="MASTER_USER_ID" object="cache" scope="session"/>",
"sameUserIdChannels":"<mba:out name="sameUserIdChannels" object="cache"/>",
"warningMessage":"<mba:out name="warningMessage" object="cache"/> ",
"isUserIdshared":"<mba:out name="isUserIdshared" object="cache"/>",

"channelList":[
<mba:forEach items="${valueObject7}" var="variable" varStatus="position">
	<mba:choose>
	
	
	<mba:set var="channelId"  value="${fn:split(variable.LINKEDCHANNEL,'|')[0]}" />
	
	<mba:when test='${position.last}' >
	{
	"channelId":"${fn:split(variable.LINKEDCHANNEL,'\\|')[0]}",
	"channelName":"${fn:split(variable.LINKEDCHANNEL,'\\|')[1]}",
	
	<mba:if test="${channelId eq 'T' || channelId eq 'G' || channelId eq 'I' }" >
	"userId":"<mba:out value="${variable.CHANNELUSERID}"/>",
	"isNum":"N",
	</mba:if>
	
	<mba:if test="${channelId eq 'S' || channelId eq 'U' }" >
	"userId":"<mba:out value="${variable.CHANNELUSERID}"/>",
	"isNum":"Y",
	</mba:if>
	
	"index":"${position.index}"
	}
	</mba:when>
	
	<mba:otherwise>
	{
	"channelId":"${fn:split(variable.LINKEDCHANNEL,'\\|')[0]}",
	"channelName":"${fn:split(variable.LINKEDCHANNEL,'\\|')[1]}",
	
	<mba:if test="${channelId eq 'T' || channelId eq 'G' || channelId eq 'I' }" >
	"userId":"<mba:out value="${variable.CHANNELUSERID}"/>",
	"isNum":"N",
	</mba:if>
	
	<mba:if test="${channelId eq 'S' || channelId eq 'U' }" >
	"userId":"<mba:out value="${variable.CHANNELUSERID}"/>",
	"isNum":"Y",
	</mba:if>
	
	"index":"${position.index}"
	},	
	</mba:otherwise>
	</mba:choose>
</mba:forEach>
],
	
    "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
	
}