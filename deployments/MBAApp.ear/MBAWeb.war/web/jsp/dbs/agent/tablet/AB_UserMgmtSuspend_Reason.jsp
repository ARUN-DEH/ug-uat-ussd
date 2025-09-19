<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtSuspend_Reason" layout="vertical" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">
	
	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
		<jsp:param name="isSubMenu" value="N"/>
	</jsp:include>

	<Panel id="UserMgmtSuspendReasonPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="SuspendHeaderLabel4"  sepspacing="0">
			<fmt:message key="User.Management.Suspend"/>
		</Label>
		
		<Panel id="SuspendReasonPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >
			<Panel id="Suspend_BreadCrumb_Step2" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" styleclass="Migration_U1" halign="left" imagesrc="am_step3_2.png"  umeenabled="false" />
			</Panel>
			<%@ include file="AB_Error.jsp"%>
			<Panel  vscrollable="true" showscrollbar="true" id="SuspendHeaderPanel" layout="vertical" styleclass="Migration_U5"  sepspacing="0" >

				<Panel styleclass="Migration_Acc4"  layout="horizontal"  sepspacing="10">
				</Panel>
				<Panel  styleclass="Migration_U6"  layout="horizontal"  sepspacing="10">

					<Label styleclass="Migration_U7" id="SuspendReasonLabel5"   >
						<fmt:message key="User.Management.Reason"/>
					</Label>

	         		<Select id="Reasons" fontsize="15" placeholder="Select" valign="top" viewmode="picker" styleclass="Migration_U8" width="30%">
						<mba:forEach items="${ValueObject7}" var="reasons">
							<mba:set var="reason"><fmt:message key="Reasons"/></mba:set>
							<Option value="<mba:out value="${reasons.reason}"/>"
								<mba:if test='${reason eq reasons.reason}'>
									selected="1"
								</mba:if>
							><mba:out value="${reasons.reason}"/></Option>
						</mba:forEach>
					</Select>
				</Panel>
				<Panel  styleclass="Migration_U6"  layout="horizontal"  sepspacing="10">
					<Label styleclass="Migration_U7" id="RemarkHeaderLabel4" >
						<fmt:message key="User.Management.Remarks" />
					</Label>
					<Input id="Remarks" type="text"  styleclass="Migration_V12" maxlength="128"  ></Input>
				</Panel>
				
				<mba:set var="mobileNo"><mba:out value="${ValueObject2.mobile}"/></mba:set>
				<Input type="text" id="MobileNo" value="${mobileNo}" hidden="1"/>
			</Panel>

			<Panel layout="horizontal" id="Button_Panel" styleclass="Migration_U4"  sepspacing="12"  >
				<Button value="Back" styleclass="Button_All" id="SuspendBackButton" type="submit">
					<fmt:message key="Button.Back"/>
				</Button>
				<Button value="Continue" id="SuspendContinueButton" styleclass="Button_All" type="submit">
					<fmt:message key="Button.Suspend"/>
				</Button>
				<Button value="Cancel" id="SuspendCancelButton" styleclass="Button_Cancel" type="submit">
					<fmt:message key="Button.Cancel"/>
				</Button>         
			</Panel>

		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>