<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_LocateUSArea" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
	<Panel id="Locate_PNL_Bottom" styleclass="Locate_OpenHeading" layout="horizontal" sepspacing="0">
			<Panel id="Locate_PNL_Bottom" width="100%" height="100%" layout="vertical" sepspacing="0">
				<Panel id="Region_Country_Panel"  layout="horizontal" styleclass="Locate_Panel_Components1">
					<Label styleclass="Locate_LBL_left"><mba:message key="Locate.Country"/></Label>
 					<mba:set var="selectedCountry" value="${country}"></mba:set>
					<Select id="DropDownCountry" name="DropDownCountry" viewmode="picker"  styleclass="Locate_Dropdown_TransferBig">
						<Option value="Select" >
							<mba:out value="Select"/>
						</Option>
						<mba:forEach items="${COUNTRY_LIST}" var="CountryList" varStatus="position">
							<mba:set var="countryValue" value="${CountryList.MCountry}"></mba:set>
							<mba:choose>
								<mba:when test="${selectedCountry eq countryValue}">
									<Option selected="1" value="<mba:out value="${CountryList.MCountry}"/>" >
										<mba:out value="${CountryList.MCountry}"/>
							    	</Option>
								</mba:when>
								<mba:otherwise>
									<Option value="<mba:out value="${CountryList.MCountry}"/>" >
										<mba:out value="${CountryList.MCountry}"/>
							    	</Option>
								</mba:otherwise>
							</mba:choose>
						</mba:forEach>
					</Select>
				</Panel>
				<Panel id="Region_State_Panel"  layout="horizontal" styleclass="Locate_Panel_Components1">
					<Label styleclass="Locate_LBL_left"  ><mba:message key="Locate.State"/></Label>
					<mba:set var="selectedState" value="${state}"></mba:set>
					<Select  id="DropDownState" name="DropDownState" viewmode="picker"  styleclass="Locate_Dropdown_TransferBig">
						<Option selected="1" value="Select" >
							<mba:out value="Select"/>
					    </Option>
						<mba:forEach items="${STATE_LIST}" var="StateList" varStatus="position">
							<mba:set var="stateValue" value="${StateList.MState}"></mba:set>
									<mba:choose>
										<mba:when test="${selectedState eq stateValue}">
											<Option selected="1" value="<mba:out value="${StateList.MState}"/>" >
									 			<mba:out value="${StateList.MState}"/>
							    	        </Option>
										</mba:when>
										<mba:otherwise>
											<Option value="<mba:out value="${StateList.MState}"/>" >
									 			<mba:out value="${StateList.MState}"/>
							    	        </Option>
										</mba:otherwise>
									</mba:choose>
						</mba:forEach>
					</Select>
				</Panel>
				<Panel id="Region_City_Panel"  layout="horizontal" styleclass="Locate_Panel_Components1">
					<Label styleclass="Locate_LBL_left"  ><mba:message key="Locate.City"/></Label>
					<mba:set var="selectedCity" value="${city}"></mba:set>
					<Select  id="DropDownCity" name="DropDownCity" viewmode="picker"  styleclass="Locate_Dropdown_TransferBig">
						<Option selected="1" value="Select" >
							<mba:out value="Select"/>
					    </Option>
						<mba:forEach items="${CITY_LIST}" var="CityList" varStatus="position">
							<mba:set var="cityValue" value="${CityList.MCity}"></mba:set>
									<mba:choose>
										<mba:when test="${selectedCity eq cityValue}">
											<Option selected="1" value="<mba:out value="${CityList.MCity}"/>" >
									 			<mba:out value="${CityList.MCity}"/>
							    	        </Option>
										</mba:when>
										<mba:otherwise>
											<Option value="<mba:out value="${CityList.MCity}"/>" >
									 			<mba:out value="${CityList.MCity}"/>
							    	        </Option>
										</mba:otherwise>
									</mba:choose>
						</mba:forEach>
					</Select>
				</Panel>
				<Panel id="Region_Area_Panel"  layout="horizontal" styleclass="Locate_Panel_Components1">
					<Label styleclass="Locate_LBL_left"  ><mba:message key="Locate.Area"/></Label>
					<Select  id="DropDownArea" name="DropDownArea" viewmode="picker"  styleclass="Locate_Dropdown_TransferBig">
						
						<mba:forEach items="${AREA_LIST}" var="AreaList" varStatus="position">
							<Option value="<mba:out value="${AreaList.MArea}"/>">
								<mba:out value="${AreaList.MArea}"/>
							</Option>
						</mba:forEach>
					</Select>
				</Panel>
				<Button id="ButtonRegionSearch" name="ButtonRegionSearch" type="Submit" value="Login" 							
					styleclass="Locate_Search_Button" bgimagesrc="primary_action_blue.png">
						<mba:message key="Locate.Search.button"/>
				</Button>
			</Panel>
	</Panel>
	<Input type="text" id="type" name="type" value="A" hidden="1" /> 
	<Input type="text" id="LOCATE_CLICKED" name="LOCATE_CLICKED" value="LOCATEUS" hidden="1" /> 
 	<Input type="text" id="CLICKED" name="CLICKED" value="LOCATEUS" hidden="1" /> 
 	<Input type="text" id="TYPE" name="TYPE" value="REGION" hidden="1" /> 
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Viewcontainer>
