<%@ include file="CommonInclude.jsp"%>
{

 "depositAccountsList" : [<mba:forEach items="${ValueObject2}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",

							"index":"<mba:out value="${position.index}"/>"
			}
			</mba:when>
				<mba:otherwise>
				{
				       	    "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",

							"index":"<mba:out value="${position.index}"/>"
				},
						</mba:otherwise>
						</mba:choose>
						</mba:forEach>
    	],

  "renewalList" : [
        <mba:forEach items="${RNW_TD_ROF_COCD}" var="rnwList" varStatus="rnwListPosition">
         {
             "optName": "<mba:out value="${rnwList.description}" />",
             "optId": "<mba:out value="${rnwList.code}" />"
         }${!rnwListPosition.last ? ',' : ''}
          </mba:forEach>
    	],



  "currencyList":[
        <%-- <mba:forEach items="${CURRENCY_LIST}" var="curr" varStatus="Position">
         {
             "currencyDesc": "<mba:out value="${curr.description}" />",
             "currencyCode": "<mba:out value="${curr.code}" />"
         }${!Position.last ? ',' : ''}
          </mba:forEach> --%>

           {
             "currencyDesc": "KES",
             "currencyCode": "KES"
         }
    	],


    "debitAccount":[
        <mba:forEach items="${VO_OPR_AC_LIST}" var="accounts" varStatus="Position">
         {
             "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
             "index":"<mba:out value="${Position.index}"/>",
			 "accountBalance": "<mba:out value="${accounts.availableBalance}"/>"
         }${!Position.last ? ',' : ''}
          </mba:forEach>
    	],
    "tenure":[
        <mba:forEach items="${TENURE}" var="tenure" varStatus="Position">
         {
             "tenureDesc": "<mba:out value="${tenure.description}" />",
             <mba:choose>
            <mba:when test='${tenure.code == "DAY"}'>
               "tenureCode": "<mba:out value="0" />"
            </mba:when>
            <mba:otherwise>
               "tenureCode": "<mba:out value="${tenure.code}" />"
            </mba:otherwise>
            </mba:choose>

         }${!Position.last ? ',' : ''}
          </mba:forEach>
    	],
    	 "Rajesh":"Rajeshh",

    	  "siFrequency" : [

				{
				       	    "frequency":"Fortnightly",

							"frequencyId":"F"
				},



				{
				       	    "frequency":"Monthly",

							"frequencyId":"M"
				}

    	],



    	 "meturityAccount":[
        <mba:forEach items="${VO_OPR_AC_LIST}" var="accounts" varStatus="Position">
         {
             "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
             "index":"<mba:out value="${Position.index}"/>",
			 "accountBalance": "<mba:out value="${accounts.availableBalance}"/>"
         }${!Position.last ? ',' : ''}
          </mba:forEach>
    	],
		"tenureDD" : [
			{
			   "tenureID":"12",
			   "tenureName":"12"
			},
			{
			   "tenureID":"24",
			   "tenureName":"24"
			}
		],
 "sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
 "mbParam":"<mba:mbparam />"
}
