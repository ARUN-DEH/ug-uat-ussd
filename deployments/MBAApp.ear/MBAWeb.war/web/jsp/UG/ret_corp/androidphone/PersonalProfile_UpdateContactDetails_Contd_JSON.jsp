<%@ include file="CommonInclude.jsp"%>
{

"preferredPhone":"<mba:out name="PRF_PHN" object="cache" />",
"preferredEMail":"<mba:out name="PRF_EMAIL" object="cache" />",

"mobileNumberCountry":"<mba:out name="MOBILE_NUMBERCOUNTRY" object="cache" />",
"mobileNumberCity":"<mba:out name="MOBILE_NUMBERCITY" object="cache" />",
"mobileNumberLocalCode":"<mba:out name="MOBILE_NUMBERLOCALCODE" object="cache" />",

"homePhoneNumberCountry":"<mba:out name="HOME_PH_NUMBERCOUNTRY" object="cache" />",
"homePhoneNumberCity":"<mba:out name="HOME_PH_NUMBERCITY" object="cache" />",
"homePhoneNumberLocalCode":"<mba:out name="HOME_PH_NUMBERLOCALCODE" object="cache" />",

"workPhoneNumberCountry":"<mba:out name="WORK_PH_NUMBERCOUNTRY" object="cache" />",
"workPhoneNumberCity":"<mba:out name="WORK_PH_NUMBERCITY" object="cache" />",
"workPhoneNumberLocalCode":"<mba:out name="WORK_PH_NUMBERLOCALCODE" object="cache" />",

"workExtenNumber":"<mba:out name="WORK_EXTN_NUMBER" object="cache" />",

"personalEmailId":"<mba:out name="PERSONAL_EMAILID" object="cache" />",
"workEmailId":"<mba:out name="WORK_EMAILID" object="cache" />",

"auth":"<mba:authorization/>",

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}