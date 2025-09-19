<%@ include file="CommonInclude.jsp" %>

<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{




"MOBILE_NO":"<mba:out name="Mobno" object="cache" />",
"UTILITY_SERVICE":"<mba:out name="ServiceProvider" object="cache" />",
"Name":"<mba:out name="Name" object="cache" />",
"NickName":"<mba:out name="Nickname" object="cache" />",




					<mba:cget var="accIndex" name="DEBIT_ACCOUNT"/>
           <mba:cget var="OprAccountVO" name="ValueObject1"/>
          <mba:set var="selectedAccountList" value="${OprAccountVO[accIndex]}"/>
          "selectedAccount":"<mba:out value="${selectedAccountList.accountNumber}"/>",
	
 <mba:cget var="certificateTypeIndex" name="ServiceProvider"/>
          
<mba:set var="certificateTypeDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'MMPL',certificateTypeIndex)}" />
"CertificateTypeDescription":"${certificateTypeDesc}",

	

"confirmPageData" : [
					     	
							
					"MOBILE_NO:<mba:out name="Mobno" object="cache" />",
					
				    "NAME:<mba:out name="Name" object="cache" />",
					"UTILITY_SERVICE:${certificateTypeDesc}",
					"NICKNAME:<mba:out name="Nickname" object="cache" />",
					
						
					],  
"auth":"<mba:authorization />"	,
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}