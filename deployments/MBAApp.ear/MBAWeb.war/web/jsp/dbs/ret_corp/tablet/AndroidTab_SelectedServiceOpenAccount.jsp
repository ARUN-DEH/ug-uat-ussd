<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_SelectedServiceOpenAccount" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<!-- Right Panel Top -->
	<Panel id="AcService_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

		<!-- Button Panel -->

		<Panel id="AcService_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >

			<!-- Panel for tabs -->
			<!-- Tab - 1 (open account) -->
					<mba:choose>
						<mba:when test="${CLICKED eq 'SROPENOPACC'}">
							<Button id="ServiceAc_BTN_accOpen" name="ServiceAc_BTN_accOpen" anchor="AndroidTab_ServiceOpenAccountURLRq&amp;TYPE=OPR" styleclass="ButtonPaneLBTN_Style11" type="button">
								<mba:message key="Service.Request.Open.Account"/>
							</Button>			        	 
						</mba:when>
			         	<mba:otherwise>
							<Button id="ServiceAc_BTN_accOpen" name="ServiceAc_BTN_accOpen" anchor="AndroidTab_ServiceOpenAccountURLRq&amp;TYPE=OPR" styleclass="ButtonPaneLBTN_Style1" type="button">
								<mba:message key="Service.Request.Open.Account"/>
							</Button>
			         	</mba:otherwise>
		           	 </mba:choose>
		           	 
			<!-- Tab - 2 (DD) -->

				<Button id="ServiceAc_BTN_DD" name="ServiceAc_BTN_DD" styleclass="ButtonPaneLBTN_Style2" type="button" anchor="TabODREQ&amp;TYPE=OPR">
					<mba:message key="Service.Request.Demand.Draft"/>
				</Button>
			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSep_Style"/>
		</Panel>

		<!-- Right Panel bottom -->

		<Panel id="AcService_PNL_Workflow" layout="vertical" sepspacing="0" vscrollable="true" styleclass="RightMainPaneL_Style">

			<Panel id="help" styleclass="Transfers_Panel_Components_Help">
				<mba:Help/>
			</Panel>

			<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_ACCOUNT" styleclass="ACop_LBL_ServiceHeading">
					<mba:message key="Service.Request.Open.Operative.Account"/>
				</Label>
			</Panel>

			<Panel id="date" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_PROCESS_DATE" styleclass="ACop_LBL_accDetleft">
					<mba:message key="Open.Account.Processing.Date"/>
				</Label>
				<Date id="PROCESS_DATE" name="PROCESS_DATE" format="<mba:message key="MBTab_DateFormat"/>" styleclass="BP_date_right_transfer">
				${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
				</Date>
			</Panel>

			<Panel id="amount" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_OPENING_ACCOUNT" styleclass="ACop_LBL_accDetleft">
					<mba:message key="Open.Account.Min.Opening.Account"/>
				</Label>

				<Input id="USERENTEREDAMOUNT" name="USERENTEREDAMOUNT" type="number" size="10" placeholder="0.00" styleclass="BP_Text_right_Transfer" />
			</Panel>

			<Panel id="currency" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_ACC_CURRENCY" styleclass="ACop_LBL_accDetleft">
					<mba:message key="Open.Account.Currency"/>
				</Label>
				<Select id="USERCHOSENCURRENCY" name="USERCHOSENCURRENCY" placeholder="Select" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall">
					<mba:forEach items="${ValueObject5}" var="currency">
						<mba:set var="curren"><mbaParams:value key="USERCHOSENCURRENCY"/></mba:set>
							<Option value="<mba:out value="${currency.description}" />|<mba:out value="${currency.code}" />"
								<mba:if test='${curren eq currency.description}'>
									selected="1"
								</mba:if>	
							><mba:out value="${currency.description}" /></Option>
					</mba:forEach>    
				</Select>
			</Panel>

			<Panel id="Acc_number" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_ACCOUNT_NUM" styleclass="ACop_LBL_accDetleft">
					<mba:message key="Service.Request.Account.Number"/>
				</Label>
				<Label id="AcService_LBL_ACCOUNT_ID" styleclass="ACop_LBL_accDetright">
					<mba:out value="${ValueObject1[ACCOUNT_IDX].accountNumber}" entity="ACCOUNTID" />
				</Label>
			</Panel>

			<Panel id="opBranch" styleclass="Transfers_Panel_Components">

				<Label id="AcService_LBL_BRANCH" styleclass="ACop_LBL_accDetleft">
					<mba:message key="Open.Account.Operative.Branch"/>
				</Label>

				<Select id="OPERATIVEBRANCH" name="OPERATIVEBRANCH" viewmode="picker" styleclass="Transfers_Dropdown_ServiceBig">
					<mba:forEach items="${ValueObject7}" var="branch">		
                		<mba:set var="br"><mbaParams:value key="OPERATIVEBRANCH"/></mba:set>
                		<Option value="<mba:out value="${branch.branchName}" />|<mba:out value="${branch.branchId}" />"
                			<mba:if test='${br eq branch.branchName}'>
								selected="1"
							</mba:if>	
    	            	><mba:out value="${branch.branchName}" /></Option>
       	    		</mba:forEach>   
				</Select>

			</Panel>

			<Panel id="line" styleclass="Transfers_Panel_Components">
				<Image id="AcService_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
			</Panel>

			<Panel id="detailsHeading" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_PERSONAL_Details" styleclass="ACop_LBL_ServiceHeading">
					<mba:message key="Open.Account.Personal.Details"/>
				</Label>
			</Panel>

			<Panel id="Name" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_ACCOUNT_NAME" styleclass="ACop_LBL_accDetleft">
					<mba:message key="Open.Account.Name"/>
				</Label>
				<Input id="USERNAME" name="USERNAME" value="<mba:out object="cache" name="USER_NAME"/>" size="25" type="text" styleclass="BP_Text_right_ServiceBig" />
			</Panel>

			<Panel id="address" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_ADDRESS" styleclass="ACop_LBL_accDetleft">
					<mba:message key="Open.Account.Address"/>
				</Label>
				<Input id="ADDRESS" name="ADDRESS" size="150" type="text" styleclass="BP_Text_right_ServiceBig" />
			</Panel>

			<Panel id="city" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_CITY" styleclass="ACop_LBL_accDetleft">
					<mba:message key="Service.Request.City"/>
				</Label>
				<Input id="CITY" name="CITY" type="text" styleclass="BP_Text_right_Transfer" />
			</Panel>

			<Panel id="postcode" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_PINCODE" styleclass="ACop_LBL_accDetleft">
					<mba:message key="Open.Account.Postal.Code"/>
				</Label>
				<Input id="PINCODE" name="PINCODE" type="number" styleclass="BP_Text_right_Transfer" />
			</Panel>

			<Panel id="country" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_Country" styleclass="ACop_LBL_accDetleft">
					<mba:message key="Open.Account.Country"/>
				</Label>
				<Input id="COUNTRY" name="COUNTRY" type="text" styleclass="BP_Text_right_Transfer" />
			</Panel>

			<Panel id="line" styleclass="Transfers_Panel_Components">
				<Image id="AcService_IMG_PAGE_SEPERATOR" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
			</Panel>
					
			 <Input type="text" id="USERCHOSENACCID" name="USERCHOSENACCID" value="<mba:out value="${ValueObject1[ACCOUNT_IDX].accountNumber}" object="USERCHOSENACCID"/>" hidden="1" />
					
			<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
				<Button id="Reset" name="Reset" type="button" bgimagesrc="secondary_action_grey.png" value="Reset" anchor="AndroidTab_ServiceOpenAccountURLRq&amp;TYPE=OPR&amp;menuId=OAO&amp;CLICKED=SROPENOPACC" styleclass="Button_rightGrey_TransferMain">
					<mba:message key="Service.Request.Button.Reset"/>
				</Button>

				<Button id="Confirm" name="Confirm" type="submit" value="Confirm" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Service.Request.Button.Continue"/>
				</Button>
			</Panel>
			<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_SelectedServiceOpenAccount" hidden="1" />
		</Panel>
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
	</Panel>

</Viewcontainer>