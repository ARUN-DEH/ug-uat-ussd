<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{	
    
	<mba:cget var="selInstructType" name="InstructType"/>
	<mba:set var="selInstrtType" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'RNI',selInstructType)}" />
	
	
	<mba:set var="ddDays" value="${requestScope['UI_CACHE_MANAGER'].cache['depositDurationDays']}" />
	<mba:set var="ddMonth" value="${requestScope['UI_CACHE_MANAGER'].cache['depositDurationMonths']}" />
	
	
	<mba:cget var="accIndex" name="Deposit_Account"/>
		<mba:cget var="maturityAccIndex" name="Meturity_Account"/>
	
	
	<mba:cget var="oprAccountVO" name="VO_OPR_AC_LIST"/>
	<mba:set var="seldebitAccount" value="${oprAccountVO[accIndex]}"/>
		<mba:set var="selMaturityAccount" value="${oprAccountVO[maturityAccIndex]}"/>
	
	
	
	
	
    <mba:cget var="dopAccountVO" name="ValueObject2"/>
    <mba:set var="selectedAccountList" value="${dopAccountVO[accIndex]}"/>
    
    	<mba:set var="goalName" value="${requestScope['UI_CACHE_MANAGER'].cache['goalName']}" />
    	<mba:set var="muturityDate" value="${requestScope['UI_CACHE_MANAGER'].cache['MURURITY_DATE']}" />
    	
    				"fromDay":"<mba:out name="fromDay" object="cache"/>",
					"fromMonth":"<mba:out name="fromMonth" object="cache"/>",
					"fromYear":"<mba:out name="fromYear" object="cache"/>",
							
				
    

 
<mba:cget var="date" name="fromDay"/>					
<mba:cget var="month" name="fromMonth"/>					
<mba:cget var="year" name="fromYear"/>	

<mba:cget var="toDay" name="01"/>					
<mba:cget var="toMonth" name="01"/>					
<mba:cget var="toYear" name="2099"/>	





<mba:set var="txnDate" value="${date}${month}${year}" />	
	


<mba:set var="toDate" value="${toDay}${toMonth}${toYear}" />	


<mba:set var="existingFormat" value="ddMMyyyy" />
"fromDated":"${fn:parseDateWithUserDateFormat(requestScope['UI_CACHE_MANAGER'],txnDate,existingFormat)}", 
<mba:set var="fromDated" value="${fn:parseDateWithUserDateFormat(requestScope['UI_CACHE_MANAGER'],txnDate,existingFormat)}" />	

    	<mba:set var="tenure" value="${requestScope['UI_CACHE_MANAGER'].cache['tenure']}" />
    	    	<mba:set var="SiFreq" value="${requestScope['UI_CACHE_MANAGER'].cache['selectedSiFreq']}" />
    	    	<mba:set var="fixedAmount" value="${requestScope['UI_CACHE_MANAGER'].cache['fixedAmount']}" />
    	


	"Deposit_Account":"<mba:out value="${ selectedAccountList.accountNumber}"/>",
    "InstructType":"${selInstrtType}",
    "depositDurationMonths": "<mba:out name="depositDurationMonths" object="cache"/>",
    "depositDurationDays": "<mba:out name="depositDurationDays" object="cache"/>",
   
	
	
	
	
	
			
			
			
                   "confirmPageData" : [                   		
					   
						
					    "ID_GOAL_NAME:${goalName}",
						"ID_START_DATE:${fn:parseDateWithUserDateFormat(requestScope['UI_CACHE_MANAGER'],txnDate,existingFormat)}",
						

					    "ID_TENURE:${tenure}",
					    "ID_MUTURITY_DATE:${muturityDate}",
					    
					    
					    <c:if test="${SiFreq eq 'F'}">
					     "ID_SI_FREQENCY:Fortnightly",
					    </c:if> 
					    
					    <c:if test="${SiFreq eq 'M'}">
					     "ID_SI_FREQENCY:Monthly",
					    </c:if> 

					   
					    "ID_FIXED_AMT:${fixedAmount}",
					    "ID_DBT_ACNT:${seldebitAccount.accountNumber}",
					    
					    
					    
					],
					"Rajesh":"Rajesh",	
					"requestMode":"OpenMyGoalAcc",	
					
									
					
					"auth":"<mba:authorization/>",					
					"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
					"mbParam":"<mba:mbparam/>"
}