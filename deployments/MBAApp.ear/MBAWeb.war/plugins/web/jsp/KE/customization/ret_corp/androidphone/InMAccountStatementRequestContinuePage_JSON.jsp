<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{	
		  <mba:cget var="accIndex" name="resAccountID"/>
          <mba:cget var="OprAccountVO" name="VO_OPR_AC_LIST"/>
          <mba:set var="selectedAccountList" value="${OprAccountVO[accIndex]}"/>
          "accountNo":"${ selectedAccountList.accountNumber}",
          "resAccountID":"<mba:out name="resAccountID" object="cache"/>",	
		  "selectedFreq":"<mba:out name="SelectedFreq" object="cache"/>",
                "confirmPageData" : [
                   <mba:cget var="selfreq" name="StatementFreq"/>
                   <mba:set var="selFreq" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'FRE',selfreq)}" />
		    "Account_Number:${ selectedAccountList.accountNumber}",					
		    "Frequency:${selFreq}"					
		],
		"auth":"<mba:authorization/>",
		"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
		"mbParam":"<mba:mbparam/>"
}