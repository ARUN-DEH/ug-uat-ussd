<%@include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ContactUsState" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="ContactUS_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0" >
	
       				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>
				
				
					<Panel id="from" styleclass="Transfers_Panel_Components">
						<Select id="DRPDWN_STATE" name="DRPDWN_STATE" placeholder="Select" viewmode="picker" styleclass="Contact_Dropdown">
							<mba:forEach items="${ValueObject3}" var="statevo" >
		                		<mba:set var="state"><mbaParams:value key="param.DRPDWN_STATE"/></mba:set>
		                		<Option value="${statevo.value }"
		                			<mba:if test="${state eq statevo.value}">
										selected="1"
									</mba:if>	
		    	           	 	><mba:out value="${statevo.displayName}"/></Option>
	        	    		</mba:forEach>    
						</Select>
					</Panel>
					
					<Panel id="ButtonPanel"  styleclass="ContactUSButton_Panel" sepspacing="0" >
						<Button id="Submit" name="Submit" type="submit" value="Login" styleclass="ContactUSButton" bgimagesrc="primary_action_blue.png">
							<mba:message key="ContactUs.SearchLbl"/>
						</Button>
					</Panel>
					
			
			<Input type="text" id="MBLocale" name="MBLocale" value="en" hidden="1" />
			<Input type="text" id="ISREGION" name="ISREGION" value="N" hidden="1" />
			<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_ContactUsState" hidden="1" />
			
			<mba:choose>
     		<mba:when test="${loginstatus ne 'Y'}">
				<Input type="text" id="__AUTHENTICATE__" name="__AUTHENTICATE__" value="submit" hidden="1" />
				<Input type="text" id="AUTHENTICATION_REQUEST" name="AUTHENTICATION_REQUEST" value="True" hidden="1" />
			</mba:when>
		</mba:choose>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
    <mba:mbparam/>
			
			
		</Panel>
		
</Viewcontainer>