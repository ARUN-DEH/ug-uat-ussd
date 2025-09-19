<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>

{

					"Type":"<mba:out name="Dep_Acc_Type" object="cache" />",
					"currency":"<mba:out name="Currency" object="cache" />",

					"amount":"<mba:out name="DepAmount" object="cache" />",
				
					
					"duration":" <mba:out name="TenureTD" object="cache" /> Month/s",
					
					"debitAccountType":"<mba:out name="USERCHOSENMYACCID" object="cache" />",
					
					
					<mba:cget var="accIndex" name="DebitAccount"/>
						"accIndex":"${accIndex}",
						
	           <mba:cget var="OprAccountVO" name="VO_OPR_AC_LIST"/>
	        
	           
	          <mba:set var="selectedDebitAccountList" value="${OprAccountVO[accIndex]}"/>
	      
	          
	          "selectedDebitAccount":"<mba:out value="${selectedDebitAccountList.accountNumber}"/>",
		
				      "auth":"<mba:authorization/>",
                     <jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>

					"confirmPageData" : [				
					
					 <mba:cget var="Type" name="Dep_Acc_Type"/>
                     <mba:set var="typaDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'TDP',Type)}" />
                     "ID_TYPE_OF_DOP:${typaDesc}",
                                          
                     "ID_DOP_AMNT:<mba:out name="Currency" object="cache" /> <mba:out name="DepAmount" object="cache" />",
                     
                      "Interest Rate:<mba:out name="INTEREST_RATE" object="cache" />%",
                      "Tentative Maturity Amount:<mba:out name="MATURITY_AMOUNT" object="cache" />",
                     	
                     <mba:cget var="Tenure" name="TenureTD"/>
                     <mba:set var="TenureDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'CALD',Tenure)}" />
                      
                     <mba:cget var="DEP_TYPE1" name="Dep_Acc_Type"/>
                     <mba:set var="DEP_TYPE" value="${DEP_TYPE1}"/>
                     
               		 <mba:if test="${DEP_TYPE eq 'TRM'}">
                         "ID_DURATION:${TenureDesc}",
                         "ID_DBT_ACNT:${selectedDebitAccountList.accountNumber}",
                         
                      <mba:cget var="varIntrestPayoutOptionTD" name="IntrestPayoutOptionTD"/>
                      <mba:set var="varIntrestPayoutOptionTDDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'TWVI',varIntrestPayoutOptionTD)}" />
                      "ID_INTEREST_PAYOUT_OPTION:${varIntrestPayoutOptionTDDesc}",
                      
                          <mba:cget var="varMaturityInstructionsTD" name="MaturityInstructionsTD"/>
                     <mba:set var="varMaturityInstructionsTDDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'TRMM',varMaturityInstructionsTD)}" />
                     "ID_MATURITY_INSTRUCTIONS:${varMaturityInstructionsTDDesc}"
                     
                     </mba:if>
                     
                     <mba:if test="${DEP_TYPE eq 'FLX'}">
                      <mba:cget var="TenureFLXD" name="TenureTD"/>
                     <mba:set var="TenureDescFLXD" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'FLXD',TenureFLXD)}" />
                         "ID_DURATION:${TenureDescFLXD}",
                         "ID_DBT_ACNT:${selectedDebitAccountList.accountNumber}",
                          <mba:cget var="varMaturityInstructionsTD" name="MaturityInstructionsTD"/>
                     <mba:set var="varMaturityInstructionsTDDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'FLXM',varMaturityInstructionsTD)}" />
                     "ID_MATURITY_INSTRUCTIONS:${varMaturityInstructionsTDDesc}"
                     </mba:if>
                     <mba:if test="${DEP_TYPE eq 'CAL'}">
                      <mba:set var="TenureDesc" value="900 Days" />
                        "ID_DURATION:${TenureDesc}",
                        "ID_DBT_ACNT:${selectedDebitAccountList.accountNumber}",
                        <mba:cget var="varMaturityInstructionsTD" name="MaturityInstructionsTD"/>
                        <mba:set var="varMaturityInstructionsTDDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'CALM',varMaturityInstructionsTD)}" />
                        "ID_MATURITY_INSTRUCTIONS:${varMaturityInstructionsTDDesc}"
                     </mba:if>
                     
                      
                       
                     
					],		
	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
  "mbParam":"<mba:mbparam/>"
}
