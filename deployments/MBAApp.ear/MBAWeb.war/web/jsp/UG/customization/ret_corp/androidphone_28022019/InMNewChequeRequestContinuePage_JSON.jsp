<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{	
   
     <mba:cget var="branchIndex" name="USER_BRANCH"/>
     <mba:cget var="BranchVO" name="ValueObject7"/>
     <mba:set var="selectedBranchList" value="${BranchVO[branchIndex]}"/>
   
   <mba:cget var="accIndex" name="DEBIT_ACCOUNT"/>
   <mba:cget var="OprAccountVO" name="VO_OPR_AC_LIST"/>
   <mba:set var="selectedAccountList" value="${OprAccountVO[accIndex]}"/>
    "accountNo":"<mba:out value="${ selectedAccountList.accountNumber}"/>",
	"noOfChequeLeaves":"<mba:out name="Leaves" object="cache"/>",
	"selbranch":"<mba:out name="USER_BRANCH" object="cache"/>",
	"selchequebook":"<mba:out name="NO_OF_CHEQUES" object="cache"/>",
	<mba:set var="remarks" value="${requestScope['UI_CACHE_MANAGER'].cache['REMARKS']}" />
	<mba:set var="isCollectedByOthers" value="${requestScope['UI_CACHE_MANAGER'].cache['SELFCOLLECT']}" />
	<mba:cget var="selCollectorIdType" name="COLLECTOR_IDTYPE"/>
	<mba:set var="selIdProofType" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'IDT',selCollectorIdType)}" />
	"remarks":"${remarks}",
	"collectedbyothers":"${isCollectedByOthers}",
	"collectorname":"<mba:out name="COLLECTOR_NAME" object="cache"/>",
	"collectoridType":"${selIdProofType}",
	"collectorId":"<mba:out name="COLLECTOR_ID" object="cache"/>",
	"confirmPageData" : [
	       "ID_ACCOUNT_NUM:<mba:out value="${ selectedAccountList.accountNumber}"/>",
           "ID_BRANCH:<mba:out value="${selectedBranchList.branchName}"/>",
           
           "ID_NOF_CHK_BOOKS:<mba:out name="NO_OF_CHEQUES" object="cache"/>", 
           <mba:if test="${remarks ne ''}">
             "ID_REMARKS:${remarks}", 
           </mba:if>
           <mba:if test="${isCollectedByOthers eq 'true'}">
              "ID_COLLECTORS_NAME:<mba:out name="COLLECTOR_NAME" object="cache"/>",              
              "ID_COLLECTOR_IDDEATILS:${selIdProofType}/<mba:out name="COLLECTOR_ID" object="cache"/>",
           </mba:if>
            "ID_CHARGES:<mba:out name="CHARGE_CURRENCY" object="cache" /> <mba:out name="CHARGE_AMOUNT" object="cache" />"
          
       ],
	
	"auth":"<mba:authorization/>",	
	"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	"mbParam": "<mba:mbparam />"
}