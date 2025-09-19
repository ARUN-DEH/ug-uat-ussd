<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{

"preferredAddress":"<mba:out name="PRF_ADDRESS" object="cache" />",
"name":"<mba:out name="FIRST_NAME" object="cache" /> <mba:out name="LAST_NAME" object="cache" />",


"workAddressLineOne":"<mba:out name="WORK_HOUSE_NO" object="cache" />",
"workAddressLineTwo":"<mba:out name="WORK_STREET_NO" object="cache" />",
"workAddressLineThree":"<mba:out name="WORK_STREET_NAME" object="cache" />",

<mba:cget var="workCountryCode" name="WORK_COUNTRY"/>
<mba:set var="workCountryDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'CNT',workCountryCode)}" />
"workCountry":"${workCountryDesc}",
"workState":"<mba:out name="WORK_STATE" object="cache" />",
"workCity":"<mba:out name="WORK_CITY" object="cache" />",
"workPostalCode":"<mba:out name="WORK_POSTAL_CODE" object="cache" />",
"workAddressSince":"<mba:out name="WORK_ADDR_SINCE" object="cache" />",

"communicationAddressLineOne":"<mba:out name="COMMN_HOUSE_NO" object="cache" />",
"communicationAddressLineTwo":"<mba:out name="COMMN_STREET_NO" object="cache" />",
"communicationAddressLineThree":"<mba:out name="COMMN_STREET_NAME" object="cache" />",

<mba:cget var="communicationCountryCode" name="COMMN_COUNTRY"/>
<mba:set var="communicationCountryDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'CNT',communicationCountryCode)}" />
"communicationCountry":"${communicationCountryDesc}",
"communicationState":"<mba:out name="COMMN_STATE" object="cache" />",
"communicationCity":"<mba:out name="COMMN_CITY" object="cache" />",
"communicationPostalCode":"<mba:out name="COMMN_POSTAL_CODE" object="cache" />",
"communicationAddressSince":"<mba:out name="COMMN_ADDR_SINCE" object="cache" />",

"permanentAddressLineOne":"<mba:out name="PERMANENT_HOUSE_NO" object="cache" />",
"permanentAddressLineTwo":"<mba:out name="PERMANENT_STREET_NO" object="cache" />",
"permanentAddressLineThree":"<mba:out name="PERMANENT_STREET_NAME" object="cache" />",

<mba:cget var="permanentCountryCode" name="PERMANENT_COUNTRY"/>
<mba:set var="permanentCountryCodeDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'CNT',permanentCountryCode)}" />
"permanentCountry":"${permanentCountryCodeDesc}",
"permanentState":"<mba:out name="PERMANENT_STATE" object="cache" />",
"permanentCity":"<mba:out name="PERMANENT_CITY" object="cache" />",
"permanentPostalCode":"<mba:out name="PERMANENT_POSTAL_CODE" object="cache" />",
"permanentAddressSince":"<mba:out name="PERMANENT_ADDR_SINCE" object="cache" />",

"auth":"<mba:authorization/>",

 "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
 "mbParam":"<mba:mbparam/>"

}