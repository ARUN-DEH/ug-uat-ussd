<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_SelectedServiceDemandDraft" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
	
	<!-- Right Panel Top -->
	<Panel id="AcService_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

		<!-- Button Panel -->
		
				<Panel id="AcService_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >
				<!-- Panel for tabs -->
					<mba:choose>
						<mba:when test="${CLICKED eq 'SROPENOPACC'}">
							<Button id="ServiceAc_BTN_accOpen" name="ServiceAc_BTN_accOpen" anchor="AndroidTab_ServiceOpenAccountURLRq&amp;TYPE=OPR&amp;menuId=OAO&amp;CLICKED=SROPENOPACC" styleclass="ButtonPaneLBTN_Style11" type="button">
								<mba:message key="Service.Request.Open.Account"/>
							</Button>			        	 
						</mba:when>
			         	<mba:otherwise>
							<Button id="ServiceAc_BTN_accOpen" name="ServiceAc_BTN_accOpen" anchor="AndroidTab_ServiceOpenAccountURLRq&amp;TYPE=OPR&amp;menuId=OAO&amp;CLICKED=SROPENOPACC" styleclass="ButtonPaneLBTN_Style1" type="button">
								<mba:message key="Service.Request.Open.Account"/>
							</Button>
			         	</mba:otherwise>
		           	 </mba:choose>
		           	 
		           	 <mba:choose>
						<mba:when test="${CLICKED eq 'SRDEMDRAFT'}">
							<Button id="ServiceAc_BTN_DD" name="ServiceAc_BTN_DD" styleclass="ButtonPaneLBTN_Style21" type="button" anchor="TabODREQ&amp;TYPE=OPR&amp;CLICKED=SRDEMDRAFT">
								<mba:message key="Service.Request.Demand.Draft"/>
							</Button>					
						</mba:when>
			         	<mba:otherwise>
							<Button id="ServiceAc_BTN_DD" name="ServiceAc_BTN_DD" styleclass="ButtonPaneLBTN_Style2" type="button" anchor="TabODREQ&amp;TYPE=OPR&amp;CLICKED=SRDEMDRAFT">
								<mba:message key="Service.Request.Demand.Draft"/>
							</Button>					
			         	</mba:otherwise>
		           	 </mba:choose>
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSep_Style"/>
				</Panel>

		<!-- Right Panel bottom -->

		<Panel id="AcService_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

			<Panel id="help" styleclass="Transfers_Panel_Components_Help">
				<mba:Help/>
			</Panel>

			<Panel id="RequestDD" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_REQ_DD" styleclass="ACop_LBL_ServiceHeading">
					<mba:message key="Service.Request.Req.Demand.Draft"/>
				</Label>
			</Panel>

			<Panel id="Acc_number" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_ACC_NUMBER"  styleclass="ACop_LBL_accDetleft">
					<mba:message key="Service.Request.Account.Number"/>
				</Label>
				<Label id="AcService_LBL_ACC_ID"  styleclass="ACop_LBL_accDetright">
					<mba:out value="${ValueObject1[ACCOUNT_IDX].accountNumber}" entity="ACCOUNTID" />
				</Label>
			</Panel>

			<Panel id="Beneficiary" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_BNF_NAME"  styleclass="ACop_LBL_accDetleft">
					<mba:message key="Demand.Draft.Beneficiary.Name"/>
				</Label>
				<Input id="BENIF_NAME" name="BENIF_NAME" type="text"  value="<mba:out name="BENIF_NAME" object="cache"/>" size="<mba:out name="NAME_SIZE" object="cache"/>" styleclass="BP_Text_right_ServiceBig" />
			</Panel>

			<Panel id="Payable" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_DD_CITY"  styleclass="ACop_LBL_accDetleft">
					<mba:message key="Demand.Draft.Payable.City"/>
				</Label>
				<Input id="CITY" name="CITY" type="text" value="<mba:out name="CITY" object="cache"/>" size="<mba:out name="CITY_SIZE" object="cache"/>" styleclass="BP_Text_right_ServiceBig" />
			</Panel>

			<Panel id="Amount" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_DD_Amount"  styleclass="ACop_LBL_accDetleft">
					<mba:message key="Demand.Draft.Amount"/>
				</Label>
				<Input id="AMOUNT" name="AMOUNT" type="number" value="<mba:out name="AMOUNT" object="cache"/>" size="<mba:out name="AMOUNT_SIZE" object="cache"/>" styleclass="BP_Text_right_ServiceBig" />
			</Panel>

			<Panel id="Branch" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_DD_BRANCH"  styleclass="ACop_LBL_accDetleft">
					<mba:message key="Demand.Draft.Branch.Name"/>
				</Label>
				<Input id="BRANCH" name="BRANCH" type="text" value="<mba:out name="BRANCH_NAME" object="cache"/>" size="<mba:out name="BRANCH_SIZE" object="cache"/>" styleclass="BP_Text_right_ServiceBig" />

				<Panel id="Branch" sepspacing="0" styleclass="Panel_rightGrey_ServiceLookUp">
					<Button id="lookup" name="lookup" type="submit" bgimagesrc="secondary_action_grey.png" value="ServiceDemandDraftLookup"
						styleclass="Button_rightGrey_ServiceLookUp">
						<mba:message key="Demand.Draft.Button.Look.Up"/>
					</Button>
				</Panel>
			</Panel>

			<Panel id="line" styleclass="Transfers_Panel_Components">
				<Image id="AcService_IMG_PAGE_Seperator"  imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
			</Panel>

			<Input type="text" id="ACCOUNTNO" name="ACCOUNTNO" value="<mba:out value="${ValueObject1[ACCOUNT_IDX].accountNumber}" object="ACCOUNTNO"/>|<mba:out value="${ValueObject1[ACCOUNT_IDX].currencyCode}" object="ACCOUNTNO"/>" hidden="1" />
			<Input type="text" id="ACCOUNT_IDX" name="ACCOUNT_IDX" value="<mba:out name="ACCOUNT_IDX" object="cache"/>" hidden="1" />
		
					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<Button id="Reset" name="Reset" type="button" bgimagesrc="secondary_action_grey.png" value="ResetDemand"
							anchor="TabODREQ&amp;TYPE=OPR&amp;CLICKED=SRDEMDRAFT&amp;ACCOUNT_IDX=<mba:out value="${ACCOUNT_IDX}"/>" styleclass="Button_rightGrey_TransferMain" >
							<mba:message key="Service.Request.Button.Reset"/>
						</Button>
						<Button id="Confirm" name="Confirm" type="submit" value="Confirm" bgimagesrc="primary_action_blue.png"
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="Service.Request.Button.Continue"/>
						</Button>
					</Panel>
		</Panel>

		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_SelectedServiceDemandDraft" hidden="1" />
	</Panel>

</Viewcontainer>