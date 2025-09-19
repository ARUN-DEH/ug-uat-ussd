<%@ include file="CommonInclude.jsp" %>
{

"accountTypeList":[
<mba:forEach items="${ValueObject5}" var="cocd" varStatus="position">
<mba:choose>
<mba:when test='${position.last}'>
{
"accountTypeDesc":"<mba:out value="${cocd.description}" />",

"accountTypeCode":"<mba:out value="${cocd.code}" />"
			}
</mba:when>
<mba:otherwise>
{
"accountTypeDesc":"<mba:out value="${cocd.description}" />",

"accountTypeCode":"<mba:out value="${cocd.code}" />"
},
</mba:otherwise>
			</mba:choose>
</mba:forEach>
	],							
							

"currencyList":[
<mba:forEach items="${ValueObject6}" var="cocd" varStatus="position">
<mba:choose>
<mba:when test='${position.last}'>
{
"currencyDesc":"<mba:out value="${cocd.description}" />",

	"currencyCode":"<mba:out value="${cocd.code}" />"
			}
</mba:when>
<mba:otherwise>
{
	"currencyDesc":"<mba:out value="${cocd.description}" />",

	"currencyCode":"<mba:out value="${cocd.code}" />"
	},
	</mba:otherwise>
			</mba:choose>
		</mba:forEach>
	],
	"preferred_networkType":"<mba:out name="PREFERRED_NWK_OBK_CP" object="cache"/>",							
"cocdArrayCountry":<mba:out value="${cocdArrayCountry}"/>,							
		
		
		
		
		"countryList":[
<mba:forEach items="${COUNTRY_LIST}" var="cocd" varStatus="position">
<mba:choose>
<mba:when test='${position.last}'>
{
"countryDesc":"<mba:out value="${cocd.description}" />",

	"countryCode":"<mba:out value="${cocd.code}" />"
			}
</mba:when>
<mba:otherwise>
{
	"countryDesc":"<mba:out value="${cocd.description}" />",

	"countryCode":"<mba:out value="${cocd.code}" />"
	},
	</mba:otherwise>
			</mba:choose>
		</mba:forEach>
	],
		
		
		
		
								
"networkType":[							
<mba:forEach items="${ValueObject7}" var="cocd" varStatus="position">

<mba:choose>
		<mba:when test="${cocd.code ne 'WIB'}">
		<mba:choose>
<mba:when test='${position.last}'>
{
	"networkTypeDesc":"<mba:out value="${cocd.description}" />",
		
	"networkTypeCode":"<mba:out value="${cocd.code}" />"
			}
</mba:when>
<mba:otherwise>
		
	{
	"networkTypeDesc":"<mba:out value="${cocd.description}" />",
		
	"networkTypeCode":"<mba:out value="${cocd.code}" />"
	},
</mba:otherwise>
</mba:choose>
</mba:when>
</mba:choose>	
</mba:forEach>
	],							
				
<mba:if test="${USERTYPE eq '2'}">
	"accessType":[		
<mba:forEach items="${ACCESSTYPE}" var="cocd" varStatus="position">
<mba:choose>
<mba:when test='${position.last}'>
{
"accessTypeDesc":"<mba:out value="${cocd.description}" />",
"accessTypeCode":"<mba:out value="${cocd.code}" />"
			}
</mba:when>
<mba:otherwise>
	{									
"accessTypeDesc":"<mba:out value="${cocd.description}" />",
"accessTypeCode":"<mba:out value="${cocd.code}" />"
},
	
	</mba:otherwise>
			</mba:choose>									
</mba:forEach>
],
</mba:if>
				

				
				
				
				
				
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
}