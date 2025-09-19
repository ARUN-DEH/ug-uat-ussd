<%@ include file="CommonInclude.jsp"%><Viewcontainer id="Panel_OtpGen"
	presentmodally="true" styleclass="clsFMBErrorContainer">
<Panel id="body_panel" styleclass="clsFMBErrorMessagebodyPanel">
<Panel id="message_panel" styleclass="clsFMBErrorPanel">
<Label id="ERROR_MESSAGE" styleclass="clsFMBErrorMessage"><mba:message
	key="OTPAlert.Button.msg" /></Label>
</Panel>
<Panel id="button_panel" styleclass="clsOkPanel">
<Label id="OkSingle" styleclass="clsFMBOkLabel"><mba:message
	key="Panel.Button.Ok" /></Label>
<Events>
<Event action="onbackkeypressed" type="click"></Event>
</Events>
</Panel>
</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>