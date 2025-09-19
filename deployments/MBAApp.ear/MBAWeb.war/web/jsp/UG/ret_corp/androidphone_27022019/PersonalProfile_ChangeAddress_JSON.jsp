<%@ include file="CommonInclude.jsp"%>
{

"preferredAddress":"<mba:out value="${PRF_ADDRESS}"/>",
"firstName":"<mba:out value="${FIRST_NAME}"/>",
"lastName":"<mba:out value="${LAST_NAME}"/>",
"cocdArrayCountry":<mba:out value="${cocdArrayCountry}"/>,

<c:if test="${not empty stateArray}">
"stateArray":<mba:out value="${stateArray}"/>,
</c:if>
<c:if test="${empty stateArray}">
"stateArray":[],
</c:if>

<c:if test="${not empty stateArrayComm}">
"stateArrayComm":<mba:out value="${stateArrayComm}"/>,
</c:if>
<c:if test="${empty stateArrayComm}">
"stateArrayComm":[],
</c:if>


<c:if test="${not empty stateArrayPerm}">
"stateArrayPerm":<mba:out value="${stateArrayPerm}"/>,
</c:if>
<c:if test="${empty stateArrayPerm}">
"stateArrayPerm":[],
</c:if>
"cocdArrayAddress":<mba:out value="${cocdArrayAddress}"/>,

"workAddressLineOne":"<mba:out value="${WORK_HOUSE_NO}"/>",
"workAddressLineTwo":"<mba:out value="${WORK_STREET_NO}"/>",
"workAddressLineThree":"<mba:out value="${WORK_STREET_NAME}"/>",
"workCountry":"<mba:out value="${WORK_COUNTRY}"/>",
"workState":"<mba:out value="${WORK_STATE}"/>",
"workCity":"<mba:out value="${WORK_CITY}"/>",
"workPostalCode":"<mba:out value="${WORK_POSTAL_CODE}"/>",
"workAddressSince":"<mba:out value="${WORK_ADDR_SINCE}"/>",

"communicationAddressLineOne":"<mba:out value="${COMMN_HOUSE_NO}"/>",
"communicationAddressLineTwo":"<mba:out value="${COMMN_STREET_NO}"/>",
"communicationAddressLineThree":"<mba:out value="${COMMN_STREET_NAME}"/>",
"communicationCountry":"<mba:out value="${COMMN_COUNTRY}"/>",
"communicationState":"<mba:out value="${COMMN_STATE}"/>",
"communicationCity":"<mba:out value="${COMMN_CITY}"/>",
"communicationPostalCode":"<mba:out value="${COMMN_POSTAL_CODE}"/>",
"communicationAddressSince":"<mba:out value="${COMMN_ADDR_SINCE}"/>",

"permanentAddressLineOne":"<mba:out value="${PERMANENT_HOUSE_NO}"/>",
"permanentAddressLineTwo":"<mba:out value="${PERMANENT_STREET_NO}"/>",
"permanentAddressLineThree":"<mba:out value="${PERMANENT_STREET_NAME}"/>",
"permanentCountry":"<mba:out value="${PERMANENT_COUNTRY}"/>",
"permanentState":"<mba:out value="${PERMANENT_STATE}"/>",
"permanentCity":"<mba:out value="${PERMANENT_CITY}"/>",
"permanentPostalCode":"<mba:out value="${PERMANENT_POSTAL_CODE}"/>",
"permanentAddressSince":"<mba:out value="${PERMANENT_ADDR_SINCE}"/>",


 "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
 "mbParam":"<mba:mbparam/>"

}