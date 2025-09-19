<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{
	<mba:choose>
	<mba:set value="${sessionScope['NEWACCOUNTID']}" var="NEWACCOUNTID"></mba:set>
		<mba:when test="${ not empty NEWACCOUNTID }">            
 				 "accountNumber":"<mba:out value="${NEWACCOUNTID}" entity="ACCOUNTID" />",
 				"accountNickName": "",		
	    </mba:when>
	<mba:otherwise>
		"accountNumber": "<mba:out value="${ValueObject1[account_input2].accountNumber}" entity="ACCOUNTID" />",
		"accountNickName": "<mba:out value="${ValueObject1[account_input2].accountNickName}"  />",
	</mba:otherwise>
	</mba:choose>
	
	"nameOnCard":"<mba:out name="name_on_card_input" object="cache" />",
	"cardType":"${CRTP[card_type_input].description }",
	
	"auth":"<mba:authorization/>",
	<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>

	
			"confirmPageData" : [
					
                     "ID_SEL_ACCOUNT:<mba:out value="${ValueObject1[account_input2].accountNumber}" entity="ACCOUNTID" />",	
	                 "ID_BENEFICIARY_NAME:<mba:out name="name_on_card_input" object="cache"/>",
					 "ID_CARD_TYPE:${CRTP[card_type_input].description }",
					 
					 <mba:cget var="branchIndex" name="Branch"/>
                     <mba:cget var="BranchVO" name="ValueObject7"/>
                     <mba:set var="selectedBranchList" value="${BranchVO[branchIndex]}"/>
                     "ID_BRANCH:<mba:out value="${ selectedBranchList.branchName}"/>",
					  <mba:cget var="IdType" name="IdProof"/>
                     <mba:set var="IdDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'IDT',IdType)}" />
					 "ID_CHARGES:<mba:out name="CHARGE_AMOUNT" object="cache"/>",
                    
					  <mba:if test="${isCollectByOthers eq 'false'}">
					  
			              "ID_COLLECTORS_NAME:<mba:out name="Custname" object="cache"/>",	
			               "ID_COLLECTOR_IDDEATILS:${IdDesc}/<mba:out name="IdNumber" object="cache"/>"
                      </mba:if>    
	                  
					
					], 
	
	

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
 
}