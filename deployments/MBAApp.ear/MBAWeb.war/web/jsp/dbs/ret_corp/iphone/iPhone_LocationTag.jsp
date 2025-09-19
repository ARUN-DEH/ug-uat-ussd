<%@ include file="CommonInclude.jsp" %>
<iPhoneLocationTag>

    
    <Receipt>
        <Type>Location</Type>
        <Service>GoogleMap</Service>
        <OnSubmit>False</OnSubmit>
    </Receipt>
   
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</iPhoneLocationTag>