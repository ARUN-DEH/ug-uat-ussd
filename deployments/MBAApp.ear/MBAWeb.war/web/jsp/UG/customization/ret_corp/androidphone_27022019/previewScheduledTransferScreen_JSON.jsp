<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{		
	<mba:cget var="txnType" name="TXN_TYPE"/>
	<mba:cget var="debitIndex" name="DEBIT_ACCOUNT"/>
	<mba:cget var="creditIndex" name="CREDIT_ACCOUNT"/>
	<mba:cget var="toType" name="toType"/>
	
	<mba:if test='${txnType ne "null" }'>
				<mba:set value="${accountMapEntries[txnType]}" var="fromAccountVO" />
	</mba:if>			
	
	<mba:choose>
	<mba:when test='${toType eq "O" || toType eq "C"}'>
			<mba:set value="${toAccountMapEntries[txnType]}" var="toAccountVO" />
			<mba:set var="creditRecord" value="${toAccountVO[creditIndex]}"/>			
			"toAccount":"<mba:out value="${creditRecord.accountNickName}"/> - <mba:out value="${creditRecord.accountNumber}" entity="ACCOUNTID"/>",
	</mba:when>
	<mba:when test='${toType eq "S" }'>
			<mba:cget var="toAccountVO" name="BILLER_LIST_DETAILS"/>
			<mba:set var="creditRecord" value="${toAccountVO[creditIndex]}"/>
			"toAccount":"<mba:out value="${creditRecord.billerNickName}"/>",
	</mba:when>
	<mba:when test='${toType eq "P" }'>
			<mba:cget var="toAccountVO" name="benefVoList"/>
			<mba:set var="creditRecord" value="${toAccountVO[creditIndex]}"/>
			"toAccount":"<mba:out value="${creditRecord.beneficiaryNickName}"/>",
	</mba:when>
	<mba:otherwise>
			<mba:cget var="toAccountDetail" name="DESTINATON_NICKNAME"/>
			"toAccount":"<mba:out value="${toAccountDetail}"/>",
	</mba:otherwise>
	</mba:choose>
	
	<mba:set var="debitRecord" value="${fromAccountVO[debitIndex]}"/>
	
					"fromAccount":"<mba:out value="${debitRecord.accountNumber}" entity="ACCOUNTID"/>",
										
					"entryAmount":"<mba:out name="ENTRY_AMT" object="cache" />",
					
					"txnCurrency":"<mba:out name="TXN_CRN" object="cache" />",
															
					<mba:cget var="date" name="TXN_DATE_day"/>
					
					<mba:cget var="month" name="TXN_DATE_month"/>
					
					<mba:cget var="year" name="TXN_DATE_year"/>
					
					<mba:set var="txnDate" value="${date}${month}${year}" />
					
					<mba:set var="existingFormat" value="ddMMyyyy" />

					"txnDate":"<mba:out name="TXN_DATE" object="cache" />",

					<mba:cget var="freqType" name="REC_FREQ"/>
								
					<mba:set var="freqDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'MDMF',freqType)}" />
					
					"frequency":"${freqDesc}",
					
					"noOfInstallments":"<mba:out name="REC_INSTLMNT" object="cache" />",
					
						"exchangeRate":"<mba:out name="EXCHANGE_RATE" object="cache" />",
					
					"noOfDays":"<mba:out name="REC_NDAYS" object="cache" />",
					
					<mba:cget var="holCrit" name="HOL_CRIT"/>
					
					<mba:set var="holCritDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'HOL',holCrit)}" />
					
					"holiday":"${holCritDesc}",
					
					"remarks":"<mba:out name="REMARKS" object="cache" />",
					
					<mba:choose>
                    	<mba:when test="${NORULES eq 'N'}">
                
                
                			"ruleAuthority":[{
                            	"rules":[
                                	<mba:forEach items="${WFRULE}" var="rule" varStatus="position">
                                    	<mba:choose>
                                        <mba:when test='${position.last}'>
                                        {
                                        	"ruleId":"<mba:out value="${rule.ruleId}"/>",                                                                                                   
                                            "ruleValue":"<mba:out value="${rule.ruleAuthority}"/>",
                                            "noOfApprovers":"<mba:out value="${rule.noOfApprovers}"/>",
                                            "followHierarchy":"<mba:out value="${rule.followHierarchyFlag}"/>"
                                        }
                                        </mba:when>
                                        <mba:otherwise>
                                        {                                                                                   
                                        	"ruleId":"<mba:out value="${rule.ruleId}"/>",                                                                                                   
                                            "ruleValue":"<mba:out value="${rule.ruleAuthority}"/>",
                                            "noOfApprovers":"<mba:out value="${rule.noOfApprovers}"/>",
                                            "followHierarchy":"<mba:out value="${rule.followHierarchyFlag}"/>"                                                   
                                        },
                                        </mba:otherwise>                                                                                                                                          </mba:choose>                                                                                                                                                                
                                </mba:forEach>
                               	]
                           }],
                                                
                		   <mba:set var="selectedRule" value="${WFRULE[0]}"></mba:set>                           
                                                                               
                			"userRoleDetails":[
                			<mba:forEach items="${ROLE_DETAILS}" var="roleDetails" varStatus="rowCounter">
                			<mba:choose>
                            <mba:when test='${rowCounter.last}'>
                                                                {
                                                                                                
                                                <mba:choose>
                                                                <mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">                                                                                
                                                                                "roleDetailDesc":"<mba:out value="${roleDetails[0].roleDesc}" />",
                                                                </mba:when>
                                                                <mba:otherwise>
                                                                               "roleDetailDesc":"Select User",
                                                                               "selectUser":"Select User",
                                                                </mba:otherwise>
                                                </mba:choose>

                                                "userRole":[
                                                                {
                                                                                "userId":"ALL",
                                                                               "userRoleDesc":"ALL ROLE",
                                                                                "userIdValue":"ALL"
                                                                },
                                                <mba:forEach items="${roleDetails}" var="role" varStatus="position">
                                                <mba:choose>
                                                                <mba:when test='${position.last}'>
                                                                {
                                                                                                                                                <mba:choose>
                                                                <mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
                                                                                "userId":"<mba:out value="${role.userId}"/>",
                                                                </mba:when>
                                                                <mba:otherwise>
                                                                               "userId":"<mba:out value="${role.userId}-${role.roleDesc}"/>",
                                                                               "userRoleDesc":"<mba:out value="${role.roleDesc}"/>",
                                                                </mba:otherwise>
                                                </mba:choose>

                                                                                "userIdValue":"<mba:out value="${role.userId}"/>"

                                                                }
                                                                </mba:when>
                                                                <mba:otherwise>
                                                                {
                                                                                                                <mba:choose>
                                                                <mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
                                                                                "userId":"<mba:out value="${role.userId}"/>",
                                                                </mba:when>
                                                                <mba:otherwise>
                                                                               "userId":"<mba:out value="${role.userId}-${role.roleDesc}"/>",
                                                                               "userRoleDesc":"<mba:out value="${role.roleDesc}"/>",
                                                                </mba:otherwise>
                                                </mba:choose>

                                                                                "userIdValue":"<mba:out value="${role.userId}"/>"
                                                                },
                                                                </mba:otherwise>                                                          
                                                                </mba:choose>
                
                                                </mba:forEach>
                                                ]

                                                                }
                                                                </mba:when>
                                                                <mba:otherwise>
                                                                {
                                                                                
                                                <mba:choose>
                                                                <mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">                                                                                
                                                                                "roleDetailDesc":"<mba:out value="${roleDetails[0].roleDesc}" />",
                                                                </mba:when>
                                                                <mba:otherwise>
                                                                               "roleDetailDesc":"Select User",
                                                                               "selectUser":"Select User",
                                                                </mba:otherwise>
                                                </mba:choose>
                                                
                                                
                                                "userRole":[
                                                                {
                                                                                "userId":"ALL",
                                                                               "userRoleDesc":"ALL ROLE",
                                                                                "userIdValue":"ALL"
                                                                },
                                                <mba:forEach items="${roleDetails}" var="role" varStatus="position">
                                                <mba:choose>
                                                                <mba:when test='${position.last}'>
                                                                {
                                                                                                                                                <mba:choose>
                                                                <mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
                                                                                "userId":"<mba:out value="${role.userId}"/>",
                                                                </mba:when>
                                                                <mba:otherwise>
                                                                               "userId":"<mba:out value="${role.userId}-${role.roleDesc}"/>",
                                                                               "userRoleDesc":"<mba:out value="${role.roleDesc}"/>",
                                                                </mba:otherwise>
                                                </mba:choose>

                                                                                "userIdValue":"<mba:out value="${role.userId}"/>"

                                                                }
                                                                </mba:when>
                                                                <mba:otherwise>
                                                                
                                                                {
                                                                                                                <mba:choose>
                                                                <mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
                                                                                "userId":"<mba:out value="${role.userId}"/>",
                                                                </mba:when>
                                                                <mba:otherwise>
                                                                               "userId":"<mba:out value="${role.userId}-${role.roleDesc}"/>",
                                                                               "userRoleDesc":"<mba:out value="${role.roleDesc}"/>",
                                                                </mba:otherwise>
                                                </mba:choose>

                                                                                "userIdValue":"<mba:out value="${role.userId}"/>"
                                                                },
                                                                </mba:otherwise>                                                          
                                                                </mba:choose>
                                                </mba:forEach>
                                                ]
                                                                },
                                                                </mba:otherwise>                                                          
                                                                </mba:choose>
                
                                                
                                                </mba:forEach>
                                                ],
                                                                                                                
                                                                
                                                                
                                                </mba:when>
                                                                                                                                
                                                                </mba:choose>						
					
					
					"confirmPageData" : [
	
	
					
				"ID_FROM_ACCOUNT:<mba:out value="${debitRecord.accountNumber}"/>",
			
	               <mba:if test='${toType eq "P" }'>
				"ID_TO_ACCOUNT_NUM:<mba:out value="${creditRecord.beneficiaryAccountNumber}"/>",
	               </mba:if>
			
			   <mba:if test='${toType eq "S" }'>
			  "ID_TO_ACCOUNT_NUM:<mba:out value="${creditRecord.billerNickName}"/>",
	               </mba:if>
	               <mba:if test='${toType eq "O" || toType eq "C" }'>
	          	"ID_TO_ACCOUNT_NUM:<mba:out value="${creditRecord.accountNumber}"/>",
	               </mba:if>
	               
	             "ID_AMOUNT:<mba:out name="ENTRY_AMT" object="cache"/>",
                "ID_REMARKS:<mba:out name="REMARKS" object="cache" />",
                "ID_CURRENCY:<mba:out name="TXN_CRN" object="cache" />",
                
                
                "ID_FREQUENCY:<mba:out value="${freqDesc}"/>",
                
					
					"ID_INSTALLMENTS:<mba:out name="REC_INSTLMNT" object="cache" />",
					
				
					"ID_NUMBER_OF_DAYS:<mba:out name="REC_NDAYS" object="cache" />",
	                  
					],  
				
					"auth":"<mba:authorization />",
					<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
					"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
					"mbParam":"<mba:mbparam/>"
	}