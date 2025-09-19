<%@ include file="CommonInclude.jsp" %>

<EStatementSuccess>	

		<!--  <WebView1>
<Type>WebView</Type>
<URL>http://10.95.100.39:9080/MBAWeb/CMSDOC;jsessionid=${SESSION_KEY}?CMS_DOC_NAME=PDF_DATA</URL>
<Action>Auto</Action> 
</WebView1>-->

		<PDFView>
<Type>Custom</Type>
  <DataTypeName>CustomWebView</DataTypeName>
<Data>
<Content>
<mba:out name="File_Data" object="cache" />|<mba:out name="File_Type" object="cache"/>
</Content>
</Data>
<Action>Auto</Action> 
</PDFView>
       
       
       
       
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>
	
</EStatementSuccess>

