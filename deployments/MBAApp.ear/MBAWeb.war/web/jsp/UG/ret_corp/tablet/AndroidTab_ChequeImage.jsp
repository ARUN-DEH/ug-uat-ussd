<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ChequeImage" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
	<!-- Right Panel bottom -->
	<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
							<mba:Help/>
					</Panel>

				<Panel id="AcTransfer_PNL_FROM_TO_Account" styleclass="AcOpMinistmy_PNL_textGen" layout="horizontal" sepspacing="5">





					<Label id="AcTransfer_LBL_AccountNbr" styleclass="ACop_LBL_accTransLeftBold">
						<mba:message key="Cheques.ChqEnq.AccountNbr"/>
					</Label>					
					<Label id="AcTransfer_LBL_ACCOUNTID" styleclass="ACop_LBL_accTransNormal">
						<mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID" />
					</Label>
					<Label id="AcTransfer_LBL_From" styleclass="ACop_LBL_accTransLeftBold">
						<mba:message key="View.ChqNo"/>
					</Label>
					
					
							<mba:choose>
						<mba:when test="${CHQ ne 'NA'}">
					<Label id="AcTransfer_LBL_From_Date" styleclass="ACop_LBL_accTransNormal">
						${ValueObject3[CHQ].chequeNumber}
					</Label>
							
						</mba:when>
						<mba:otherwise>
					<Label id="AcTransfer_LBL_TO" styleclass="ACop_LBL_accTransLeftBold">
						${CHEQUE_NUMBER}
					</Label>
						</mba:otherwise>
					</mba:choose>




						


					</Panel>

					

			
			
				<Panel id="buttons"  styleclass="Panel_ViewChq" layout="vertical" halign="center"
						sepspacing="0"  >
			
 		<Image  imagesrc="${IMG_URL};jsessionid=${dispatchsessionkey}?CMS_DOC_NAME=${CMSDOC_NAME}" umeenabled="false"  styleclass="ViewChq_Image"/>
			</Panel>
			

					



				<mba:choose>		
				<mba:when test="${CLICKED eq 'CHQENQ'}">
				<Button id="BtnView" name="BtnView" type="button" value="BtnView" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_ChequesEnqURLRq&amp;TYPE=OPR&amp;menuId=CHQINQ&amp;CLICKED=CHQENQ" halign="center" styleclass="ViewChq_OkButton">
					<mba:message key="General.Button.Ok"/>			 
				</Button>
				</mba:when>
				<mba:otherwise>
				<Button id="BtnView" name="BtnView" type="button" value="BtnView" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_ChequeImageInquiry" halign="center" styleclass="ViewChq_OkButton">
					<mba:message key="General.Button.Ok"/>			 
				</Button>
				</mba:otherwise>
				</mba:choose>
			
				<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_ChequeImage" hidden="1" />
				<Input type="text" id="helpPage" name="helpPage" value="ChequeImage" hidden="1" />
				</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
</Viewcontainer>
