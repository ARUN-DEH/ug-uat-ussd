<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{
<mba:if test="${not empty editMode && editMode eq 'true'}">
"countryList":<mba:out value="${countryList}"/>,
"stateList":<mba:out value="${stateArray}"/>,
</mba:if>
"AddressLineOne":"<mba:out value="${HOUSE_NO}"/>",
"AddressLineTwo":"<mba:out value="${STREET_NO}"/>",
"AddressLineThree":"<mba:out value="${STREET_NAME}"/>",

<mba:choose>
	<mba:when test="${not empty editMode && editMode eq 'true'}">
	"Country":"<mba:out value="${country}"/>",
	"State":"<mba:out value="${STATE}"/>",
	</mba:when>
	<mba:otherwise>
	<mba:set var="countryCode" value="${country}"/>
	"Country":"${fn:getCocdValue(cm,'CNT',countryCode)}",
	<mba:set var="stateCode" value="${STATE}"/>
	"State":"<mba:out value="${stateArrayHt[stateCode]}"/>",
	</mba:otherwise>
</mba:choose>

"City":"<mba:out value="${CITY}"/>",
"PostalCode":"<mba:out value="${POSTAL_CODE}"/>",

"EmailID":"<mba:out value="${EMAIL_ID}"/>",
"FirstName":"<mba:out value="${FIRST_NAME}"/>",
"LastName":"<mba:out value="${LAST_NAME}"/>",

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}