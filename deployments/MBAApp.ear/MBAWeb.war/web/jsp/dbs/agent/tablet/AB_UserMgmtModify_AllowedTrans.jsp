<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtModify_AllowedTrans" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtModifyTransPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="UserMgmtModifyAllowedTransLabel" sepspacing="0">
			<fmt:message key="User.Management.Modify"/>
		</Label>
		
		<Panel id="ModifyTransPanel" sepspacing="0" styleclass="TransactionPanelStyle">
			<Panel id="Modify_BreadCrumb_Step2" styleclass="TransactionPanelStyle_UM_nav">
				<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Image id="Headerimage1" top="3%" halign="left" imagesrc="am_step5_2.png"  umeenabled="false" />
					</mba:when>
					<mba:otherwise>
						<Image id="Headerimage1" top="3%" left="8%" halign="left" imagesrc="am_step4_2.png"  umeenabled="false" />
					</mba:otherwise>
				</mba:choose>
       		</Panel>

			<%@ include file="AB_Error.jsp"%>
			<Panel halign="center" height="50%" width="50%" vscrollable="true" showscrollbar="true" id="RegisterModifyTransDeatilsPanel" layout="vertical" top="100" left="38%" sepspacing="0" >
				<Panel  height="15%" sepspacing="10">
				</Panel>
				<mba:set var="AllowedTransactions"><mbaParams:value key="AllowedTransactions"/></mba:set>
				<mba:set var="selected"><mbaParams:value key="AllowedTransactions"/></mba:set>
				<mba:forEach items="${ValueObject4}" var="allocatedTxns">
					
					
					<mba:set var="chk" value="0"></mba:set> 
					

					 <mba:choose>
						
						<mba:set var="AllowedTransactions"><mbaParams:value key="AllowedTransactions"/></mba:set>
										<mba:when test="${not empty AllowedTransactions}">
											<mba:set var="selected"><mbaParams:value key="AllowedTransactions"/></mba:set>
											<mba:forEach items="${selected}" var="selectedTxns">
												<mba:if test="${selectedTxns eq allocatedTxns.optionId}">
													<mba:set var="chk" value="1"></mba:set>
												</mba:if>
											</mba:forEach>
										</mba:when>
						<mba:otherwise>
							<mba:forEach items="${ValueObject2.allocatedTxnsVOList}"  var="selectedTxns">
								<mba:if test="${selectedTxns.optionId eq allocatedTxns.optionId}">
									
									<mba:set var="chk" value="1"></mba:set>
								</mba:if>
							</mba:forEach>
						</mba:otherwise>
					</mba:choose>					

					<Panel  height="20%" width="100%" sepspacing="5">
						<Input type="checkbox" value="${allocatedTxns.optionId}" name="AllowedTransactions" checked="${chk}" styleclass="Label_AgentMgmt_01" imageon="red1.png" imageoff="icon1.png" left="2%" valign="middle" />
						<Label id="Modify_Description_Label" styleclass="Label_Components_UM2"  width="25%" left="10%" valign="middle">
							<mba:out value="${allocatedTxns.description}"/>                
						</Label>
					</Panel>

				</mba:forEach>
			</Panel>

			<Panel layout="horizontal" id="UM_Modify_AT_Button_Panel" left="28%" top="85%"  sepspacing="12"  >
				<Button value="Back"   styleclass="Button_All"  id="UM_AT_Back_Button" type="submit">
		      		<fmt:message key="Button.Back"/>
		      	</Button>
		      	<mba:choose>
		      		<mba:when test="${DEVICE_ENABLED ne 'N'}">
		      			<Button value="Continue"  id="UM_Modify_AT_Continue_Button" styleclass="Button_All"   type="submit">
							<fmt:message key="Button.Continue"/>
						</Button>
		      		</mba:when>
		      		<mba:otherwise>
		      			<Button value="DeviceDisabled"  id="UM_Modify_AT_DeviceDisabled_Button" styleclass="Button_All"   type="submit">
							<fmt:message key="Button.Continue"/>
						</Button>
		      		</mba:otherwise>
		      	</mba:choose>
				<Button value="Cancel"  id="UM_Modify_AT_Cancel_Button" styleclass="Button_Cancel"  type="submit">
					<fmt:message key="Button.Cancel"/>
				</Button>
			</Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>
