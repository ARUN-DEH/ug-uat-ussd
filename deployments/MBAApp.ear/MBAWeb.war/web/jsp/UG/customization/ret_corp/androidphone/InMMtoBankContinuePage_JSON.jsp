<%@ include file="CommonInclude.jsp" %>
{	
		
	"confirmPageData" : [
	
	                       <mba:cget var="accIndex" name="TO_ACCOUNT_NO"/>
                            <mba:cget var="OpeAccountVO" name="VO_OPR_AC_LIST"/>
                        <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                       "Account_Number:<mba:out value="${ selectedAccountList.accountNumber}"/>",
	                    "Mobile_Number:<mba:out name="MOBILE_NUMBER" object="cache"/>",
	                  "Amount :<mba:out name="ENTRY_AMT" object="cache"/> <mba:out name="TXN_CRN" object="cache"/>",
	        		  "Remarks :<mba:out name="REMARKS" object="cache"/>"
	                    
					], 
		
		
		"auth":"<mba:authorization/>",
		"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
		"mbParam":"<mba:mbparam/>"
}