<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

{
	<mba:set var="mail" value="${cm.cache['MAIL_DETAIL']}"/>
    "fromId":"<mba:out value="${mail.fromID}"/>",
	"mailSubject":"<mba:out value="${mail.subject}"/>",
	"maildateTime":"<mba:out value="${mail.dateTime}"/>",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
    "mbParam":"<mba:mbparam/>"
}
	