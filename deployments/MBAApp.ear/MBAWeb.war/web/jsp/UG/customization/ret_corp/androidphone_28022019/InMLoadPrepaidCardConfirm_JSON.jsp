<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>

{

					
		
				      "auth":"<mba:authorization/>",
				      "confirmPageData" : [
									
					 <mba:cget var="accIndex" name="AccountNumber"/>
                     <mba:cget var="OpeAccountVO" name="VO_OPR_AC_LIST"/>
                     <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                     "ID_SEL_ACCOUNT:<mba:out value="${ selectedAccountList.accountNumber}"/>",	
                     				 
	                 <mba:cget var="currType" name="CardType"/>
                     <mba:set var="currDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'TPP',currType)}" />
                     "ID_CARDTYPE:${currDesc}",
					
					<mba:if test="${CardType eq 'OPC'}">
                    "ID_PRPEAIDCARD_NUM:<mba:out name="PrepaidCardNumber" object="cache"/>",
                      </mba:if>
                      
                      <mba:if test="${CardType eq 'MPC'}">
                      <mba:cget var="accIndex" name="PrepaidCardNumber"/>
                     <mba:cget var="OpeAccountVO" name="ValueObject5"/>
                     <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndex]}"/>
                      "ID_PRPEAIDCARD_NUM:<mba:out value="${ selectedCreditAccountList.cardNo} " entity="CREDITCARDNO"/>",
                    	
                    
                      </mba:if>
					
					
					 <mba:cget var="currType" name="Currency"/>
                     <mba:set var="currDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'CRN',currType)}" />
                     "ID_AMOUNT:${currDesc}<mba:out name="AmountEntered" object="cache"/>",
                     
                     <mba:cget var="currType" name="PaymentType"/>
                     <mba:set var="currDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'FRQT',currType)}" />
                     "ID_FREQUNCY:${currDesc}",
                     
                     <mba:if test="${FrequncyType ne ''}">
                    <mba:cget var="currType" name="FrequncyType"/>
                     <mba:set var="currDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'FRE',currType)}" />
                     "ID_FREQUNCYTYPE:${currDesc}",
                      </mba:if> 
                      
                      <mba:if test="${Installments ne ''}">
                      "ID_INSTALLMENTS:<mba:out name="Installments" object="cache"/>",
                      </mba:if> 
                      
                      <mba:if test="${NoOfDays ne ''}">
                      "ID_NOOFDAYS:<mba:out name="NoOfDays" object="cache"/>",
                      </mba:if> 
                      
                      <mba:if test="${TransactionDate ne ''}">
                      "ID_TRASACTIONDATE:<mba:out name="TransactionDate" object="cache"/>",
                      </mba:if> 
                      
                      <mba:if test="${RecurringDate ne ''}">
                      "ID_RECURRINGDATE:<mba:out name="RecurringDate" object="cache"/>",
                      </mba:if> 
					 
					     
	
					
					], 
                     <jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>

					
	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
  "mbParam":"<mba:mbparam/>"
}
