<Viewcontainer id="AndroidTab_DematHoldingEnq" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0">

	<Panel  width="100%" height="8.6%" left="0%" top="0">			
			<Image imagesrc="fb_titlebar.png" umeenabled="false" styleclass="HeaderBarStyle" width="100%"/>
			<Button type="button" bgcolor="#00000000" value="activities" halign="left"  valign="middle" anchor="FB_Login"></Button>
			<Image imagesrc="activities.png" umeenabled="false"  left="30"  halign="left" height="50%"/>
			<Image imagesrc="fb_finacle_logo.png" umeenabled="false" halign="center" valign="middle"   styleclass="HeaderLogoStyle"/>
			<Button type="button" bgcolor="#00000000" value="Login" halign="right" valign="middle" anchor="FB_Login"></Button>
		 	<Image imagesrc="search.png" umeenabled="false" valign="middle" halign="right" marginright="10%"  height="40%" />
	</Panel>
	
	<Panel  layout="vertical" width="30%" height="100%"  right="0" top="8.6%" bgcolor="#e8eef7" >
		
	</Panel>
	
	<Panel width="70%" height="82.8%" left="31%" right="0" top="17.2%" bgcolor="#e8eef7" >
	    
		<mba:Help/>
	    
	    <Panel width="100%" height="5.5%" left="2%" marginright="2%" top="14.8%" bgcolor="#5C5858" >
	    	
	    	<Label styleclass="BP_Label_right_dematheader" left="3%" top="16.5%">
				<mba:message key="DematHoldEnq.IsinLabel"/>
			</Label>
			<Label styleclass="BP_Label_right_dematheader" left="60%" top="16.5%">
				<mba:message key="DematHoldEnq.CmpNameLabel"/>
			</Label>
			<Label styleclass="BP_Label_right_dematheader" left="80%" top="16.5%">
				<mba:message key="DematHoldEnq.QtyLabel"/>
			</Label>
			
	    </Panel>
	    
	    <mba:forEach items="${ValueObject1}" var="holdingDetails">
	    	
	    	<Hyperlink id="ISININPUTLK" valign="middle" href="AndroidTab_Demat_CompanyOutputRq&amp;ISININPUTLK=<mba:out value="${holdingDetails.isin}"/>" styleclass="BP_Label_right_dematdata" left="4.5%" top="25%">
		        <mba:out value="${holdingDetails.isin}"/>
		    </Hyperlink>
		    
			<Label styleclass="BP_Label_right_dematdata" left="67%" top="25%">
				<mba:out value="${holdingDetails.description}"/>
			</Label>
			<Label styleclass="BP_Label_right_dematdata" left="84%" top="25%">
				<fmt:formatNumber value="${holdingDetails.qty}"  maxFractionDigits="0"/>
			</Label>
			
		</mba:forEach>
	     	
			<Button id="HoldOk" type="button" value="OK"
				anchor="Android_AccountHome" left="47%" top="75%" styleclass="Button_rightGrey_Demat">
				<mba:message key="DematHoldEnq.Button.ok"/>
			</Button>
	    
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>
