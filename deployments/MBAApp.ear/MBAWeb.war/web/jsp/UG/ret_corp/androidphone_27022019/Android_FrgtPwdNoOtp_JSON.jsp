<%@ include file="CommonInclude.jsp" %>
{
<mba:fpmtc property="regenerateOTPTimeoutInSeconds" fileName="mBanking.properties"/>
"regenerateOTPTimeoutInSeconds":<mba:out name="regenerateOTPTimeoutInSeconds" object="cache"/>,
   "otpMessage":"OTP has been sent to you mobile number registered with Bank ${ValueObject7}",
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",                      
	"mbParam":"<mba:mbparam/>"
}
