<%@ include file="CommonInclude.jsp" %>
{

     "successMessage":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
     "name":"<mba:out name="NAME" object="cache" />",
    "mailingAddress":"<mba:out name="MADDR" object="cache" />",
    "dateOfBirth":"<mba:out name="DOB" object="cache" />",
	"income":"<mba:out name="INCOME_DESC" object="cache" />",
	"occupation":"<mba:out name="OCCUPATION_DESC" object="cache" />",
	"cardType":"<mba:out name="CARDTYPE_DESC" object="cache" />",
	 "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
     "mbParam":"<mba:mbparam/>"

}