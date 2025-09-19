<%@ include file="CommonInclude.jsp" %>
{
<mba:fpmtc property="regenerateOTPTimeoutInSeconds" fileName="mBanking.properties"/>
"regenerateOTPTimeoutInSeconds":<mba:out name="regenerateOTPTimeoutInSeconds" object="cache"/>,
"SMSOTPMessage":"<mba:out name="SMS_ON_SCREEN" object="cache"/>",
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}