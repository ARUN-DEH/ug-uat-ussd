<%@ include file="CommonInclude.jsp"%>
<Android_ErrorAlert>
<abc>
<Type>
Custom
</Type>
<DataTypeName>ReferPopUp</DataTypeName>
<Data>
<Messages>${requestScope['UI_CACHE_MANAGER'].cache['result']}</Messages>
<Style></Style>
<Button>Ok</Button>
<Style></Style>
 
<URL>Android_MorePage</URL> 
</Data>
</abc>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam />
<!-- ReferPopUp -->
</Android_ErrorAlert>