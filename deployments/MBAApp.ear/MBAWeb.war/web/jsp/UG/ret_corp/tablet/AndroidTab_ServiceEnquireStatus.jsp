<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceEnquireStatus" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcService_PNL_DetailContainer" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		
		<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main">

				<tHeader styleclass="AcopminiStmt_TBL_tHeader">

					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1_new">
						<mba:message key="ServiceReq.ServiceEnqStat.DateLbl"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst">
						<mba:message key="ServiceReq.ServiceEnqStat.RefIDLbl"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="ServiceReq.ServiceEnqStat.DescriptionLbl"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="ServiceReq.ServiceEnqStat.StatusLbl"/>
					</Label>
				</tHeader>

	<mba:forEach items="${ValueObject1}" var="servicerequest" >

				<tRow styleclass="Mails_Table_RowOne" >
				
					<Panel id="AcService_PNL_DATE" sepspacing="5">						
							<Label id="HeaderLabel112" styleclass="Service_label_right_tblPnlDtata_new">
								<mba:out value="${servicerequest.requestDate}"/>
							</Label>
					</Panel>						

					<Label id="HeaderLabel112" styleclass="Transfer_label_right_table_new">
						<mba:out value="${servicerequest.referenceId}"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject_new">
						<mba:out value="${servicerequest.reqDesc}"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject_new">
						<mba:out value="${servicerequest.requestStatus}"/>
					</Label>							
				</tRow>
				</mba:forEach>
			</Table>
				
		
		<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
			<Button id="ButtonOk" name="ButtonOk" type="button" value="ButtonOk" bgimagesrc="primary_action_blue.png" styleclass="AcopTrans_BTN_OKMiddle" anchor="AndroidTab_ServiceRequestStatusDetailURLRq&amp;menuId=RSREQ">
				<mba:message key="ServiceReq.ServiceEnqStat.BtnOK"/>
			</Button>
		</Panel>
		
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>	
	</Panel>
	
	
	
</Viewcontainer>