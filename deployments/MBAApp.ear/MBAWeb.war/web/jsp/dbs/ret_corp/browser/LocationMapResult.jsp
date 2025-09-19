<%@ include file="CommonInclude.jsp" %>
<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set>
<LocationMapResult>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>			
			<List>
				<__BACK__>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>					
			</List>
				<List>
			<message>
		<Type>Display</Type>
		<Content><mba:out name="SearchFor" object="cache" /> Locator</Content>
		<Style>headerText</Style>
	</message>	
			</List>
			<mba:choose>
	
			<mba:when test="${loginstatus eq 'Y'}">
			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>
		
	
			</mba:when>
			</mba:choose>
			<mba:Help/> 
			
		</ComboList>
	</Combo1>
	
	

	<NewLine>
		<Type>LineBreak</Type>
	</NewLine>	
<PointOfInterests>
<Type>MapView</Type>
<ScaleFactor>0.8</ScaleFactor>
<ZoomFactor>14</ZoomFactor>
<Width>350</Width>
<Height>200</Height>
<Params><mba:out name="params" object="cache"/></Params>
<Params><mba:out name="params" object="cache"/></Params>
<mba:forEach items="${ValueObject9}" var="ziplist" varStatus="position">
<myPoint>
<Type>pLatlong</Type>
<Content><mba:out value="${ziplist.MLatitude}"/>,<mba:out value="${ziplist.MLongitude}"/></Content>
<Description><mba:out value="${ziplist.MDistanceMetric}"/>|<mba:out value="${ziplist.MMarker}"/>|<mba:out value="${ziplist.MBankName}"/></Description>
</myPoint>
</mba:forEach>


</PointOfInterests>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
 
    	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
     <message>
       <Type>Combo</Type>
         <ComboList>
           <List>
             <message1>
               <Type>Display</Type>
               <Content>Home ATM</Content>
               <Style>BodyText</Style>
             </message1>
             </List> 
				 <Space>
				  <Type>Space</Type>
				    <Value>&amp;#32;</Value>
				 </Space>
           	<List>
				<BACK>
					<Type>Image</Type>
					<ImgSrc>marker_red.png</ImgSrc>
					<AltText></AltText>
					<Style>backSuccessIcon</Style>
				</BACK>
			                
           </List>
         </ComboList>
    </message>
    	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
		<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
     <message>
       <Type>Combo</Type>
         <ComboList>
           <List>
             <message1>
               <Type>Display</Type>
               <Content>Other Bank ATM</Content>
               <Style>BodyText</Style>
             </message1>
             </List> 
				 <Space>
				  <Type>Space</Type>
				    <Value>&amp;#32;</Value>
				 </Space>
           	<List>
				<BACK>
					<Type>Image</Type>
					<ImgSrc>marker_blue.png</ImgSrc>
					<AltText></AltText>
					<Style>backSuccessIcon</Style>
				</BACK>
			                
           </List>
         </ComboList>
    </message>
    	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
		<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
       <message>
       <Type>Combo</Type>
         <ComboList>
           <List>
             <message1>
               <Type>Display</Type>
               <Content>Home ATM with Branch</Content>
               <Style>BodyText</Style>
             </message1>
             </List> 
				 <Space>
				  <Type>Space</Type>
				    <Value>&amp;#32;</Value>
				 </Space>
           	<List>
				<BACK>
					<Type>Image</Type>
					<ImgSrc>marker_Green.png</ImgSrc>
					<AltText></AltText>
					<Style>backSuccessIcon</Style>
				</BACK>
			                
           </List>
         </ComboList>
    </message>
    	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>		
       <message>
       <Type>Combo</Type>
         <ComboList>
           <List>
             <message1>
               <Type>Display</Type>
               <Content>User Location</Content>
               <Style>BodyText</Style>
             </message1>
             </List> 
				 <Space>
				  <Type>Space</Type>
				    <Value>&amp;#32;</Value>
				 </Space>
           	<List>
				<BACK>
					<Type>Image</Type>
					<ImgSrc>marker_Yellow.png</ImgSrc>
					<AltText></AltText>
					<Style>backSuccessIcon</Style>
				</BACK>
			                
           </List>
         </ComboList>
    </message>
    <LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>HomePage.xml</Content>		
	</CancelPage>
	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Home</BtnValue>
		<Value>Home</Value>
		<Style>selectButton</Style>
	</CancelRq>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>LocationMapResult</Content>
	</helpPage>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
</LocationMapResult>