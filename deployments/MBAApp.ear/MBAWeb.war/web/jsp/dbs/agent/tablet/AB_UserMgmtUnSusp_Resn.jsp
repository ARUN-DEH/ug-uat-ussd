<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtUnSusp_Resn" layout="vertical" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">
	
	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtUnSuspendReasonPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="ManagementUnsuspendHeader2" sepspacing="0">
			<fmt:message key="User.Management.Unsuspend"/>
		</Label>

		<Panel id="UnSuspendReasonPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >
			<Panel id="UserMgmtUnSuspendBreadCrumbStep2Panel"  styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" styleclass="Migration_U1" halign="left" imagesrc="am_step3_2.png"  umeenabled="false" />
			</Panel>
			<%@ include file="AB_Error.jsp"%>
			<Panel  vscrollable="true" showscrollbar="true" id="UnSuspendHeaderPanel" layout="vertical" styleclass="Migration_U5"  sepspacing="0" >
				<Panel styleclass="Migration_Acc4"  layout="horizontal"  sepspacing="10"  >
				</Panel>
				
				<Panel  styleclass="Migration_U6"  layout="horizontal"  sepspacing="10">
					<Label styleclass="Migration_U7" id="ReasonLabel12"  >
						<fmt:message key="User.Management.Reason"/>
					</Label>
	         		<Select id="Reasons" fontsize="15"  placeholder="Select" valign="top" viewmode="picker" styleclass="Migration_U8" width="30%">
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

				<Panel  styleclass="Migration_U6"  layout="horizontal"  sepspacing="10"  >
					<Label styleclass="Migration_U7" id="RemarksLabel12"  >
						<fmt:message key="User.Management.Remarks" />
					</Label>
					<Input id="Remarks" type="text"  styleclass="Migration_V12" maxlength="128"  ></Input>
				</Panel>
				
				<mba:set var="mobileNo"><mba:out value="${ValueObject2.mobile}"/></mba:set>
				<Input type="text" id="MobileNo" value="${mobileNo}" hidden="1"/>
			</Panel>

			<Panel layout="horizontal" id="Button_Panel" styleclass="Migration_U4"  sepspacing="12"  >
				<Button value="Back" styleclass="Button_All" id="UnSuspendBackButton" type="submit">
					<fmt:message key="Button.Back"/>
				</Button>
				<Button value="Continue" id="UnSuspendContinueButton" styleclass="Button_All" type="submit">
					<fmt:message key="Button.UnSuspend"/>
				</Button>
				<Button value="Cancel" id="UnSuspendCancelButton" styleclass="Button_Cancel" type="submit">
					<fmt:message key="Button.Cancel"/>
				</Button>         
			</Panel>

		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>