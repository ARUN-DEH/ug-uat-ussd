<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_SelectRegisterMode" pagetype="New"
	styleclass="clsFMBViewcontainer">
	<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
		<Panel id="header_panel" styleclass="clsFMBHeaderPanel">
			<%@ include file="Panel_Header.jsp"%>
		</Panel>
		<Panel id="module_header_panel"
			styleclass="clsFMBModuleHeaderPanel">
			<Panel id="module_panel"
				styleclass="clsFMBModulecontentpnl">
				<Label id="module_label"
					styleclass="clsFMBModuleLabel">
					<mba:message
						key="Panel.SelfEnroll.UserRegistration" />
				</Label>
			</Panel>
			<Panel id="help_panel" styleclass="clsFMBHelpPanel">
				<mba:Help />
			</Panel>
		</Panel>
		<mba:cget name="REGISTRATION_MODE" var="flag" />
		<mba:choose>
			<!-- Online Registration -->
			<mba:when test="${flag eq '1' }">
				<jsp:forward page="Panel_SelfEnrollmentOnlineDetails.jsp"></jsp:forward>
			</mba:when>

			<!-- Offline Registration -->
			<mba:when test="${flag eq '0' }">
				<jsp:forward page="Panel_SelfEnrollmentOfflineDetails.jsp"></jsp:forward>
			</mba:when>

			<!-- Select Register Mode -->
			<mba:otherwise>

				<Panel id="body_panel" styleclass="clsFMBBodyPanel">

					<Panel id="SelfEnrollOnlinePanel"
						styleclass="clsFMBVerticalPanel_buttons">
						<Button id="SelfEnroll_Online"
							name="SelfEnroll_Online" styleclass="clsFMBListButtons"
							type="submit">
							<mba:message key="Selfenroll.online" />
						</Button>
					</Panel>
					<Panel id="SelfEnrollOfflinePanel"
						styleclass="clsFMBVerticalPanel_buttons">
						<Button id="SelfEnroll_Offline"
							name="SelfEnroll_Offline" styleclass="clsFMBListButtons"
							type="submit">
							<mba:message key="Selfenroll.offline" />
						</Button>
					</Panel>
					<Panel id="InquireStatusPanel"
						styleclass="clsFMBVerticalPanel_buttons">
						<Button id="Inquire_status"
							name="Inquire_status" styleclass="clsFMBListButtons"
							type="submit">
							<mba:message key="Selfenroll.status.inq" />
						</Button>
					</Panel>
				</Panel>

			</mba:otherwise>
		</mba:choose>
	</Panel>



<SessKey>
	<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />

</Viewcontainer>

