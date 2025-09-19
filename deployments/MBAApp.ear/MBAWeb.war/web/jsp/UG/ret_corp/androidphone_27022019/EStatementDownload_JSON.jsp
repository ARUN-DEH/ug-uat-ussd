<%@ include file="CommonInclude.jsp" %>
{
     
     "stmtType":[
     								<mba:forEach items="${STMT_TYPE_VO}" var="stmtType" varStatus="position">
     								<mba:choose>
			<mba:when test='${position.last}'>
			{
								"stmtTypeDesc":"<mba:out value="${stmtType.description}"/>",
								"stmtTypeCode":"<mba:out value="${stmtType.code}"/>"
}
			</mba:when>
				<mba:otherwise>
								{
								"stmtTypeDesc":"<mba:out value="${stmtType.description}"/>",
								"stmtTypeCode":"<mba:out value="${stmtType.code}"/>"
								},
								</mba:otherwise>
</mba:choose>
								</mba:forEach>
								],
								
 "accountDetailsJson":{"accountsList":[							
                {
                "accountNameValue":"<mba:out value="${ALL}" />",
			    "accountIdValue":"ALL"	
			    }				
							<mba:forEach items="${ESTMT_ACCOUNT_ID}" var="accounts" varStatus="position">
			   <mba:if test='${position.first}'>
                ,
			   </mba:if>
			{
			                "accountNameValue":"<mba:out value="${accounts.accountNickName}" />|<mba:out value="${accounts.accountId}" entity="ACCOUNTID"/>",
							"accountIdValue":"<mba:out value="${accounts.accountId}" />|<mba:out value="${accounts.branchCode}" />|<mba:out value="${accounts.bankCode}" />"
			}
		       <mba:if test='${!position.last}'>
                ,
			   </mba:if>
			   </mba:forEach>
			   ]},
	

							"defaultStartDate":"<mba:out name="DEFAULT_DATE_DAY" object="cache" />",
                            "defaultStartMonth":"<mba:out name="DEFAULT_DATE_MONTH" object="cache" />",
                            "defaultStartYear":"<mba:out name="DEFAULT_DATE_YEAR" object="cache" />",
						
						"defaultEndDate":"<mba:out name="DEFAULT_DATE_DAY" object="cache" />",
                            "defaultEndMonth":"<mba:out name="DEFAULT_DATE_MONTH" object="cache" />",
                            "defaultEndYear":"<mba:out name="DEFAULT_DATE_YEAR" object="cache" />",
                            
     <mba:choose>
	<mba:when test="${empty(ESTATEMENT_VO)}">
		"estatementsList":[],
	</mba:when>
	<mba:otherwise>
    
    "estatementsList":[
	<mba:forEach items="${ESTATEMENT_VO}" var="eStatements" varStatus="position">
	
	<mba:choose>
			<mba:when test='${position.last}'>
			{
				"fileName":"<mba:out value="${eStatements.fileName}"/>",
				
				"fileObjectID":"<mba:out value="${eStatements.objectId}" />",
				"File_Name":"<mba:out value="${position.index}" />",
				
				"stmtFromDate":"<mba:out value="${eStatements.stmtFromDate}"/>",
							
				"stmtToDate":"<mba:out value="${eStatements.stmtToDate}"/>"
			}
			</mba:when>
				<mba:otherwise>
			{
	
				"fileName":"<mba:out value="${eStatements.fileName}"/>",
				
				"fileObjectID":"<mba:out value="${eStatements.objectId}" />",
				"File_Name":"<mba:out value="${position.index}" />",
				
				"stmtFromDate":"<mba:out value="${eStatements.stmtFromDate}"/>",
							
				"stmtToDate":"<mba:out value="${eStatements.stmtToDate}"/>"
			},
</mba:otherwise>
</mba:choose>

	</mba:forEach>

	
],
					</mba:otherwise>		</mba:choose>




"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
    
}
