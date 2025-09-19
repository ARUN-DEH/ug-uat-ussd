<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtReset_Srch" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">
	
	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtSearchPanel" styleclass="PanelStyle_UM" sepspacing="0" >
		<Label styleclass="HeaderLabel" id="ResetPinHeader"  sepspacing="0">
			<fmt:message key="User.Management.ResetPin"/>
		</Label>
		
		<Panel id="SearchPanel" layout="vertical" sepspacing="0" styleclass="TransactionPanelStyle">

			<Panel id="ResetPinPanel" styleclass="TransactionPanelStyle_UM_search_nav">
				<Label id="ResetPinLabel" styleclass="Label_Components_UM2" height="30" left="5%" valign="middle">
					<fmt:message key="User.Management.Registered.Users"/>
				</Label>
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>
			
			<Panel styleclass="Migration_U20" layout="horizontal" sepspacing="5">
				<Label id="SearchUsersLabel1" styleclass="Migration_U21"   valign="middle">
					<fmt:message key="User.Management.Search.Users"/>
				</Label>
			</Panel>
			
			<Panel halign="center" id="SearchPanel"  sepspacing="0" styleclass="form_details_useragentsearch" >
				
				<Panel  id="SearchLeftPanel" layout="vertical"  sepspacing="0"  styleclass="Migration_U22"  halign="left">
					<Panel styleclass="Migration_Acc12" layout="horizontal" sepspacing="7">
						<Label id="UserIdLabel2" styleclass="Migration_U23"  >
							<fmt:message key="User.Management.UserID"/>
						</Label>
						<Input id="UserId_Search" type="text" value="<mbaParams:value key="UserId_Search"/>" styleclass="Migration_U24" maxlength="10" ></Input>				
					</Panel>
					<Panel styleclass="Migration_Acc12" layout="horizontal" sepspacing="7">				
						<Label id="FirstNameLabel2" styleclass="Migration_U23" >
							<fmt:message key="User.Management.First.Name"/>
						</Label>
						<Input id="FirstName_Search" type="text" value="<mbaParams:value key="FirstName_Search"/>" styleclass="Migration_U24" maxlength="56"  ></Input>
					</Panel>
					<Panel styleclass="Migration_U25" layout="horizontal" sepspacing="7">				
						<Label id="FirstNameLabel2" styleclass="Migration_U23"   >
							<fmt:message key="User.Management.Status"/>
						</Label>
						<%-- <Select id="Status" fontsize="15" placeholder="Select" viewmode="picker"  styleclass="Migration_U26" >
               				<mba:forEach items="${ValueObject10}" var="status">
               					<mba:set var="statustype"><mbaParams:value key="Status"/></mba:set>
                				<Option value="<mba:out value="${status.name}"/>"
                				<mba:if test='${statustype eq status.name}'>
									selected="1"
								</mba:if>	
    	            			><mba:out value="${status.description}"/></Option>
        	    			</mba:forEach>   
           				</Select> --%>
           				 <Label id="FirstNameLabel2" styleclass="Migration_U23"  >
							<fmt:message key="User.Management.Active"/>
						</Label>
           				
						<!-- <Input id="Status" type="text" name="input" value="Active" styleclass="Input_Style" maxlength="56" width="40%" readonly="1"></Input> -->
						
					</Panel>
				</Panel>

				<Panel  id="SearchRightPanel" layout="vertical"  sepspacing="0" styleclass="Migration_U27"  halign="right">
					<Panel styleclass="Migration_Acc12" layout="horizontal" sepspacing="7" >
						<Label id="MobileNoLabel2" styleclass="Migration_U23"  >
							<fmt:message key="User.Management.Mobile.Number"/>
						</Label>
						<Input id="MobileNo_Search" type="number" value="<mbaParams:value key="MobileNo_Search"/>" styleclass="Migration_U24" maxlength="10"  ></Input>
					</Panel>

					<Panel styleclass="Migration_Acc12" layout="horizontal" sepspacing="7" >				
						<Label id="LastNameLabel2" styleclass="Migration_U23" >
							<fmt:message key="User.Management.Last.Name"/>
						</Label>
						<Input id="LastName_Search" type="text" value="<mbaParams:value key="LastName_Search"/>" styleclass="Migration_U24" maxlength="56"  ></Input>
					</Panel>
				</Panel>
				<Panel sepspacing="5"   styleclass="Migration_U28">
					<Panel  sepspacing="10" halign="center" top="60%" height="44%" styleclass="Migration_U29"><!-- styleclass="Migration_U29" --> 
                        <Button value="Continue"  id="SearchButton" styleclass="Migration_U30" type="submit">
                              <fmt:message key="Button.Search"/>
                        </Button>
                  </Panel>
				</Panel>
			</Panel>
			
		</Panel>
		
		
			<Panel id="SearchUserListPanel" layout="vertical" sepspacing="2" width="75%" left="15%" height="70%" top="62%" styleclass="TransactionPanelStyle_SearchPage"> <!-- styleclass="TransactionPanelStyle_SearchPage" -->
				<Panel halign="center" id="UsersListPanel6" styleclass="TransactionPanelStyle_UM_search_result">
					<Label id="UsersListLabel12" styleclass="Migration_MP1"  valign="middle">
						<fmt:message key="User.Management.Users.List"/>
					</Label>
				</Panel>
				
				
			
				<Panel id="SearchHeaderPanel" sepspacing="0" layout="vertical"  styleclass="UsrMgmt_SearchResult_Panel" >
					<Panel styleclass="Migration_U10" layout="horizontal" sepspacing="10">
						<Label id="SearchUserIdLabel6" styleclass="Migration_U11"  >
							<fmt:message key="User.Management.UserID"/>
						</Label>
						<Label id="searchFirstNameLabel6" styleclass="Migration_U11"  >
							<fmt:message key="User.Management.First.Name"/>
						</Label>
						<Label id="SearchLastNameLabel6" styleclass="Migration_Acc19"  >
							<fmt:message key="User.Management.Last.Name"/>
						</Label>
						<Label id="SearchMobileNoLabel6" styleclass="Migration_U12"  >
							<fmt:message key="User.Management.Mobile.Number"/>
						</Label>
						<Label id="SearchRoleLabel6" styleclass="Migration_Acc19"  >
							<fmt:message key="User.Management.Role"/>
						</Label>
					</Panel>
				</Panel>


				<Panel layout="vertical" sepspacing="5" vscrollable="true" showscrollbar="true" styleclass="UsrMgmt_SearchResult">
					<mba:set var="classStr" value="0"/> 
					<mba:forEach items="${ValueObject1}" var="users">
						<mba:if test= '${classStr % 2 == 0 }'>
							<mba:set var="bgcolor" value="#2D2D2D"/>		
						</mba:if>
						<mba:if test= '${classStr % 2 == 1}'>
							<mba:set var="bgcolor" value="#878787"/>		
						</mba:if>
						
						
	
						<Panel layout="horizontal" sepspacing="5" vscrollable="true" showscrollbar="true" styleclass="UsrMgmt_SearchResult_Data" bgcolor="${bgcolor}">
			        				<Panel styleclass="Migration_Acc19" >
			        			<Hyperlink id="UserId" valign="middle" href="AB_Reset_Name&amp;UserId=<mba:out value="${users.userId}"/>" >
			        				<mba:out value="${users.userId}"/>
			        			</Hyperlink> 
			        			</Panel>
					       		<Label id="FirstNameValue" styleclass="Migration_Acc19" >
									<mba:out value="${users.firstName}"/>
					            </Label>
								<Label id="LastNameValue" styleclass="Migration_Acc19"  >
									<mba:out value="${users.lastName}"/>
								</Label>
								<Label id="MobileNoValue" styleclass="Migration_Acc19" >
									<mba:out value="${users.mobile}"/>
								</Label>
								<Label id="RoleValue" styleclass="Migration_Acc19" >
									<mba:out value="${users.role}"/>
								</Label>
						</Panel>
						
					
					
					  	<mba:set var="classStr" value="${classStr+1}" />     
					</mba:forEach>
					
				 </Panel>
			</Panel>
				<Panel sepspacing="5" height="10%" top="84%" left="3%" styleclass="Migration_UM_button" >
						<Panel  sepspacing="0" halign="center" styleclass="Migration_U14">
	                        <Button value="Cancel"  id="CompletionButtonDeReg" styleclass="Migration_U15"  type="submit">
	                              <fmt:message key="Button.Cancel"/>
	                        </Button>
	                  </Panel>
					</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>