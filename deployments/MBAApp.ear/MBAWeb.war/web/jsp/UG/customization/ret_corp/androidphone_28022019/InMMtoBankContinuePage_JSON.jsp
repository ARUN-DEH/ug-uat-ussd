<%@ include file="CommonInclude.jsp" %>
{	
		
	"confirmPageData" : [
	
	                       <mba:cget var="accIndex" name="ACCNT_NO"/>
                            <mba:cget var="OpeAccountVO" name="VO_OPR_AC_LIST"/>
                        <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                       "Account_Number:<mba:out value="${ selectedAccountList.accountNumber}"/>",
	                    "Mobile_Number:<mba:out name="MOB_NO" object="cache"/>",
		     			"Is_Primary_Account:<mba:out name="IS_PRIM_ACCNT" object="cache"/>"
					], 
		
		
		"auth":"<mba:authorization/>",
		"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
		"mbParam":"<mba:mbparam/>"
}