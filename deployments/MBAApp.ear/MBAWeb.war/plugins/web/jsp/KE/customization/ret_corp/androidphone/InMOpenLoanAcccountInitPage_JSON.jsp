<%@ include file="CommonInclude.jsp"%>
{

 "reqType" : [
        <mba:forEach items="${TOR_COCD}" var="reqType" varStatus="reqTypePosition">
         {
             "optName": "<mba:out value="${reqType.description}" />",
             "optId": "<mba:out value="${reqType.code}" />"
         }${!reqTypePosition.last ? ',' : ''}
          </mba:forEach>
    	],
 "typeOfFacility" : [
        <mba:forEach items="${TOF_COCD}" var="typeOfFacility" varStatus="typeOfFacilityPosition">
         {
             "optName": "<mba:out value="${typeOfFacility.description}" />",
             "optId": "<mba:out value="${typeOfFacility.code}" />"
         }${!typeOfFacilityPosition.last ? ',' : ''}
          </mba:forEach>
    	],
 "repaymentSrc" : [
        <mba:forEach items="${RPS_COCD}" var="repaymentSrc" varStatus="repaymentSrcPosition">
         {
             "optName": "<mba:out value="${repaymentSrc.description}" />",
             "optId": "<mba:out value="${repaymentSrc.code}" />"
         }${!repaymentSrcPosition.last ? ',' : ''}
          </mba:forEach>
    	],
  "securityOffered" : [
        <mba:forEach items="${SEO_COCD}" var="securityOffered" varStatus="securityOfferedPosition">
         {
             "optName": "<mba:out value="${securityOffered.description}" />",
             "optId": "<mba:out value="${securityOffered.code}" />"
         }${!securityOfferedPosition.last ? ',' : ''}
          </mba:forEach>
    	],
   "amntPaymentMode" : [
        <mba:forEach items="${PRP_COCD}" var="amntPaymentMode" varStatus="amntPaymentModePosition">
         {
             "optName": "<mba:out value="${amntPaymentMode.description}" />",
             "optId": "<mba:out value="${amntPaymentMode.code}" />"
         }${!amntPaymentModePosition.last ? ',' : ''}
          </mba:forEach>
    	],

 "sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
 "mbParam":"<mba:mbparam />"
}