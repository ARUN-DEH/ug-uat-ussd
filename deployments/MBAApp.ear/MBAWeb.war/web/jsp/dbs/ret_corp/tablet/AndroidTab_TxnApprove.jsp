<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_TxnApprove" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">

				<!-- Right Panel bottom -->
				<Panel id="AcMails_PNL_Workflow" layout="vertical"
					vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

				<mba:set var="selectedRule" value="${TXNRULE}"></mba:set>
				
					<Panel id="ApplicableRule" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Approvals.Display.txn.Rule"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetRightTransfer" left="35%">
							<mba:out value="${selectedRule.ruleAuthority}"/>
						</Label>

					</Panel>
					
					<Panel id="Approvers" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Approvals.Display.txn.Approvers"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetRightTransfer" left="35%">
							<mba:out value="${selectedRule.approvalHistory}"/>
						</Label>

					</Panel>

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
						

						<Select id="ROLE${rowCounter.index}" name="ROLE${rowCounter.index}" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
						<mba:set var="index" value="${rowCounter.index}"></mba:set>
						<Option value="-1" selected="1">Select</Option>
						<mba:forEach items="${roleDetails}" var="role" varStatus="position">
							<mba:choose>
							
								<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">									
									<Option value="<mba:out value="${role.userId}"/>"
									<mba:if test="${cfn:split(selectedRule.nextApproverType,'|')[index+1]  eq 'U' and cfn:split(selectedRule.nextApproverId,'|')[index+1]  eq role.userId}">
									selected="1"
									</mba:if>									
									><mba:out value="${role.userId}"/></Option>
								</mba:when>
								 <mba:otherwise>				 					
				 					<Option value="<mba:out value="${role.userId}"/>"
				 					<mba:if test="${cfn:split(selectedRule.nextApproverType,'|')[index+1]  eq 'U' and cfn:split(selectedRule.nextApproverId,'|')[index+1]  eq role.userId}">
									selected="1"
									</mba:if>				 					
				 					><mba:out value="${role.userId}"/>|<mba:out value="${role.roleDesc}"/></Option>
				 				</mba:otherwise>
				 				
							</mba:choose>				   			
						</mba:forEach>						
							
						</Select>

					</Panel>
			</mba:forEach>	

					<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Approvals.txt.txn.Remarks"/>
						</Label>
						<Input id="RemarksText" name="RemarksText" type="text" styleclass="BP_Text_right_Transfer" />
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>

					<mba:authorization/>

					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal">
						<mba:choose>
					<mba:when test="${CLICKED eq 'FTAPP' or CLICKED eq 'FT'}">
						<Button id="cancel" type="button" value="cancel" name="cancel"
							anchor="AndroidTab_Approvals&amp;TransactionType=XFR&amp;CLICKED=FTAPP&amp;menuId=CAPPQ" styleclass="Button_rightGrey_TransferMain"
							bgimagesrc="secondary_action_grey.png">
							<mba:message key="Approvals.Btn.txn.Cancel"/>
						</Button>
						</mba:when>
						<mba:otherwise>
						<Button id="cancel" type="button" value="cancel"
							anchor="AndroidTab_Approvals&amp;TransactionType=PMT&amp;CLICKED=PMTAPP&amp;menuId=CAPPQ" styleclass="Button_rightGrey_TransferMain"
							bgimagesrc="secondary_action_grey.png">
							<mba:message key="Approvals.Btn.txn.Cancel"/>
						</Button>
						</mba:otherwise>
						</mba:choose>
						<Button id="ButtonConfirm" type="submit" value="ButtonConfirm"
							anchor="AndroidTab_TxnApproveRejectSuccess" styleclass="Button_rightGrey_TransferMainRight"
							bgimagesrc="primary_action_blue.png">
							<mba:message key="Approvals.Btn.txn.Submit"/>
						</Button>
					</Panel>

				</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>
