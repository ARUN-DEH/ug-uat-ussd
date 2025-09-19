<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{
	
	
	             "selectedAccount":"<mba:out name="accountName" object="cache"/>",
					
					"selectedFrequency":"<mba:out name="frequency" object="cache"/>",
					
	"auth":"<mba:authorization/>",
	
	"confirmPageData" : [
	
	                       <mba:cget var="accIndex" name="accountName"/>
                            <mba:cget var="OpeAccountVO" name="VO_OPR_AC_LIST"/>
                        <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                       "AccountNumber:<mba:out value="${ selectedAccountList.accountNumber}"/>",
	                    
					    
					    <mba:cget var="freqType" name="frequency"/>
                      <mba:set var="freqDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'FRE',freqType)}" />
                      "Selected Fequency:${freqDesc}",
					    				
					     
					
					], 
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
 
}