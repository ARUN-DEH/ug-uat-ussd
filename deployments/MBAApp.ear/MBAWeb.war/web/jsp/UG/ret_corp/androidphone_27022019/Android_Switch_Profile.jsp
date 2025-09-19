<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ include file="CommonInclude.jsp" %>

{					
			"doesRelationExists": "true",
			"doesRelationExistsFalse":"false",
			"masterID_nickname":"<mba:out value="${USERNAME}" scope="session"/>",
			
			"lastUnSuccLoginChannel": "<mba:out value="${LastUnSuccLoginChannel}"/>",
			"lastUnSuccLoginTime": "<mba:out value="${LastUnSuccLoginTime}"/>",
	
			"relationshipDetails": {
			"relationshipDetails_rec": [
			<mba:forEach items="${SWITCH_USER_PROFILES}" var="userProfileRecord"  varStatus="position">					
			<mba:choose>					
			<mba:when test='${position.last}'>
			{			
				"relationship_id": "<mba:out value="${userProfileRecord.relationshipId}"/>",
				"relationship_nickname":"<mba:out value="${userProfileRecord.relationshipNickname}"/>",
				"is_relationship_enabled": "<mba:out value="${userProfileRecord.isRelationshipEnabled}"/>",
				"profile_type": "<mba:out value="${userProfileRecord.profiletype}"/>"
			}
			</mba:when>
			<mba:otherwise>
				{			
				"relationship_id": "<mba:out value="${userProfileRecord.relationshipId}"/>",
				"relationship_nickname":"<mba:out value="${userProfileRecord.relationshipNickname}"/>",
				"is_relationship_enabled": "<mba:out value="${userProfileRecord.isRelationshipEnabled}"/>",
				"profile_type": "<mba:out value="${userProfileRecord.profiletype}"/>"
			},
			</mba:otherwise>
			</mba:choose>
			</mba:forEach>
			]
 
		},
		"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
		"mbParam": "<mba:mbparam />"
}