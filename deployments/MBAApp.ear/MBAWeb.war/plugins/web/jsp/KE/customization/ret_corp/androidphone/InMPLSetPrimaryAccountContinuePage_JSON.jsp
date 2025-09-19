<%@ include file="CommonInclude.jsp" %>
{	
		
				"accNo":"<mba:out name="ACCNT_NO" object="cache" />",
				"mobileNo":"<mba:out name="MOB_NO" object="cache" />",
		
	"confirmPageData" : [
	
	                     <mba:cget var="accIndex" name="ACCNT_NO"/>
                            <mba:cget var="OpeAccountVO" name="VO_OPR_AC_LIST"/>
                        <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                       "Account Number:<mba:out value="${ selectedAccountList.accountNumber}"/>",
	                    "Mobile Number:<mba:out name="MOB_NO" object="cache"/>",
		     			"Is PrimaryAcccount:<mba:out name="IS_PRIM_ACCNT" object="cache"/>"
					], 
		
		
		"auth":"<mba:authorization/>",
		"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
		"mbParam":"<mba:mbparam/>"
}