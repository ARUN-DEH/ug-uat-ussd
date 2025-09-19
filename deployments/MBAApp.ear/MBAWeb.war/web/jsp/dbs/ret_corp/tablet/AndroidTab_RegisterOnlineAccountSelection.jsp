<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_RegisterOnlineAccountSelection" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
              <Panel id="AndroidTab_Header" styleclass="Title_PNL_header" sepspacing="0" >                       
   					 <Image  imagesrc="fb_titlebar.png" umeenabled="false" styleclass="Title_IMG_titleBack" />
                         <Image imagesrc="logo.png" umeenabled="false" styleclass="Title_IMG_Logo" />     
		</Panel>



		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
            <!-- Quick Links -->
          <%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>
          <Panel id="AcTransfer_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

			
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>



<Panel id="from" styleclass="Transfers_Panel_Components">
<Label   halign="center" styleclass="Label_Middle">				
							Account Selection
						</Label>

</Panel>

<Panel id="from" halign="center" layout="vertical" valign="middle" border="1" bordercolor="#000000" height="60%" width="50%">

								
<Panel id="from" styleclass="Table_Panel">

						<Label styleclass="SelfEnr_label_Question">Please select the accounts you want to register</Label>

						
					</Panel>
					
					<Table id="miniStatementTable" styleclass="Table_selfEnroll" border="1" bordercolor="#000000"  vscrollable="true" showscrollbar="true" >

		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader">
				
				  <Input id="Rem_User_CheckBox" name="Rem_User_CheckBox" type="checkbox" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1"  />
				
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" fontsize="12sp">
					Account Number
				</Label>
				
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" fontsize="12sp">
					Account Type
				</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" fontsize="12sp">
					Status
				</Label>
			</tHeader>
 

			  <mba:forEach items="${SELF_ENROLL_ACCOUNT_LIST}" var="accounts" varStatus="position">
			
			
			<tRow  styleclass="AcopminiStmt_TBL_tRow1" rowheight="48dp" valign="middle"  >
				 <Input id="Account_Selection_Chkbox_Row${position.index+1}" name="Account_Selection_Chkbox_Row${position.index+1}" type="checkbox" 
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
							anchor="AndroidTab_PaymentSingleUrlRq" marginleft="10%"
							styleclass="Button_SelfEnroll">
							Skip
						</Button>
						<Button id="ContinueButton" name="ContinueButton" type="submit" value="ContinueButton" 
							bgimagesrc="primary_action_blue.png" marginleft="24dp"							
							 styleclass="Button_SelfEnroll">
							Continue
						</Button>
					
				</Panel> 
				</Panel>
		

			</Panel>

		</Panel>
	</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Panel>
</Viewcontainer>