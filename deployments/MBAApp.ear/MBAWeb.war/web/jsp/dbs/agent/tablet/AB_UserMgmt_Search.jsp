			<Panel styleclass="Migration_U20" layout="horizontal" sepspacing="5" >
				<Label id="HeaderSearchUser" styleclass="Migration_U33"  >
					<fmt:message key="User.Management.Search.Users"/>
				</Label>
			</Panel>

			<Panel halign="center" id="SearchPanel"  sepspacing="0" styleclass="form_details_useragentsearch" >
				
				<Panel  id="SearchLeftPanel" layout="vertical" sepspacing="0"  styleclass="Migration_U22"  halign="left">
					<Panel styleclass="Migration_Acc12" layout="horizontal" sepspacing="7">
						<Label id="UserIdLabel" styleclass="Migration_U23"  >
							<fmt:message key="User.Management.UserID"/>
						</Label>
						<Input id="UserId_Search" value="<mbaParams:value key="UserId_Search"/>" type="text"  styleclass="Migration_U24" maxlength="10"  ></Input>				
					</Panel>
					<Panel styleclass="Migration_Acc12" layout="horizontal" sepspacing="7">				
						<Label id="FirstNameLabel" styleclass="Migration_U23"  >
							<fmt:message key="User.Management.First.Name"/>
						</Label>
						<Input id="FirstName_Search" type="text" value="<mbaParams:value key="FirstName_Search"/>"  styleclass="Migration_U24" maxlength="56"  ></Input>
					</Panel>
					<Panel styleclass="Migration_U25" layout="horizontal" sepspacing="7">				
						<Label id="FirstNameLabel2" styleclass="Migration_U23"  >
							<fmt:message key="User.Management.Status"/>
						</Label>
						<Select id="Status" fontsize="15" placeholder="Select" viewmode="picker" width="46%" >
               				<mba:forEach items="${ValueObject10}" var="status">
               					<mba:set var="statustype"><mbaParams:value key="Status"/></mba:set>
                				<Option value="<mba:out value="${status.name}"/>"
                				<mba:if test='${statustype eq status.name}'>
									selected="1"
								</mba:if>	
    	            			><mba:out value="${status.description}"/></Option>
        	    			</mba:forEach>   
           				</Select>
						 
						<%-- <Input id="Status" type="text" name="input" value="<fmt:message key="User.Management.Active"/>" styleclass="Input_Style" maxlength="56" width="40%" readonly="1"></Input> --%>
					</Panel>
				</Panel>

				<Panel  id="SearchRightPanel" layout="vertical"  sepspacing="0" styleclass="Migration_U27"  halign="right">
					<Panel styleclass="Migration_Acc12" layout="horizontal" sepspacing="7" >
						<Label id="MobileNoLabel" styleclass="Migration_U23"  >
							<fmt:message key="User.Management.Mobile.Number"/>
						</Label>
						<Input id="MobileNo_Search" type="number" value="<mbaParams:value key="MobileNo_Search"/>"  styleclass="Migration_U24" maxlength="10"  ></Input>
					</Panel>

					<Panel styleclass="Migration_Acc12" layout="horizontal" sepspacing="7" >				
						<Label id="LastNameLabel" styleclass="Migration_U23"  >
							<fmt:message key="User.Management.Last.Name"/>
						</Label>
						<Input id="LastName_Search" type="text" value="<mbaParams:value key="LastName_Search"/>"  styleclass="Migration_U24" maxlength="56" ></Input>
					</Panel>
				</Panel>

				<Panel sepspacing="5"  styleclass="Migration_U31" >
					<Panel  sepspacing="10" halign="center" top="64%" height="44%" styleclass="Migration_U29"><!-- styleclass="Migration_U29" --> 
                        <Button value="Continue"  id="SearchButton" styleclass="Migration_U30" type="submit">
                              <fmt:message key="Button.Search"/>
                        </Button>
                  </Panel>
				</Panel>
			</Panel>