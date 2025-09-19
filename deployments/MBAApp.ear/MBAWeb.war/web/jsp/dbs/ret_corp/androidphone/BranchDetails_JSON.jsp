<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{
	
		"BranchCode":"<mba:out value="${ValueObject8.getMBranchCode()}"/>",
		"BranchName":"<mba:out value="${ValueObject8.getMBranchName()}"/>",
		"ServicesOffered":"<mba:out value="${ValueObject8.getMServicesOffered()}"/>",
		"MonOT":"<mba:out value="${ValueObject8.getMMonOT()}"/>",
		"TueOT":"<mba:out value="${ValueObject8.getMTueOT()}"/>",
		"WedOT":"<mba:out value="${ValueObject8.getMWedOT()}"/>",
		"ThuOT":"<mba:out value="${ValueObject8.getMThuOT()}"/>",
		"FriOT":"<mba:out value="${ValueObject8.getMFriOT()}"/>",
		"SatOT":"<mba:out value="${ValueObject8.getMSatOT()}"/>",
		"SunOT":"<mba:out value="${ValueObject8.getMSunOT()}"/>",
		
		"ContactNumber":"<mba:out value="${ValueObject8.getmContactNumber()}"/>",
		"Email":"<mba:out value="${ValueObject8.getmEmail()}"/>",
		
        "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
        "mbParam":"<mba:mbparam/>"
}



