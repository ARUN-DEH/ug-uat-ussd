<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_MailsInboxDetail" layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
       
		<%@ include file="AndroidTab_Header.jsp" %>

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>           

			
			<!-- Right Panel Top -->
			<Panel id="AcMails_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

				<%@ include file="AndroidTab_MailsButton.jsp" %>				

				<!-- Right Panel bottom -->
				<Panel id="AcMails_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
				</Panel>
				<mba:choose>
					<mba:when test="${cm.cache['NO_MAILS'] eq 'Y'}">
						<Label id="HeaderLabel112" styleclass="mailPnlDtata_NomailLBL" >
							<mba:out name="NO_MAILS_MSG" object="cache"/>
						</Label>	
					</mba:when>
				<mba:otherwise>					
				
				<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main_New">				
					<tHeader styleclass="AcopminiStmt_TBL_tHeader" >	
							<Label id="HeaderLabel112" styleclass="LBL_tHeaderLblFirst_new">								
							</Label>						
							<Label id="HeaderLabel112" styleclass="LBL_tHeaderLblFirst_new">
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
							<mba:choose>
								<mba:when test="${mail.mailStatus eq unread}">
									<Label id="HeaderLabel112" styleclass="Transfer_label_right_mailPnlDtata" >
									<mba:out value="${mail.fromID}"/>
									</Label>
								</mba:when>
								<mba:otherwise>
									<Label id="HeaderLabel112" styleclass="label_right_tblPnlDtata" >
									<mba:out value="${mail.fromID}"/>
									</Label>
								</mba:otherwise>
							</mba:choose>
						
						<mba:choose>
							<mba:when test="${mail.mailStatus eq unread}">
								<Label id="HeaderLabel112" styleclass="Transfer_label_right_mailDataSubject" >
										<mba:out value="${mail.mailSubject}"/>
								</Label>												
							</mba:when>
							<mba:otherwise>
								<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject" >
								<mba:out value="${mail.mailSubject}"/>
								</Label>
							</mba:otherwise>
						</mba:choose>
						
						<mba:choose>
							<mba:when test="${mail.mailStatus eq unread}">
								<Label id="HeaderLabel112" styleclass="Transfer_label_right_mailDataSubject" >
									<mba:out value="${mail.mailDate}"/>
								</Label>
							</mba:when>
							<mba:otherwise>
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject" >
								<mba:out value="${mail.mailDate}"/>
							</Label>
							</mba:otherwise>
						</mba:choose>
					
					</tRow>
					<mba:set var="classStr" value="${classStr+1}" />
					</mba:forEach>
				</Table>
				
				<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
					<Button id="MAIL_DELETE" name="MAIL_DELETE" value="MAIL_DELETE" bgimagesrc="secondary_action_grey.png" styleclass="AcopTrans_BTN_OKMiddle" type="submit"><mba:message key="Mail.Delete"/></Button>
				</Panel>
				</mba:otherwise>
			</mba:choose>						
			</Panel>
		</Panel>
	</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</Viewcontainer>