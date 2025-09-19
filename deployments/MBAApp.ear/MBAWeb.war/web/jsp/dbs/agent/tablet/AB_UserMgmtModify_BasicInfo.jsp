<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtModify_BasicInfo" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtModifyPanel" styleclass="PanelStyle_UM" sepspacing="0" >
	
		<Label styleclass="HeaderLabel" id="ModifyHeaderLabel1"  sepspacing="0">
			<fmt:message key="User.Management.Modify"/>
		</Label>

		<Panel  id="ModifyPanel" sepspacing="0" styleclass="TransactionPanelStyle">
			
			<Panel id="Modify_BreadCrumb_Step1" styleclass="TransactionPanelStyle_UM_nav">
				<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Image id="Headerimage1" styleclass="Migration_U34" halign="left" imagesrc="am_step5_1.png"  umeenabled="false" />
					</mba:when>
					<mba:otherwise>
						<Image id="Headerimage1" styleclass="Migration_MP10" halign="left" imagesrc="am_step4_1.png"  umeenabled="false" />
					</mba:otherwise>
				</mba:choose>
       		</Panel>
			
			
			
			<Panel halign="center" id="ModifyLeftPanel" vscrollable="true" showscrollbar="true"  sepspacing="0" styleclass="Migration_U46"><!--
				
				<Panel styleclass="Migration_MP13" layout="horizontal" sepspacing="10">
				</Panel>
				
				-->
				<Panel  layout="horizontal" >
					<%@ include file="AB_Error.jsp"%>
				</Panel>
				<Panel  id="ModifyLeftDetailPanel" layout="vertical" sepspacing="0"  styleclass="left_panel_useragent"  halign="left" >
					
				
					
					<Panel styleclass="Migration_MP13" layout="horizontal" sepspacing="10">
						<Label id="ParentIdLabel" styleclass="Label_Components_UM">
							<fmt:message key="User.Management.UserID"/>
						</Label>
						<Label id="agentUserId" styleclass="Migration_MP21" >
							<mba:out value="${ValueObject2.agentUserId}"/>
						</Label>
					</Panel>
					
					<Panel styleclass="Migration_MP13" layout="horizontal" sepspacing="10">
					
						<Label id="FirstNameLabel2" styleclass="Label_Components_UM">
							<fmt:message key="User.Management.First.Name"/>
						</Label>
						<mba:set var="firstName"><mbaParams:value key="FirstName"/></mba:set>
						<mba:set var="lastName"><mbaParams:value key="LastName"/></mba:set>
						<mba:set var="role"><mbaParams:value key="RoleOfUser"/></mba:set>
						<mba:set var="idType"><mbaParams:value key="IdentityType"/></mba:set>
						<mba:set var="identityNo"><mbaParams:value key="IdentityNumber"/></mba:set>
						<mba:set var="emailId"><mbaParams:value key="EmailId"/></mba:set>
						<mba:set var="mobileNo"><mbaParams:value key="MobileNo"/></mba:set>
						<mba:set var="pagename"><mbaParams:value key="page_name"/></mba:set>
						<mba:set var="event"><mbaParams:value key="eventExecuted"/></mba:set>
						<mba:choose>
							<mba:when test="${firstName ne ''}">
							<mba:set var="a" ><mba:out value="${firstName}"/> </mba:set> 
							</mba:when>
							<mba:when test="${(pagename eq 'AB_UserMgmtModify_BasicInfo') && (event eq 'Continue')}" >
							<mba:set var="a" value=""> </mba:set> 
							</mba:when>
							<mba:otherwise>
							<mba:set var="a" ><mba:out value="${ValueObject2.firstName}"/></mba:set>
							</mba:otherwise>
						</mba:choose>
						
						<Input id="FirstName" value="${a}" type="text" styleclass="Migration_U47" maxlength="56"  ></Input>				
					</Panel>
					
					<Panel styleclass="Migration_MP13" layout="horizontal" sepspacing="10">
						<Label id="MobileNoLabel2" styleclass="Label_Components_UM">
							<fmt:message key="User.Management.Mobile.Number"/>
						</Label>
						<mba:set var="mobileNo"><mbaParams:value key="MobileNo"/></mba:set>
						<mba:choose>
						    <mba:when test="${mobileNo ne ''}">
							<mba:set var="a" ><mbaParams:value key="MobileNo"/> </mba:set> 
							</mba:when>
						<mba:when test="${(pagename eq 'AB_UserMgmtModify_BasicInfo') && (event eq 'Continue')}" >
							<mba:set var="a" ><mba:out value=""/></mba:set> 
							</mba:when>
							<mba:otherwise>
							<mba:set var="a" ><mba:out value="${ValueObject2.mobile}"/></mba:set>
							</mba:otherwise>
						</mba:choose>
						<Input id="MobileNo" value="${a}" type="number" styleclass="Migration_U47" maxlength="10"  ></Input>
					</Panel>

					<Panel styleclass="Migration_MP13" layout="horizontal" sepspacing="10" >				
						<Label id="IdentityTypeLabel2" styleclass="Label_Components_UM">
							<fmt:message key="User.Management.Identity.Type"/>
						</Label>
						<Select id="IdentityType" fontsize="15" placeholder="${ValueObject2.identityType}"  viewmode="picker" width="55%" valign="middle">
							
							<mba:forEach items="${ValueObject8}" var="uidt">
								<mba:set var="idType"><mbaParams:value key="IdentityType"/></mba:set>
               					<mba:set var="uidtype"><mbaParams:value key="IdentityType"/></mba:set>
               					<Option value="<mba:out value="${uidt.name}"/>"
               						<mba:choose>
										<mba:when test="${idType ne '' && role eq uidt.name}">
												selected="1"
										</mba:when>
										<mba:when test="${uidt.name eq ValueObject2.identityType}">
												selected="1"
										</mba:when>
									</mba:choose>
   	            				><mba:out value="${uidt.description}"/></Option> 
       	    				</mba:forEach>   
           				</Select>
					</Panel>

					<Panel styleclass="Migration_MP13" layout="horizontal" sepspacing="10">
						<Label id="RoleOfUserLabel2" styleclass="Label_Components_UM">
							<fmt:message key="User.Management.Role.User"/>
						</Label>
              				<Select id="RoleOfUser" fontsize="15" placeholder="${ValueObject2.role}" viewmode="picker"  width="55%"   valign="middle">
               				<mba:forEach items="${ValueObject5}" var="roles">
                				<mba:set var="role"><mbaParams:value key="RoleOfUser"/></mba:set>
                				<Option value="<mba:out value="${roles.id}"/>"
                					<mba:choose>
										<mba:when test="${role ne '' && role eq roles.id}">
												selected="1"
										</mba:when>
										<mba:when test="${roles.id eq ValueObject2.role}">
												selected="1"
										</mba:when>
									</mba:choose>
    	            			><mba:out value="${roles.id}"/></Option>
        	    			</mba:forEach>   
           				</Select>
					</Panel>

				</Panel>

				<Panel  id="ModifyRightDetailPanel" layout="vertical"  sepspacing="0" styleclass="right_panel_useragent"  halign="right">
					<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
					</Panel>
					<Panel styleclass="Migration_MP13" layout="horizontal" sepspacing="10">
					</Panel>

					<Panel styleclass="Migration_MP13" layout="horizontal" sepspacing="10" >				
						<Label id="LastNameLabel2" styleclass="Label_Components_UM">
							<fmt:message key="User.Management.Last.Name"/>
						</Label>
						<mba:set var="lastName"><mbaParams:value key="LastName"/></mba:set>
						<mba:choose>
							<mba:when test="${lastName ne ''}">
							<mba:set var="a" ><mba:out value="${lastName}"/> </mba:set> 
							</mba:when>
								<mba:when test="${(pagename eq 'AB_UserMgmtModify_BasicInfo') && (event eq 'Continue')}" >
							<mba:set var="a" > </mba:set> 
							</mba:when>
							<mba:otherwise>
							<mba:set var="a" ><mba:out value="${ValueObject2.lastName}"/></mba:set>
							</mba:otherwise>
						</mba:choose>
						<Input id="LastName" value="${a}" type="text" styleclass="Migration_U47" maxlength="56"  ></Input>
					</Panel>

					<Panel styleclass="Migration_MP13" layout="horizontal" sepspacing="10" >				
						<Label id="EmailIdLabel2" styleclass="Label_Components_UM">
							<fmt:message key="User.Management.Email.ID"/>
						</Label>
						<mba:set var="emailId"><mbaParams:value key="EmailId"/></mba:set>
						<mba:choose>
							<mba:when test="${emailId ne ''}">
							<mba:set var="a" ><mba:out value="${emailId}"/> </mba:set> 
							</mba:when>
						<mba:when test="${(pagename eq 'AB_UserMgmtModify_BasicInfo') && (event eq 'Continue')}" >
							<mba:set var="a" value=""> </mba:set> 
							</mba:when>
							<mba:otherwise>
							<mba:set var="a" ><mba:out value="${ValueObject2.email}"/></mba:set>
							</mba:otherwise>
						</mba:choose>
						<Input id="EmailId" value="${a}" type="text" styleclass="Migration_U47" maxlength="225"  ></Input>
					</Panel>

					<Panel styleclass="Migration_MP13" layout="horizontal" sepspacing="10">
						<Label id="IdentityNumberLabel2" styleclass="Label_Components_UM">
							<fmt:message key="User.Management.Identity.Number"/>
						</Label>
						<mba:set var="identityNumber"><mbaParams:value key="IdentityNumber"/></mba:set>
						<mba:choose>
							<mba:when test="${identityNumber ne ''}">
							<mba:set var="a" ><mba:out value="${identityNumber}"/> </mba:set> 
							</mba:when>
							<mba:when test="${(pagename eq 'AB_UserMgmtModify_BasicInfo') && (event eq 'Continue')}" >
							<mba:set var="a" value=""> </mba:set> 
							</mba:when>
							<mba:otherwise>
							<mba:set var="a" ><mba:out value="${ValueObject2.identityNo}"/></mba:set>
							</mba:otherwise>
						</mba:choose>
						<Input id="IdentityNumber" value="${a}" type="text" styleclass="Migration_U47" maxlength="25"  ></Input>				
					</Panel>
					
				</Panel>
			</Panel>
			
				<Panel layout="horizontal" id="Button_Panel" styleclass="Migration_U50"  sepspacing="12"  >
					<Button value="Back"   styleclass="Button_All"  id="HeaderLabel112"  type="submit">
						<fmt:message key="Button.Back"/>
					</Button>
					<Button value="Continue"  id="HeaderLabel112" styleclass="Button_All"   type="submit">
						<fmt:message key="Button.Continue"/>
					</Button>
					<Button value="Cancel"  id="HeaderLabel112" styleclass="Button_Cancel"  type="submit">
						<fmt:message key="Button.Cancel"/>
					</Button>         
				</Panel>
			
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>