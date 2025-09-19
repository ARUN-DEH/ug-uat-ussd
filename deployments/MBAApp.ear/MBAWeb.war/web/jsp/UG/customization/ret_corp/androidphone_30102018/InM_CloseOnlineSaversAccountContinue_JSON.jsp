<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{
	
	
    "selectedAccount":"<mba:out name="Account" object="cache"/>",
					
	"Remarks":"<mba:out name="Remarks" object="cache"/>",
	
	"confirmPageData" : [
	                 <mba:cget var="accIndex" name="Account"/>
                     <mba:cget var="OpeAccountVO" name="VO_OPR_AC_LIST"/>
                      <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                      "selectedAccount:<mba:out value="${selectedAccountList.accountNumber}"/>",
	
	
					
	"Remarks:<mba:out name="Remarks" object="cache"/>",
					],
	
	"auth":"<mba:authorization/>",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
 
}