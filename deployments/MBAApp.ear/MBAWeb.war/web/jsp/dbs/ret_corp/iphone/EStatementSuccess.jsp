<%@ include file="CommonInclude.jsp" %>

<EStatementSuccess>	

		<WebView1>
<Type>Custom</Type>
  <DataTypeName>WebViewData1</DataTypeName>
<Data>
  <Content>
${ESTMNT_URL};jsessionid=${dispatchsessionkey}?CMS_DOC_NAME=${File_Type}
</Content>
</Data>
<Action>Auto</Action> 
</WebView1>
       
       
       
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>
	
</EStatementSuccess>

