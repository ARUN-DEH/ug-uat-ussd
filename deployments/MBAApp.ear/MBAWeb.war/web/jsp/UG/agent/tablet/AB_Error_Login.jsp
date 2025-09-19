<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_Error_Login" type="modal" styleSheet="test">
	<Panel id="panel1" layout="vertical" height="40%" width="20%">
	<Label id="label1" width="100%" height="100%" halign="center">
	Message from Agency Banking 
	
	<mbaParams:ErrorMessageTag/></Label>
	<Button id="Ok"  halign="bottom" >Ok<Events><Event eventType="click" actionScript="onBackKeyPressed"/></Events></Button>
	</Panel>
</ViewContainer>
	
