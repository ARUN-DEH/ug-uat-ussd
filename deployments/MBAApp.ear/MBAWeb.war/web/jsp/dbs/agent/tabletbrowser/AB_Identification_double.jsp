<%@ include file="AB_IncludeImports.jsp"%>
<AB_Identification>	
<Dis>
        <Type target="head">HTML</Type>
        <Content>
		<![CDATA[
        <style>
			.clsUniqueType{padding:20px 0px 0px 0px;width:40%;margin-left:2%;float:left;font-size:13px;}
			.clsOptions1{width:40%;margin-left:50%;}
			.clsOptions2{width:38%;margin-left:50%;}
			.ui-btn-corner-all,.ui-corner-all {-moz-border-radius:0em;-webkit-border-radius:0em;border-radius:0em;}
			.twodivs > div{display:inline-block;}
			
		</style>
		]]>
        </Content>
    </Dis>
<div  style="background:#454545;height:100%;margin:auto;width:80%;text-shadow: 0  0 0 white; color:white;white-space:wrap;">
	<Type>LineBreak</Type><Type>LineBreak</Type>
	<div class="twodivs" style="height:300px;width:96%;margin-left:2%; ">
		<div id="firstdiv" style="background:#373737;height:80%;width:38%;margin-left:12%;margin-top:3%;">
			<div id="lefthead" style="margin-top:-25px;background:#6A6A6A;width:30%;padding:5px 5px 5px 25px;">
				<Type>Display</Type>
				<Content>Beneficiary Details</Content>
			</div><!--lefthead-->
			<div id="leftbody" style="background:#6A644;width:90%;padding:5px 5px 5px 25px;">
			<!--	<UniqueIdentifierType>
					<Combo1>
						<Type container="no">StructuredCombo</Type>
						<ComboList>
							<List>
								<Type container="no">Display</Type>
								<Content><fmt:message key="BlueCash.UniqueIdentifierType"/></Content>
								<Style>clsUniqueType</Style><BlockStyle>clsUniqueType</BlockStyle>
							</List>
							<List>
								<Type>Options</Type>
								<Rqd>True</Rqd>
								<Options>
									<Option>
										<Content><fmt:message key="Select.Select"/></Content>
										<Value>-1</Value>
										<Selected>1</Selected>
									</Option>
									<mba:forEach items="${ValueObject1}" var="uidt">
									<mba:set var="uidtype"><mbaParams:value key="UIDType"/></mba:set>
									<Option>
										<Content><mba:out value="${uidt.name}"/></Content>
										<Value><mba:out value="${uidt.name}"/></Value>
									</Option>
									</mba:forEach>	
								</Options>
								<Style>clsOptions1</Style>
								<BlockStyle>clsOptions1</BlockStyle>
							</List>
						</ComboList>
					</Combo1>		
				</UniqueIdentifierType>-->
			</div><!--leftbody-->
		</div><!--firstdiv-->
		<div id="seconddiv" style="background:#373737;height:80%;width:38%;margin-left:5px;position:static;">
			<div id="righthead" style="margin-top:-25px;background:#6A6A6A;width:30%;padding:5px 5px 5px 25px;">
				<Type>Display</Type>
				<Content>Depositor Details</Content>
				<Style>clsDepDetails</Style>
				<BlockStyle>clsDepDetails</BlockStyle>
			</div><!--righthead-->
			<div id="rightbody" style="background:#6A644;width:90%;padding:5px 5px 5px 25px;">
		<!--		<UniqueIdentifier1>
					<Combo1>
						<Type container="no">StructuredCombo</Type>
						<ComboList>
							<List>
								<Type>Display</Type>
									<Content><fmt:message key="BlueCash.UniqueIdentifier"/></Content>
									<Style>clsUniqueType</Style>
							</List>
							<List>
								<Type>Text</Type>
								<Style>clsOptions2</Style>
								<BlockStyle>clsOptions2</BlockStyle>
							</List>
						</ComboList>
					</Combo1>
				</UniqueIdentifier1>-->
			</div><!--rightbody-->
		</div><!--seconddiv-->
	</div><!--twodivs-->
</div>	
</AB_Identification>