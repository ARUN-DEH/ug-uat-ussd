<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_MyProfileChangeMPin_Start" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">
	<mba:set var="title"><fmt:message key="My.Profile"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
           <jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="MyProfileChangeMPinPanel" styleclass="PanelStyle_UM" sepspacing="0" >
		<Label styleclass="HeaderLabel" id="ProfileHeaderLabel"  sepspacing="0">
			<fmt:message key="My.Profile"/>
		</Label>
		
		<Panel id="ChangeMPinPanel" sepspacing="0" styleclass="TransactionPanelStyle">

			<Panel id="ChangeMyPinPanel2" styleclass="TransactionPanelStyle_UM_search_nav">
				<Label id="ChangeMyPinHeaderLabel1" styleclass="Label_Components_UM2" height="50%" left="5%" valign="middle">
					<fmt:message key="MyProfile.Change.My.Pin"/>
				</Label>
			</Panel>
			
			<Panel halign="center" height="99%" id="ChangeMPinDetlPanel" layout="vertical" top="10%" sepspacing="0" >
				<Panel  height="30"  sepspacing="10" >
					<%@ include file="AB_Error.jsp"%>
				</Panel>
				<Panel  height="40"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Check_Box_UM" id="MyProfileOldPINLabel"  width="20%" >
						<fmt:message key="MyProfile.Old.PIN"/>
					</Label>
					<Input id="OldMPin" type="password" styleclass="Input_Style" value="<mbaParams:value key="OldMPin"/>" maxlength="5"  width="20%" ></Input>
				</Panel>
				
				<Panel  height="40"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Check_Box_UM" id="MyProfileNewPINLabel"  width="20%" >
						<fmt:message key="MyProfile.New.PIN"/>
					</Label>
					<Input id="NewMPin" type="password" styleclass="Input_Style" value="<mbaParams:value key="NewMPin"/>" maxlength="5" width="20%" ></Input>
				</Panel>
				
				<Panel  height="40"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Check_Box_UM" id="MyProfileReEnterPINLabel"  width="20%" >
						<fmt:message key="MyProfile.Re.-.enter.new.PIN"/>
					</Label>
					<Input id="ReEnterNewMPin" type="password" styleclass="Input_Style" value="<mbaParams:value key="ReEnterNewMPin"/>" maxlength="5" width="20%" ></Input>
				</Panel>

			</Panel>

			<Panel layout="horizontal" id="Button_Panel_UM_Reg" left="35%" top="85%"  sepspacing="12">
				<Button value="Change" id="ContinueButton" styleclass="Button_All"  type="submit">
                  	<fmt:message key="Button.Change"/>
               	</Button>
               	<Button value="Cancel"   id="CancelButton" styleclass="Button_Cancel"  type="submit">
                  	<fmt:message key="Button.Cancel"/>
               	</Button>
         	</Panel>

		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>