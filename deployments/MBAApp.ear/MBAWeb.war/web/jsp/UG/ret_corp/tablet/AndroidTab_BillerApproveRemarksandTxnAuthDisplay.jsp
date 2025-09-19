<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BillerApproveRemarksandTxnAuthDisplay" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">

				<!-- Right Panel bottom -->
				<Panel id="AcMails_PNL_Workflow" layout="vertical"
					vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>


				
					<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Approvals.Display.Biller.Remarks"/>
						</Label>
						<Input id="Remarks" name="Remarks" type="text" styleclass="BP_Text_right_Transfer" />
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>

					<mba:authorization/>

					
					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal">
						<Button id="cancel" type="button" value="cancel" name="cancel"
							anchor="AndroidTab_BillerApproval&amp;CLICKED=BILLAPP&amp;menuId=CAPPQ" styleclass="Button_rightGrey_TransferMain"
							bgimagesrc="secondary_action_grey.png">
							<mba:message key="Approvals.Btn.Biller.Cancel"/>
						</Button>
						<Button id="BillerApprove" type="submit" value="BillerApprove" name="BillerApprove"
							anchor="AndroidTab_NonFinTxnApproveRejectSuccess" styleclass="Button_rightGrey_TransferMainRight"
							bgimagesrc="primary_action_blue.png">
							<mba:message key="Approvals.Btn.Biller.Submit"/>
						</Button>
					</Panel>

				</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>
