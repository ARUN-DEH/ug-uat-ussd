<%@ include file="CommonInclude.jsp" %>

<EStatementSuccess>	

	 <PDFDownload>
                   <Type>HyperlinkDisplay</Type>
                   <Content>Please click here to Open/Download the PDF file.</Content>
                   <URL>${ESTMNT_URL};jsessionid=${dispatchsessionkey}?CMS_DOC_NAME=${File_Type}</URL>                   
                 
       </PDFDownload>
 
       
       
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>
	
</EStatementSuccess>
