<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_RegisterAccountSelection" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

   
			
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>



<Panel id="from" styleclass="Transfers_Panel_Components">
<Label   halign="center" styleclass="Label_Middle">				
							<mba:message key="Selfenroll.accnSlection"/>
						</Label>

</Panel>

<Panel id="from" halign="center" layout="vertical" valign="middle" border="1" bordercolor="#000000" height="60%" width="50%">

								
<Panel id="from" styleclass="Table_Panel">

						<Label styleclass="SelfEnr_label_Question"><mba:message key="Selfenroll.msg.register"/></Label>

						
					</Panel>
					
					<Table id="miniStatementTable" styleclass="Table_selfEnroll" border="1" bordercolor="#000000"  vscrollable="true" showscrollbar="true" >

		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader">
		 	
		 	  <Input id="Account_Selection_Chkbox_Header" name="Account_Selection_Chkbox_Header" type="checkbox" value="all" chkecked="0" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1"  />
				
				
				
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" fontsize="12sp">
					<mba:message key="Selfenroll.accNo"/>
				</Label>
				
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" fontsize="12sp">
					<mba:message key="Selfenroll.accType"/>
				</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" fontsize="12sp">
					<mba:message key="Selfenroll.status"/>
				</Label>
			</tHeader>
 

			  <mba:forEach items="${SELF_ENROLL_ACCOUNT_LIST}" var="accounts" varStatus="position">
			
			
			<tRow  styleclass="AcopminiStmt_TBL_tRow1" rowheight="48dp" valign="middle"  >
				 <Input id="Account_Selection_Chkbox_Row" name="Account_Selection_Chkbox_Row" type="checkbox" 
				 styleclass="AcopminiStmt_LBL_TableLblChq" value="<mba:out value="${accounts.accountNumber}"/>"/>
				
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>
				</Label>
						
						<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${accounts.accountType}" />
				</Label>
				
				
						<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${accounts.statusAcc}"/>
				</Label>
				
			</tRow>
			
		</mba:forEach>
		</Table>
			
					
					
						<Panel id="buttons"  layout="horizontal" styleclass="Transfers_Panel_Components"     >
						<Button id="SkipButton" name="SkipButton" type="submit"  value="SkipButton" bgimagesrc="secondary_action_grey.png"
							 marginleft="10%"
							styleclass="Button_SelfEnroll">
							<mba:message key="Button.Skip"/>
						</Button>
						<Button id="ContinueButton" name="ContinueButton" type="submit" value="ContinueButton" 
							bgimagesrc="primary_action_blue.png" marginleft="24dp"							
							 styleclass="Button_SelfEnroll">
							<mba:message key="Selfenroll.Continue.Button"/>
						</Button>
					
				</Panel> 
				</Panel>
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_RegisterAccountSelection" hidden="1" />
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	
			</Panel>

	
</Viewcontainer>