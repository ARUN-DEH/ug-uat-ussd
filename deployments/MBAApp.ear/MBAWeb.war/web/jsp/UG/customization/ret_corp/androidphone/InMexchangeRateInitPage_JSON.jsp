<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
  "fromCurrencyList":[ 
	<mba:forEach items="${FOREX_CURR}" var="cocd" varStatus="position">
		    {
				"currencyDesc":"<mba:out value="${cocd.description}" />",
				"currencyCode":"<mba:out value="${cocd.code}" />"
			}${!position.last ? ',' : ''}
	</mba:forEach>
	],
	"toCurrencyList":[ 
		<mba:forEach items="${FOREX_CURR}" var="cocd" varStatus="position">
			    {
					"currencyDesc":"<mba:out value="${cocd.description}" />",
					"currencyCode":"<mba:out value="${cocd.code}" />"
				}${!position.last ? ',' : ''}
		</mba:forEach>
	],
}
