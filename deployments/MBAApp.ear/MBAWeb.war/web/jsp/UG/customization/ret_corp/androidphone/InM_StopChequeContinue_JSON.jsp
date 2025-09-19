<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
	
	
    "selectedAccount":"<mba:out name="SELECT_ID" object="cache"/>",
					
	"chequeNumber":"<mba:out name="CHEQUE_NUMBER" object="cache"/>",
	"reason":"<mba:out name="REASON_CODE" object="cache"/>",
	"ChequeNoFrom":"<mba:out name="ChequeNoFrom" object="cache"/>",
	"ChequeNoTo":"<mba:out name="ChequeNoTo" object="cache"/>",
	"ChequeTypeSelection":"<mba:out name="ChequeTypeSelection" object="cache"/>",
					
	
	
	
	"confirmPageData" : [
						"ID_CHARGES:<mba:out name="CHARGE_AMOUNT" object="cache"/>",
	                    <mba:cget var="accIndexSC" name="SELECT_ID"/>
                        <mba:cget var="OpeAccountVO" name="VO_FILTERED_ACCT_LIST"/>
                        <mba:set var="selectedAccountList" value="${OpeAccountVO[accIndexSC]}"/>
                        "ID_ACCOUNT_NUM:<mba:out value="${selectedAccountList.accountNumber}"/>",					
	                    	                   
	                     <mba:cget var="ReasonType" name="REASON_CODE"/>
                         <mba:set var="reasonDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'CSR',ReasonType)}" />
                         "ID_REASON:${reasonDesc}",
	                     <mba:set var="isChequeTypeSelection" value="${requestScope['UI_CACHE_MANAGER'].cache['ChequeTypeSelection']}" />
	                     <mba:if test="${isChequeTypeSelection eq 'M'}">
	                       "ID_CHK_NUM_FROM:<mba:out name="ChequeNoFrom" object="cache"/>",
	                       "ID_CHK_NUM_TO:<mba:out name="ChequeNoTo" object="cache"/>",
	                       "ID_CHK_TYPE:Multiple",
	                     </mba:if>
	                     <mba:if test="${isChequeTypeSelection eq 'S'}">
	                     "ID_CHK_NUM:<mba:out name="CHEQUE_NUMBER" object="cache"/>",
	                      "ID_CHK_TYPE:Single"
	                     </mba:if>   
					],
	
	"auth":"<mba:authorization/>",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
 
}