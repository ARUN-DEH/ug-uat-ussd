<%@ include file="CommonInclude.jsp"%>
<Android_ErrorAlert>
<abc>
<Type>
Custom
</Type>
<DataTypeName>ReferPopUp</DataTypeName>
<Data>
<Messages>${requestScope['UI_CACHE_MANAGER'].cache['ERROR_MESSAGE'] }</Messages>
<Style></Style>
<Button>Ok</Button>
<Style></Style> 
<URL>Android_AdhocPayments_ListBillers</URL> 
</Data>
</abc>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Android_ErrorAlert>