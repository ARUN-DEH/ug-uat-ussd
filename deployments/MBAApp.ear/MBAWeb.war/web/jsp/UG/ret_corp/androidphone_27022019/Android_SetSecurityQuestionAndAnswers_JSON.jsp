<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ include file="CommonInclude.jsp" %>
{
	"action":"SET_SECURITY_QUESTIONS",
	"actionDetails": [
		{
			"params":{
						"securityQuestionFlag":"Q",
						"Questions":[
						<mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
             				{
                                  "questionDescription":"<mba:out value="${questions.questionDescription}"/>",
                                  "questionId":"<mba:out value="${questions.questionId}"/>"
                           }${!rowCounter.last ? ',' : ''}
              			</mba:forEach>
						]
			}
		}
	] ,
	"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	"mbParam": "<mba:mbparam />"
}