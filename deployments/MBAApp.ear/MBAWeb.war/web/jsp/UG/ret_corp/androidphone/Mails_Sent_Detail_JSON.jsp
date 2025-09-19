<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{

	<mba:set var="mailDetail" value="${cm.cache['MAIL_DETAIL']}"/>
	
						"mailSubject":"<mba:out value="${mailDetail.mail.mailSubject}" />",
					    "mailDate":"<mba:out value="${mailDetail.mail.mailDate}" />",
	                    "mailBody":"<mba:out value="${mailDetail.mailBody}"  />",
	                     "mboxId":"<mba:out value="${mailDetail.mail.mboxID}"  />",
	                    "toId":"<mba:out value="${mailDetail.toIDDisplayView}"/>",
	                    "mailChainDetailList":[
						
	            		<mba:forEach items="${mailDetail.mailChainDetail}" var="mailChain" varStatus="position1">
	            		{
	            				"mailChainFromId":"<mba:out value="${mailChain.mailChainFromId}"/>",
								"mailChainToId":"<mba:out value="${mailChain.mailChainToId}"/>",
								"mailChainDate":"<mba:out value="${mailChain.mailChainDate}"/>",
								"mailChainSubject":"<mba:out value="${mailChain.mailChainSubject}"/>",
								"mailChainChildBody":"<mba:out value="${mailChain.mailChainChildBody}"/>"
	            		},
	            		</mba:forEach>
						],
	                     
	                    "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
                     	"mbParam":"<mba:mbparam/>"
	
}
	
	
