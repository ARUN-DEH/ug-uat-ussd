<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{

<mba:set var="NewRegisteredChannels" value="${NEW_REG_FLAVORS}"/>
<mba:set var="NewDeRegisteredChannels" value="${NEW_DEREG_FLAVORS}"/>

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

"channalArray":
[					
<mba:if test="${NewRegisteredChannels.size()!='0'}">

<mba:set var="regCounter" value="1"/>
<mba:set var="regListSize" value="${NewRegisteredChannels.size()}"/>

	<mba:forEach items="${CHANNAL_ARRAY}" var="channal" varStatus="counter">
	<mba:if test="${NewRegisteredChannels.contains(channal.getChannal_code())}">
		<mba:choose>					
				<mba:when test='${regCounter eq regListSize}'>		
							{
								"channalName":"<mba:out value="${channal.getChannal_Name()}"/>"
							}
				</mba:when>
					<mba:otherwise>	
							{
								"channalName":"<mba:out value="${channal.getChannal_Name()}"/>"
								<mba:set var="regCounter" value="${regCounter + 1}"/>
							},
					</mba:otherwise>
		</mba:choose>		
	</mba:if>
	</mba:forEach>
</mba:if>
],
	
<mba:if test="${NewRegisteredChannels.size()!='0'}">
<mba:choose>
	<mba:when test="${NewRegisteredChannels.contains('U') && NewRegisteredChannels.contains('S')}">
	"flag":"SMSUSSD",
	"setPwdFlag":"true",
	"smspassword":"",
	"smspassword_confirm":"",
	"ussdpin":"",
	"ussdpin_confirm":"",
	</mba:when>
	<mba:when test="${NewRegisteredChannels.contains('U') && !NewRegisteredChannels.contains('S')}">
	"flag":"USSD",
	"setPwdFlag":"true",
	"ussdpin":"",
	"ussdpin_confirm":"",
	</mba:when>
	<mba:when test="${!NewRegisteredChannels.contains('U') && NewRegisteredChannels.contains('S')}">
	"flag":"SMS",
	"setPwdFlag":"true",
	"smspassword":"",
	"smspassword_confirm":"",
	</mba:when>
<mba:otherwise>
"flag":"",
"setPwdFlag":"false",
</mba:otherwise>
</mba:choose>
</mba:if>
				
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}
				