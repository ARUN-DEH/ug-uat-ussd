<%@ include file="CommonInclude.jsp"%>
{
    <mba:choose>
      <mba:when test="${profilePhoto eq ''}">
    
    "userProfilePic":"",
	
	</mba:when>
	<mba:otherwise>
	
	"userProfilePic":"${IMG_URL};jsessionid=${dispatchsessionkey}?CMS_DOC_NAME=${CMSDOC_NAME}",
	
	</mba:otherwise>
	</mba:choose>
	"PHOTO_MINIMUM_SIZE":"<mba:out name="PHOTO_MINIMUM_SIZE" object="cache"/>",
	"INM_OFFERS_URL":"<mba:out name="INM_OFFERS_URL" object="cache"/>",
	"PHOTO_MAXIMUM_SIZE":"<mba:out name="PHOTO_MAXIMUM_SIZE" object="cache"/>",
	"PHOTO_FORMAT":"<mba:out name="PHOTO_FORMAT" object="cache"/>",
    "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}