<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_DematTxn" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<!-- Right Bottom -->
	<!-- <Panel id="AcOpminStmt_PNL_rtBtm" width="70%" height="82.8%" left="31%" right="0" top="17.2%" bgcolor="#e8eef7" > -->
	<Panel id="AcOpdet_PNL_Workflow"   styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
			<mba:Help/>
		
		</Panel>
		
		<Panel id="AcOpdet_PNL_DeamtTxn" styleclass="Acdem_PNL_DeamtTxn" layout="horizontal"  >
		
			<Label id="AcOpdet_LBL_Instruction_Type" styleclass="AcDem_LBL_HoldISINleft"  ><mba:message key="DematTx.InstTypeLabel"/></Label>
			
			<Select id="InstType" viewmode="picker" styleclass="AcDem_SEL_DematOptTxn">
				<mba:forEach items="${ValueObject1}" var="instType" varStatus="position">
					<mba:set var="account"><mbaParams:value key="InstType"/></mba:set>
					<Option value="<mba:out value="${instType.code}"/>"   <mba:if test='${position.index eq "0"}'><mba:out value='selected="1"'/></mba:if>
					><mba:out value="${instType.description}"/></Option>
	    			</mba:forEach>   
			</Select>
			
			
		</Panel>
		
		<Panel id="AcOpdet_PNL_Date" styleclass="AcOpMinistmy_PNL_textGen" layout="horizontal"  >
		
			<Label id="AcOpdet_LBL_FROMDATE" styleclass="AcDem_LBL_HoldISINleft"  ><mba:message key="DematTx.DateRangeLabel"/></Label>
			
		   	<Date id="FROMDATE" name="FROMDATE" format="<mba:message key="MBTab_DateFormat"/>"  styleclass="AcDem_DATE_DematTxn" >
		   	${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
		   	</Date>
		    	<Label id="AcOpdet_LBL_TODATE" styleclass="AcDem_LBL_HoldISINTO"><mba:message key="DematTx.ToLabel"/></Label>
		   	<Date id="TODATE" name="TODATE" format="<mba:message key="MBTab_DateFormat"/>"   styleclass="AcDem_DATE_DematTxnright">
		   	${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
		   	</Date>
			
		</Panel>
		
				
		<Panel id="line" styleclass="Transfers_Panel_Components">
			       <Image id="AcOpdet_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
		</Panel> 
		
		
		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

			<Button id="reset" name="reset" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_DematTxnUrlRq" styleclass="Button_rightGrey_TransferMain">
				<mba:message key="DematTx.Button.reset"/>
			</Button>
			
			<Button id="getTxnStatus" name="getTxnStatus" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="DematTx.Button.submit"/>
			</Button>
		
		</Panel>
		
		
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	</Panel>	

				
</Viewcontainer>


	
	
