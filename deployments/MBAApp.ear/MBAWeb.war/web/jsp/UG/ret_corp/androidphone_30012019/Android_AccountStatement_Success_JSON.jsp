<%@ include file="CommonInclude.jsp" %>
{
			"accountStatementResponse":"<mba:out name="SuccessMsg" object="cache" />",
			"frequency":"<mba:out name="SelectedFreq" object="cache"/>",

		"statementDate":"<mba:out name="userEnteredDate" object="cache"/>",

		<mba:cget var="depatchMode" name="SelectedDispacth" />
					
				<mba:choose>				
					<mba:when test="${depatchMode ne 'Email'}">
					"address":"Please Note: Will be mailed to your communication address",
					</mba:when>
					<mba:otherwise>
					"address":"",
					</mba:otherwise>
				</mba:choose>

"depatchMode":"<mba:out value="${depatchMode}" />",

"email":"<mba:out name="Email" object="cache"/>",

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",

	"mbParam":"<mba:mbparam/>"
}