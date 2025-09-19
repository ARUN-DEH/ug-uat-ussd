<%@ include file="CommonInclude.jsp" %>
<LocationMapResult>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>			
			<List>
				<__BACK__>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Back</Value>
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
			<mba:Help/> 
			
		</ComboList>
	</Combo1>
	
	

	<NewLine>
		<Type>LineBreak</Type>
	</NewLine>	
	
<mba:choose>
	<mba:when test="${not empty(MAP_URL)}">
	
<MapImage>
		<Type>Image</Type>
		<ImgSrc><mba:out name="MAP_URL" object="cache"/></ImgSrc>
		<AltText>ATMMap</AltText>
</MapImage>

	<Map>
		<Type>MapViewerHelper</Type>
		<ZoomIn>
			<Path>http://imagepath</Path>
			<URL>viewMap&amp;PARAMS=<mba:out name="ZOOMIN_PARAMS" object="cache"/></URL>
		</ZoomIn>
		<ZoomOut>
			<Path>http://imagepath</Path>
			<URL>viewMap&amp;PARAMS=<mba:out name="ZOOMOUT_PARAMS" object="cache"/></URL>
		</ZoomOut>
		<West>
			<Path>Cancel.png</Path>
			<URL>viewMap&amp;PARAMS=<mba:out name="LEFT_PARAMS" object="cache"/></URL>
		</West>
		<North>
			<Path>Cancel.png</Path>
			<URL>viewMap&amp;PARAMS=<mba:out name="UP_PARAMS" object="cache"/></URL>
		</North>
		<South>
			<Path>Cancel.png</Path>
			<URL>viewMap&amp;PARAMS=<mba:out name="DOWN_PARAMS" object="cache"/></URL>
		</South>
		<East>
			<Path>Cancel.png</Path>
			<URL>viewMap&amp;PARAMS=<mba:out name="RIGHT_PARAMS" object="cache"/></URL>
		</East>
	</Map>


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
	
	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<BtnValue>Home</BtnValue>
		<Value>Home</Value>
		<Style>selectButton</Style>
		<OnClick>SignOnRetRq_OTP</OnClick>			
	</CancelRq>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>LocationMapResult</Content>
	</helpPage>

</mba:when>
	<mba:otherwise>
	<Display_MConError>
      <Type>Display</Type>
      <Content>No ${SearchFor} found near to your location</Content>
      <Style>clsMConError</Style>
   </Display_MConError>
	</mba:otherwise>
	</mba:choose>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
</LocationMapResult>