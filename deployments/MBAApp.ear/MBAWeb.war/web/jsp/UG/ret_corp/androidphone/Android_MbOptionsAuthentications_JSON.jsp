<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
<mba:set var="ShowSuccess" value="${SHOW_SUCCESS_PAGE}"/>
<mba:set var="NewChannels" value="${NEW_REG_FLAVORS}"/>	

	<mba:if test="${ShowSuccess=='N'}">
			"ShowSuccess":"N",
			"pageName":"Android_MbOptionsAuthentications",
			"eventExecuted":"SelfEnroll_OtherChannels_Submit",	
			<mba:choose>
			<mba:when test="${! NewChannels.contains('U')}">
				"flag":"SMS",
				"smspassword":"",
				"smspassword_confirm":"",
				<mba:set var="weak"  value="${requestScope['UI_CACHE_MANAGER'].cache['WEAK_PWD_RULE']}" />
	<mba:set var="fair"  value="${requestScope['UI_CACHE_MANAGER'].cache['FAIR_PWD_RULE']}" />
	<mba:set var="strong"  value="${requestScope['UI_CACHE_MANAGER'].cache['STRONG_PWD_RULE']}" />
	<mba:set var="ironClad"  value="${requestScope['UI_CACHE_MANAGER'].cache['VSTRONG_PWD_RULE']}" />
    "pwdFields":"<mba:out name="PWD_FIELDS" object="cache"/>",
   
    "rules" :[
	{
	
	
	            "weak": { 
                "char":"${fn:split(weak,'\\|')[0]}", 
                "specials":"${fn:split(weak,'\\|')[1]}",
                "digits": "${fn:split(weak,'\\|')[2]}" 
            }, 
            
             "fair": { 
                "char":"${fn:split(fair,'\\|')[0]}", 
                "specials":"${fn:split(fair,'\\|')[1]}",
                "digits": "${fn:split(fair,'\\|')[2]}" 
            }, 
            
             "strong": { 
                "char":"${fn:split(strong,'\\|')[0]}", 
                "specials":"${fn:split(strong,'\\|')[1]}",
                "digits": "${fn:split(strong,'\\|')[2]}" 
            }, 
            
            "ironclad":{ 
                "char":"${fn:split(ironClad,'\\|')[0]}", 
                "specials":"${fn:split(ironClad,'\\|')[1]}",
                "digits": "${fn:split(ironClad,'\\|')[2]}" 
            },
            
	
	 "minLengthOfPassword":"<mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/>"	
	}
	],
			</mba:when>
			
			<mba:when test="${! NewChannels.contains('S')}"> 
				"flag":"USSD",
				"ussdpin":"",
				"ussdpin_confirm":"",
			
			</mba:when>
			<mba:otherwise>
			"auth":"Transaction Password",
			"flag":"",
			"setPwdFlag":"false",
			</mba:otherwise>
			</mba:choose>
	</mba:if>
			  
<mba:if test="${ShowSuccess=='Y'}">	
<mba:set var="NewDeRegisteredChannels" value="${NEW_DEREG_FLAVORS}"/>
			"ShowSuccess":"Y",
			"pageName":"Android_SelfEnrollOtherChannelsSuccess",
			"eventExecuted":"SelfEnrollOtherChannelsSuccessOk",
"DeRegchannelArray":
[
<mba:forEach var="channal" items="${resultMap}"  varStatus="counter"> 	
<mba:choose>					
	<mba:when test='${counter.last}'>
	{
			"channalKey":"<mba:out value="${channal.key}"/>",
			"channalId":"<mba:out value="${channal.value}"/>"
	}
	</mba:when>
	<mba:otherwise>
	{
			"channalKey":"<mba:out value="${channal.key}"/>",
			"channalId":"<mba:out value="${channal.value}"/>"
	},
	</mba:otherwise>
</mba:choose>
</mba:forEach>
],

  <mba:if test="${NewDeRegisteredChannels.contains('G')}"> 
                      "flag":"logout",   
                </mba:if>
				
</mba:if>	

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"

}
