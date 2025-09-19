<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_MailsBroadcast" layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
    	
    	<%@ include file="AndroidTab_Header.jsp" %>

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>             

			
			<Panel id="AcMails_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">


				<%@ include file="AndroidTab_MailsButton.jsp" %>  


				<Panel id="AcMails_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>
					
					<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_MainChq">

						<tHeader styleclass="AcopminiStmt_TBL_tHeader">
							<Panel  sepspacing="0">
							
								<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1">
									<mba:message key="Mail.Messages"/>
								</Label>							
							</Panel>
						</tHeader>

						
						<mba:forEach items="${cm.cache['BROADCAST_LIST']}" var="mail">
						<tRow styleclass="AcopminiStmt_TBL_tRow1_new"  onclick="AndroidTab_MailsBroadcastDetail&amp;MBOX_ID=<mba:out value="${mail.mboxID}"/>">
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst11" >
                            	<mba:out value="${mail.subject}"/>
                            </Label>													
						</tRow>
						</mba:forEach>						
					</Table>					
					
			</Panel>
		</Panel>
	</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</Viewcontainer>