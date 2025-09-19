<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{
	
	
    "selectedDraft":"<mba:out name="selectedDraft" object="cache"/>",
					
					"chargeAccount":"<mba:out name="chargeAccount" object="cache"/>",
	"beneficiaryName":"<mba:out name="beneficiaryName" object="cache"/>",
					
					
					"reason":"<mba:out name="reason" object="cache"/>",
					"currency":"<mba:out name="currency" object="cache"/>",
					"amount":"<mba:out name="amount" object="cache"/>",
					"branchName":"<mba:out name="branchName" object="cache"/>",
					"customerName":"<mba:out name="customerName" object="cache"/>",
					"idProof":"<mba:out name="idProof" object="cache"/>",
					"idNumber":"<mba:out name="idNumber" object="cache"/>",
					"narration":"<mba:out name="narration" object="cache"/>",					
					<mba:set var="isCollectByOthers" value="${requestScope['UI_CACHE_MANAGER'].cache['isCollectByOthers']}" />
	                "auth":"<mba:authorization/>",
	
	
	"confirmPageData" : [
	                <mba:cget var="selectedDraft" name="selectedDraft"/>
	                <mba:if test="${selectedDraft eq 'BCQ'}">
	                  "ID_DRAFT_TYPE:Bankers Cheque",	
	                </mba:if>
					<mba:if test="${selectedDraft eq 'FCY'}">
	                  "ID_DRAFT_TYPE:Demand Draft",	
	                </mba:if>				
					 <mba:cget var="accIndex" name="chargeAccount"/>
                     <mba:cget var="OpeAccountVO" name="VO_OPR_AC_LIST"/>
                     <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                     "ID_SEL_ACCOUNT:<mba:out value="${ selectedAccountList.accountNumber}"/>",					 
	                 "ID_BENEFICIARY_NAME:<mba:out name="beneficiaryName" object="cache"/>",
					 "ID_REASON:<mba:out name="reason" object="cache"/>",
					 <mba:cget var="currType" name="currency"/>
                     <mba:set var="currDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'CRN',currType)}" />
                     "ID_AMOUNT:${currDesc}<mba:out name="amount" object="cache"/>",
					 <mba:cget var="branchIndex" name="branchName"/>
                     <mba:cget var="BranchVO" name="ValueObject7"/>
                     <mba:set var="selectedBranchList" value="${BranchVO[branchIndex]}"/>
                     "ID_BRANCH:<mba:out value="${ selectedBranchList.branchName}"/>",
					 <mba:cget var="IdType" name="idProof"/>
                     <mba:set var="IdDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'IDT',IdType)}" />
                     "NARRATION:<mba:out name="narration" object="cache"/>",
                    "ID_CHARGES:<mba:out name="CHARGE_AMOUNT" object="cache"/>",
					  <mba:if test="${isCollectByOthers eq 'true'}">
			              "ID_COLLECTORS_NAME:<mba:out name="customerName" object="cache"/>",			              
			              "ID_COLLECTOR_IDDEATILS:${IdDesc}/<mba:out name="idNumber" object="cache"/>"
			           </mba:if>    
	
					
					], 
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
 
}