<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_DisplayRoleDetailsStopTxn" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">

				<!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"
					vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
									<mba:Help/>

					</Panel>

				<mba:set var="selectedRule" value="${WFRULE[WFRULEINDEX]}"></mba:set>
				
					<Panel id="ApplicableRule" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Approvals.Display.txn.Rule"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetRightTransfer" left="35%">
							<mba:out value="${selectedRule.ruleAuthority}"/>
						</Label>

					</Panel>
					
					<mba:set var="followHier" value="${selectedRule.followHierarchyFlag}"></mba:set>
	
	<mba:forEach items="${ROLE_DETAILS}" var="roleDetails" varStatus="rowCounter">

		
					<Panel id="General" styleclass="Transfers_Panel_Components">

						<mba:choose>
							<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">								
								<Label styleclass="ACop_LBL_accDetleft"><mba:out value="${roleDetails[0].roleDesc}" /></Label>
							</mba:when>
							 <mba:otherwise>				 				
				 				<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Approvals.Display.txn.SelectUser"/></Label>
				 			</mba:otherwise>
						</mba:choose>
						

						<Select id="ROLEDETAIL_ARRAY${rowCounter.index}" name="ROLEDETAIL_ARRAY${rowCounter.index}" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
						<mba:set var="index" value="${rowCounter.index}"></mba:set>
						<Option value="-1" selected="1">Select</Option>
						<mba:forEach items="${roleDetails}" var="role" varStatus="position">
							<mba:choose>
							
								<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">									
									<Option value="<mba:out value="${role.userId}"/>"><mba:out value="${role.userId}"/></Option>
								</mba:when>
								 <mba:otherwise>				 					
				 					<Option value="<mba:out value="${role.userId}"/>">
				 					<mba:out value="${role.userId}"/>|<mba:out value="${role.roleDesc}"/></Option>
				 				</mba:otherwise>
				 				
							</mba:choose>				   			
						</mba:forEach>						
							
						</Select>

					</Panel>
			</mba:forEach>	

					

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>


					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal">
						
					
						<Button id="cancel" type="submit" value="cancel" name="cancel"
							styleclass="Button_rightGrey_TransferMain"
							bgimagesrc="secondary_action_grey.png">
							Cancel
						</Button>
					
						<Button id="ButtonConfirm" type="submit" value="ButtonConfirm" name="ButtonConfirm"
							 styleclass="Button_rightGrey_TransferMainRight"
							bgimagesrc="primary_action_blue.png">
							Continue
						</Button>
					</Panel>
					
					<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_DisplayRoleDetailsStopTxn" hidden="1" />
					<mba:if test="${not empty StopImmYes or not empty StopImmRecTfYes}">
					<Input type="text" id="StopSelect" name="StopSelect" value="I" hidden="1" />
					</mba:if>
					<mba:if test="${not empty StopCompltYes or not empty StopCompleteRecTfYes}">
					<Input type="text" id="StopSelect" name="StopSelect" value="C" hidden="1" />
					</mba:if>

				</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>
