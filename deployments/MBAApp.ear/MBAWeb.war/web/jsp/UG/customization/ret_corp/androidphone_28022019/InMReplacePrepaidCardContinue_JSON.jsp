<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>

{

					
		
				      "auth":"<mba:authorization/>",
				      
				      "confirmPageData" : [
				      
				      <mba:set var="prepaidCard" value="${requestScope['UI_CACHE_MANAGER'].cache['prepaidCard']}" />
    <mba:if test="${prepaidCard ne ''}">
    <mba:cget var="accIndex" name="prepaidCard"/>
                     <mba:cget var="CREDIT_CARD_VO" name="ValueObject5"/>
                      <mba:set var="selectedAccountList" value="${CreAccountVO[accIndex]}"/>
                      
                      "ID_CREDIT_CARD:<mba:out value="${selectedAccountList.accId}"/>",
             
           </mba:if> 
			
	
	
	 "ID_REASON:<mba:out name="reason" object="cache"/>",
					 
					 <mba:cget var="branchIndex" name="branch"/>
                     <mba:cget var="BranchVO" name="ValueObject7"/>
                     <mba:set var="selectedBranchList" value="${BranchVO[branchIndex]}"/>
                     "ID_BRANCH:<mba:out value="${ selectedBranchList.branchName}"/>",
                     
					 
  
					  <mba:if test="${isCollectByOthers eq 'N'}">
					       <mba:cget var="IdType" name="idType"/>
                     <mba:set var="IdDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'IDT',IdType)}" />
			              "ID_COLLECTORS_NAME:<mba:out name="collectorsName" object="cache"/>",			              
			              "ID_COLLECTOR_IDDEATILS:${IdDesc}/<mba:out name="idNumber" object="cache"/>"
			           </mba:if>    
	
	
    
    
	

           
	    
	    
					],
                     <jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>

					
	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
  "mbParam":"<mba:mbparam/>"
}
