<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ include file="CommonInclude.jsp" %>
{

	"firstName": "<mba:out value="${FIRST_NAME}"/>",
	"lastName": "<mba:out value="${LAST_NAME}"/>",
	"mobileNumber":"<mba:out value="${MOBILE_NUMBER}"/>",
	"isLoggedIn" : "<mba:out value="${IS_LOGGED_IN}"/>",
	"langCountryCode" : "<mba:out value="${LANG_COUNTRY_CODE}"/>",
	"langCode" : "<mba:out value="${LANG_CODE}"/>",
	"userDateFormat" : "<mba:out value="${USER_DATE_FORMAT}"/>",
	"isPrimaryAccSet":"<mba:out value="${PRIM_ACC_SET_FLAG}"/>",
	"primaryAccnt":"<mba:out value="${PRIMARY_ACCOUNTID}"/>",
	"HomeCurrencyCode":"<mba:out value="${HomeCurrencyCode}"/>",
	"MenuOptionList":[
		<mba:forEach items="${UserMenuItems}" var="menuitems" varStatus="menuItemPosition">
			<mba:choose>
				<mba:when test='${menuItemPosition.last}'>
					"${menuitems}"
				</mba:when>
				<mba:otherwise>
					"${menuitems}",
				</mba:otherwise>
			</mba:choose>
		</mba:forEach>
		],
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",
	"mbParam":"<mba:mbparam/>"
}