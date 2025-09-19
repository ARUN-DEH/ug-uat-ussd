<%@ include file="CommonInclude.jsp" %>
	{
	

		"Title":<mba:out name="SALUTATIONS_LIST" object="cache"/>,
		
		"FieldList":
		[
		
		{
		  "Field1":"First Name",
		  "Field2":"Middle Name",
		  "Field3":"Last Name",
		  "Field4":"Customer ID",
		  "Field5":"Account No.",
		  "Field6":"Date of Birth (DD/MM/YYYY)",
		  "Field8":"Mobile Number",   <%-- first 2 Country code , next 3 std code , last 10 MB number --%>
		  "Field9":"Email ID"

		}
		
		],
	
		"Gender":<mba:out name="GENDER_LIST" object="cache"/>,
		
		"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
		"mbParam":"<mba:mbparam/>"
	
}
	
