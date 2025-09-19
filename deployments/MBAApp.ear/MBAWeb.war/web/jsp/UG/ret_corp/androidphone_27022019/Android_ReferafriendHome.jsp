<%@ include file="CommonInclude.jsp"%>
<Android_ReferAFriend>
<mba:displayErrorMessage/>
	<HeaderCustom>
                                <Type>Custom</Type>
                                <DataTypeName>PageHead</DataTypeName>
                                <Data>
                                                <Style1>FBHeadingLeft</Style1>             
                                                <Name>Refer A Friend</Name>
                                                <HeadIndicator>NotHead</HeadIndicator>
                                                <Dummy1>NA</Dummy1>
                                                <Dummy2>NA</Dummy2>
                                                <Dummy3>NA</Dummy3>
                                                <Dummy4>NA</Dummy4>
                                                <Dummy5>NA</Dummy5>
                                                
                                                <Icon1>alertson_normal.png</Icon1>
                                                <Link1>NoPageLink</Link1>
                                                
                                                <Icon2>statistics_normal.png</Icon2>
                                                <Link2>NoPageLink </Link2>
                                                
                                                <Icon3>sale_normal.png</Icon3>
                                                <Link3>NoPageLink </Link3>
                                                
                                                <Icon4>favourite_normal.png</Icon4>
                                                <Link4>NoPageLink</Link4>
                                                
                                                <Icon5>preferences_normal.png</Icon5>
                                                <Link5>NoPageLink</Link5>
<mba:favorite/>
                                                
                                                <Himg1>More_icon.png</Himg1>
                                                <Hlink1>NoPageLink</Hlink1><!--
                                                
                                                <Himg2>search.png</Himg2>
                                               <Hlink2>OpTxnHistory</Hlink2>
                                                
                                                <Himg3>faq_btn.png</Himg3>
                                                <Hlink3>NoPageLink</Hlink3>-->
                                                
                                                <mba:Help/>

                                              <Endflg>EndHere</Endflg>
                                              <Flg>Y</Flg>

                                </Data>
                </HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>		
		<Style>FBActiDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Name </Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				
					<friendname>
						<Type>Text</Type>
						 <PlaceHolder>${param.friendname}</PlaceHolder>
						<Value>${param.friendname}</Value>
						<Style>Actext1</Style>
					</friendname>
				
			</List>
		</ComboList>
</Combo1>
<lb>
			<Type>LineBreak</Type>
		</lb>
<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Mobile No.</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				
					<friendmobile>
						<Type>Number</Type>
						<PlaceHolder>${param.friendmobile}</PlaceHolder>
							<Value>${param.friendmobile}</Value>
						 
						<Style>Actext1</Style>
						
					</friendmobile>
				
			</List>
		</ComboList>
</Combo1>

		
	
	<lb>
			<Type>LineBreak</Type>
		</lb>
		<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>My Name</Content>
						<Style>Display_Act</Style> 
					</Display>
				</xxxx>
			</List>
			<List>
				
					<yourname>
						<Type>Text</Type> 
						<PlaceHolder><mba:choose><mba:when test="${param.yourname eq '' or param.yourname eq null}"> ${sessionScope['USERNAME'] }</mba:when><mba:otherwise>${param.yourname}</mba:otherwise></mba:choose></PlaceHolder>
						<Value><mba:choose><mba:when test="${param.yourname eq '' or param.yourname eq null}"> ${sessionScope['USERNAME']  }</mba:when><mba:otherwise>${param.yourname}</mba:otherwise></mba:choose></Value>
						<Style>Actext1</Style>
					</yourname>
				
			</List>
		</ComboList>
</Combo1>
<lb>
			<Type>LineBreak</Type>
		</lb>
		


		
	
	<lb>
			<Type>LineBreak</Type>
		</lb>
		

	


	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
		<List>
				<Default>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Clear</Value>
					<Style>FBcancel_button</Style>
					
				</Default>

			</List>
			<List>
				
				<ReferAfriend>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Share</Value>
					<Style>FB_myFBSubmit</Style>
					<Target Action="Submit"></Target>
					<!--<Target Action="Back"></Target>									
				--></ReferAfriend>
			</List>
			
		
		</ComboList>
	</ButtonCombo>
		
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>

</Android_ReferAFriend>

			
	