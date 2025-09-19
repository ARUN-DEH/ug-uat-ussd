<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_MyProfileViewProfile_AllowedTxn" layout="vertical" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="My.Profile"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="MyProfiletViewTxnPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="ViewMyProfileHeader2"  sepspacing="0" >
			<fmt:message key="MyProfile.View.My.Profile"/>
		</Label>

		<Panel id="ViewTxnPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >

			<Panel id="View_BreadCrumb_Step2" styleclass="TransactionPanelStyle_UM_nav">
				<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Image id="Headerimage1" top="3%" left="8%" halign="left" imagesrc="view_step3_2.png"  umeenabled="false" />
					</mba:when>
					<mba:otherwise>
						<Image id="Headerimage1" top="3%" left="25%" halign="left" imagesrc="view_profile2.png"  umeenabled="false" />
					</mba:otherwise>
				</mba:choose>
			</Panel>

			<Panel halign="center" height="55%" vscrollable="true" showscrollbar="true" id="ViewTxnHeaderPanel" layout="vertical" top="20%" left="38%" sepspacing="0" >
				<Panel  height="18%"  layout="horizontal"  sepspacing="10" >
					<%-- <Label styleclass="Label_Components_UM_ED" id="AllowedTransactionsLabel3" width="50%" >
						<fmt:message key="User.Management.Allowed.Transactions"/>
					</Label> --%>
				</Panel>
				
				<mba:forEach items="${ValueObject2.allocatedTxnsVOList}" var="device">
						
					<Panel  height="18%" layout="horizontal" sepspacing="10">
						<Label id="DescriptionLabel3" styleclass="Label_Components_UM2"  width="25%"  >
							<mba:out value="${device.description}"/>                
						</Label>
					</Panel>
	
				</mba:forEach>

			</Panel>
			
			<Panel  sepspacing="15" halign="center" height="50%" top="85%">
				<mba:choose>
		      		<mba:when test="${DEVICE_ENABLED ne 'N'}">
		      			<Button value="Back"   styleclass="Button_All" id="UM_AT_Back_Button" left="28%" type="submit">
		      				<fmt:message key="Button.Back"/>
		      			</Button>
						<Button value="Continue"  id="UM_View_Continue_Button" styleclass="Button_All" left="42%" type="submit">
							<fmt:message key="Button.Continue"/>
						</Button>
						<Button value="Cancel"  id="UM_View_Cancel_Button" styleclass="Button_Cancel" left="56%" type="submit">
							<fmt:message key="Button.Cancel"/>
						</Button>
		      		</mba:when>
		      		<mba:otherwise>
		      			<Button value="DeviceDisabled" styleclass="Button_prof" id="UM_View_Back_Button" left="44%" type="submit">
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