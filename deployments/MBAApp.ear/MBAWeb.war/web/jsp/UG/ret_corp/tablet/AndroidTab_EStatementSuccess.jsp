<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_EStatementSuccess" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" >

<Panel>

		<PDFReaderMain id="PDFReaderMain" name="PDFReaderMain"
		 PDF_Data="<mba:out name="File_Data" object="cache" />|<mba:out name="File_Type" object="cache"/>" 
		/> 
</Panel>
	
       
       
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>
	
</Viewcontainer>

