<%@ include file="AB_IncludeImports.jsp"%>
<AB_ErrorPage>
	<Type>Display</Type>
	<Content><fmt:message key="Error.Page.Info"/></Content>
	<Style>ErrorText</Style>
	<LineBreak>
			<Type>LineBreak</Type>
	</LineBreak>
	<Login>
		<Type>HyperlinkDisplay</Type>
		<URL>AB_AgentLogin_TB</URL>
		<Content><fmt:message key="Login"/></Content>
		<Style>secPanelButton1</Style>
	</Login>
</AB_ErrorPage>