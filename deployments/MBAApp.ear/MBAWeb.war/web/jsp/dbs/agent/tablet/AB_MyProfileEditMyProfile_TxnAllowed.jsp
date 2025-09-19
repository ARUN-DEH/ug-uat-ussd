<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_MyProfileEditMyProfile_TxnAllowed" layout="vertical" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="My.Profile"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="EditMyProfileTxnPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="HeaderLabel112" sepspacing="0" >
			<fmt:message key="MyProfile.Edit.My.Profile"/>
		</Label>

		<Panel id="EditMyProfileTxnPanel" sepspacing="0" styleclass="TransactionPanelStyle"  >

			<Panel id="MyProfileEditBreadCrumbStep2" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" top="3%" halign="left" imagesrc="am_step5_2.png"  umeenabled="false" />
			</Panel>

			<Panel halign="center" height="55%" vscrollable="true" showscrollbar="true" id="EditMyProfileTxnHeaderPanel" layout="vertical" top="20%" left="8%" sepspacing="0" >
				
				<mba:forEach items="${ValueObject2.allocatedTxnsVOList}" var="device">
						
					<Panel  height="19%" width="100%" sepspacing="10">
						<Input type="checkbox" name="ck" checked="0" styleclass="Check_Box_UM" imageon="red1.png" imageoff="icon1.png" value="Allow Browser" left="2%" valign="middle" />
						<Label id="AllowedTransactionsLabel" styleclass="Label_Components_UM2"  width="25%" left="10%" valign="middle">
							<mba:out value="${device.description}"/>                
						</Label>
					</Panel>
	
				</mba:forEach>

			</Panel>
			
			<Panel layout="horizontal" id="UM_AT_Button_Panel" left="30%" top="85%"  sepspacing="12"  >
				<Button value="Back"   styleclass="Button_All"  id="UM_AT_Back_Button" type="submit">
		      		<fmt:message key="Button.Back"/>
		      	</Button>
		      	<mba:choose>
		      		<mba:when test="${DEVICE_ENABLED ne 'N'}">
		      			<Button value="Continue"  id="UM_AT_Continue_Button" styleclass="Button_All"   type="submit">
							<fmt:message key="Button.Continue"/>
						</Button>
		      		</mba:when>
		      		<mba:otherwise>
		      			<Button value="DeviceDisabled"  id="UM_AT_DeviceDisabled_Button" styleclass="Button_All"   type="submit">
							<fmt:message key="Button.Continue"/>
						</Button>
		      		</mba:otherwise>
		      	</mba:choose>
				<Button value="Cancel"  id="UM_AT_Cancel_Button" styleclass="Button_Cancel"  type="submit">
					<fmt:message key="Button.Cancel"/>
				</Button>
			</Panel>
			
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>