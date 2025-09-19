<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtRegister_BasicInfo" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtRegisterPanel" styleclass="PanelStyle_UM"  sepspacing="0" >
		<Label styleclass="HeaderLabel" id="UserMgmtRegisterLabel" sepspacing="0" >
			<fmt:message key="User.Management.Register"/>
		</Label>

		<Panel id="RegisterPanel"  sepspacing="0" styleclass="TransactionPanelStyle">
			<Panel  id="BreadCrumbPanel1" styleclass="TransactionPanelStyle_UM_nav" >
				<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Image id="Headerimage1" styleclass="Migration_U34" halign="left" imagesrc="am_step5_1.png"  umeenabled="false" />
					</mba:when>
					<mba:otherwise>
						<Image id="Headerimage1" styleclass="Migration_MP10" halign="left" imagesrc="am_step4_1.png"  umeenabled="false" />
					</mba:otherwise>
				</mba:choose>
       		</Panel>
       		<%@ include file="AB_Error.jsp"%>

			<Panel halign="center" id="RegisterLeftPanel" vscrollable="true" showscrollbar="true"  sepspacing="0" styleclass="Migration_U46">
				
				<Panel  id="RegisterLeftDetailPanel" layout="vertical" sepspacing="0"  styleclass="Migration_U51"  halign="left">
					<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10" >
						<Label id="FirstNameLabel" styleclass="Label_Components_UM" >
							<fmt:message key="User.Management.First.Name"/>
						</Label>
						<Input id="FirstName" type="text"  value="<mbaParams:value key="FirstName"/>" styleclass="Migration_U47" maxlength="56"  ></Input>
					</Panel>

					<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10">				
						<Label id="EmailIdLabel" styleclass="Label_Components_UM" >
							<fmt:message key="User.Management.Email.ID"/>
						</Label>
						<Input id="EmailId" type="text" value="<mbaParams:value key="EmailId"/>" styleclass="Migration_U47" maxlength="225"  ></Input>
					</Panel>

					<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10">				
						<Label id="IdentityTypeLabel" styleclass="Label_Components_UM" valign="middle">
							<fmt:message key="User.Management.Identity.Type"/>
						</Label>
						<Select id="IdentityType" fontsize="15"  placeholder="Select" viewmode="picker"  styleclass="Migration_U49" width="55%"  >
							<mba:forEach items="${ValueObject8}" var="uidt">
               					<mba:set var="uidtype"><mbaParams:value key="IdentityType"/></mba:set>
               					<Option value="<mba:out value="${uidt.name}"/>"
               					<mba:if test='${uidtype eq uidt.name}'>
									selected="1"
								</mba:if>	
   	            				><mba:out value="${uidt.description}"/></Option>
       	    				</mba:forEach>   
           				</Select>
					</Panel>

					<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10">
						<Label id="RoleOfUserLabel" styleclass="Label_Components_UM" valign="middle">
							<fmt:message key="User.Management.Role.User"/>
						</Label>
              			<Select id="RoleOfUser" fontsize="15" placeholder="Select" viewmode="picker"  styleclass="Migration_U49" width="55%">
               				<mba:forEach items="${ValueObject5}" var="roles">
                				<mba:set var="role"><mbaParams:value key="RoleOfUser"/></mba:set>
                				<Option value="<mba:out value="${roles.id}"/>"
                				<mba:if test='${role eq roles.id}'>
									selected="1"
								</mba:if>	
    	            			><mba:out value="${roles.id}"/></Option>
        	    			</mba:forEach>   
           				</Select>
					</Panel>
				</Panel>

				<Panel  id="RegisterRightPanel" layout="vertical"  sepspacing="0"  styleclass="Migration_U56"  halign="right">
					<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10">				
						<Label id="LastNameLabel" styleclass="Label_Components_UM" >
							<fmt:message key="User.Management.Last.Name"/>
						</Label>
						<Input id="LastName" type="text" value="<mbaParams:value key="LastName"/>" styleclass="Migration_LO2" maxlength="56" ></Input>
					</Panel>

					<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10">
						<Label id="MobileNoLabel" styleclass="Label_Components_UM" >
							<fmt:message key="User.Management.Mobile.Number"/>
						</Label>
						<Label id="MobileNoLabelCode" styleclass="Label_Components_one">
							<mba:out value="${COUNTRY_CODE}"/>
						</Label>
						
						<Input id="MobileNo" type="number" value="<mbaParams:value key="MobileNo"/>" styleclass="Migration_U52" maxlength="8"  ></Input>
					</Panel>

					<Panel styleclass="Migration_CR11" layout="horizontal" sepspacing="10">
						<Label id="IdentityNumberLabel" styleclass="Label_Components_UM" >
							<fmt:message key="User.Management.Identity.Number"/>
						</Label>
						<Input id="IdentityNumber" type="text" value="<mbaParams:value key="IdentityNumber"/>" styleclass="Migration_LO2" maxlength="25"  ></Input>				
					</Panel>
					<Panel styleclass="Migration_AT6"  sepspacing="5">
						<mba:set var="selected"><mbaParams:value key="IsSignatory"/></mba:set>
  						<mba:set var="chk" value="0"></mba:set> 
  						<mba:if test="${selected eq '1'}">
  							<mba:set var="chk" value="1"></mba:set>
   						</mba:if>				
						<Input id="IsSignatory" type="checkbox"  checked="${chk}" styleclass="Label_AgentMgmt_01" imageon="red1.png" imageoff="icon1.png" value="1" />
						<Label id="IsSignatoryLabel" styleclass="Migration_U53"   valign="middle">
							<fmt:message key="User.Management.Is.Signatory"/>
						</Label>
					</Panel>
					<Panel styleclass="Migration_AT6"  sepspacing="5">
						<mba:set var="selected"><mbaParams:value key="AllowBrowser"/></mba:set>
  						<mba:set var="chk" value="0"></mba:set> 
  						<mba:if test="${selected eq '1'}">
  							<mba:set var="chk" value="1"></mba:set>
   						</mba:if>
						<Input id="AllowBrowser" type="checkbox" checked="${chk}" styleclass="Label_AgentMgmt_01" imageon="red1.png" imageoff="icon1.png" value="1" />
						<Label id="AllowBrowserLabel" styleclass="Migration_U53"  valign="middle">
							<fmt:message key="User.Management.Allow.Browser"/>
						</Label>
					</Panel>
				</Panel>

				<Panel  id="Button_Panel_UM_Reg"  styleclass="Migration_U55" sepspacing="12">
               		<Button value="Continue" id="ContinueButton" styleclass="Migration_MP16"  type="submit">
                     	<fmt:message key="Button.Continue"/>
                  	</Button>
                  	<Button value="Cancel"   id="CancelButton" styleclass="Migration_U54"  type="submit">
                     	<fmt:message key="Button.Cancel"/>
                  	</Button>
            	</Panel>

			</Panel>
		</Panel>
	</Panel>

	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>