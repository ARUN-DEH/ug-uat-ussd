<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{

	"selectedCertificate":"<mba:out name="certificateType" object="cache"/>",
	"isCollectByOthers":"<mba:out name="isCollectByOthers" object="cache"/>",
	"selectedIdProof":"<mba:out name="idProof" object="cache"/>",
	"CustName":"<mba:out name="customerName" object="cache"/>",
	"IdNumber":"<mba:out name="idNumber" object="cache"/>",
	
	
	"cif":"<mba:out name="cif" object="cache"/>",	
	"remarks":"<mba:out name="remarks" object="cache"/>",
	"details":"<mba:out name="userDetails" object="cache"/>",
	"fromDate":"<mba:out name="fromDate" object="cache"/>",
	"toDate":"<mba:out name="toDate" object="cache"/>",
	"fromDay":"<mba:out name="fromDay" object="cache"/>",
	"1":"<mba:out name="fromMonth" object="cache"/>",
	"2":"<mba:out name="fromYear" object="cache"/>",
	"3":"<mba:out name="toDay" object="cache"/>",
	"4":"<mba:out name="toMonth" object="cache"/>",
	"5":"<mba:out name="toYear" object="cache"/>",
	"6":"<mba:out name="asOnDate" object="cache"/>",
	"7":"<mba:out name="asOnDay" object="cache"/>",
	"8":"<mba:out name="asOnMonth" object="cache"/>",
	"9":"<mba:out name="asOnYear" object="cache"/>",
	"Account_CIF_Type":"<mba:out name="account_cifType" object="cache"/>",


            <mba:cget var="branchIndex" name="branchName"/>
            <mba:cget var="BranchVO" name="ValueObject7"/>
            <mba:set var="selectedBranchList" value="${BranchVO[branchIndex]}"/>
            "selectedBranch":"<mba:out value="${ selectedBranchList.branchName}"/>",

            <c:if test="${not empty accountNumber}">
					<mba:cget var="accIndex" name="accountNumber"/>
           <mba:cget var="OprAccountVO" name="ValueObject1"/>
          <mba:set var="selectedAccountList" value="${OprAccountVO[accIndex]}"/>
          "selectedAccount":"<mba:out value="${ selectedAccountList.accountNumber}"/>",
						</c:if> 
						


	
	      
           
	 <mba:cget var="idProofIndex" name="idProof"/>
          
<mba:set var="idProofDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'IDT',idProofIndex)}" />
"identityProof":"${idProofDesc}",

 <mba:cget var="certificateTypeIndex" name="certificateType"/>
          
<mba:set var="certificateTypeDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'CER',certificateTypeIndex)}" />
"CertificateTypeDescription":"${certificateTypeDesc}",
	    
	    
	    
<mba:cget var="toDate" name="toDay"/>					
<mba:cget var="toMonth" name="toMonth"/>					
<mba:cget var="toYear" name="toYear"/>	

<mba:cget var="date" name="fromDay"/>					
<mba:cget var="month" name="fromMonth"/>					
<mba:cget var="year" name="fromYear"/>	



<mba:cget var="asOnSelectedDate" name="asOnDay"/>					
<mba:cget var="asOnSelectedMonth" name="asOnMonth"/>					
<mba:cget var="asOnSelectedYear" name="asOnYear"/>	

<mba:set var="toSelectedDate" value="${toDate}${toMonth}${toYear}" />	
<mba:set var="txnDate" value="${date}${month}${year}" />	
<mba:set var="asOnDateSelected" value="${asOnSelectedDate}${asOnSelectedMonth}${asOnSelectedYear}" />		   
<mba:set var="existingFormat" value="ddMMyyyy" /> 
	
	"confirmPageData" : [
	
	                 
	                     "ID_BRANCH:<mba:out value="${selectedBranchList.branchName}"/>",
	                     
	                    <c:if test="${account_cifType eq 'accountNumber'}">
						"ID_ACCOUNT_NUM:<mba:out value="${selectedAccountList.accountNumber}"/>",
						</c:if> 
						
						
	                    "ID_CHARGES:<mba:out name="CHARGE_AMOUNT" object="cache"/>",
						 
						 
	                     "ID_CERTIFICATE_TYPE:${certificateTypeDesc}",
	                      <c:if test="${not empty toSelectedDate}">
						  "ID_TO_DATE:${fn:parseDateWithUserDateFormat(requestScope['UI_CACHE_MANAGER'],toSelectedDate,existingFormat)}", 
						</c:if> 
						<c:if test="${not empty txnDate}">
						   "ID_FROM_DATE:${fn:parseDateWithUserDateFormat(requestScope['UI_CACHE_MANAGER'],txnDate,existingFormat)}",
						</c:if> 
						<c:if test="${not empty asOnDateSelected}">
						 "ID_AS_ON_DATE:${fn:parseDateWithUserDateFormat(requestScope['UI_CACHE_MANAGER'],asOnDateSelected,existingFormat)}", 
						</c:if> 
						 "ID_REMARKS:<mba:out name="remarks" object="cache"/>",
	                     "ID_USER_DETAILS:<mba:out name="userDetails" object="cache"/>",
	                     
	                     <c:if test="${isCollectByOthers eq 'false'}">	                     
		            		"ID_CUSTOMER_NAME:<mba:out name="customerName" object="cache"/>",					    	
							 "ID_COLLECTOR_IDDEATILS:${idProofDesc}/<mba:out name="idNumber" object="cache"/>",						 
						</c:if> 
						<c:if test="${account_cifType eq 'cif'}">
						 "ID_CIF:<mba:out name="USER_CIFID" object="cache" />",
						</c:if> 
						
						
						
						
					],  
	
	
	"auth":"<mba:authorization/>",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
 
}