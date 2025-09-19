<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtView_AllowedTrans" layout="vertical" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtViewTxnPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="ManagementViewLabel1" sepspacing="0">
			<fmt:message key="User.Management.View"/>
		</Label>

		<Panel id="ViewTxnPanel" sepspacing="0" styleclass="TransactionPanelStyle"  >

			<Panel id="View_BreadCrumb_Step2" styleclass="TransactionPanelStyle_UM_nav">
				<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Image id="Headerimage1" styleclass="Migration_MP10" halign="left" imagesrc="view_step3_2.png"  umeenabled="false" />
					</mba:when>
					<mba:otherwise>
						<Image id="Headerimage1" styleclass="Migration_MP11" halign="left" imagesrc="view_profile2.png"  umeenabled="false" />
					</mba:otherwise>
				</mba:choose>
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>

			<!-- <Panel halign="center"  vscrollable="true" showscrollbar="true" id="ViewTxnHeaderPanel" layout="vertical" styleclass="Migration_U45" sepspacing="0" >
				<Panel  styleclass="Migration_CR11" layout="horizontal" sepspacing="10"> -->
				<Panel halign="center" height="55%"   vscrollable="true" showscrollbar="true"  layout="vertical" top="25%" left="38%" sepspacing="0" >
				<Panel  height="18%" sepspacing="10">
				
					<%-- <Label styleclass="Label_Components_UM_ED" id="AllowedTransactionsLabel2" width="50%">
						<fmt:message key="User.Management.Allowed.Transactions"/>
					</Label> --%>
				</Panel>

				<mba:forEach items="${ValueObject2.allocatedTxnsVOList}" var="device">
					<Panel  styleclass="Migration_MP13" layout="horizontal" sepspacing="10">
						<Label id="DescriptionLabel2" styleclass="Migration_MP14"   >
							<mba:out value="${device.description}"/>                
						</Label>
					</Panel>
				</mba:forEach>

			</Panel>
		
			<Panel  sepspacing="15" halign="center" styleclass="Migration_MP15">
				
				<mba:choose>
		      		<mba:when test="${DEVICE_ENABLED ne 'N'}">
		      			<Button value="Back"   styleclass="Migration_MP16" id="UM_AT_Back_Button"  type="submit">
		      				<fmt:message key="Button.Back"/>
		      			</Button>
						<Button value="Continue"  id="UM_View_Continue_Button" styleclass="Migration_MP17"  type="submit">
							<fmt:message key="Button.Continue"/>
						</Button>
						<Button value="Cancel"  id="UM_View_Cancel_Button" styleclass="Migration_MP18"  type="submit">
							<fmt:message key="Button.Cancel"/>
						</Button>
		      		</mba:when>
		      		<mba:otherwise>
		      			<Button value="Ok" styleclass="Migration_MP19" id="UM_View_Back_Button" type="submit">
							<fmt:message key="Button.OK"/>
						</Button>
		      		</mba:otherwise>
		      	</mba:choose>
			</Panel>

		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>