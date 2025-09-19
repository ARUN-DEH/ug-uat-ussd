<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_MailsInboxDetailBTNClk" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
	<Panel id="AcMails_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">				
	<Panel id="help" styleclass="Transfers_Panel_Components_Help">
		<mba:Help/>
	</Panel>
				<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main_New">				
					<tHeader styleclass="AcopminiStmt_TBL_tHeader" >						
						
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst">
								
							</Label>							
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst">
								<mba:message key="Mail.From"/>
							</Label>
						
												
						<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
								<mba:message key="Mail.Subject"/>
						</Label>
													
						
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl3">
								<mba:message key="Mail.Received"/>
							</Label>
					</tHeader>
					
					<mba:set var="classStr" value="0"/>
						
						<mba:forEach items="${cm.cache['INBOX_LIST']}" var="mail">
						 
						<mba:if test= '${classStr % 2 == 0 }'>
							<mba:set var="styleclass1" value="Mails_Table_RowOne"/>		
						</mba:if>
						<mba:if test= '${classStr % 2 == 1}'>
							<mba:set var="styleclass1" value="Mails_Table_Rowtwo"/>		
						</mba:if>
				
					<mba:set var="unread" value="U"></mba:set>					
					<tRow styleclass="${styleclass1}" onclick="AndroidTab_MailsInboxOpen&amp;MBOX_ID=<mba:out value="${mail.mboxID}"/>">						
						
							<Input id="MBOX_ID" name="MBOX_ID" type="checkbox" value="${mail.mboxID}" styleclass="Mails_Chkbox_IMG"  />						
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_tblPnlDtata" >
								<mba:out value="${mail.fromID}"/>
							</Label>
													
						<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject" >
							<mba:out value="${mail.mailSubject}"/>
						</Label>
						
						<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject" >
							<mba:out value="${mail.mailDate}"/>
						</Label>																			
					</tRow>
					<mba:set var="classStr" value="${classStr+1}" />
				</mba:forEach>						
			</Table>
			
			<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
					<Button id="ButtonOk" name="ButtonOk" type="button" value="ButtonOk" bgimagesrc="secondary_action_grey.png"  styleclass="AcopTrans_BTN_OKMiddle" anchor="AndroidTab_ServiceRequestStatusDetailURLRq&amp;menuId=RSREQ">
						<mba:message key="Mail.Delete"/>
					</Button>
				</Panel>
			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
			<mba:mbparam/>
			<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_MailsInboxDetailBTNClk" hidden="1" />				
	</Panel>
	
</Viewcontainer>