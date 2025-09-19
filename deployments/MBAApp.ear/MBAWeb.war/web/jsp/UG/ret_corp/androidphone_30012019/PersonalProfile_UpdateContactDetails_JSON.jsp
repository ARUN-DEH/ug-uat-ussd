<%@ include file="CommonInclude.jsp"%>
{

"preferredPhone":"<mba:out value="${preferredPhone}"/>",
"preferredEMail":"<mba:out value="${preferredEMail}"/>",

"cocdCountryCodes":<mba:out value="${cocdCountryCodes}"/>,
"cocdArrayPhone":[
<mba:forEach items="${ValueObject6}" var="cocd" varStatus="position">
<mba:choose>
<mba:when test='${position.last}'>
{
"PrefPhoneDescription":"<mba:out value="${cocd.description}" />",

"PrefPhoneKey":"<mba:out value="${cocd.code}" />"
			}
</mba:when>
<mba:otherwise>
{
"PrefPhoneDescription":"<mba:out value="${cocd.description}" />",

"PrefPhoneKey":"<mba:out value="${cocd.code}" />"
},
</mba:otherwise>
</mba:choose>
</mba:forEach>
	],		

"cocdArrayEMail":[
<mba:forEach items="${ValueObject5}" var="cocd" varStatus="position">
<mba:choose>
<mba:when test='${position.last}'>
{
"PrefEmailDescription":"<mba:out value="${cocd.description}" />",

"PrefEmailKey":"<mba:out value="${cocd.code}" />"
			}
</mba:when>
<mba:otherwise>
{
"PrefEmailDescription":"<mba:out value="${cocd.description}" />",

"PrefEmailKey":"<mba:out value="${cocd.code}" />"
},
</mba:otherwise>
</mba:choose>
</mba:forEach>
	],		

"mobileNumberCountry":"<mba:out value="${mobileNumberCountry}"/>",
"mobileNumberCity":"<mba:out value="${mobileNumberCity}"/>",
"mobileNumberLocalCode":"<mba:out value="${mobileNumberLocalCode}"/>",

"homePhoneNumberCountry":"<mba:out value="${homePhoneNumberCountry}"/>",
"homePhoneNumberCity":"<mba:out value="${homePhoneNumberCity}"/>",
"homePhoneNumberLocalCode":"<mba:out value="${homePhoneNumberLocalCode}"/>",

"workPhoneNumberCountry":"<mba:out value="${workPhoneNumberCountry}"/>",
"workPhoneNumberCity":"<mba:out value="${workPhoneNumberCity}"/>",
"workPhoneNumberLocalCode":"<mba:out value="${workPhoneNumberLocalCode}"/>",

"workExtenNumber":"<mba:out value="${workExtensionNumber}"/>",

"personalEmailId":"<mba:out value="${personalEmailID}"/>",
"workEmailId":"<mba:out value="${workEmailID}"/>",


 "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
 "mbParam":"<mba:mbparam/>"

}